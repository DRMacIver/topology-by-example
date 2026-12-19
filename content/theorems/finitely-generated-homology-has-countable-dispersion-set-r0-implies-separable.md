---
name: Separability for R₀ spaces with finitely generated homology and a countable dispersion set
kind: implication
hypotheses: [finitely-generated-homology, has-countable-dispersion-set, r0]
conclusion: separable
status: lean
lean: TopologyByExample.PathDispersion.separable_of_fg
---
## Statement

Every [$R_0$](../properties/r0.md)
space with [finitely generated total homology](../properties/finitely-generated-homology.md) and
a [countable dispersion set](../properties/has-countable-dispersion-set.md)
is [separable](../properties/separable.md).

## Proof

The integral homology group in degree zero is free abelian on the
path components. Its finite generation gives only finitely many
path components.

By the [path argument](path-connected-has-countable-dispersion-set-implies-weakly-lindelof.md),
there is a countable set $A$ such that each point lies in $\overline A$
or specialises to a member of $A$.

By $R_0$ specialisation is symmetric. Every point specialising
to a member of $A$ therefore lies in $\overline A$ as well.
Thus $A$ is dense. $\blacksquare$
