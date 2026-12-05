---
value: false
status: lean
lean: TopologyByExample.S2MillerRefinements.MillerDiamondSum.not_perfectlyNormalSpace
lean_proof: TopologyByExample.S2MillerRefinements.MillerDiamondSum.not_perfectlyNormalSpace required_pos_diamond
---
## Proof

The one-point compactification $K = Y \cup \{\infty\}$ embeds as a closed subspace of $D = K \sqcup Y$ and hence as a closed subspace of $X$. Suppose for contradiction that the closed singleton $\{\infty\} \subseteq K$ is a $G_\delta$ set in $K$, say $\{\infty\} = \bigcap_{n \in \mathbb{N}} U_n$ with each $U_n$ open in $K$. Then each $K_n = Y \setminus U_n$ is compact in $Y$. Because $\{P_{<\alpha} : \alpha < \omega_1\}$ is an open cover of $Y$, each compact $K_n$ lies in $P_{<\alpha_n}$ for some $\alpha_n < \omega_1$. Choosing $\beta < \omega_1$ strictly above every $\alpha_n$, the point $(\beta, \beta, 0) \in Y$ avoids every $K_n$ and hence lies in $\bigcap_{n \in \mathbb{N}} U_n = \{\infty\}$, a contradiction. Thus $K$ is not perfectly normal, and since [perfect normality passes to subspaces](../../theorems/subspace-perfectly-normal.md), $X$ is not perfectly normal. $\blacksquare$
