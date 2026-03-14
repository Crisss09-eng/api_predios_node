import { predioModelo } from "../models/predioModel.js";

export const listar = async (req, res) => {
  try {
    const datos = await predioModelo.findAll();
    res.json(datos);
  } catch (error) {
    res.status(500).json(error);
  }
};

export const buscar = async (req, res) => {
  try {
    const id = req.params.id;
    const datos = await predioModelo.findById(id);
    res.json(datos);
  } catch (error) {
    res.status(500).json(error);
  }
};

export const crear = async (req, res) => {
  try {
    const datos = await predioModelo.create(req.body);
    res.json(datos);
  } catch (error) {
    res.status(500).json(error);
  }
};

export const actualizar = async (req, res) => {
  try {
    const id = req.params.id;
    const datos = await predioModelo.update(id, req.body);
    res.json(datos);
  } catch (error) {
    res.status(500).json(error);
  }
};

export const eliminar = async (req, res) => {
  try {
    const id = req.params.id;
    const datos = await predioModelo.delete(id);
    res.json(datos);
  } catch (error) {
    res.status(500).json(error);
  }
};