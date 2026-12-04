---
value: true
status: lean
lean: TopologyByExample.HewittStarDoubledCircle.countablyMetacompactSpace
---
We cover $X$ by countably many closed countably metacompact subspaces and apply [a countable cover by closed countably metacompact subspaces gives countable metacompactness](../../theorems/countably-metacompact-countable-closed-cover.md).

*Claim 1: $B$ is compact.* Let $\{U_\lambda\}_{\lambda \in \Lambda}$ be an open cover of $B$. Choose $\lambda_0 \in \Lambda$ with $1 \in U_{\lambda_0}$. Since $1 \ne q_n$ for all $n \in \mathbb{N}$, there is $\varepsilon > 0$ such that every $y \in B$ with $|\pi(y) - 1| < \varepsilon$ belongs to $U_{\lambda_0}$. Because $q_n \to 1$ in $S^1$, there is $N \in \mathbb{N}$ such that $t_n \in U_{\lambda_0}$ for all $n \ge N$. The subspace $S^1 \subseteq B$ is compact (being the continuous image of the [compact](../circle/compact.md) space $S^1$) and so is covered by finitely many $U_\lambda$, while $\{t_n : n < N\}$ is finite and likewise covered by finitely many $U_\lambda$. Together with $U_{\lambda_0}$, these give a finite subcover of $B$. Since [compact spaces are countably compact](../../theorems/compact-implies-countably-compact.md), [countably compact spaces are countably paracompact](../../theorems/countably-compact-implies-countably-paracompact.md), and [countably paracompact spaces are countably metacompact](../../theorems/countably-paracompact-implies-countably-metacompact.md), $B$ is countably metacompact.

*Claim 2: $X$ is a countable union of closed countably metacompact subspaces.* For each $k \in \mathbb{Z}$, define $b_k : \bigsqcup_{i \in J} N \to X$ by $b_k(i, y) = c_i(\chi_k(y))$. Because each level chart $\chi_k : N \to T$ is a closed embedding whose image avoids $\{a^-, a^+\}$, each map $b_k$ is a closed embedding into $X$: for any closed $F \subseteq \bigsqcup_{i \in J} N$, $\iota^{-1}(b_k(F)) = \emptyset$, and for each $i \in J$ the preimage $c_i^{-1}(b_k(F))$ differs from the closed set $\chi_k(F_i)$ by at most $\{a^-, a^+\}$ (finite, hence closed in the Hausdorff space $T$).

The [Niemytzki plane](../niemytzki-plane/index.md) $N$ is [countably metacompact](../niemytzki-plane/countably-metacompact.md), and a topological disjoint sum of countably metacompact spaces is countably metacompact (refining a countable open cover independently on each summand). Thus each closed band $b_k(\bigsqcup_{i \in J} N)$ is countably metacompact. As shown in the proof that $X$ is [not Hausdorff](t2.md), $\iota(B)$ is a closed homeomorphic copy of $B$, hence also countably metacompact. Since
$$X = \iota(B) \cup \bigcup_{k \in \mathbb{Z}} b_k\Bigl(\bigsqcup_{i \in J} N\Bigr),$$
$X$ is countably metacompact. $\blacksquare$
