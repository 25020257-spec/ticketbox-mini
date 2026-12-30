const pool = require("../db")
let events = [
    {
        id: "evt_001",
        name: "Workshop Lập Trình Web Hiện Đại",
        startTime: "2026-12-26T09:00:00+07:00",
        endTime: "2026-12-26T12:00:00+07:00",
        location: "Hội trường A2, Cầu Giấy, Hà Nội",
        status: "confirmed"
    },
    {
        id: "evt_002",
        name: "Tech Meetup Cuối Năm",
        startTime: "2026-12-28T18:30:00+07:00",
        endTime: "2026-12-28T21:30:00+07:00",
        location: "Online (Google Meet)",
        status: "tentative"
    },
    {
        id: "evt_003",
        name: "Hackathon Mùa Đông",
        startTime: "2027-01-09T08:00:00+07:00",
        endTime: "2027-01-10T17:00:00+07:00",
        location: "Khu Công Nghệ Cao Hòa Lạc",
        status: "draft"
    }
];
function getEvents({ name }) {
    if (name) {
        const filteredEvents = events.filter(event =>
            event.name.toLowerCase().includes(name.toLowerCase())
        );
        return filteredEvents;
    }
    return events
}
function getEventById(id) {
    return events.find((event) => event.id === id) || null
}
function createEvent(body) {
    const { id, name, startTime, endTime, location, status } = body;
    if (!id || !name || !startTime || !endTime || !location || !status) {
        return { error: 'INVALID_DATA' };
    }
    if (events.some((event) => event.id === id)) {
        return { error: 'DUPLICATE_ID' };
    }

    const newEvent = {
        id: id,
        name: name,
        startTime: startTime,
        endTime: endTime,
        location: location,
        status: status
    };
    events.push(newEvent);
    return { data: newEvent }
}
function updateEvent(oldId, body) {
    const found = events.find((event) => event.id === oldId)
    if (!found) return { error: 'NOT_FOUND' };
    const id = body.id;
    const name = body.name
    const startTime = body.startTime
    const endTime = body.endTime
    const location = body.location
    const status = body.status
    if (!id || !name || !startTime || !endTime || !location || !status) { return { error: 'INVALID_DATA' }; }
    found.id = id
    found.name = name
    found.startTime = startTime
    found.endTime = endTime
    found.location = location
    found.status = status
    return { data: found };
}
function deleteEvent(id) {
    const foundDelete = events.find((event) => event.id === id) || null
    if (!foundDelete) { return { error: "NotFound" } }
    events = events.filter((event) => event.id !== id)
    return { data: foundDelete }
}
async function getSeatsByEvent(event_id) {
    const [seats] = await pool.execute(
        "SELECT * FROM seats WHERE event_id=?", [event_id]
    );
    return seats;
}
module.exports = { getEvents, getEventById, updateEvent, createEvent, deleteEvent, getSeatsByEvent }