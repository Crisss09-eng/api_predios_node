const express = require("express");
const cors = require("cors");

const app = express();

app.use(cors());
app.use(express.json());

const predioRoutes = require("./routes/predioRoutes");

app.use("/api", predioRoutes);

app.listen(3000,()=>{
    console.log("Servidor corriendo en puerto 3000");
});