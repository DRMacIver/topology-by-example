---
value: true
status: lean
lean: TopologyByExample.HewittStarIndiscreteTail.countablyMetacompactSpace
---
We first show that $H$ is countably metacompact, and then pull countable metacompactness back along $p : X \to H$.

*Step 1: $H$ is countably metacompact.* The [unit interval](../unit-interval/index.md) $I$ is [compact](../unit-interval/compact.md), hence countably metacompact (since [compact spaces are countably compact](../../theorems/compact-implies-countably-compact.md), [countably compact spaces are countably paracompact](../../theorems/countably-compact-implies-countably-paracompact.md), and [countably paracompact spaces are countably metacompact](../../theorems/countably-paracompact-implies-countably-metacompact.md)). As $\iota : I \hookrightarrow H$ is a closed embedding (for any closed $F \subseteq I$, $\iota^{-1}(\iota(F)) = F$ is closed in $I$ and $c_i^{-1}(\iota(F)) \subseteq \{a^-, a^+\}$ is finite, hence closed in the T₁ space $T$), $\iota(I)$ is a closed countably metacompact subspace of $H$.

For each $k \in \mathbb{Z}$, the map $b_k : \bigsqcup_{i \in J} N \to H$ sending $(i, y) \mapsto c_i(\chi_k(y))$ is a closed embedding (each level chart $\chi_k : N \to T$ is a closed embedding avoiding $\{a^-, a^+\}$). Because the [Niemytzki plane](../niemytzki-plane/index.md) $N$ is [countably metacompact](../niemytzki-plane/countably-metacompact.md), any topological disjoint sum of copies of $N$ is countably metacompact, so each band $b_k(\bigsqcup_{i \in J} N)$ is a closed countably metacompact subspace of $H$. Since
$$H = \iota(I) \cup \bigcup_{k \in \mathbb{Z}} b_k\Bigl(\bigsqcup_{i \in J} N\Bigr),$$
$H$ is countably metacompact by [a countable cover by closed countably metacompact subspaces gives countable metacompactness](../../theorems/countably-metacompact-countable-closed-cover.md).

*Step 2: $X$ is countably metacompact.* Let $\mathcal{U}$ be a countable open cover of $X$. By definition of the initial topology, each $U \in \mathcal{U}$ equals $p^{-1}(V_U)$ for some open set $V_U \subseteq H$. Because $p$ is surjective, $\mathcal{V} = \{V_U : U \in \mathcal{U}\}$ is a countable open cover of $H$. Since $H$ is countably metacompact, $\mathcal{V}$ admits a point-finite open refinement $\mathcal{W}$. Then $\{p^{-1}(W) : W \in \mathcal{W}\}$ is a point-finite open refinement of $\mathcal{U}$ covering $X$ (each point $x \in X$ belongs to $p^{-1}(W)$ if and only if $p(x) \in W$, so only finitely many members of the refinement contain $x$). Hence $X$ is countably metacompact. $\blacksquare$
