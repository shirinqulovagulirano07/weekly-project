import { generateToken } from "../../utils/jwt.js"
import { pool } from "../config/db.js";
class AuthController {
    async login(req, res) {
        const { email, password } = req.body;
        const file = req.file;

        const result = await pool.query('SELECT * FROM users WHERE email = $1', [email])

        const user = result.rows[0];

        if (!user || user.password !== password) {
            return res.status(401).json({
                success: false,
                message: "Login yoki parol xato"

            })
        };

        const token = generateToken({ id: user.id, email: user.email });
        const fileurl= file ? `/uploads/${file.filename}` : null;

        return res.status(200).json({
            success: true,
            message: "Tizimga kirdingiz",
            token,
            user: {
                id: user.id,
                email: user.email,
                avatar: fileurl
            }
        })
    }

    async me(req, res) {
        const result = await pool.query('SELECT id, name, email FROM users WHERE id=$1', [req.user.id])

        const user = result.rows[0]
        if (!user) {
            return res.status(401).json({
                success: false,
                message: "Foydalanuvchi mavjud emas"
            });
        } else {
             return res.status(200).json({
            success: true,
            message: "Tasdiqlandi",
        })
        };
    }};

    export default new AuthController;