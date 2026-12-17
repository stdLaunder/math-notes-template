# Шаблон математических конспектов

Универсальный LaTeX-проект: цветные математические окружения, общая нумерация, оглавление, TikZ, ссылки на утверждения и автоматический перенос подробных доказательств в приложение.

## Быстрый старт

На Ubuntu:

```bash
sudo apt update
sudo apt install latexmk texlive-latex-extra texlive-lang-cyrillic \
  texlive-fonts-recommended texlive-pictures texlive-science \
  texlive-fonts-extra cm-super
make
```

PDF появится в `build/main.pdf`. Для XeLaTeX дополнительно установите `texlive-xetex fonts-dejavu` и выполните `make xe` (или `latexmk -xelatex main.tex`). Основной вариант — pdfLaTeX: именно он воспроизводит гарнитуры старого PDF. XeLaTeX использует CMU Serif при наличии, иначе DejaVu Serif, поэтому внешний вид текста немного отличается. При смене движка можно предварительно выполнить `make clean`.

В VS Code установите расширение LaTeX Workshop (оно предложено в `.vscode/extensions.json`). Сборка при сохранении и просмотр PDF уже настроены. В палитре команд выберите `LaTeX Workshop: Build with recipe`, чтобы поменять движок.

## Структура

```text
.
├── main.tex                   # титульный лист, оглавление, главы
├── ms.sty                     # общая преамбула и оформление
├── macros.tex                 # обозначения конкретного курса
├── chapters/
│   └── 01-introduction.tex     # пример главы (замените своим текстом)
├── figures/                   # рисунки
├── .vscode/                   # настройки и сниппеты
├── .github/workflows/build.yml # CI-сборка PDF
├── .latexmkrc
├── .gitignore
└── Makefile
```

Поменяйте `\title`, `\author` и `\date` в `main.tex`. Новые главы храните в `chapters/` и подключайте через `\input{chapters/02-name}` до `\appendix`. В начале каждой главы оставьте `% !TeX root = ../main.tex` для корректной сборки в VS Code. Стили можно менять в `ms.sty`, а новые математические обозначения удобнее добавлять в `macros.tex`.

## Окружения

| Окружение | Сниппет | Оформление |
| --- | --- | --- |
| `definition`, `notation` | `def`, `not` | Синее |
| `theorem`, `lemma`, `proposition`, `corollary` | `thm`, `lem`, `prop`, `cor` | Зелёное |
| `problem` | `prob` | Зелёное |
| `axiom` | `ax` | Синее |
| `example` | `ex` | Серая рамка |
| `remark`, `exercise` | `rem`, `exer` | Без рамки |
| `proof`, `proofidea`, `solution` | одноимённые | Обычный текст |

Утверждения имеют один счётчик, сбрасываемый на каждой секции. Необязательный аргумент — название. Ссылки: `\cref{thm:label}` / `\Cref{thm:label}` или `\ref{thm:label}`. Для грамматических падежей пишите нужное слово вручную перед `\ref`.

```latex
\begin{theorem}[Название]\label{thm:main}
    Формулировка теоремы.
\end{theorem}
\begin{proof}
    Доказательство.
\end{proof}
```

## Отложенные доказательства

Пишите полное доказательство прямо рядом с формулировкой в исходнике, но в PDF оно будет автоматически перенесено в приложение:

```latex
\begin{theorem}[Название]\label{thm:example}
    Формулировка.
\end{theorem}
\begin{proofidea}
    Краткая идея.
\end{proofidea}
\begin{deferredproof}{thm:example}
    Подробное доказательство.
\end{deferredproof}
```

Для уточнений, не привязанных к отдельной теореме:

```latex
\begin{deferreddetail}[Название уточнения]{detail:example}
    Подробности.
\end{deferreddetail}
```

`\appendix` и `\printdeferred` в `main.tex` создают главу приложения, если есть отложенный материал. Ссылки двусторонние, номера страниц обновляются при повторной сборке latexmk. Метки должны быть уникальными. Внутри отложенных окружений и других аргументов с захватом тела используйте `\begin{tikzcd}[ampersand replacement=\&]` и `\&` вместо обычных разделителей `&`. Verbatim-подобные окружения внутри отложенных блоков не поддерживаются; размещайте их в обычной главе приложения.

## GitHub Template

1. Создайте пустой репозиторий (без README и .gitignore, они уже есть).
2. Распакуйте архив, откройте терминал в папке проекта и выполните:

```bash
git init -b main
git add .
git commit -m "Initial notes template"
git remote add origin https://github.com/USERNAME/REPOSITORY.git
git push -u origin main
```

3. В репозитории на GitHub откройте **Settings → General → Template repository** и включите этот флажок.
4. Теперь новый конспект можно начать через **Use this template → Create a new repository**.

Workflow автоматически компилирует PDF на push, pull request и по ручному запуску. Готовый PDF доступен в **Actions → Build notes → Artifacts → notes-pdf**. Сборочные файлы не попадают в Git. Автопубликация релизов или GitHub Pages не включена.
