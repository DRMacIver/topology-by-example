---
value: true
status: lean
lean: TopologyByExample.hfpp_sum_onePoint
lean_proof: 'TopologyByExample.hfpp_sum_onePoint TopologyByExample.RationalsWithIsolatedPoints.not_locallyCompact'
---
Let $X$ be the space of rational numbers with a dense set of isolated points. The set $\mathbb Q \times \{0\}$ of its points that are
not isolated is closed in $X$ and homeomorphic to $\mathbb Q$. No point of $\mathbb Q$ has a compact neighbourhood in $\mathbb Q$, so no point of
$\mathbb Q \times \{0\}$ has a compact neighbourhood in $X$. The space $\mathbb N \cup \{\infty\}$ is compact, and $\infty$ is its only point that is not isolated. By the
[theorem on derived sets and local compactness](../../theorems/sum-derived-sets-homeomorphism-fixed-point.md), applied with $S = \{1\}$, every homeomorphism of the sum fixes $\infty$. $\blacksquare$
