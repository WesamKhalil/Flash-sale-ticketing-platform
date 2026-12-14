# Flash-sale-ticketing-platform


## Goals
Learn and showcase skills for system design and data structures and algorithms.  

To build a flash sale ticketing platform using:  
- GitHub Actions for a CI/CD pipeline running tests and building a Docker image.
- Terraform, Kubernetes, Argo CD for deployment.
- Prometheus and Grafana for monitoring.
- Redis for caching.
- RabbitMQ for message queuing.

## Non goals
- No payment processor like stripe
- No account creation or login, everyone's a guest
- Web only app, no mobile support
- No ticket verification for checkin/entry, we just send the ticket to the customers
- Only supports English and GBP
- No backend for managing events

## How to run
In "./Application/FlashSaleTicketingPlatform.client" run "npm run build" for production and "npm run dev" for development.  
Then in "./Application/FlashSaleTicketingPlatform.Server" use and IDE like Visual Studio, Rider or VS Code with the .NET SDK and C# Dev Kit extension pack to run the application.  
You'll find the url of the application in the output of the IDE.

## Changelog

| Date       | #  | What landed |
|------------|----|-------------|
| 2026-12-05 | #1 | Created basic ASP.NET Core app with React.js frontend, added a basic test project, and a README.md file with goals, non goals, how to run and a changelog.|
| 2026-12-06 | #2 | Created GitHub Actions CI pipeline.|
| 2026-12-14 | #3 | Added Dockerfile.|
