const events = [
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
const express = require("express")
const app = express()
app.use(express.json())
app.get("/health", (req, res) => {
    res.json({ ok: true });
});
app.get('/events', (req, res) => {
    const { name } = req.query;
    if (name) {
        const filteredEvents = events.filter(event =>
            event.name.toLowerCase().includes(name.toLowerCase())
        );
        return res.json(filteredEvents);
    }
    res.json(events);
});
app.get("/events/:id", (req, res) => {
    const found = events.find((event) => event.id === req.params.id)
    if (found) {
        res.status(200).json(found)
    }
    else { res.status(404).json({ "404": "notFound" }) }
})
app.post("/events", (req, res) => {
    if (!req.body.name) {
        return res.status(400).json({ error: "..." });
    }

    const newEvent = {
        id: req.body.id,
        name: req.body.name,
        startTime: req.body.startTime,
        endTime: req.body.endTime,
        location: req.body.location,
        status: req.body.status
    };

    events.push(newEvent);
    return res.status(201).json(newEvent);
}

)
app.listen(3000, () => {                 // cho server bắt đầu nghe ở cổng 3000
    console.log("Server chạy ở http://localhost:3000");
});