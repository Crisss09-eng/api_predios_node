import { db } from "../config/db.js";

export const predioModelo = {

  findAll: async () => {
    const sql = "SELECT * FROM predios";
    const [rows] = await db.query(sql);
    return rows;
  },

  findById: async (id) => {
    const sql = "SELECT * FROM predios WHERE id = ?";
    const [rows] = await db.query(sql, [id]);
    return rows;
  },

  create: async (data) => {
    const sql = `
      INSERT INTO predios 
      (identificacion, descripcion, area, direccion, status_activo, fotografia, observaciones, avaluo_catastral)
      VALUES (?, ?, ?, ?, ?, ?, ?, ?)
    `;

    const [rows] = await db.query(sql, [
      data.identificacion,
      data.descripcion,
      data.area,
      data.direccion,
      data.status_activo,
      data.fotografia,
      data.observaciones,
      data.avaluo_catastral
    ]);

    return rows;
  },

  update: async (id, data) => {
    const sql = `
      UPDATE predios 
      SET identificacion=?, descripcion=?, area=?, direccion=?, status_activo=?, fotografia=?, observaciones=?, avaluo_catastral=? 
      WHERE id = ?
    `;

    const [rows] = await db.query(sql, [
      data.identificacion,
      data.descripcion,
      data.area,
      data.direccion,
      data.status_activo,
      data.fotografia,
      data.observaciones,
      data.avaluo_catastral,
      id
    ]);

    return rows;
  },

  delete: async (id) => {
    const sql = "DELETE FROM predios WHERE id = ?";
    const [rows] = await db.query(sql, [id]);
    return rows;
  }

};