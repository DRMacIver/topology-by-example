---
name: "Intersecting closures prevent cut points in Hausdorff spaces"
kind: general
concerns:
  properties: [has-cut-point, t2]
status: lean
lean: TopologyByExample.CutMore.meeting
---
## Statement

Let $X$ be Hausdorff. If the closures of any two nonempty open
sets meet, then $X$ has no cut point.

## Proof

Suppose $U,V$ separate $X\setminus\{p\}$. Both sets are open in $X$
since $\{p\}$ is closed. Their closures meet at most at $p$.
Choose $x\in U$ and disjoint open neighbourhoods $A,B$ of $x,p$.
Then $A\cap U$ and $V$ are nonempty open sets with disjoint closures,
since $B$ misses $A\cap U$. $\blacksquare$
