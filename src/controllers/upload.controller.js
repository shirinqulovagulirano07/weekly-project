

class uploadController {
    single(req, res){

        if (!req.file) {
            res.status(401).json({
                sucess:false,
                message:"Fayl topilmadi"
            })
        };

        res.status(201).json({
            success:true,
            message:"Fayl yuklandi",
            url:`/uploads/${req.file.filename}`
        });
    };
};

export default new uploadController;