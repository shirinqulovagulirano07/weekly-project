import { Router } from "express";
import kurslarController from "../controllers/kurslar.controller.js";
const courseofrouter = Router();


// get
courseofrouter.get('/', kurslarController.getcourses);
courseofrouter.get('/kiberxavfsizlik', kurslarController.getkiber);
courseofrouter.get('/full-stack', kurslarController.getstack);
courseofrouter.get('/dasturlash-foundation', kurslarController.getfoundation);
courseofrouter.get('/start-junior', kurslarController.getjunior);
courseofrouter.get('/sun-iy-intellekt-asoslari', kurslarController.getAi);
courseofrouter.get('/machine-learning', kurslarController.getmachine);
courseofrouter.get('/data-analitika', kurslarController.getanalitika);
courseofrouter.get('/smm-pro', kurslarController.getsmm);
courseofrouter.get('/videografiya', kurslarController.getvideografiya);
courseofrouter.get('/mobilografiya', kurslarController.getmobilografiya);
courseofrouter.get('/ai-dizayn', kurslarController.getdizayn);
courseofrouter.get('/ai-coding', kurslarController.getcoding);

// post
courseofrouter.post('/', kurslarController.createcourse);



// put
courseofrouter.put('/:id', kurslarController.updatecourse);
courseofrouter.put('/:id', kurslarController.updateKiber);
courseofrouter.put('/:id', kurslarController.updatefoundation);
courseofrouter.put('/:id', kurslarController.updatesmm);
courseofrouter.put('/:id', kurslarController.updateAnalitika);
courseofrouter.put('/:id', kurslarController.updatecoding);
courseofrouter.put('/:id', kurslarController.updatedizayn);
courseofrouter.put('/:id', kurslarController.updatesuniyintellekt);
courseofrouter.put('/:id', kurslarController.updatestack);
courseofrouter.put('/:id', kurslarController.updatemobilografiya);
courseofrouter.put('/:id', kurslarController.updatejunior);
courseofrouter.put('/:id', kurslarController.updatemachinelearning);
courseofrouter.put('/:id', kurslarController.updatevideografiya);




// delete
courseofrouter.delete(':id', kurslarController.deletecourse);
courseofrouter.delete('/:id', kurslarController.deleteKiber);
courseofrouter.delete('/:id', kurslarController.deletefoundation);
courseofrouter.delete('/:id', kurslarController.deletesmm);
courseofrouter.delete('/:id', kurslarController.deleteAnalitika);
courseofrouter.delete('/:id', kurslarController.deletecoding);
courseofrouter.delete('/:id', kurslarController.deletedizayn);
courseofrouter.delete('/:id', kurslarController.deletesuniyintellekt);
courseofrouter.delete('/:id', kurslarController.deletestack);
courseofrouter.delete('/:id', kurslarController.deletemobilografiya);
courseofrouter.delete('/:id', kurslarController.deletejunior);
courseofrouter.delete('/:id', kurslarController.deletemachinelearning);
courseofrouter.delete('/:id', kurslarController.deletevideografiya);


export {
    courseofrouter
};