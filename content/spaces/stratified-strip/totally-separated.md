---
value: false
status: lean
lean: TopologyByExample.StratifiedStrip.not_totallySeparatedSpace
---
Fix $c\in C$. Let $G$ be a clopen set. Its characteristic function is a continuous map to the discrete space $\{0,1\}$. This map is continuous on $X$, because
[refining by a dense stratification preserves maps to regular spaces](../../theorems/dense-stratification-continuous-maps.md) if $P$ has a least element, as it does here. So it is constant on
the connected subset $\{c\}\times[0,1]$ of $X$. Hence no clopen set contains $(c,0)$ and not $(c,1)$. $\blacksquare$
