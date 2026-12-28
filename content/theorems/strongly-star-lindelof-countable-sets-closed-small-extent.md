---
name: Point stars and closed countable sets
kind: implication
hypotheses: [strongly-star-lindelof, countable-sets-closed, cardinality-at-most-c]
conclusion: ~closed-discrete-continuum
status: lean
lean: TopologyByExample.StarCover.StronglyStarLindelof.no_closedDiscreteContinuum
---
## Statement

Suppose $X$ is [strongly star-Lindelöf](../properties/strongly-star-lindelof.md),
[all countable sets are closed](../properties/countable-sets-closed.md)
and $|X|\leq\mathfrak c$. Then $X$ has
[no closed discrete subset of size $\mathfrak c$](../properties/closed-discrete-continuum.md).

## Proof

Suppose $D$ is such a closed discrete subset. Since
$\mathfrak c^{\aleph_0}=\mathfrak c$, we can choose distinct points
$d_{s,t}\in D$ indexed by $(s,t)\in X^{\mathbb N}\times D$. Give each
one the open neighbourhood
$$
U_{s,t}=X\setminus\bigl(s[\mathbb N]\setminus\{d_{s,t}\}\bigr).
$$
There is a [countable set $A$ meeting every $U_{s,t}$](point-star-neighbourhoods-of-closed-discrete-sets.md).
Fix a sequence $s$ whose range contains $A$. Each $U_{s,t}$ meets
the range of $s$ only possibly at $d_{s,t}$, so all $d_{s,t}$ with
$t\in D$ belong to $A$. This contradicts countability. $\blacksquare$
