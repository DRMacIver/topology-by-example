---
name: Cardinality of Hausdorff radial spaces of countable π-character
kind: implication
hypotheses: [radial, countable-pi-character, t2, weight-at-most-c]
conclusion: cardinality-at-most-c
status: lean
lean: TopologyByExample.RadialSpace.card_bound_hausdorff
---
## Statement

A Hausdorff [radial](../properties/radial.md) space of
[countable $\pi$-character](../properties/countable-pi-character.md) and
[weight at most $\mathfrak c$](../properties/weight-at-most-c.md) has
[cardinality at most $\mathfrak c$](../properties/cardinality-at-most-c.md).

## Proof

Take a dense set $D$ of size at most $\mathfrak c$ by selecting a point
from each nonempty member of a base of that size or smaller.
For each $x$ choose one point of $D$ in every member of a countable local
$\pi$-base at $x$. Every neighbourhood of $x$ meets the resulting countable
set $A$. By radiality some nonempty well-ordered subset of $A$ converges
to $x$. This ordered set is countable, so it has a nondecreasing cofinal
sequence, obtained by listing its elements with repetitions and taking
successive maxima. This gives a sequence in $D$ converging to $x$.

There are at most $\mathfrak c^{\aleph_0}=\mathfrak c$ such sequences,
each with at most one limit by Hausdorffness. $\blacksquare$
