---
name: 'Countability of compact sets from selection on σ-discrete compact subspaces'
kind: general
concerns:
  properties: [weakly-first-countable, r1, sigma-discrete, alpha-4, frechet-urysohn, compact-sets-countable]
status: lean
lean: TopologyByExample.RadialMore.Weak.compact_of_layers_selection
---
## Statement

Suppose $X$ is [weakly first countable](../properties/weakly-first-countable.md),
[$R_1$](../properties/r1.md) and [$\sigma$-discrete](../properties/sigma-discrete.md).
If every compact subspace has [$\alpha_4$](../properties/alpha-4.md)
and is [Fréchet–Urysohn](../properties/frechet-urysohn.md), then
$X$ has [only countable compact subsets](../properties/compact-sets-countable.md).

## Proof

Let $K$ be compact. In an $R_1$ space each $y\in\overline K$
is indistinguishable from some $x\in K$. Otherwise separate $y$
from each $x\in K$ by disjoint open sets and take a finite subcover
of $K$ to separate $y$ from $K$. Therefore $\overline K$ is compact,
since any open set covering $K$ covers its closure.

The subspace $\overline K$ inherits $R_1$ and $\sigma$-discreteness.
It also inherits weak bases since it is closed. Indeed, to test relative
openness extend a subset by adjoining the complement of the subspace.
By the selection hypotheses $\overline K$ is
[first countable](weak-r1-sigma-discrete-alpha-4-first-countable.md).
It therefore has [only countable compact subsets](r0-first-countable-sigma-discrete-imply-compact-sets-countable.md),
including $K$. $\blacksquare$
