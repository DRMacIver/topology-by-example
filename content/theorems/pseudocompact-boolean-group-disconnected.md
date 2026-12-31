---
name: 'Nontrivial pseudocompact Hausdorff Boolean groups are disconnected'
kind: general
concerns:
  properties: [pseudocompact, t2, admits-topological-group-structure, connected]
status: lean
lean: TopologyByExample.Alpha.SemitopologicalGroups.boolean_disconnected
---
## Statement

A nontrivial [pseudocompact](../properties/pseudocompact.md)
[Hausdorff](../properties/t2.md) abelian topological group in which
every element squares to $1$ is [disconnected](../properties/connected.md).

## Proof

For every open neighbourhood $U$ of $1$, finitely many translates
cover the group. Indeed, otherwise choose a symmetric open neighbourhood
$V$ of $1$ with $V^4\subseteq U$, and recursively choose $x_n$ outside
all earlier $x_iU$. Each $xV$ meets at most one of the sets $x_nV$,
since meeting two would give $x_i^{-1}x_j\in V^4$ for some $i<j$.
This gives an infinite locally finite family of nonempty open sets,
[impossible in a completely regular pseudocompact space](pseudocompact-locally-finite-open.md).

Thus the group is totally bounded. Its uniform completion is a compact
Hausdorff abelian group, and the original group embeds as a dense
subgroup. The identity $x^2=1$ persists by continuity. A
[continuous character of the completion](compact-abelian-characters-separate.md)
separates a nonidentity element of the original group from $1$.
Its values lie in $\{1,-1\}$, so its restriction disconnects the group.
$\blacksquare$
