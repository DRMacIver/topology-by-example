---
name: Every horizontal line is closed, discrete and of cardinality continuum
status: lean
lean: TopologyByExample.DeletedDiameter.isClosed_isDiscrete_mk_horizontalLine
order: 3
---
## Statement

For every $c \in \mathbb{R}$ the horizontal line $L_c = \{(x, c) : x \in \mathbb{R}\}$ is closed,
discrete as a subspace, and of cardinality $\mathfrak{c}$.

## Proof

Its complement is open in the Euclidean plane, hence [open](finer-than-euclidean.md). For
$p \in L_c$ the open set $B_1(p)$ meets $L_c$ only in $p$, since it omits the other points of the
horizontal diameter. Finally $x \mapsto (x, c)$ is a bijection from $\mathbb{R}$ onto
$L_c$. $\blacksquare$
