---
name: 'Disjoint small covers give an ultrametric'
kind: implication
hypotheses: [metrizable, ultraparacompact]
conclusion: ultrametrizable
status: lean
lean: TopologyByExample.ultrametrizable_of_ultraparacompact
cross_ids:
  pi-base: [T000772]
---
## Statement

Every metrizable ultraparacompact space is ultrametrizable.

## Proof

For each positive integer $n$ take a disjoint open refinement of the
cover by balls of radius $1/(2n)$. Record each point by the sequence of
members containing it, one from each refinement. Give the set of possible
members the discrete topology. Each coordinate is continuous, and the
members containing a fixed point form a neighbourhood base there since
they have diameter at most $1/n$.

The resulting map into a countable product of discrete spaces is thus
an embedding. Pull back the ultrametric in which sequences first
differing at coordinate $n$ have distance $2^{-n}$.
$\blacksquare$
