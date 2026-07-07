const jwt = require("jsonwebtoken");


const auth = (req, res, next) => {

    try{

        const token = req.header("x-auth-token");
        if(!token) return res.status(401).json({msg: "No authentication token, authorization denied", success: false});
        const verified =jwt.verify(token, "passwordKey");
        
        if(!verified) return res.status(401).json({msg: "Invalid authentication token", success: false} );

        req.user = verified.id;
        req.token = token;
        next();

    } catch(e){

        res.status(500).json({error: e.message, success: false});
    }
}


module.exports = auth;