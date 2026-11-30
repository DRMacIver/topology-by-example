---
value: false
status: lean
lean: TopologyByExample.StrongParallelLine.not_hasIsolatedPoint
---
## Proof

By the [description of the neighbourhoods](results/neighbourhoods.md), every neighbourhood of a
point $(x, 1)$ contains $\{s \in B : (x, 1) \le s < u\}$ for some $u > (x, 1)$, which contains
$(w, 1)$ for every $w$ with $x < w < \pi(u)$; and every neighbourhood of a point $(x, 0)$ contains
$\{s : l < s \le (x, 0)\}$ for some $l$, which contains $(w, 1)$ for every $w$ with
$\pi(l) < w < x$. So no singleton is open. $\blacksquare$
