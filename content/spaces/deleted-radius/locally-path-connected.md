---
value: true
status: lean
lean: TopologyByExample.DeletedRadius.locallyPathConnectedSpace
---
We show that each $B_r(p)$ is path connected, joining each of its points $q$ to $p$ inside it by
segments that are not horizontal, which are paths since
[such lines are continuous](results/non-horizontal-lines.md). If $q = p$ there is nothing to do. If $q$ lies off the horizontal line
through $p$, the segment from $q$ to $p$ lies in $D_r(p)$ and meets that line only in $p$, so lies in
$B_r(p)$. Otherwise $q = (q_1, p_2)$ with $q_1 < p_1$; choose $h > 0$ with
$(q_1 - p_1)^2 + h^2 < r^2$. The vertical segment from $q$ to $(q_1, p_2 + h)$ lies in $D_r(p)$ and
meets the line only in $q$, and $(q_1, p_2 + h)$ is joined to $p$ as before. $\blacksquare$
