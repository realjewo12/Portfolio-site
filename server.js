const express = require('express');
const path = require('path');
const app = express();
const PORT = process.env.PORT || 3000;

app.use(express.static(path.join(__dirname, 'public')));

app.use(express.json()); // for futur form data handling

app.get('/', (req, res) => {
    res.sendFile(path.join(__dirname, 'public', 'index.html'));
});

app.listen(PORT, () => {
    console.log(`=================================================`);
    console.log(`[SERVER RUNNING]: Architecture active on port ${PORT}`);
    console.log(`[URL]: http://localhost:${PORT}`);
    console.log(`=================================================`);
});