---
name: Subparacompact R₀ spaces of countable spread have density at most the continuum
kind: implication
hypotheses: [countable-spread, r0, subparacompact]
conclusion: density-at-most-c
status: lean
lean: TopologyByExample.SpreadDensity.subparacompact
---
## Statement

Every [subparacompact](../properties/subparacompact.md)
[R₀](../properties/r0.md) space of
[countable spread](../properties/countable-spread.md) has
[density at most the continuum](../properties/density-at-most-c.md).

## Proof

Take a nonempty subspace $S$ in which every sequence of nonempty open
sets has nonempty intersection. Fix $x\in S$. If some $y\in S$ lies
outside $\overline{\{x\}}$, the two singleton closures are disjoint
by the R₀ property. Take the open cover by their complements.

By subparacompactness there is a sequence of refining open covers such
that each point belongs to exactly one member at some stage. At each
stage choose a member containing $x$ and one containing $y$.
These are distinct since no original member contains both points.
Interleave the two sequences of traces on $S$. Any point in their
intersection belongs to at least two members at every stage, a contradiction.
Thus $S\subseteq\overline{\{x\}}$ and the
[countable intersection criterion for density](countable-spread-intersection-density.md)
gives the bound. $\blacksquare$
