FROM mcr.microsoft.com/dotnet/sdk:10.0 AS build
WORKDIR /src

COPY CitasMedicas.Api.csproj ./
RUN dotnet restore

COPY . ./
RUN dotnet publish CitasMedicas.Api.csproj -c Release -o /app/publish --no-restore

# Etapa 2: ejecutar
FROM mcr.microsoft.com/dotnet/aspnet:10.0 AS final
WORKDIR /app

COPY --from=build /app/publish ./

EXPOSE 8080
USER $APP_UID

ENTRYPOINT ["dotnet", "CitasMedicas.Api.dll"]