#!/bin/bash

CSPROJ_NAME=""
LOG_FILE="/tmp/project-helper.log"


log(){
    echo -e "[$(date '+%Y-%m-%d %H:%M:%S')] $1" >> "$LOG_FILE"
    echo -e "[$(date '+%H:%M:%S')] $1"
}

create_csproj() {
    mkdir -p "$CSPROJ_NAME"
    cat > "$CSPROJ_NAME/$CSPROJ_NAME.csproj" <<CSPROJ
<Project Sdk="Microsoft.NET.Sdk">

  <PropertyGroup>
    <OutputType>Exe</OutputType>
    <TargetFramework>net10.0</TargetFramework>
    <ImplicitUsings>enable</ImplicitUsings>
    <Nullable>enable</Nullable>
  </PropertyGroup>

</Project>
CSPROJ
    cat > "$CSPROJ_NAME/Program.cs" <<CS
Console.WriteLine("Hello, World!");
CS
}

print_project_info() {
    log "
    \n<====[О проекте]====>
    \nПроект: $CSPROJ_NAME"
}

touch "$LOG_FILE"

if [ $# -ge 1 ]; then
    CSPROJ_NAME="$1"
    if [ ! -r "$CSPROJ_NAME.csproj" -a ! -r "$CSPROJ_NAME/$CSPROJ_NAME.csproj" ]; then
        create_csproj
        log "Создан проект: $CSPROJ_NAME"
    fi
elif ls *.csproj >/dev/null 2>&1; then
    CSPROJ_NAME=$(ls *.csproj)
else
    read -p "Введите имя проекта: " CSPROJ_NAME
    if [ ! -r "$CSPROJ_NAME.csproj" -a ! -r "$CSPROJ_NAME/$CSPROJ_NAME.csproj" ]; then
        create_csproj
        log "Создан проект: $CSPROJ_NAME"
    fi
fi

print_project_info






