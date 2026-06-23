const http = require("http");
const fs = require("fs");
const path = require("path");
const port = 5173;
const root = path.join(__dirname, "dist");
const mime = {
  ".html": "text/html; charset=utf-8",
  ".js": "application/javascript",
  ".css": "text/css",
  ".png": "image/png",
  ".svg": "image/svg+xml",
  ".json": "application/json",
  ".ico": "image/x-icon",
  ".woff2": "font/woff2"
};
http.createServer((req, res) => {
  let url = req.url.replace(/\?.*$/, "").split("#")[0];
  let filePath = path.join(root, url === "/" ? "index.html" : url);
  if (!fs.existsSync(filePath) || fs.statSync(filePath).isDirectory()) {
    filePath = path.join(root, "index.html");
  }
  const ext = path.extname(filePath);
  const contentType = mime[ext] || "application/octet-stream";
  try {
    const data = fs.readFileSync(filePath);
    res.writeHead(200, { "Content-Type": contentType });
    res.end(data);
  } catch (e) {
    res.writeHead(500);
    res.end("Internal Server Error");
  }
}).listen(port, () => {
  console.log("=====================================");
  console.log("  Pocket Lab 口袋实验室");
  console.log("  Server: http://localhost:" + port);
  console.log("=====================================");
});