// Importa o framework Express
const express = require('express');

// Inicializa o Express
const app = express();

// Define a porta em que o servidor vai rodar
const PORT = 3000;

// req = requisição (dados que chegam)
// res = resposta (o que vamos enviar de volta)
app.get('/', (req, res) => {
  //res.send('API rodando!');
  res.json({mensagem: 'API rodando!'})
});

app.get('/nomes', (req, res) => {
  res.json({Nome1: 'Santiago',
            Nome2: 'Giulieta'
  })
});

app.get('/implantacao', (req, res) => {
  res.json({mensagem: 'API da aula de Implantação de Sistemas'})
});


// Inicia o servidor para ele começar a "ouvir" as requisições
app.listen(PORT, () => {
  console.log(`✅ Servidor rodando lindamente na porta ${PORT}`);
  console.log(`Acesse em http://localhost:${PORT}`);
});