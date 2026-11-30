---
value: false
status: lean
lean: TopologyByExample.StrongParallelLine.not_sigmaCompactSpace
---
## Proof

The lower line $A$ is closed in $X$, since [$B$ is open](results/finer-than-double-arrow.md). If
$X = \bigcup_n K_n$ with each $K_n$ compact, then each $K_n \cap A$ is compact, being closed in
$K_n$, and so countable, since
[compact subsets of the lower line are countable](results/compact-subsets-of-lower-line.md). Then
$A = \bigcup_n (K_n \cap A)$ is countable. But $A$ is uncountable, since its first coordinates
fill $(0, 1]$. $\blacksquare$
