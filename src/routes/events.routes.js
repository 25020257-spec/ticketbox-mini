const express = require("express")
const Router = express.Router()
const eventController = require("../controllers/events.controllers")
//GET/
Router.get('/', (req, res) => {
    eventController.listEvents(req, res)
});
Router.get("/:event_id", (req, res, next) => {
    eventController.getSeatsByEvent(req, res, next)

})
// POST
Router.post("/", (req, res) => {
    eventController.addEvent(req, res)
}
)
//PUT
Router.put("/:id", (req, res) => {
    eventController.editEvent(req, res)
})
//DELETE
Router.delete("/:id", (req, res) => {
    eventController.removeEvent(req, res)
})
module.exports = Router;