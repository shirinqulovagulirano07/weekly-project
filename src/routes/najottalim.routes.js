import { Router } from "express";
import userController from "../controllers/najottalim.controller.js";
const mainrouter = Router();

mainrouter.get('/', userController.getAll);
mainrouter.get('/natijalar', userController.getgraduates);
mainrouter.get('/biz-haqimizda', userController.getabout);
mainrouter.get('/blog', userController.getblog);
mainrouter.get('/onlinetalim', userController.getonline_education);
mainrouter.get('/savollar', userController.getfaq);

mainrouter.put('/', userController.updatehome);
mainrouter.put('/natijalar', userController.updategraduates);
mainrouter.put('/biz-haqimizda', userController.updateabout);
mainrouter.put('/blog', userController.updateblog);
mainrouter.put('/onlinetalim', userController.updateonline_education);
mainrouter.put('/savollar', userController.updatefaq);


mainrouter.delete('/', userController.deletehome);
mainrouter.delete('/natijalar', userController.deletegraduates);
mainrouter.delete('/biz-haqimizda', userController.deleteabout);
mainrouter.delete('/blog', userController.deleteblog);
mainrouter.delete('/onlinetalim', userController.deleteonline_education);
mainrouter.delete('/savollar', userController.deletefaq);



export {
    mainrouter
};