---
name: The complement is not sigma compact
status: lean
lean: TopologyByExample.BernsteinPlane.not_sigmaCompactSpace_compl
---
## Statement

The subspace $\mathbb{R}^2 \setminus A$ is not σ-compact.

## Proof

Write $B = \mathbb{R}^2 \setminus A$. Like $A$, the set $B$ is [dense in $\mathbb{R}^2$](density.md) and [meets every nondegenerate closed connected subset of $\mathbb{R}^2$](complement-meets-continua.md).

*$B$ is connected.* Suppose $B$ were the union of two disjoint nonempty sets $B \cap U$ and $B \cap V$ with $U, V \subseteq \mathbb{R}^2$ open. Because $B$ is dense in $\mathbb{R}^2$, the open set $U \cap V$ must be empty, while $U$ and $V$ are nonempty. By the theorem on [a continuum outside two disjoint plane opens](../../../theorems/plane-open-separation-continuum.md), there is a nondegenerate compact connected subset of $\mathbb{R}^2 \setminus (U \cup V)$; being closed in $\mathbb{R}^2$, it meets $B$, contradicting $B \subseteq U \cup V$.

*Every compact subset of $B$ is totally disconnected.* Let $K \subseteq B$ be compact (hence closed in $\mathbb{R}^2$) and let $S \subseteq K$ be connected. Its closure $\overline{S}$ in $\mathbb{R}^2$ is a closed connected subset of $\mathbb{R}^2$ contained in $K \subseteq B$. If $S$ had at least two points, $\overline{S}$ would be a nondegenerate closed connected subset of $\mathbb{R}^2$ disjoint from $A$, contradicting that [every nondegenerate closed connected set meets $A$](meets-continua.md).

*Conclusion.* If $B$ were σ-compact, the theorem on [connected spaces with compact totally disconnected covers](../../../theorems/connected-compact-totally-disconnected-cover.md) would force $B$ to have at most one point. Yet $B$ meets the two disjoint vertical lines $\{0\} \times \mathbb{R}$ and $\{1\} \times \mathbb{R}$, a contradiction. $\blacksquare$
