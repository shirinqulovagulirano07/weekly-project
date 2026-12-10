import express from 'express';
import { config } from 'dotenv';
import { mainrouter } from './routes/najottalim.routes.js';
import { courseofrouter } from './routes/kurslar.routes.js';
import { authRouter } from './routes/authroutes.js';
import { uploadRouter } from './routes/upload.routes.js';
config();
const app = express();
const port = process.env.PORT || 3001;

app.use(express.json());
app.use('/uploads', express.static('uploads'));
app.use('/najottalim.uz', uploadRouter)
app.use('/najottalim.uz', mainrouter );
app.use('/najottalim.uz/kurslar', courseofrouter );
app.use('/najottalim.uz', authRouter );


app.listen(port, () => {
    console.log(`Server is running on port ${port}`);
});