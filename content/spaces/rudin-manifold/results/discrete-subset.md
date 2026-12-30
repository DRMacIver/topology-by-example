---
name: A discrete set of cardinality continuum
status: lean
lean: TopologyByExample.RudinDiagonal.Original.discrete_subset
order: 2
---
## Statement

The surface contains a [discrete](../../../properties/discrete.md) set
of cardinality $\mathfrak c$.

## Proof

Enumerate the rationals in $J$ as $(q_n)$. For each $t\in J$ use
$(q_n,-t)$ on both sides of a [lower requirement](../index.md).
The common trace is $J$. Its assigned centre $a_t$ is irrational, and
the centres for distinct $t$ are distinct.

The chart centred at $a_t$ copies only strips from charts at rationals.
A rational is never an assigned centre, so the chart there contains
just its own lower fibre. Consequently the only irrational abscissa of
a lower fibre in the chart at $a_t$ is $a_t$. This
[open chart](../locally-n-euclidean.md) isolates $(a_t,-1/2)$ among the
points $\{(a_s,-1/2):s\in J\}$. $\blacksquare$
