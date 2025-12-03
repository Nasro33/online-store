"use strict";
const mysql = require("promise-mysql");
const config = require("../config/db/eshop.json");

let helpers;

helpers = {
    exit: function(code) {
        code = code || 0;

        console.log("Exiting program with code: " + code);
        process.exit(0);
    },

    showCategory: async function() {
        const db = await mysql.createConnection(config);
        let sql;

        sql = `CALL showCategories();`;
        let res = await db.query(sql);

        db.end();
        return res;
    },

    showProducts: async function() {
        const db = await mysql.createConnection(config);
        let sql;

        sql = `CALL show_products();`;
        let res = await db.query(sql);

        db.end();
        return res;
    },

    insertProduct:  async function(data) {
        const db = await mysql.createConnection(config);
        let sql;

        sql = `CALL insert_product(?,?,?,?);`;
        await db.query(sql, [data.pCategory, data.pNamn, data.pPris, data.lHylla]);
        db.end();
    },
    getOne: async function(produktkod) {
        const db = await mysql.createConnection(config);
        let sql = `CALL get_product(${produktkod});`;
        let res = await db.query(sql);

        db.end();
        return res[0];
    },

    updateProduct: async function(data) {
        const db = await mysql.createConnection(config);
        let sql = `CALL update_product(?, ?, ?, ?,?);`;
        let res = await db.query(
            sql,
            [data.pProduktkod,
                data.pCategory,
                data.pBeskrivning,
                data.pPris,
                data.pAntal
            ]
        );

        db.end();
        return res;
    },

    deleteProduct: async function(produkt) {
        const db = await mysql.createConnection(config);
        let sql = `CALL delete_product(${produkt['p_produktkod']});`;
        let res = await db.query(sql);

        db.end();
        return res;
    },


    showProductterminal: async function() {
        const db = await mysql.createConnection(config);
        let sql;

        sql = `CALL show_allproducts();`;
        let res = await db.query(sql);

        return res;
    },
    showShelf: async function() {
        const db = await mysql.createConnection(config);
        let sql;

        sql = `CALL show_shelf();`;
        let res = await db.query(sql);

        db.end();
        return res;
    },
    loggNumber: async function() {
        const db = await mysql.createConnection(config);
        let sql;

        sql = `CALL log_number();`;
        let res = await db.query(sql);

        db.end();
        return res;
    },

    showInventory: async function() {
        const db = await mysql.createConnection(config);
        let sql;

        sql = `CALL show_inventory();`;
        let res = await db.query(sql);

        db.end();
        return res;
    },

    filterProduct: async function(pString) {
        const db = await mysql.createConnection(config);
        let sql;

        sql = `CALL filter_products(?);`;
        let res = await db.query(sql, [pString]);

        db.end();
        return res;
    },
    toAddProduct: async function(pKod, pHylla, pAntal) {
        const db = await mysql.createConnection(config);
        let sql = `CALL inv_add(?, ?, ?);`;
        let res = await db.query(sql, [pKod, pHylla, pAntal]);

        db.end();
        return res;
    },
    toRemoveP: async function(pKod, pHylla, pAntal) {
        const db = await mysql.createConnection(config);
        let sql = `CALL inv_del(?, ?, ?);`;
        let res = await db.query(sql, [pKod, pHylla, pAntal]);

        db.end();
        return res;
    }



};
module.exports = helpers;
