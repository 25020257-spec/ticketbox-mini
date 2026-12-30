const eventService = require('../services/events.services');
function listEvents(req, res) {
    return res.status(200).json(eventService.getEvents(req.query ?? null));
}

function addEvent(req, res) {
    const result = eventService.createEvent(req.body ?? {});
    if (result.error === 'INVALID_DATA') {
        return res.status(400).json({ error: 'Check the data put' });
    }
    if (result.error === 'DUPLICATE_ID') {
        return res.status(409).json({ error: 'Duplicate id' });
    }
    return res.status(201).json(result.data);
}

function editEvent(req, res) {
    const result = eventService.updateEvent(req.params.id, req.body ?? {});
    if (result.error === 'NOT_FOUND') {
        return res.status(404).json({ error: 'notFound' });
    }
    if (result.error === 'INVALID_DATA') {
        return res.status(400).json({ error: 'Check the data put' });
    }
    return res.status(200).json(result.data);
}

function removeEvent(req, res) {
    const result = eventService.deleteEvent(req.params.id);
    if (result.error === 'NOT_FOUND') {
        return res.status(404).json({ error: 'notFound' });
    }
    return res.status(200).json(result.data);
}
async function getSeatsByEvent(req, res, next) {
    try {
        const eventId = Number(req.params.event_id);
        const seats = await eventService.getSeatsByEvent(eventId);
        if (seats.length === 0) {
            return res.status(404).json({ error: "Không tìm thấy" });
        }
        res.json(seats);
    } catch (err) {
        next(err);
    }
}

module.exports = {
    listEvents,
    addEvent,
    editEvent,
    removeEvent,
    getSeatsByEvent
};