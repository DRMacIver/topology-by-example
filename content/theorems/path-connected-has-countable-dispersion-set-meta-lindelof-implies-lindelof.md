---
name: Lindelöfness for meta-Lindelöf path-connected spaces with a countable dispersion set
kind: implication
hypotheses: [path-connected, has-countable-dispersion-set, meta-lindelof]
conclusion: lindelof
status: lean
lean: TopologyByExample.PathDispersion.lindelof_of_path
---
## Statement

Every [meta-Lindelöf](../properties/meta-lindelof.md)
[path-connected](../properties/path-connected.md) space with
a [countable dispersion set](../properties/has-countable-dispersion-set.md)
is [Lindelöf](../properties/lindelof.md).

## Proof

By the [path argument](path-connected-has-countable-dispersion-set-implies-weakly-lindelof.md),
there is a countable set $A$ such that each point lies in $\overline A$
or specialises to a member of $A$.

Take a point-countable open refinement of an open cover. Only
countably many members meet $A$. They cover $\overline A$, since
any open set meeting $\overline A$ meets $A$. They also cover every
point specialising to a member of $A$. Passing back to the original
cover gives a countable subcover. $\blacksquare$
