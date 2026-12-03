---
value: true
status: lean
lean: instance
---
## Proof

Because $\mathbb{R}$ is locally compact and dense in the compact Hausdorff space $\beta\mathbb{R}$, its image $\mathbb{R}$ is open in $\beta\mathbb{R}$ and therefore open in $\Lambda$. Thus the remainder $\Lambda \setminus \mathbb{R}$ is closed in $\Lambda$, and it is [countably compact](results/remainder-countable-compactness.md). For each $n \in \mathbb{N}$, the interval $[-n, n] \subseteq \mathbb{R}$ is compact, hence closed and countably compact in the [Hausdorff](t2.md) space $\Lambda$.

Together, $\Lambda \setminus \mathbb{R}$ and the intervals $[-n, n]$ for $n \in \mathbb{N}$ form a countable closed cover of $\Lambda$ by countably compact subsets. By the theorem that [closed countably compact covers give countable metacompactness](../../theorems/closed-countably-compact-cover.md), $\Lambda$ is countably metacompact. $\blacksquare$
