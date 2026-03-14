const express = require("express");
const router = express.Router();
const controller = require("../controllers/predioController");

router.get("/predios", controller.listar);
router.get("/predios/:id", controller.buscar);
router.post("/predios", controller.crear);
router.put("/predios/:id", controller.actualizar);
router.delete("/predios/:id", controller.eliminar);

module.exports = router;