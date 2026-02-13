const express = require("express");
const { connectMongoDb } = require("./connection");

const { logReqRes } = require("./middlewares");

const userRoutes = require("./routes/user");

const app = express();
const PORT = 8000;

//Connect to MongoDB
connectMongoDb("mongodb://127.0.0.1:27017/youtube-app1").then(() =>
  console.log("MongoDb Connected!")
);

//Middleware
app.use(express.urlencoded({ extended: false }));
app.use(logReqRes("log.txt"));

//Routes
app.use("/api/users/", userRoutes);

app.listen(PORT, () => {
  console.log(`Server is running on http://localhost:${PORT}`);
});
