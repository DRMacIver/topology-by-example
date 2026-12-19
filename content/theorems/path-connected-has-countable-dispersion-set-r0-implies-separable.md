---
name: Separability for R₀ path-connected spaces with a countable dispersion set
kind: implication
hypotheses: [path-connected, has-countable-dispersion-set, r0]
conclusion: separable
status: lean
lean: TopologyByExample.PathDispersion.separable_of_path
---
## Statement

Every [$R_0$](../properties/r0.md)
[path-connected](../properties/path-connected.md) space with
a [countable dispersion set](../properties/has-countable-dispersion-set.md)
is [separable](../properties/separable.md).

## Proof

By the [path argument](path-connected-has-countable-dispersion-set-implies-weakly-lindelof.md),
there is a countable set $A$ such that each point lies in $\overline A$
or specialises to a member of $A$.

By $R_0$ specialisation is symmetric. Every point specialising
to a member of $A$ therefore lies in $\overline A$ as well.
Thus $A$ is dense. $\blacksquare$
