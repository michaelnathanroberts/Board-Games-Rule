FROM mcr.microsoft.com/dotnet/sdk:10.0 AS build
WORKDIR /src

COPY Board-Games-Rule/Board-Games-Rule.csproj Board-Games-Rule/
RUN dotnet restore Board-Games-Rule/Board-Games-Rule.csproj

COPY Board-Games-Rule/ Board-Games-Rule/
RUN dotnet publish Board-Games-Rule/Board-Games-Rule.csproj -c Release -o /app/publish --no-restore

FROM mcr.microsoft.com/dotnet/aspnet:10.0 AS final
WORKDIR /app
COPY --from=build /app/publish .

ENV ASPNETCORE_ENVIRONMENT=Production
ENV ASPNETCORE_HTTP_PORTS=80
ENV Database__UseSqliteDemo=true
ENV Database__SqlitePath=/tmp/bgr-demo.db
ENV HOME=/tmp
EXPOSE 80

ENTRYPOINT ["dotnet", "Board-Games-Rule.dll"]
