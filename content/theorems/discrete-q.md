---
name: 'Discrete sets in separable completely normal Fréchet–Urysohn spaces'
kind: general
concerns:
  properties: [t2, separable, frechet-urysohn, completely-normal, countable-spread]
status: lean
lean: TopologyByExample.GammaTowers.qSet
---
## Statement

Let $D$ be a discrete subspace of a separable, completely
normal Fréchet–Urysohn Hausdorff space. Then Cantor space
contains a [$Q$-set](../axioms/uncountable-q-set.md) of
cardinality $|D|$.

## Proof

Partition $D$ into two sets. Each misses the closure of
the other by discreteness, so they have disjoint open
neighbourhoods by complete normality.

[Encode these separations](separable-traces.md) by one
almost disjoint family indexed by $D$. Every subset of
the indices has a partitioner, so its
[$\Psi$-space is normal](../families/psi-spaces/results/normality.md).
The [characteristic functions](../families/psi-spaces/results/q-codes.md)
form a $Q$-set of the required size. $\blacksquare$
