let mysql = require("mysql");

let con = mysql.createConnection({
  host: "localhost",
  user: "ggez",
  password: "GLHFServerTest!2026",
  database: "glhf",
});

con.connect(function (err) {
  if (err) throw err;
  console.log("[SERVER] Connected to database!");
});

var testObject = {
  objectType: "game",
  name: "Minecraft",
  price: "2490",
};

const express = require("express");
const bodyParser = require("body-parser");
const cors = require("cors");
const app = express();
const jsonParser = bodyParser.json();
app.use(cors());
const port = 6767;

// Define a route for GET requests to the root URL
app.get("/", (req, res) => {
  res.send("Hello World from Express!");
});
app.get("/api/test", (req, res) => {
  res.send(testObject);
});

app.get("/api/inventory", (req, res) => {
  let sql = "SELECT * FROM `inventory`";
  con.query(sql, function (err, result) {
    if (err) throw err;
    console.log(result);
    res.send(result);
  });
});

app.get("/api/sales", (req, res) => {
  let sql = "SELECT * FROM `inventory`";
  con.query(sql, function (err, result) {
    if (err) throw err;
    console.log(result);
    res.send(result);
  });
});

app.post("/api/nearest", jsonParser, (req, res) => {
  let changeNearestName = req.body.name;
  let sql = "UPDATE nearest SET name = '" + changeNearestName + "'";
  con.query(sql, function (err, result) {
    if (err) throw err;
    console.log(result.affectedRows + " record(s) updated");
    res.send(result.affectedRows + " record(s) updated");
  });
});

// Start the server
app.listen(port, () => {
  console.log(`Example app listening at http://localhost:${port}`);
});
