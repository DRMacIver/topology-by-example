---
name: A self-map with an infinite fibre is almost constant
status: lean
lean: TopologyByExample.IncidenceCycles.almost_constant
order: 2
---
## Statement

If a continuous self-map $f$ of the [incidence space](../index.md)
has an infinite fibre over $z$, it takes the value $z$ outside a finite set.

## Proof

The inverse image of the principal lower set of $z$ is an infinite
closed set, hence the whole space. For each point $y$ strictly below
$z$, the inverse image of the principal lower set of $y$ misses the
fibre over $z$. Thus it is finite. There are only finitely many such
$y$, so the conclusion follows. $\blacksquare$
