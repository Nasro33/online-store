
"use strict";
const express = require('express');
const router = express.Router();
const db = require('../src/helpers.js');


const bodyParser = require("body-parser");
const urlencodedParser = bodyParser.urlencoded({ extended: false });


router.get("/Index", (req, res) => {
    let data = {};

    res.render("pages/Index.ejs", data);
});

router.get("/Category", urlencodedParser, async (reg, res) => {
    let data = {};

    data.title = "Produktkatogorier";
    let result = await db.showCategory();

    data.showCategory =result[0];
    res.render("pages/Category.ejs", data);
});

router.get("/Product", urlencodedParser, async (reg, res) => {
    let data = {};

    data.title = "";
    let result = await db.showProducts();

    data.showProducts =result[0];
    res.render("pages/Product.ejs", data);
});

router.get("/Addproduct", (req, res) => {
    let data = {};
    const hylla = req.body.hylla;

    data.title = "create entry";
    res.render("pages/Addproduct.ejs", data, hylla);
});

router.post("/Addproduct", async (req, res) => {
    await db.insertProduct(req.body);

    res.redirect("Product",);
});

router.get("/About", (req, res) => {
    let data = {};

    res.render("pages/About.ejs", data);
});
router.get("/update/:produktkod", async (req, res) => {
    let data = {};

    data.title = "updatera produkt";
    data.one = await db.getOne(req.params.produktkod);
    res.render("pages/update.ejs", data);
});

router.post("/update", async (req, res) => {
    await db.updateProduct(req.body);
    res.redirect("/Product",);
});

router.get("/delete/:produktkod", async (req, res) => {
    let data = {};

    data.title = "Ta bort";
    data.one = await db.getOne(req.params.produktkod);
    res.render("pages/delete.ejs", data);
});

router.post("/delete", async (req, res) => {
    await db.deleteProduct(req.body);
    res.redirect("/Product");
});

module.exports = router;
