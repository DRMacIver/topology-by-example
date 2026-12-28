---
value: true
status: lean
lean: TopologyByExample.CoordinateTests.deltaSet
---
## Proof

Use the [majorant characterisation](../../theorems/delta-set-space-majorants.md).
Given $w$ from the space to $\mathbb N$, choose the coordinate
$f(r)=w(x_r)$. Define $g$ to agree with $w$ on the feet and put
$$
g(t(p,h))=\max\{w(t(p,h)),h(f)\}.
$$
Then $g\ge w$. Each set $\{g>n\}$ contains $U(r,\{f\})$ at every
foot $x_r$ it contains, and is therefore open. $\blacksquare$
