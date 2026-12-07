import { pool } from "../config/db.js";


class userController {
    // get home_page
    async getAll(req, res){
        try {
            const users = await pool.query('SELECT * FROM home_page');
            res.status(200).json({
                success: true,
                data: users.rows
            })
        } catch (error) {
            res.status(400).json({
                success: false,
                data: error.message
            })
        }
    };
    // update the home-page
    async updatehome(req, res) {
        try {
            const { id } = req.params;
            const { title, description} = req.body;
            const updated = await pool.query('UPDATE   home_page SET  title=$1, description=$2, WHERE id = $3 RETURNING *',
                [ title, description, id]
            );
            if (updated.rows.length === 0) {
                res.status(404).json({
                    success: false,
                    data: 'home_page topilmadi'
                })
            }
            res.status(200).json({
                success: true,
                data: updated.rows[0]
            });
        } catch (error) {
            res.status(400).json({
                success: false,
                data: error.message
            })
        }
    };
    // delete the  home_page
    async deletehome(req, res) {
        try {
            const { id } = req.params;
            const deleted = await pool.query('DELETE FROM home_page WHERE id=$1 RETURNING *', [id]);
            if (deleted.rows.length === 0) {
                res.status(404).json({
                    success: false,
                    data: 'home-page topilmadi'
                })
            }
            res.status(200).json({
                success: true,
                data: 'home-page  o`chirildi'
            });
        } catch (error) {
            res.status(400).json({
                success: false,
                data: error.message
            })
        }
    };


//  get graduates
  async getgraduates(req, res){
        try {
            const users = await pool.query('SELECT * FROM graduates');
            res.status(200).json({
                success: true,
                data: users.rows
            })
        } catch (error) {
            res.status(400).json({
                success: false,
                data: error.message
            })
        }
    };
    // it is for put
    // update the graduates
    async updategraduates(req, res) {
        try {
            const { id } = req.params;
            const { full_name,	course,	company} = req.body;
            const updated = await pool.query('UPDATE   graduates SET  full_name=$1, course=$2, company=$3 WHERE id = $4 RETURNING *',
                [ full_namecourse,	company, id]
            );
            if (updated.rows.length === 0) {
                res.status(404).json({
                    success: false,
                    data: 'graduates topilmadi'
                })
            }
            res.status(200).json({
                success: true,
                data: updated.rows[0]
            });
        } catch (error) {
            res.status(400).json({
                success: false,
                data: error.message
            })
        }
    };
    // delete the  graduates
    async deletegraduates(req, res) {
        try {
            const { id } = req.params;
            const deleted = await pool.query('DELETE FROM graduates WHERE id=$1 RETURNING *', [id]);
            if (deleted.rows.length === 0) {
                res.status(404).json({
                    success: false,
                    data: 'graduates topilmadi'
                })
            }
            res.status(200).json({
                success: true,
                data: 'graduates  o`chirildi'
            });
        } catch (error) {
            res.status(400).json({
                success: false,
                data: error.message
            })
        }
    };

//  get about
  async getabout(req, res){
        try {
            const users = await pool.query('SELECT * FROM about');
            res.status(200).json({
                success: true,
                data: users.rows
            })
        } catch (error) {
            res.status(400).json({
                success: false,
                data: error.message
            })
        }
    };
     // it is for put
    // update the about
    async updateabout(req, res) {
        try {
            const { id } = req.params;
            const { title, content} = req.body;
            const updated = await pool.query('UPDATE   about SET  title=$1, content=$2, WHERE id = $3 RETURNING *',
                [ title, content, id]
            );
            if (updated.rows.length === 0) {
                res.status(404).json({
                    success: false,
                    data: 'about topilmadi'
                })
            }
            res.status(200).json({
                success: true,
                data: updated.rows[0]
            });
        } catch (error) {
            res.status(400).json({
                success: false,
                data: error.message
            })
        }
    };
    // delete the  about
    async deleteabout(req, res) {
        try {
            const { id } = req.params;
            const deleted = await pool.query('DELETE FROM about WHERE id=$1 RETURNING *', [id]);
            if (deleted.rows.length === 0) {
                res.status(404).json({
                    success: false,
                    data: 'about topilmadi'
                })
            }
            res.status(200).json({
                success: true,
                data: 'about  o`chirildi'
            });
        } catch (error) {
            res.status(400).json({
                success: false,
                data: error.message
            })
        }
    };
//  get blog
  async getblog(req, res){
        try {
            const users = await pool.query('SELECT * FROM blog');
            res.status(200).json({
                success: true,
                data: users.rows
            })
        } catch (error) {
            res.status(400).json({
                success: false,
                data: error.message
            })
        }
    };
     // update the blog
    async updateblog(req, res) {
        try {
            const { id } = req.params;
            const { title, content} = req.body;
            const updated = await pool.query('UPDATE   blog SET  title=$1, content=$2, WHERE id = $3 RETURNING *',
                [ title, content, id]
            );
            if (updated.rows.length === 0) {
                res.status(404).json({
                    success: false,
                    data: 'blog topilmadi'
                })
            }
            res.status(200).json({
                success: true,
                data: updated.rows[0]
            });
        } catch (error) {
            res.status(400).json({
                success: false,
                data: error.message
            })
        }
    };
    // delete the  blog
    async deleteblog(req, res) {
        try {
            const { id } = req.params;
            const deleted = await pool.query('DELETE FROM blog WHERE id=$1 RETURNING *', [id]);
            if (deleted.rows.length === 0) {
                res.status(404).json({
                    success: false,
                    data: 'blog topilmadi'
                })
            }
            res.status(200).json({
                success: true,
                data: 'blog  o`chirildi'
            });
        } catch (error) {
            res.status(400).json({
                success: false,
                data: error.message
            })
        }
    };
//  get online_education
  async getonline_education(req, res){
        try {
            const users = await pool.query('SELECT * FROM online_education');
            res.status(200).json({
                success: true,
                data: users.rows
            })
        } catch (error) {
            res.status(400).json({
                success: false,
                data: error.message
            })
        }
    };
      // update the online_education
    async updateonline_education(req, res) {
        try {
            const { id } = req.params;
            const { title, description} = req.body;
            const updated = await pool.query('UPDATE   online_education SET  title=$1, description=$2, WHERE id = $3 RETURNING *',
                [ title, description, id]
            );
            if (updated.rows.length === 0) {
                res.status(404).json({
                    success: false,
                    data: 'online_education topilmadi'
                })
            }
            res.status(200).json({
                success: true,
                data: updated.rows[0]
            });
        } catch (error) {
            res.status(400).json({
                success: false,
                data: error.message
            })
        }
    };
    // delete the  online_education
    async deleteonline_education(req, res) {
        try {
            const { id } = req.params;
            const deleted = await pool.query('DELETE FROM online_education WHERE id=$1 RETURNING *', [id]);
            if (deleted.rows.length === 0) {
                res.status(404).json({
                    success: false,
                    data: 'online_education topilmadi'
                })
            }
            res.status(200).json({
                success: true,
                data: 'online_education  o`chirildi'
            });
        } catch (error) {
            res.status(400).json({
                success: false,
                data: error.message
            })
        }
    };
//  get faq
  async getfaq(req, res){
        try {
            const users = await pool.query('SELECT * FROM faq');
            res.status(200).json({
                success: true,
                data: users.rows
            })
        } catch (error) {
            res.status(400).json({
                success: false,
                data: error.message
            })
        }
    };
      // update the faq
    async updatefaq(req, res) {
        try {
            const { id } = req.params;
            const { question, answer} = req.body;
            const updated = await pool.query('UPDATE   faq SET  question=$1, answer=$2, WHERE id = $3 RETURNING *',
                [ question, answer, id]
            );
            if (updated.rows.length === 0) {
                res.status(404).json({
                    success: false,
                    data: 'faq topilmadi'
                })
            }
            res.status(200).json({
                success: true,
                data: updated.rows[0]
            });
        } catch (error) {
            res.status(400).json({
                success: false,
                data: error.message
            })
        }
    };
    // delete the  faq
    async deletefaq(req, res) {
        try {
            const { id } = req.params;
            const deleted = await pool.query('DELETE FROM faq WHERE id=$1 RETURNING *', [id]);
            if (deleted.rows.length === 0) {
                res.status(404).json({
                    success: false,
                    data: 'faq topilmadi'
                })
            }
            res.status(200).json({
                success: true,
                data: 'faq  o`chirildi'
            });
        } catch (error) {
            res.status(400).json({
                success: false,
                data: error.message
            })
        }
    };


};
export default new userController;