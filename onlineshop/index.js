const express = require("express");
const app = express();
const indexRoutes = require("./routes/indexRoutes.js");
// const adminRoutes = require("./routes/adminRoutes.js");
const port = 1337;

app.use(express.static("public"));
app.set("view engine", "ejs");
app.use(express.urlencoded({extended: true}));
app.use(indexRoutes);

app.listen(port, ()=>{
    console.log(`Servier is lestening on port:${port}`);
});

