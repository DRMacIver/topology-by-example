---
name: Weak Lindelöfness for spaces with vanishing Euler characteristic and a countable dispersion set
kind: implication
hypotheses: [euler-characteristic-zero, has-countable-dispersion-set]
conclusion: weakly-lindelof
status: lean
lean: TopologyByExample.PathDispersion.weaklyLindelof_of_euler
---
## Statement

Every space with [vanishing Euler characteristic](../properties/euler-characteristic-zero.md) and
a [countable dispersion set](../properties/has-countable-dispersion-set.md)
is [weakly Lindelöf](../properties/weakly-lindelof.md).

## Proof

The Euler characteristic hypothesis includes finite-dimensionality
of rational homology in degree zero. Since this vector space has a
basis indexed by the path components, there are only finitely many
of them.

By the [path argument](path-connected-has-countable-dispersion-set-implies-weakly-lindelof.md),
there is a countable set $A$ such that each point lies in $\overline A$
or specialises to a member of $A$.

A countable subfamily covering $A$ has dense union, since every
point specialising to a member of $A$ is covered as well. $\blacksquare$
