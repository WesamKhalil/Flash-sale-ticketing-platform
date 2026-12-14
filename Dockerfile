#Build frontend
FROM node:22-alpine AS frontend-builder
WORKDIR /app/frontend

COPY Application/FlashSaleTicketingPlatform.client/package*.json ./
RUN npm ci

COPY Application/FlashSaleTicketingPlatform.client/ ./
RUN npm run build

#Build backend
FROM mcr.microsoft.com/dotnet/sdk:10.0 AS build
WORKDIR /app/backend

COPY Application/FlashSaleTicketingPlatform.Server/FlashSaleTicketingPlatform.Server.csproj ./FlashSaleTicketingPlatform.Server/
RUN dotnet restore FlashSaleTicketingPlatform.Server/FlashSaleTicketingPlatform.Server.csproj 

COPY Application/FlashSaleTicketingPlatform.Server/. ./FlashSaleTicketingPlatform.Server/
WORKDIR /app/backend/FlashSaleTicketingPlatform.Server
COPY --from=frontend-builder /app/frontend/dist ./wwwroot
RUN dotnet publish -c release -o /publish --no-restore

#Deploy
FROM mcr.microsoft.com/dotnet/aspnet:10.0
WORKDIR /app
COPY --from=build /publish ./
ENTRYPOINT ["dotnet", "FlashSaleTicketingPlatform.Server.dll"]