---
name: 'Realising arbitrary weak signs'
status: lean
lean: TopologyByExample.exists_mem_filledJuliaSet_hasQuadraticSigns
order: 25
---
## Statement

For every complex $c$ and every $s\in\{-1,1\}^{\mathbb N}$ there
is a $z\in K_c$ such that
$$
s_n\operatorname{Re} f_c^n(z)\ge 0\quad(n\ge 0).
$$

## Proof

Each $w\in K_c$ has preimages $\pm\sqrt{w-c}$, both in $K_c$.
At least one has the required weak sign. Starting with a fixed point
and choosing preimages in reverse order realises any finite prefix.
The corresponding closed subsets of the compact set $K_c$ are nested
and nonempty, so they have a common point. $\blacksquare$
