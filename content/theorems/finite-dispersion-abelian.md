---
name: Symmetries of a finite star of dimension at most one
kind: implication
hypotheses: [finite, t0, ~normal, dim-at-most-one, has-dispersion-point]
conclusion: abelian-homeomorphism-group
status: lean
lean: TopologyByExample.FinitePoset.abelian_of_dispersion
---
## Statement

A [finite](../properties/finite.md) [$T_0$](../properties/t0.md) space of
[dimension at most one](../properties/dim-at-most-one.md) with a
[dispersion point](../properties/has-dispersion-point.md) that fails
[normality](../properties/normal.md) has an
[abelian homeomorphism group](../properties/abelian-homeomorphism-group.md).

## Proof

Use the order in which open sets are upper sets. Deleting the
dispersion point $p$ leaves an antichain. Connectedness forces
each remaining point to be comparable with $p$, and transitivity
forces all those comparisons to go in the same direction. If $p$
were least then every nonempty closed set would contain it, giving
normality. Thus $p$ is greatest.

The family of principal upper sets of the minimal points is an
open cover. Each minimal point forces its entire principal upper
set into any open refinement, and all these sets contain $p$.
The dimension bound therefore gives at most two minimal points.
Every homeomorphism fixes $p$ and permutes those points, so any
two homeomorphisms commute. $\blacksquare$
