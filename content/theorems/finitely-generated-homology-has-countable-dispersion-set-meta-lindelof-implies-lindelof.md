---
name: Lindelöfness for meta-Lindelöf spaces with finitely generated homology and a countable dispersion set
kind: implication
hypotheses: [finitely-generated-homology, has-countable-dispersion-set, meta-lindelof]
conclusion: lindelof
status: lean
lean: TopologyByExample.PathDispersion.lindelof_of_fg
---
## Statement

Every [meta-Lindelöf](../properties/meta-lindelof.md)
space with [finitely generated total homology](../properties/finitely-generated-homology.md) and
a [countable dispersion set](../properties/has-countable-dispersion-set.md)
is [Lindelöf](../properties/lindelof.md).

## Proof

The integral homology group in degree zero is free abelian on the
path components. Its finite generation gives only finitely many
path components.

By the [path argument](path-connected-has-countable-dispersion-set-implies-weakly-lindelof.md),
there is a countable set $A$ such that each point lies in $\overline A$
or specialises to a member of $A$.

Take a point-countable open refinement of an open cover. Only
countably many members meet $A$. They cover $\overline A$, since
any open set meeting $\overline A$ meets $A$. They also cover every
point specialising to a member of $A$. Passing back to the original
cover gives a countable subcover. $\blacksquare$
