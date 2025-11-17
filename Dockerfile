# Используем Node 20
FROM node:20

# Устанавливаем watchman (для корректного hot reload)
RUN apt-get update && apt-get install -y watchman && rm -rf /var/lib/apt/lists/*

# Создаём рабочую директорию
WORKDIR /app

# Копируем package.json и package-lock.json
COPY package.json package-lock.json ./

# Устанавливаем зависимости
RUN npm install

# Копируем весь проект
COPY . .

# Устанавливаем TypeScript-зависимости (если используется TypeScript)
RUN npm install --save-dev typescript @types/react @types/react-native

# Экспонируем порты Expo
EXPOSE 19000 19001 19002

# Запуск локального Expo CLI через npx (Tunnel по умолчанию)
CMD ["npx", "expo", "start", "--tunnel"]





