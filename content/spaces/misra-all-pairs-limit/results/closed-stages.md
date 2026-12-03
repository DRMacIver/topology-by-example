---
name: Closed finite-stage embeddings
status: lean
lean: TopologyByExample.MisraAllPairs.isClosedEmbedding_toLimit
---
## Statement

For every $n \in \mathbb{N}$, the canonical map $j_n : X_n \to X_\omega$ is a closed embedding.

## Proof

*Each bonding map $i_k : X_k \to X_{k+1}$ is a closed embedding.* Given any subset $U \subseteq X_k$, define its one-step apex-tail extension $T(U) \subseteq X_{k+1}$ by keeping $U$ on $X_k$ and, in the copy of $E_0$ attached along $(x, y)$, including $A(0)$ if $x \in U$ and $B(0)$ if $y \in U$ (and no row points). This agrees at the identified apices, satisfies $i_k^{-1}(T(U)) = U$, and is open in $X_{k+1}$ whenever $U$ is open in $X_k$. Taking $U = \{x\}$ shows $i_k$ is injective, and taking arbitrary open $U \subseteq X_k$ shows $i_k$ is an embedding. Moreover, $i_k(X_k)$ is closed in $X_{k+1}$: its preimage in $X_k$ is $X_k$, and its preimage in every attached copy is $\{a, b\}$, whose complement $E_0 \setminus \{a, b\}$ is open in $E_0$ (as $E_0$ is [Hausdorff](../../misra-e0/t2.md)).

*Each $j_n : X_n \to X_\omega$ is an embedding.* Given an open subset $U \subseteq X_n$, form its [canonical apex-tail extension](point-finite-extensions.md) $\widetilde{U} \subseteq X_\omega$ by iterating the one-step extension $T$ on stages $k \ge n$ and pulling back along the bonding maps on stages $k < n$. The preimages on all stages are open and agree along the bonding maps, so $\widetilde{U}$ is open in $X_\omega$ with $j_n^{-1}(\widetilde{U}) = U$. For any distinct $x, y \in X_n$, applying this to the open set $X_n \setminus \{y\}$ (each $X_n$ is [Hausdorff](../t2.md), or simply applying the same construction to the subset $\{x\}$ directly) separates $j_n(x)$ from $j_n(y)$, so $j_n$ is injective. Since every open subset $U \subseteq X_n$ is $j_n^{-1}(\widetilde{U})$ for an open set $\widetilde{U} \subseteq X_\omega$, the map $j_n$ is an embedding.

*The image $j_n(X_n)$ is closed in $X_\omega$.* For $k \le n$, every point of $X_k$ maps into $j_n(X_n)$, so $j_k^{-1}(j_n(X_n)) = X_k$, which is closed in $X_k$. For $k > n$, injectivity of $j_k$ gives
$$j_k^{-1}(j_n(X_n)) = (i_{k-1} \circ \dots \circ i_n)(X_n),$$
which is closed in $X_k$ because each $i_m$ is a closed embedding. Since its preimage in every stage $X_k$ is closed, $j_n(X_n)$ is closed in the quotient topology on $X_\omega$. $\blacksquare$
