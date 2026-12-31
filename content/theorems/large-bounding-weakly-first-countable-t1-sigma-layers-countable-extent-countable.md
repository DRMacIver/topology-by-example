---
name: 'Countability of weakly first countable weakly σ-discrete $T_1$ spaces of countable extent when $\mathfrak b>\aleph_1$'
kind: implication
hypotheses: [weakly-first-countable, t1, weakly-sigma-discrete, countable-extent]
conclusion: countable
axioms: ['~bounding-number-aleph-one']
status: lean
lean: TopologyByExample.RadialMore.Weak.countable_layers_of_extent
lean_proof: >-
  @TopologyByExample.RadialMore.Weak.countable_layers_of_extent X t h1 h2 h3 h4 a1
---
## Statement

Assume [$\mathfrak b>\aleph_1$](../axioms/bounding-number-aleph-one.md).
Every [weakly first countable](../properties/weakly-first-countable.md),
[weakly σ-discrete](../properties/weakly-sigma-discrete.md)
[$T_1$](../properties/t1.md) space of
[countable extent](../properties/countable-extent.md)
is [countable](../properties/countable.md).

## Proof

By [induction on the discrete layers](weakly-sigma-discrete-countable-traces.md)
with the single set $X$, consider a closed $S$ with countably many
nonisolated points. The [weak base indices](weak-base-isolated-bounds.md)
of the isolated points of $S$ are functions on this countable set.
For each pointwise bound only countably many points have indices below
it, by countable extent.

If there were $\aleph_1$ distinct isolated points, their functions
would admit a common eventual bound after numbering the coordinates
by natural numbers and filling unused coordinates with zero.
Taking the maximum of the bound with each constant natural number
gives countably many pointwise bounds accounting for all these
points, a contradiction. Thus $S$ is countable. $\blacksquare$
