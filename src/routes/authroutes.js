import { Router } from "express";
import authcontroller from "../controllers/authcontroller.js";

const authRouter = new Router();


authRouter.post('/login', authcontroller.login);
authRouter.get('/me', authcontroller.me);

export {
    authRouter
}