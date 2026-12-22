# Chat com IA usando RubyLLM

Store chat threads in SQLite and send contextual prompts to RubyLLM.

## Run locally

Use Ruby 3.4 and Bundler. Set OPENAI_API_KEY in your shell, then run `bundle install` and `bundle exec ruby app.rb`. POST /chats with form field title. POST /chats/1/messages with text. GET /chats/1 returns the history.

Local single-user demo. Sending messages transmits chat history to the configured provider and can incur charges.

## Project structure

Sinatra owns HTTP routes. Reply receives a model client and writes message pairs atomically through the conversation record.

<!-- fluxo -->
## Conversas e histórico

Crie uma conversa, consulte o histórico, envie uma mensagem em branco e exclua a conversa. A validação recusou o texto vazio antes de acessar o provedor de IA. Nenhuma geração paga foi solicitada.

### Regras de negócio

- O servidor remove espaços das extremidades e retorna 422 se não sobrar texto.
- Para uma mensagem válida, o cliente recebe o histórico em ordem. A pergunta e a resposta são persistidas na mesma transação.
- Excluir a conversa também exclui suas mensagens.

### Fluxo HTTP verificado

| Etapa | Ação | Requisição | HTTP |
| ---: | --- | --- | ---: |
| 1 | Abrir conversa | `POST /chats` | 200 |
| 2 | Listar conversas | `GET /chats` | 200 |
| 3 | Consultar mensagens | `GET /chats/{id}` | 200 |
| 4 | Recusar texto em branco | `POST /chats/{id}/messages` | 422 |
| 5 | Excluir conversa | `DELETE /chats/{id}` | 204 |

### Swagger e exemplos

O [contrato OpenAPI](docs/fluxo/openapi.json) reúne as operações do exemplo e as respostas da execução local em `http://127.0.0.1:4567`.

<details>
<summary>Abrir o contrato no Swagger UI local</summary>

Na raiz do repositório, execute o comando abaixo e abra [o Swagger UI](http://127.0.0.1:8091). O contêiner serve a documentação. Inicie a aplicação separadamente para consultar as rotas. As chamadas pelo navegador dependem das permissões de origem da API.

```sh
docker run --rm -p 127.0.0.1:8091:8080 \
  -v "$PWD/docs/fluxo:/exemplos:ro" \
  -e SWAGGER_JSON=/exemplos/openapi.json swaggerapi/swagger-ui
```

</details>

**1. Swagger UI com as operações de conversas e histórico**

![Swagger UI com as operações de conversas e histórico](docs/fluxo/1.png)

**2. Abrir conversa no Swagger UI**

![Abrir conversa no Swagger UI](docs/fluxo/2.png)
<!-- /fluxo -->
