---
value: false
status: lean
lean: TopologyByExample.BoxRealPower.not_countableChainCondition
---
## Proof

For each $r \in \mathbb{R}$, let $x_r \in X$ be the sequence $x_r(n) = nr$, and take the nonempty
open box $B_r = \prod_{n \in \mathbb{N}} (nr - 1, nr + 1)$. These $\mathfrak{c}$-many (in
particular, uncountably many) open boxes are pairwise disjoint: if $r < s$, choosing
$n \in \mathbb{N}$ with $n(s - r) > 2$ makes the $n$-th coordinate intervals $(nr - 1, nr + 1)$ and
$(ns - 1, ns + 1)$ disjoint. $\blacksquare$
