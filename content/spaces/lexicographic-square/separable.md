---
value: false
status: lean
lean: TopologyByExample.LexicographicSquare.not_separableSpace
---
## Proof

For $x \in [0, 1]$ let $V_x = \{x\} \times (0, 1)$. This is the open interval
between $(x, 0)$ and $(x, 1)$: the points strictly between them are exactly the
$(x, t)$ with $0 < t < 1$. The $V_x$ are nonempty, open and pairwise disjoint,
and there are uncountably many. A countable set meets only countably many of
them, so it is not dense. $\blacksquare$

Being not separable, the square is not second countable; being Lindelöf and
not separable, it is not metrizable (both derived).
