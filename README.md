Multithreaded Epoll-Based HTTP Server in C

Overview
--------
This project is a high-performance HTTP server implemented in C using the Linux epoll API and a thread pool architecture.

It extends a single-threaded event-driven server into a hybrid design where:
- the main thread handles all socket I/O using epoll
- worker threads process HTTP requests using a task queue

This separation allows the server to remain responsive under load while offloading request processing to multiple threads.

---

Features
--------
- Non-blocking sockets using O_NONBLOCK
- epoll-based event loop for scalable I/O
- Thread pool with fixed number of worker threads
- Task queue (producer-consumer model using mutex and condition variable)
- Separation of I/O and request processing
- Handles multiple concurrent client connections
- Partial recv() and send() handling
- HTTP/1.1 GET request parsing
- Static file serving (HTML, CSS, JS)
- Keep-alive and connection close support
- Chunked file transfer using fixed-size buffers

---

Architecture
------------
The server uses a hybrid event-driven and multithreaded design:

Main Thread:
- Accepts incoming connections
- Monitors sockets using epoll_wait()
- Reads request data (EPOLLIN)
- Pushes tasks into the queue when a full request is received
- Sends responses (EPOLLOUT)

Worker Threads:
- Wait on a condition variable for tasks
- Dequeue tasks from the task queue
- Parse HTTP requests
- Determine requested resource
- Open files and prepare HTTP response headers
- Signal readiness for sending

Flow:
Client → Main Thread (recv) → Task Queue → Worker Thread (process) → Main Thread (send)

---

Thread Pool Design
------------------
- Fixed-size thread pool
- Circular queue for tasks
- Mutex protects queue access
- Condition variable signals workers
- Each task contains:
  - function pointer
  - client context

---

Project Structure
-----------------
server.c    - main server implementation
Makefile    - build configuration
README.md   - project documentation

---

Build Instructions
------------------
Using Makefile:

make

Or compile manually:

gcc -o server server.c -lpthread

---

Run
---
Start the server:

./server

Server runs at:

http://localhost:9999

---

Testing
-------
Basic request:

curl http://127.0.0.1:9999/

Test different endpoints:

curl http://127.0.0.1:9999/about
curl http://127.0.0.1:9999/style.css
curl http://127.0.0.1:9999/app.js

Invalid method:

curl -X POST http://127.0.0.1:9999/

Load testing:

ab -n 1000 -c 100 http://127.0.0.1:9999/

---

Key Concepts Demonstrated
------------------------
- Event-driven programming using epoll
- Non-blocking socket I/O
- Handling partial reads and writes
- Thread pool implementation in C
- Producer-consumer synchronization
- Per-client state management
- Separation of I/O and computation

---

Limitations
-----------
- Supports only HTTP GET requests
- No HTTPS/TLS support
- Basic HTTP parsing (not fully RFC compliant)
- Fixed-size buffers
- Limited routing logic

---

Future Improvements
-------------------
- Add support for POST/PUT methods
- Improve HTTP parsing robustness
- Implement dynamic routing
- Add logging and metrics
- Use sendfile() for zero-copy file transfer
- Add TLS support
- Improve queue backpressure handling

---

What I Learned
--------------
- Designing hybrid event-driven and multithreaded systems
- Avoiding race conditions in concurrent programs
- Managing shared state across threads safely
- Building scalable network servers from scratch
- Debugging real-world concurrency issues

---

Author
------
Vamshi Bijula

---

Summary
-------
This project demonstrates how to build a scalable HTTP server using a combination of epoll-based I/O multiplexing and a multithreaded processing model, reflecting real-world[[r[[[root@Vamshi-AD PROJECT-3]# emacs README.md

File Edit Options Buffers Tools Help                                                                                                                                              

---

Future Improvements
-------------------
- Add support for POST/PUT methods
- Improve HTTP parsing robustness
- Implement dynamic routing
- Add logging and metrics
- Use sendfile() for zero-copy file transfer
- Add TLS support
- Improve queue backpressure handling

---

What I Learned
--------------
- Designing hybrid event-driven and multithreaded systems
- Avoiding race conditions in concurrent programs
- Managing shared state across threads safely
- Building scalable network servers from scratch
- Debugging real-world concurrency issues

---

Author
------
Vamshi Bijula

---

Summary
-------
This project demonstrates how to build a scalable HTTP server using a combination of epoll-based I/O multiplexing and a multithreaded processing model, reflecting real-world bac\
kend server design patterns.
