---
name: A common cutoff from the bounding number
order: 10
status: lean
lean: TopologyByExample.ColumnGap.Data.bounded_of_boundingNumber_ne
---
## Statement

If [the bounding number is larger than $\aleph_1$](../../../axioms/bounding-number-aleph-one.md),
the layer increments admit a common cutoff.

## Proof

For each $\alpha<\omega_1$ let $h_\alpha(n)$ be the greatest height of
a point of $A_\alpha\cup B_\alpha$ in column $n$, with value zero if
there is no such point. These functions exist by finiteness of the
sections. Since there are fewer than $\mathfrak b$ of them, they have
a common eventual upper bound $h$. Put $g(n)=h(n)+1$.
For each $\alpha$, all points of $A_\alpha\cup B_\alpha$ are below
this cutoff except possibly those in finitely many columns. Those
columns contain only finitely many points of the two layers, as
required. $\blacksquare$
