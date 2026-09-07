// import from packages
require("dotenv").config();
const express = require("express");
const mongoose = require("mongoose");

// import from other files
const authRouter = require("./routes/auth");
const adminRouter = require("./routes/admin");

// init
const port = 3000;
const app = express();
const DB = process.env.DB;

// middleware
app.use(express.json());
app.use(authRouter);
app.use(adminRouter);

// connections
mongoose
  .connect(DB)
  .then(() => {
    console.log("connection successful");
  })
  .catch((e) => {
    console.log(e);
  });

app.listen(port, () => {
  console.log(`Server is running on port ${port}`);
});

//5028
