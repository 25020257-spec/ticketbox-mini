const express = require('express');
const eventsRouter = require('./src/routes/events.routes');
const cors = require('cors');
const app = express();
const port = process.env.PORT
app.use(express.json());
app.use('/events', eventsRouter);
app.use(cors());
app.listen(port, () => {
    console.log('Server running on http://localhost:3000');
});