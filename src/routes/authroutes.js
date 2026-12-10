import { Router } from "express";
import authcontroller from "../controllers/authcontroller.js";
import { authMiddleware } from "../middleware/authmiddleware.js";
import { upload } from "../middleware/upload.middleware.js";

const authRouter = new Router();


authRouter.post('/login',upload.single("file"), authcontroller.login);
authRouter.get('/me',authMiddleware ,authcontroller.me);

export {
    authRouter
}