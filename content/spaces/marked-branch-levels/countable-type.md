---
value: false
status: lean
lean: TopologyByExample.MarkedBranchLevels.not_countableType
---
## Proof

Fix a point of the branch tails space and take its copy in each
[level](index.md). The set $K$ of these points is compact, since any
nonempty open set contains all but finitely many of them.

Let $H$ be a compact set containing $K$. For some $j$ every marker in
$H$ has index less than $j$. Indeed, the open sets consisting of all levels
and the first $j$ markers form an increasing cover.

Then $H\cap L_j$ is nonempty and compact. It is closed in $H$ since
all other levels together with the markers of index less than $j$
form an open set. An outer base for $H$ restricts to an outer base for
$H\cap L_j$ in $L_j$. To see this, extend any open neighbourhood of
$H\cap L_j$ in that level to one of $H$ by including all other levels
and all markers of index less than $j$.

But [no nonempty compact subset of the branch tails space has countable character](../branch-tails/has-compact-set-of-countable-character.md).
Thus $H$ cannot have countable character. $\blacksquare$
