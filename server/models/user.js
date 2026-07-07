const mongoose = require("mongoose");


const userSchema = mongoose.Schema({
    name: {
        required: true,
        type: String,
        trim: true
    },
    email: {
        required: true,
        type: String,
        trim: true,
        validate: {
            validator: function(value) {
                const re = /^\w+([\.-]?\w+)*@\w+([\.-]?\w+)*(\.\w{2,3})+$/;
              return  value.match(re);
            },
            message: "Please enter a valid email"
        }
    },
    password: {
        required: true,
        type: String,
        trim: true,
        minLength: 6
    },
    address: {
        type: String,
        trim: true,
        default: ""
    },
    type: {
        type: String,
        default: "user",
    }
});





const User = mongoose.model("User", userSchema);
module.exports = User;