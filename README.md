# Modelo de documentos da SDN/AAC

Modelo LaTeX para regulamentos e relatórios da Secção de Desportos Náuticos da AAC.

## Como usar

Para criar um documento novo, edite os ficheiros por esta ordem:

1. **`main.tex`**: dados gerais do documento.
   ```latex
   \title{Regulamento X da Secção de Desportos Náuticos da AAC}   % título (metadados e cabeçalho)
   \headertext{Regulamento X da Secção de \\ Desportos Náuticos da AAC} % opcional: quebra manual no cabeçalho
   \author{Secção de Desportos Náuticos}
   \outputname{Regulamento_X_SDN}   % nome do PDF final
   % \watermarktext{MODELO}         % descomente para marca de água
   ```
2. **`document/cover.tex`**: texto da capa.
   ```latex
   \covertitle{Regulamento X}
   \subtitle{da Secção de Desportos Náuticos da AAC \\ Versão para Aprovação}
   ```
3. **`config.tex`**: logótipos (ficheiros em `resources/`) e número de colunas.
   ```latex
   \headerlogoone{sdn_aac.pdf}
   \headerlogotwo{aac.pdf}   % deixe vazio para usar só um logótipo
   \setcolumns{1}            % 1 ou 2 colunas
   ```
4. **`document/main.tex`**: o texto do documento (secções, artigos, anexos). Exemplo:
   ```latex
   \section{Disposições gerais}

   \paragraph{Objeto}\label{par:objeto}
   \begin{enumerate}
     \item Primeiro número.
     \item Segundo número, que remete para o artigo \ref{par:objeto}.
   \end{enumerate}

   \appendix
   \chapter{Tabelas}
   ```
   O índice e a capa são gerados automaticamente; não é preciso adicioná-los aqui.

Textos fixos que só mudam se a estrutura for outra (editar em `aac.cls`):

| Texto | Onde |
|---|---|
| Nome da estrutura na capa | `\aacwordmark` |
| Distinções honoríficas da AAC na capa | `\aacdistinctions` |
| Morada, telefone, e-mail e site no rodapé | `\fancyfoot[C]` no estilo `aac` |

## Compilar

Requer **LuaLaTeX** (ou XeLaTeX), porque usa `fontspec` com a fonte Poppins.

```sh
latexmk main.tex
```

O `.latexmkrc` escolhe o LuaLaTeX e copia o `main.pdf` para o nome indicado em `\outputname{...}`.
No VS Code (LaTeX Workshop), a receita `latexmk (lualatex)` já está configurada em `.vscode/settings.json`.

## Estrutura

| Ficheiro | Conteúdo |
|---|---|
| `main.tex` | Ficheiro principal: título, texto do cabeçalho, nome do PDF, marca de água |
| `config.tex` | Logótipos e número de colunas |
| `packages.tex` | Pacotes adicionais e metadados do PDF |
| `document/cover.tex` | Capa (título e subtítulo) |
| `document/main.tex` | Texto do documento |
| `aac.cls` | Classe com o layout (capa, cabeçalho, rodapé, secções, índice) |
| `resources/` | Fontes Poppins e logótipos |

## Comandos do preâmbulo

| Comando | Obrigatório | Efeito |
|---|---|---|
| `\title{...}` | Sim | Título do documento e dos metadados do PDF |
| `\headertext{...}` | Não | Texto do cabeçalho das páginas (por omissão, `\title`). Use `\\` para quebrar a linha |
| `\outputname{...}` | Não | Nome do PDF final, sem `.pdf` |
| `\watermarktext{...}` | Não | Marca de água em todas as páginas |
| `\covertitle{...}` | Não | Título da capa (por omissão, `\title`) |
| `\subtitle{...}` | Não | Subtítulo da capa |
| `\headerlogoone{...}`, `\headerlogotwo{...}` | Não | Logótipos em `resources/` (deixe um vazio para usar só um) |
| `\setcolumns{1}` / `\setcolumns{2}` | Não | Número de colunas do corpo |

## Hierarquia

| Comando | Designação |
|---|---|
| `\part` | Título |
| `\chapter` | Capítulo |
| `\section` | Secção |
| `\subsection` | Subsecção |
| `\subsubsection` | Divisão |
| `\paragraph` | Artigo (numeração contínua em todo o documento) |

Depois de `\appendix`, os `\part` passam a chamar-se "Anexo".
