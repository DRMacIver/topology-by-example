---
name: Antidiagonals have the cardinality of the continuum
status: lean
lean: TopologyByExample.SorgenfreyLine.cardinal_antidiagonal
order: 4
---
## Statement

For every $c \in \mathbb{R}$, the antidiagonal
$L_c = \{(x, y) : x + y = c\}$ has cardinality $\mathfrak{c}$.

## Proof

The map $\mathbb{R} \to L_c$, $x \mapsto (x, c - x)$, is a bijection, with
inverse $(x, y) \mapsto x$. $\blacksquare$
