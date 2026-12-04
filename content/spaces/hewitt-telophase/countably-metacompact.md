---
value: true
status: lean
lean: TopologyByExample.HewittTelophase.countablyMetacompactSpace
---
We cover $X$ by countably many closed countably metacompact subspaces and apply [a countable cover by closed countably metacompact subspaces gives countable metacompactness](../../theorems/countably-metacompact-countable-closed-cover.md).

*Claim 1: $B$ is compact.* For each $b \in \{0, 1\}$, the map $\varphi_b : [0, 1] \to B$ sending $0 \mapsto 0_b$ and $s \mapsto s$ for $s \in (0, 1]$ is continuous, so $\varphi_b([0, 1])$ is compact. Since $B = \varphi_0([0, 1]) \cup \varphi_1([0, 1])$ is a finite union of compact subsets, $B$ is compact. Because [compact spaces are countably compact](../../theorems/compact-implies-countably-compact.md), [countably compact spaces are countably paracompact](../../theorems/countably-compact-implies-countably-paracompact.md), and [countably paracompact spaces are countably metacompact](../../theorems/countably-paracompact-implies-countably-metacompact.md), $B$ is countably metacompact.

*Claim 2: $X$ is a countable union of closed countably metacompact subspaces.* For each $k \in \mathbb{Z}$, define $b_k : \bigsqcup_{i \in J} N \to X$ by $b_k(i, y) = c_i(\chi_k(y))$. Because each level chart $\chi_k : N \to T$ is a closed embedding whose image avoids $\{a^-, a^+\}$, each map $b_k$ is a closed embedding into $X$: for any closed $F \subseteq \bigsqcup_{i \in J} N$, $\iota^{-1}(b_k(F)) = \emptyset$, and for each $i \in J$ the preimage $c_i^{-1}(b_k(F))$ differs from the closed set $\chi_k(F_i)$ by at most $\{a^-, a^+\}$ (finite, hence closed in the T₁ space $T$).

The [Niemytzki plane](../niemytzki-plane/index.md) $N$ is [countably metacompact](../niemytzki-plane/countably-metacompact.md), and a topological disjoint sum of countably metacompact spaces is countably metacompact (refining a countable open cover independently on each summand). Thus each closed band $b_k(\bigsqcup_{i \in J} N)$ is countably metacompact. Moreover, $\iota : B \hookrightarrow X$ is a closed embedding: for any closed $F \subseteq B$, $\iota^{-1}(\iota(F)) = F$ is closed in $B$ and $c_i^{-1}(\iota(F)) \subseteq \{a^-, a^+\}$ is finite, hence closed in the T₁ space $T$. Hence $\iota(B)$ is a closed homeomorphic copy of $B$, and therefore also countably metacompact. Since
$$X = \iota(B) \cup \bigcup_{k \in \mathbb{Z}} b_k\Bigl(\bigsqcup_{i \in J} N\Bigr),$$
$X$ is countably metacompact. $\blacksquare$
