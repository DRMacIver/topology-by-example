---
name: Countable clopen envelopes
status: lean
lean: TopologyByExample.NyikosDowker.normal_and_countable_envelopes
references:
- {source: nyikos-1999-dowker, locator: "pp. 265–266, 270–271"}
---
## Statement

Every countable closed subset of $X$ is contained in a countable clopen subset.
The space $X$ is normal.

## Proof

Let $F$ be countable and closed. At a stage where $A_\lambda=F$, it is closed
in the earlier stage, so the construction puts it inside $Z_\lambda$.
This set is countable and remains clopen in $X$.

Two disjoint closed subsets cannot both be uncountable: each would contain an
[upper-right rectangle](ladder-closure.md), and two such rectangles intersect.
Let $A,B$ be disjoint closed sets with $A$ countable, and enclose $A$ in a countable
clopen set $Z$. The space $Z$ is locally compact Hausdorff and $\sigma$-compact,
so it is normal. Separate $A$ from $B\cap Z$ within $Z$ and add $X\setminus Z$
to the neighbourhood of $B\cap Z$. This separates $A$ and $B$ in $X$.
$\blacksquare$
