FROM mcr.microsoft.com/dotnet/aspnet:7.0 AS base
WORKDIR /app
EXPOSE 80

FROM mcr.microsoft.com/dotnet/sdk:7.0 AS build
WORKDIR /src

# Copy csproj and restore as distinct layers
COPY ["AccidentDetectionSysrem/AccidentDetectionSysrem.csproj", "AccidentDetectionSysrem/"]
RUN dotnet restore "AccidentDetectionSysrem/AccidentDetectionSysrem.csproj"

# Copy everything else and build
COPY . .
WORKDIR "/src/AccidentDetectionSysrem"
RUN dotnet build -c Release -o /app/build

FROM build AS publish
RUN dotnet publish -c Release -o /app/publish

FROM base AS final
WORKDIR /app
COPY --from=publish /app/publish .

# Use the PORT environment variable provided by Railway if available
# The ENTRYPOINT sets ASPNETCORE_URLS to listen on the runtime PORT (fallback 80)
ENTRYPOINT ["sh", "-c", "export ASPNETCORE_URLS=http://+:${PORT:-80} && dotnet AccidentDetectionSysrem.dll"]
