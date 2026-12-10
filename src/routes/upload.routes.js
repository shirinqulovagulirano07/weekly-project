import { Router } from "express";
import { upload } from "../middleware/upload.middleware.js";
import uploadController from "../controllers/upload.controller.js";
const uploadRouter = new Router();


uploadRouter.post('/single', upload.single('file'),uploadController.single);

export {
    uploadRouter
}