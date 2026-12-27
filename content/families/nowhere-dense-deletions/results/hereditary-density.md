---
name: 'Hereditary density'
order: 20
status: lean
lean: TopologyByExample.ThinDeletion.density
when: [polish, uncountable]
---
## Statement

For uncountable Polish $X$ the hereditary density of
$X_\kappa$ is $\min(\lambda^+,\mathfrak c)$.

## Proof

*Upper bound.* In any subspace $S$, each original basic
open set contributes $\lambda^+$ of its points in $S$,
or all of them if fewer. Use a countable base of $X$.
The union is dense in the refined subspace by the same
argument as for [tightness](tightness.md), and cannot
exceed [the size of the space](../values/cardinality-c.md).

*Lower bound.* Below the continuum [tightness](tightness.md)
is $\lambda^+$ by the [nowhere dense Cantor copy](cantor.md).
It is bounded above by hereditary density, since closure
of a subspace equals closure of any dense subset of it.
At or above the continuum use the
[discrete subspace of size continuum](covering.md). $\blacksquare$
