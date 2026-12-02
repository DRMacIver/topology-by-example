---
name: Normality from countable clopen envelopes
kind: general
status: lean
lean: TopologyByExample.normalSpace_of_countable_clopen_envelopes
references:
- {source: nyikos-1999-dowker, locator: "pp. 265–266"}
---
## Statement

Let $X$ be a locally compact zero-dimensional Hausdorff space. Suppose every
countable closed set is contained in a countable clopen set, and every pair of
disjoint closed sets has a countable member. Then $X$ is normal.

## Proof

Let $A,B$ be disjoint closed sets, with $A$ countable. Enclose $A$ in a countable
clopen set $Z$. The space $Z$ is locally compact Hausdorff and $\sigma$-compact,
so it is normal. Separate $A$ from $B\cap Z$ by disjoint open subsets of $Z$.
Adding $X\setminus Z$ to the latter neighbourhood separates $A$ and $B$ in $X$.
$\blacksquare$
