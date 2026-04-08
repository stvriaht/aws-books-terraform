#!/bin/bash
set -xe

dnf update -y
dnf install -y git amazon-efs-utils

curl -fsSL https://rpm.nodesource.com/setup_21.x | bash -
dnf install -y nodejs

mkdir -p /mnt/efs
mount -t efs -o tls ${efs_id}:/ /mnt/efs || true
mkdir -p /mnt/efs/logs
touch /mnt/efs/logs/app.log
chmod 666 /mnt/efs/logs/app.log

cd /home/ec2-user
rm -rf apigateway
mkdir -p apigateway/public
cd apigateway

cat > package.json <<'EOF'
{
  "name": "nodejs",
  "version": "1.0.0",
  "main": "index.js",
  "scripts": {
    "start": "node index.js",
    "start-prod": "pm2 start index.js --name books-app",
    "stop-prod": "pm2 stop books-app"
  },
  "author": "Handi Pradana",
  "license": "ISC",
  "dependencies": {
    "axios": "^1.6.7",
    "dotenv": "^16.4.5",
    "express": "^4.18.2",
    "pm2": "^5.3.1"
  }
}
EOF

cat > .env <<EOF
API_URL=${api_url}
EFS_LOG_PATH=/mnt/efs/logs/app.log
EOF

cat > index.js <<'EOF'
const express = require('express');
const dotenv = require('dotenv');
const axios = require('axios');
const fs = require('fs');
const path = require('path');

const app = express();
dotenv.config();

const API_URL = process.env.API_URL;
const EFS_LOG_PATH = process.env.EFS_LOG_PATH || '/tmp/app.log';

function writeLog(message) {
  fs.appendFile(EFS_LOG_PATH, message, (err) => {
    if (err) {
      console.error('Error writing to log file:', err);
    }
  });
}

app.use((req, res, next) => {
  const logMessage = `$${new Date().toISOString()} - $${req.method} $${req.url} - $${req.ip}\n`;
  writeLog(logMessage);
  next();
});


app.use(express.static('public'));
app.use(express.json());

app.get('/', (req, res) => {
  res.sendFile(path.join(__dirname, 'public', 'index.html'));
});

app.get('/get_books', async (req, res) => {
  try {
    const response = await axios.get(API_URL);
    const books = typeof response.data.body === 'string'
      ? JSON.parse(response.data.body)
      : response.data;
    res.json(books);
  } catch (error) {
    console.error('Error fetching books:', error.message);
    res.status(500).json({ error: 'Internal Server Error' });
  }
});

app.post('/add_book', async (req, res) => {
  try {
    const { title } = req.body;
    const response = await axios.post(API_URL, { title });
    const body = typeof response.data.body === 'string'
      ? JSON.parse(response.data.body)
      : response.data;
    res.json({ message: 'Book added successfully', data: body });
  } catch (error) {
    console.error('Error adding book:', error.message);
    res.status(500).json({ error: 'Failed to add book' });
  }
});

app.listen(5000, '0.0.0.0', () => {
  console.log('Server is running on port 5000');
});
EOF

cat > public/index.html <<'EOF'
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Books</title>
  <link href="https://cdn.datatables.net/1.10.24/css/dataTables.bootstrap4.min.css" rel="stylesheet">
  <link href="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>
<nav class="navbar navbar-expand-lg navbar-light bg-light">
  <a class="navbar-brand" href="#">Books App</a>
</nav>

<div class="container mt-5">
  <table id="books-table" class="table table-striped table-bordered" style="width:100%">
    <thead>
      <tr>
        <th>ID</th>
        <th>Title</th>
      </tr>
    </thead>
    <tbody></tbody>
  </table>
  <button id="add-book-link" class="btn btn-primary">Add Book</button>
</div>

<div class="modal fade" id="addBookModal" tabindex="-1" role="dialog" aria-labelledby="addBookModalLabel" aria-hidden="true">
  <div class="modal-dialog" role="document">
    <div class="modal-content">
      <div class="modal-header">
        <h5 class="modal-title" id="addBookModalLabel">Add Book</h5>
        <button type="button" class="close" data-dismiss="modal" aria-label="Close">
          <span aria-hidden="true">&times;</span>
        </button>
      </div>
      <div class="modal-body">
        <form id="add-book-form">
          <div class="form-group">
            <label for="title">Title:</label>
            <input type="text" class="form-control" id="title" name="title">
          </div>
        </form>
      </div>
      <div class="modal-footer">
        <button type="button" class="btn btn-secondary" data-dismiss="modal">Close</button>
        <button type="button" class="btn btn-primary" id="submit-add-book">Add</button>
      </div>
    </div>
  </div>
</div>

<div id="message" class="container mt-3"></div>

<script src="https://code.jquery.com/jquery-3.5.1.min.js"></script>
<script src="https://cdn.datatables.net/1.10.24/js/jquery.dataTables.min.js"></script>
<script src="https://cdn.datatables.net/1.10.24/js/dataTables.bootstrap4.min.js"></script>
<script src="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/js/bootstrap.min.js"></script>

<script>
$(document).ready(function() {
  $('#add-book-link').click(function() {
    $('#addBookModal').modal('show');
  });

  $('#submit-add-book').click(function() {
    var title = $('#title').val();

    $.ajax({
      url: '/add_book',
      type: 'POST',
      contentType: 'application/json',
      data: JSON.stringify({ 'title': title }),
      success: function(response) {
        $('#addBookModal').modal('hide');
        $('#message').html('<div class="alert alert-success">' + response.message + '</div>');
        $('#title').val('');
        $('#books-table').DataTable().ajax.reload();
      },
      error: function(xhr) {
        let msg = 'Failed to add book';
        try { msg = JSON.parse(xhr.responseText).error; } catch(e) {}
        $('#message').html('<div class="alert alert-danger">' + msg + '</div>');
      }
    });
  });

  $('#books-table').DataTable({
    ajax: {
      url: '/get_books',
      dataSrc: ''
    },
    columns: [
      { data: 'id' },
      { data: 'title' }
    ]
  });
});
</script>
</body>
</html>
EOF

npm install
npx pm2 start index.js --name books-app
npx pm2 save
