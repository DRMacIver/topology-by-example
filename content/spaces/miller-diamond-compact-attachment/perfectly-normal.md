---
value: false
status: lean
lean: TopologyByExample.S2MillerRefinements.MillerDiamondCompact.not_perfectlyNormalSpace
lean_proof: TopologyByExample.S2MillerRefinements.MillerDiamondCompact.not_perfectlyNormalSpace required_pos_diamond
---
## Proof

Because $D$ embeds as a closed subspace of $X$ and perfect normality is hereditary, it suffices to show that $D = Y \cup \{\infty\}$ is not perfectly normal. Suppose for contradiction that the closed singleton $\{\infty\} \subseteq D$ is a $G_\delta$ set, say $\{\infty\} = \bigcap_{n \in \mathbb{N}} U_n$ with each $U_n$ open in $D$. Then each complement $K_n = Y \setminus U_n$ is compact in $Y$.

Every compact subset $K$ of $Y$ is covered by the open sets $\{P_{<\alpha} : \alpha < \omega_1\}$ and therefore has a finite subcover, so $K \subseteq P_{<\alpha}$ for some $\alpha < \omega_1$. Choose $\alpha_n < \omega_1$ with $K_n \subseteq P_{<\alpha_n}$ for each $n \in \mathbb{N}$, and pick $\beta < \omega_1$ strictly above every $\alpha_n$. Then the point $p = (\beta, \beta, 0) \in Y$ lies outside $\bigcup_{n \in \mathbb{N}} K_n$, so $p \in \bigcap_{n \in \mathbb{N}} U_n = \{\infty\}$, contradicting $p \in Y$. $\blacksquare$
