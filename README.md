# HERUPU DEPLOY

Atualização automática dos sistemas HERUPU no servidor a partir do GitHub.
Este repositório tem **só a ferramenta**: nenhum código dos sistemas, chave ou senha.

- Cada sistema tem um repositório privado `herupu-<nome>`, ramo `producao`.
- O servidor confere a cada minuto. Versão nova → backup (código e banco) → build numa cópia → troca → reinício → conferência.
- Se o build falhar, nada é trocado. Se a versão nova não subir, volta sozinho para a anterior.
- O resultado vira uma tag `deploy-...-ok`, `-falhou` ou `-voltou` no repositório do sistema.

Comandos no servidor: `herupu-deploy status`, `herupu-deploy chaves`.
