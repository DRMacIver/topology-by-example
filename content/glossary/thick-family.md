---
name: Thick family
aliases: []
topics: [basics, countability]
summary: An uncountable closed discrete family of points that open sets cannot separate into two uncountable parts.
---
## Definition

Let $X$ be a space and let $(x_i)_{i\in I}$ be a family of different points of $X$ with an uncountable index set $I$. The family is **thick** if

- the set $\{x_i:i\in S\}$ is closed in $X$ for every $S\subseteq I$, and
- for every open set $U\subseteq X$ with $x_i\in U$ for uncountably many $i$, we have $x_i\in\overline U$ for all but countably many $i$.

## Basic properties

- By the first condition the set $\{x_i:i\in I\}$ is closed and discrete.
- *Subfamilies.* If $(x_i)_{i\in I}$ is thick and $J\subseteq I$ is uncountable, then $(x_i)_{i\in J}$ is thick.
- *Closed embeddings.* Let $f\colon X\to Y$ be a closed embedding and let $(x_i)$ be thick in $X$. Then $(f(x_i))$ is thick in $Y$. The first condition holds because $f$ is closed. For the second one, let $U\subseteq Y$ be open with $f(x_i)\in U$ for uncountably many $i$. Then $x_i\in\overline{f^{-1}(U)}$ for all but countably many $i$, and $f$ maps the closure of $f^{-1}(U)$ into $\overline U$.

A continuous real function is [constant on a thick family up to countably many points](../theorems/thick-family-real-functions.md), and a space with a thick family is [not countably paracompact](../theorems/thick-family-not-countably-paracompact.md).
