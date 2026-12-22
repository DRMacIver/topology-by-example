---
name: Lindelöfness for meta-Lindelöf spaces with vanishing Euler characteristic and a countable dispersion set
kind: implication
hypotheses: [euler-characteristic-zero, has-countable-dispersion-set, meta-lindelof]
conclusion: lindelof
status: lean
lean: TopologyByExample.PathDispersion.lindelof_of_euler
---
## Statement

Every [meta-Lindelöf](../properties/meta-lindelof.md)
space with [vanishing Euler characteristic](../properties/euler-characteristic-zero.md) and
a [countable dispersion set](../properties/has-countable-dispersion-set.md)
is [Lindelöf](../properties/lindelof.md).

## Proof

The Euler characteristic hypothesis includes finite-dimensionality
of rational homology in degree zero. Since this vector space has a
basis indexed by the path components, there are only finitely many
of them.

By the [path argument](path-connected-has-countable-dispersion-set-implies-weakly-lindelof.md),
there is a countable set $A$ such that each point lies in $\overline A$
or specialises to a member of $A$.

Take a point-countable open refinement of an open cover. Only
countably many members meet $A$. They cover $\overline A$, since
any open set meeting $\overline A$ meets $A$. They also cover every
point specialising to a member of $A$. Passing back to the original
cover gives a countable subcover. $\blacksquare$
