import { pool } from "../config/db.js";


class kurslarController {
    //  get courses
    async getcourses(req, res) {
        try {
            const users = await pool.query('SELECT * FROM courses');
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
    // get kiberxavfsizlik
    async getkiber(req, res) {
        try {
            const users = await pool.query('SELECT * FROM kiberxavfsizlik');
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

    //  get full_stack
    async getstack(req, res) {
        try {
            const users = await pool.query('SELECT * FROM full_stack');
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
    //  get dasturlash_foundation
    async getfoundation(req, res) {
        try {
            const users = await pool.query('SELECT * FROM dasturlash_foundation');
            res.status(200).json({
                success: true,
                data: users.rows
            });
        } catch (error) {
            res.status(400).json({
                success: false,
                data: error.message
            })
        }
    };
    //  get start_junior
    async getjunior(req, res) {
        try {
            const users = await pool.query('SELECT * FROM start_junior');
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
    //  get sun_iy_intellekt_asoslari
    async getAi(req, res) {
        try {
            const users = await pool.query('SELECT * FROM sun_iy_intellekt_asoslari');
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
    //  get machine_learning
    async getmachine(req, res) {
        try {
            const users = await pool.query('SELECT * FROM machine_learning');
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
    //  get data_analitika
    async getanalitika(req, res) {
        try {
            const users = await pool.query('SELECT * FROM data_analitika');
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
    //  get smm_pro
    async getsmm(req, res) {
        try {
            const users = await pool.query('SELECT * FROM smm_pro');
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
    //  get videografiya
    async getvideografiya(req, res) {
        try {
            const users = await pool.query('SELECT * FROM videografiya');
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
    //  get mobilografiya
    async getmobilografiya(req, res) {
        try {
            const users = await pool.query('SELECT * FROM mobilografiya');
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
    //  get ai_dizayn
    async getdizayn(req, res) {
        try {
            const users = await pool.query('SELECT * FROM ai_dizayn');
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
    //  get ai_coding
    async getcoding(req, res) {
        try {
            const users = await pool.query('SELECT * FROM ai_coding');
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


    // it is for post
    // create new course
    async createcourse(req, res) {
        try {
            const { name, description, duration, price } = req.body;
            const newCourse =
                await pool.query('INSERT INTO courses ( name, description, duration, price)  VALUES ($1, $2, $3, $4) RETURNING *',
                    [name, description, duration, price]
                );
            res.status(201).json({
                success: true,
                data: newCourse.rows[0]
            });
        } catch (error) {
            res.status(400).json({
                success: false,
                data: error.message
            })
        }
    };



    // it is for put
    // update the course
    async updatecourse(req, res) {
        try {
            const { id } = req.params;
            const { name, description, duration, price } = req.body;
            const updated = await pool.query('UPDATE  courses SET  name=$1, description=$2, duration=$3, price=$4 WHERE id = $5 RETURNING *',
                [name, description, duration, price, id]
            );
            if (updated.rows.length === 0) {
                res.status(404).json({
                    success: false,
                    data: 'Kurs topilmadi'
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

   // update kiberxavfsizlik
    async updateKiber(req, res) {
        try {
            const { id } = req.params;
            const { section,	title,	content } = req.body;
            const updated = await pool.query('UPDATE  kiberxavfsizlik SET  section=$1, title=$2, content=$3 WHERE id = $4 RETURNING *',
                [section,	title,	content, id]
            );
            if (updated.rows.length === 0) {
                res.status(404).json({
                    success: false,
                    data: 'Kurs topilmadi'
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

    //  update full_stack
     async updatestack(req, res) {
        try {
            const { id } = req.params;
            const { section,	title,	content } = req.body;
            const updated = await pool.query('UPDATE  full_stack SET  section=$1, title=$2, content=$3 WHERE id = $4 RETURNING *',
                [section,	title,	content, id]
            );
            if (updated.rows.length === 0) {
                res.status(404).json({
                    success: false,
                    data: 'Kurs topilmadi'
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

    //  update dasturlash_foundation
     async updatefoundation(req, res) {
        try {
            const { id } = req.params;
            const { section,	title,	content } = req.body;
            const updated = await pool.query('UPDATE  dasturlash_foundation SET  section=$1, title=$2, content=$3 WHERE id = $4 RETURNING *',
                [section,	title,	content, id]
            );
            if (updated.rows.length === 0) {
                res.status(404).json({
                    success: false,
                    data: 'Kurs topilmadi'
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
    //  update start_junior
  async updatejunior(req, res) {
        try {
            const { id } = req.params;
            const { section,	title,	content } = req.body;
            const updated = await pool.query('UPDATE  start_junior SET  section=$1, title=$2, content=$3 WHERE id = $4 RETURNING *',
                [section,	title,	content, id]
            );
            if (updated.rows.length === 0) {
                res.status(404).json({
                    success: false,
                    data: 'Kurs topilmadi'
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
    //  update sun_iy_intellekt_asoslari
    async updatesuniyintellekt(req, res) {
        try {
            const { id } = req.params;
            const { section,	title,	content } = req.body;
            const updated = await pool.query('UPDATE  sun_iy_intellekt_asoslari SET  section=$1, title=$2, content=$3 WHERE id = $4 RETURNING *',
                [section,	title,	content, id]
            );
            if (updated.rows.length === 0) {
                res.status(404).json({
                    success: false,
                    data: 'Kurs topilmadi'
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
    //  update machine_learning
    async updatemachinelearning(req, res) {
        try {
            const { id } = req.params;
            const { section,	title,	content } = req.body;
            const updated = await pool.query('UPDATE  machine_learning SET  section=$1, title=$2, content=$3 WHERE id = $4 RETURNING *',
                [section,	title,	content, id]
            );
            if (updated.rows.length === 0) {
                res.status(404).json({
                    success: false,
                    data: 'Kurs topilmadi'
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
    //  update data_analitika
    async updateAnalitika(req, res) {
        try {
            const { id } = req.params;
            const { section,	title,	content } = req.body;
            const updated = await pool.query('UPDATE data_analitika SET  section=$1, title=$2, content=$3 WHERE id = $4 RETURNING *',
                [section,	title,	content, id]
            );
            if (updated.rows.length === 0) {
                res.status(404).json({
                    success: false,
                    data: 'Kurs topilmadi'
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
    //  update smm_pro
    async updatesmm(req, res) {
        try {
            const { id } = req.params;
            const { section,	title,	content } = req.body;
            const updated = await pool.query('UPDATE smm_pro SET  section=$1, title=$2, content=$3 WHERE id = $4 RETURNING *',
                [section,	title,	content, id]
            );
            if (updated.rows.length === 0) {
                res.status(404).json({
                    success: false,
                    data: 'Kurs topilmadi'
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
    //  update videografiya
    async updatevideografiya(req, res) {
        try {
            const { id } = req.params;
            const { section,	title,	content } = req.body;
            const updated = await pool.query('UPDATE videografiya SET  section=$1, title=$2, content=$3 WHERE id = $4 RETURNING *',
                [section,	title,	content, id]
            );
            if (updated.rows.length === 0) {
                res.status(404).json({
                    success: false,
                    data: 'Kurs topilmadi'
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
    //  update mobilografiya
    async updatemobilografiya(req, res) {
        try {
            const { id } = req.params;
            const { section,	title,	content } = req.body;
            const updated = await pool.query('UPDATE mobilografiya SET  section=$1, title=$2, content=$3 WHERE id = $4 RETURNING *',
                [section,	title,	content, id]
            );
            if (updated.rows.length === 0) {
                res.status(404).json({
                    success: false,
                    data: 'Kurs topilmadi'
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
    //  update ai_dizayn
    async updatedizayn(req, res) {
       try {
            const { id } = req.params;
            const { section,	title,	content } = req.body;
            const updated = await pool.query('UPDATE ai_dizayn SET  section=$1, title=$2, content=$3 WHERE id = $4 RETURNING *',
                [section,	title,	content, id]
            );
            if (updated.rows.length === 0) {
                res.status(404).json({
                    success: false,
                    data: 'Kurs topilmadi'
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
    //  update ai_coding
    async updatecoding(req, res) {
        try {
            const { id } = req.params;
            const { section,	title,	content } = req.body;
            const updated = await pool.query('UPDATE ai_coding SET  section=$1, title=$2, content=$3 WHERE id = $4 RETURNING *',
                [section,	title,	content, id]
            );
            if (updated.rows.length === 0) {
                res.status(404).json({
                    success: false,
                    data: 'Kurs topilmadi'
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




    // it is for delete
    // delete the course
    async deletecourse(req, res) {
        try {
            const { id } = req.params;
            const deleted = await pool.query('DELETE FROM courses WHERE id=$1 RETURNING *', [id]);
            if (deleted.rows.length === 0) {
                res.status(404).json({
                    success: false,
                    data: 'Kurs topilmadi'
                })
            }
            res.status(200).json({
                success: true,
                data: 'Kurs o`chirildi'
            });
        } catch (error) {
            res.status(400).json({
                success: false,
                data: error.message
            })
        }
    };

 // delete kiberxavfsizlik
    async deleteKiber(req, res) {
       try {
            const { id } = req.params;
            const deleted = await pool.query('DELETE FROM kiberxavfsizlik WHERE id=$1 RETURNING *', [id]);
            if (deleted.rows.length === 0) {
                res.status(404).json({
                    success: false,
                    data: 'Kurs topilmadi'
                })
            }
            res.status(200).json({
                success: true,
                data: 'Kurs o`chirildi'
            });
        } catch (error) {
            res.status(400).json({
                success: false,
                data: error.message
            })
        }
    };


    //  delete full_stack
     async deletestack(req, res) {
       try {
            const { id } = req.params;
            const deleted = await pool.query('DELETE FROM full_stack WHERE id=$1 RETURNING *', [id]);
            if (deleted.rows.length === 0) {
                res.status(404).json({
                    success: false,
                    data: 'Kurs topilmadi'
                })
            }
            res.status(200).json({
                success: true,
                data: 'Kurs o`chirildi'
            });
        } catch (error) {
            res.status(400).json({
                success: false,
                data: error.message
            })
        }
    };


    //  delete dasturlash_foundation
     async deletefoundation(req, res) {
        try {
            const { id } = req.params;
            const deleted = await pool.query('DELETE FROM dasturlash_foundation WHERE id=$1 RETURNING *', [id]);
            if (deleted.rows.length === 0) {
                res.status(404).json({
                    success: false,
                    data: 'Kurs topilmadi'
                })
            }
            res.status(200).json({
                success: true,
                data: 'Kurs o`chirildi'
            });
        } catch (error) {
            res.status(400).json({
                success: false,
                data: error.message
            })
        }
    };
    //  delete start_junior
  async deletejunior(req, res) {
        try {
            const { id } = req.params;
            const deleted = await pool.query('DELETE FROM start_junior WHERE id=$1 RETURNING *', [id]);
            if (deleted.rows.length === 0) {
                res.status(404).json({
                    success: false,
                    data: 'Kurs topilmadi'
                })
            }
            res.status(200).json({
                success: true,
                data: 'Kurs o`chirildi'
            });
        } catch (error) {
            res.status(400).json({
                success: false,
                data: error.message
            })
        }
    };
    //  delete sun_iy_intellekt_asoslari
    async deletesuniyintellekt(req, res) {
        try {
            const { id } = req.params;
            const deleted = await pool.query('DELETE FROM sun_iy_intellekt_asoslari WHERE id=$1 RETURNING *', [id]);
            if (deleted.rows.length === 0) {
                res.status(404).json({
                    success: false,
                    data: 'Kurs topilmadi'
                })
            }
            res.status(200).json({
                success: true,
                data: 'Kurs o`chirildi'
            });
        } catch (error) {
            res.status(400).json({
                success: false,
                data: error.message
            })
        }
    };
    //  delete machine_learning
    async deletemachinelearning(req, res) {
        try {
            const { id } = req.params;
            const deleted = await pool.query('DELETE FROM machine_learning WHERE id=$1 RETURNING *', [id]);
            if (deleted.rows.length === 0) {
                res.status(404).json({
                    success: false,
                    data: 'Kurs topilmadi'
                })
            }
            res.status(200).json({
                success: true,
                data: 'Kurs o`chirildi'
            });
        } catch (error) {
            res.status(400).json({
                success: false,
                data: error.message
            })
        }
    };
    //  delete data_analitika
    async deleteAnalitika(req, res) {
       try {
            const { id } = req.params;
            const deleted = await pool.query('DELETE FROM data_analitika WHERE id=$1 RETURNING *', [id]);
            if (deleted.rows.length === 0) {
                res.status(404).json({
                    success: false,
                    data: 'Kurs topilmadi'
                })
            }
            res.status(200).json({
                success: true,
                data: 'Kurs o`chirildi'
            });
        } catch (error) {
            res.status(400).json({
                success: false,
                data: error.message
            })
        }
    };
    //  delete smm_pro
    async deletesmm(req, res) {
      try {
            const { id } = req.params;
            const deleted = await pool.query('DELETE FROM smm_pro WHERE id=$1 RETURNING *', [id]);
            if (deleted.rows.length === 0) {
                res.status(404).json({
                    success: false,
                    data: 'Kurs topilmadi'
                })
            }
            res.status(200).json({
                success: true,
                data: 'Kurs o`chirildi'
            });
        } catch (error) {
            res.status(400).json({
                success: false,
                data: error.message
            })
        }
    };
    //  delete videografiya
    async deletevideografiya(req, res) {
        try {
            const { id } = req.params;
            const deleted = await pool.query('DELETE FROM videografiya WHERE id=$1 RETURNING *', [id]);
            if (deleted.rows.length === 0) {
                res.status(404).json({
                    success: false,
                    data: 'Kurs topilmadi'
                })
            }
            res.status(200).json({
                success: true,
                data: 'Kurs o`chirildi'
            });
        } catch (error) {
            res.status(400).json({
                success: false,
                data: error.message
            })
        }
    };
    //  delete mobilografiya
    async deletemobilografiya(req, res) {
        try {
            const { id } = req.params;
            const deleted = await pool.query('DELETE FROM mobilografiya WHERE id=$1 RETURNING *', [id]);
            if (deleted.rows.length === 0) {
                res.status(404).json({
                    success: false,
                    data: 'Kurs topilmadi'
                })
            }
            res.status(200).json({
                success: true,
                data: 'Kurs o`chirildi'
            });
        } catch (error) {
            res.status(400).json({
                success: false,
                data: error.message
            })
        }
    };
    //  delete ai_dizayn
    async deletedizayn(req, res) {
       try {
            const { id } = req.params;
            const deleted = await pool.query('DELETE FROM ai_dizayn WHERE id=$1 RETURNING *', [id]);
            if (deleted.rows.length === 0) {
                res.status(404).json({
                    success: false,
                    data: 'Kurs topilmadi'
                })
            }
            res.status(200).json({
                success: true,
                data: 'Kurs o`chirildi'
            });
        } catch (error) {
            res.status(400).json({
                success: false,
                data: error.message
            })
        }
    };
    //  delete ai_coding
    async deletecoding(req, res) {
       try {
            const { id } = req.params;
            const deleted = await pool.query('DELETE FROM ai_coding WHERE id=$1 RETURNING *', [id]);
            if (deleted.rows.length === 0) {
                res.status(404).json({
                    success: false,
                    data: 'Kurs topilmadi'
                })
            }
            res.status(200).json({
                success: true,
                data: 'Kurs o`chirildi'
            });
        } catch (error) {
            res.status(400).json({
                success: false,
                data: error.message
            })
        }
    };
// //  delete java-backend
//     async deletejava(req, res) {
//        try {
//             const { id } = req.params;
//             const deleted = await pool.query('DELETE FROM java WHERE id=$1 RETURNING *', [id]);
//             if (deleted.rows.length === 0) {
//                 res.status(404).json({
//                     success: false,
//                     data: 'Kurs topilmadi'
//                 })
//             }
//             res.status(200).json({
//                 success: true,
//                 data: 'Kurs o`chirildi'
//             });
//         } catch (error) {
//             res.status(400).json({
//                 success: false,
//                 data: error.message
//             })
//         }
//     };












};

export default new kurslarController