---
name: Second countable zero-dimensional Hausdorff spaces are ultrametrizable
kind: implication
hypotheses: [zero-dimensional, second-countable, t2]
conclusion: ultrametrizable
status: lean
lean: TopologyByExample.SmallPropertySets.ultrametrizableSpace_of_zeroDimensional_secondCountable_t2
---
## Statement

Every [zero-dimensional](../properties/zero-dimensional.md) [second countable](../properties/second-countable.md) [Hausdorff](../properties/t2.md) space is [ultrametrizable](../properties/ultrametrizable.md).

## Proof

Because the space is zero-dimensional and second countable, it has a countable clopen base $\{B_n : n \in \mathbb{N}\}$. Define $d(x, y) = 0$ if $x = y$, and otherwise $d(x, y) = 2^{-k}$ where $k$ is the least index for which $B_k$ separates $x$ and $y$ (such an index exists because the space is Hausdorff). For any three points $x, y, z$, any $B_k$ containing $x$ and missing $z$ must separate either $x$ from $y$ or $y$ from $z$, giving the strong triangle inequality $d(x, z) \le \max(d(x, y), d(y, z))$. Every $B_n$ is open in $d$ (any point $x \in B_n$ has the ball of radius $2^{-n}$ contained in $B_n$), and conversely each open ball around $x$ of radius $r > 0$ contains the finite clopen intersection of all $B_k$ containing $x$ and $B_k^c$ missing $x$ for $2^{-k} \ge r$. $\blacksquare$
