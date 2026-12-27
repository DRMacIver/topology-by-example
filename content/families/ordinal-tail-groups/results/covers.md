---
name: 'The weak Lindelöf threshold'
order: 3
status: lean
lean: TopologyByExample.OrdinalTail.covers
---
## Statement

Lindelöfness and weak Lindelöfness of $G$ are both equivalent
to $\operatorname{cf} I\le\aleph_0$.

## Proof

*From countable cofinality to covering properties.* The
[degree bound](degree.md) gives Lindelöfness and therefore
weak Lindelöfness.

*From covering properties to countable cofinality.* If
$\operatorname{cf} I>\aleph_0$, take the cover $(U_i)$ in the
[degree argument](degree.md). For any countable set $S$ of
indices take $a$ strictly above $S$. The open neighbourhood
$[t_a,S\cup\{\infty\}]$ misses every $U_i$ with $i\in S$. $\blacksquare$
