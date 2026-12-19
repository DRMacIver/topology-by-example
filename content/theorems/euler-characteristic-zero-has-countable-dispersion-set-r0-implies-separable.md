---
name: Separability for R₀ spaces with vanishing Euler characteristic and a countable dispersion set
kind: implication
hypotheses: [euler-characteristic-zero, has-countable-dispersion-set, r0]
conclusion: separable
status: lean
lean: TopologyByExample.PathDispersion.separable_of_euler
---
## Statement

Every [$R_0$](../properties/r0.md)
space with [vanishing Euler characteristic](../properties/euler-characteristic-zero.md) and
a [countable dispersion set](../properties/has-countable-dispersion-set.md)
is [separable](../properties/separable.md).

## Proof

The Euler characteristic hypothesis includes finite-dimensionality
of rational homology in degree zero. Since this vector space has a
basis indexed by the path components, there are only finitely many
of them.

By the [path argument](path-connected-has-countable-dispersion-set-implies-weakly-lindelof.md),
there is a countable set $A$ such that each point lies in $\overline A$
or specialises to a member of $A$.

By $R_0$ specialisation is symmetric. Every point specialising
to a member of $A$ therefore lies in $\overline A$ as well.
Thus $A$ is dense. $\blacksquare$
