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

// API - GET - List all items in inventory - Expect JSON array
app.get("/api/inventory", (req, res) => {
  let sql = "SELECT * FROM `inventory`";
  con.query(sql, function (err, result) {
    if (err) throw err;
    console.log(result);
    res.send(result);
  });
});

// API - GET - List all customer orders / sales - Expect JSON array
app.get("/api/sales", (req, res) => {
  let sql = "SELECT * FROM `sales`";
  con.query(sql, function (err, result) {
    if (err) throw err;
    console.log(result);
    res.send(result);
  });
});

// API - GET - List product details - Expect JSON object
app.get("/api/product/:productId", (req, res) => {
  let productId = req.params.productId;
  let sql = "SELECT * FROM `inventory` WHERE Prod_id = ? ";
  con.query(sql, [productId], function (err, result) {
    if (err) throw err;
    console.log(result);
    res.send(result);
  });
});

app.post("/api/checkout", jsonParser, (req, res) => {
  let id = Math.floor(Math.random() * 1000000000);
  //let sku = Math.floor(Math.random() * 10000);
  let name = req.body.name;
  let items = req.body.items;
  let values = items.map((i) => [
    id,
    name,
    name,
    Math.floor(Math.random() * 1000),
    i.name,
    i.platform,
    i.price,
    1,
    i.price,
    "1:00 PM",
  ]);
  let sql = "INSERT INTO sales VALUES ?";
  con.query(sql, [values], function (err, result) {
    if (err) throw err;
    console.log(result.affectedRows + " record(s) updated");
    res.send(result.affectedRows + " record(s) updated");
  });
});

// Start the server
app.listen(port, () => {
  console.log(`Example app listening at http://localhost:${port}`);
});
