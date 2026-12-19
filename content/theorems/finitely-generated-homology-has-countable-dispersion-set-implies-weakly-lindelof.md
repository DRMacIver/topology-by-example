---
name: Weak Lindelöfness for spaces with finitely generated homology and a countable dispersion set
kind: implication
hypotheses: [finitely-generated-homology, has-countable-dispersion-set]
conclusion: weakly-lindelof
status: lean
lean: TopologyByExample.PathDispersion.weaklyLindelof_of_fg
---
## Statement

Every space with [finitely generated total homology](../properties/finitely-generated-homology.md) and
a [countable dispersion set](../properties/has-countable-dispersion-set.md)
is [weakly Lindelöf](../properties/weakly-lindelof.md).

## Proof

The integral homology group in degree zero is free abelian on the
path components. Its finite generation gives only finitely many
path components.

By the [path argument](path-connected-has-countable-dispersion-set-implies-weakly-lindelof.md),
there is a countable set $A$ such that each point lies in $\overline A$
or specialises to a member of $A$.

A countable subfamily covering $A$ has dense union, since every
point specialising to a member of $A$ is covered as well. $\blacksquare$
