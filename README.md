# Regra de memória para Codex e Claude Code

Versão reduzida do [Conselho de IA](https://github.com/AIgorrocha/conselho-de-ia),
de Igor Rocha, contendo apenas a regra de uso da memória compartilhada. A
orquestração de modelos, os conectores, o roteador, o curso e o instalador do
projeto original foram retirados.

A memória é o [ai-memory](https://github.com/akitaonrails/ai-memory), de Fabio
Akita. A regra parte também do
[AI Memory Integração](https://github.com/AIgorrocha/ai-memory-integracao).
Este repositório não instala nem atualiza o servidor, não configura hooks e não
inclui skills.

## Pré-requisito

ai-memory já instalado e conectado ao cliente. As ferramentas citadas na regra
foram conferidas na lista da versão 3.5.1.

## Como usar

| Arquivo | Destino |
|---|---|
| `regras/CLAUDE.md` | Mesclar em `~/.claude/CLAUDE.md` |
| `regras/AGENTS.md` | Mesclar em `~/.codex/AGENTS.md` |

Copie somente a seção "Memória comum (ai-memory)", sem substituir o arquivo.

## Exemplos de conexão MCP

Somente para quem ainda não tem o ai-memory conectado. Se a sua conexão já
funciona, não aplique.

- [Claude Code](config/memoria-claude.json.example)
- [Codex](config/memoria-codex.toml.example)

Os exemplos supõem o executável `ai-memory` e a configuração local no mesmo
ambiente do cliente. Com servidor em WSL, contêiner ou outra máquina, é preciso
informar o endereço e o diretório de dados corretos.

## Verificação

```powershell
pwsh -File bin/test-memoria.ps1
```

## Licença

[MIT](LICENSE), com o aviso de direitos autorais original preservado.
