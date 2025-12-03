'use strict';

// const {} = require('console');
const helpers = require('./src/helpers.js');
const readline = require('readline');

const rl = readline.createInterface({

    input: process.stdin,
    output: process.stdout
});

function TheMenue() {
    console.log(`
    exit                                   går ut ur programmet.
    about                                  Group medlemmar.
    product                                visar alla prosukter
    shelf                                  visar alla hyllor
    log <number>                           visar senaste två raden.
    inventory                              visar lager.
    inv <str>                              filterar baserad på produktnamn, inventory & lagerhylla.
    invadd <productid> <shelf> <number>    addar en produkt till en specifik hylla.
    invdel <productid> <shelf> <number>    raderar en produkt från en specifik hylla.
    `);
}

function exit(code) {
    code = code || 0;

    console.log("Exiting program with code: "+ code);
    process.exit(0);
}

function about() {
    console.log(`
    Group members:
    <Nasrollah Mohammadi>
    <Javid Khavari>
    `);
}


async function main() {
    rl.setPrompt(`
    writte menu to see options
    `);
    rl.prompt();

    rl.on('line', async (input) => {
        input = input.trim();
        let inputParts = input.split(" ");


        switch (inputParts[0].toLocaleLowerCase()) {
            case 'exit' : {
                exit();
                break;
            }
            case 'menu': {
                TheMenue();
                break;
            }
            case 'about' : {
                about();
                break;
            }
            case 'product' : {
                let result = await helpers.showProductterminal();
                let res = result[0];

                console.table(res);
                break;
            }
            case 'shelf' : {
                let result = await helpers.showShelf();

                console.table(result[0]);
                break;
            }
            case 'log' : {
                let result = await helpers.loggNumber();

                console.table(result[0]);
                break;
            }
            case 'inventory': {
                let result = await helpers.showInventory();

                console.table(result[0]);
                break;
            }
            case 'inv': {
                if (inputParts.length === 2) {
                    let pString = inputParts[1];
                    let result = await helpers.filterProduct(pString);

                    console.table(result[0]);
                } else {
                    console.log("Invalid input");
                }
                break;
            }
            case 'invadd': {
                if (inputParts.length === 4) {
                    await helpers.toAddProduct(inputParts[1], inputParts[2], inputParts[3]);
                    console.log("Product added");
                } else {
                    console.log("Invalid input");
                }
                break;
            }

            case 'invdel': {
                if (inputParts.length === 4) {
                    await helpers.toRemoveP(inputParts[1], inputParts[2], inputParts[3]);
                    console.log("Product removed");
                } else {
                    console.log("Invalid input");
                }
                break;
            }

            default : {
                break;
            }
        }
        rl.prompt();
    });
}

main();

