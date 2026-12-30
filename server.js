require('dotenv').config();
const express = require('express');
const errorHandler = require("./src/middlewares/errorHandler")
const notFoundHandler = require("./src/middlewares/404errHandler")
const eventsRouter = require('./src/routes/events.routes');
const cors = require('cors');
const app = express();
const port = process.env.PORT
app.use(cors());
app.use(express.json());
app.use('/events', eventsRouter);
app.use(notFoundHandler)
app.use(errorHandler)
app.listen(port, () => {
    console.log(`Server running on http://localhost:${port}`);
});