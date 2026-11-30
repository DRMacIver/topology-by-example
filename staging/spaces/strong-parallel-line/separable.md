---
value: true
status: lean
lean: TopologyByExample.StrongParallelLine.separableSpace
---
## Proof

Let $Q$ be a countable dense subset of $[0, 1]$, and let $S$ be the countable set of points
$(d, 1) \in B$ with $d \in Q$. We show that $S$ meets every nonempty open set $U$ of $X$. Let
$r \in U$; we use the [description of the neighbourhoods](results/neighbourhoods.md).

- If $r = (x, 1)$, then $U \supseteq \{s \in B : r \le s < u\}$ for some $u > r$ in $D$, and
  $\pi(u) > x$. Choose $d \in Q$ with $x < d < \pi(u)$. Then $d < 1$ and $r < (d, 1) < u$, so
  $(d, 1) \in U \cap S$.
- If $r = (x, 0)$, then $U \supseteq \{s : l < s \le r\}$ for some $l < r$ in $D$, and
  $\pi(l) < x$. Choose $d \in Q$ with $\pi(l) < d < x$. Then $l < (d, 1) < r$, so
  $(d, 1) \in U \cap S$. $\blacksquare$
