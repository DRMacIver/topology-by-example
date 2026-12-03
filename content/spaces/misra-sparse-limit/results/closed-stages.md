---
name: Closed finite-stage embeddings
status: lean
lean: TopologyByExample.MisraSparse.EnumeratedLimit.closed_stage
---
## Statement

For every $n \in \mathbb{N}$, the canonical map $j_n : X_n \to X_\omega$ is a closed embedding.

## Proof

*One-step tail extension and bonding maps.* Given a subset $U \subseteq X_k$, define its *one-step tail extension* $T(U) \subseteq X_{k+1}$ to agree with $U$ on $X_k$ and, in each newly attached copy of $E_0$ attached along $(p, q)$, to include $A(0)$ if $p \in U$ and $B(0)$ if $q \in U$ (adding no row points). This agrees at the identified apices, satisfies $i_k^{-1}(T(U)) = U$, and is open in $X_{k+1}$ whenever $U$ is open in $X_k$. Since $A(0)$ and $B(0)$ are disjoint in $E_0$, disjoint subsets of $X_k$ have disjoint one-step tail extensions. Taking $U = \{x\}$ shows $i_k$ is injective, and taking arbitrary open $U \subseteq X_k$ shows $i_k$ is an embedding. Moreover, $i_k(X_k)$ is closed in $X_{k+1}$: its preimage in $X_k$ is $X_k$, and its preimage in every newly attached copy is $\{a, b\}$, whose complement $E_0 \setminus \{a, b\}$ is open in $E_0$ (as $E_0$ is [Hausdorff](../../misra-e0/t2.md)).

*Tail extension to $X_\omega$ and embedding.* For any subset $U \subseteq X_n$, define its *tail extension* $\widetilde{U} \subseteq X_\omega$ by putting $U_n = U$, defining $U_{k+1} = T(U_k)$ inductively for $k \ge n$, and letting $U_k$ be the preimage of $U$ under the composite bonding map $X_k \to X_n$ for $k < n$. Since $i_k^{-1}(U_{k+1}) = U_k$ for all $k \in \mathbb{N}$, these sets descend to a unique subset $\widetilde{U} \subseteq X_\omega$ with $j_k^{-1}(\widetilde{U}) = U_k$ for all $k$. If $U$ is open in $X_n$, then every $U_k$ is open in $X_k$, so $\widetilde{U}$ is open in $X_\omega$; disjoint subsets of $X_n$ have disjoint tail extensions. For distinct $x, y \in X_n$, applying this to $U = \{x\}$ separates $j_n(x)$ from $j_n(y)$, so $j_n$ is injective. Since every open $U \subseteq X_n$ satisfies $U = j_n^{-1}(\widetilde{U})$ with $\widetilde{U}$ open in $X_\omega$, the map $j_n$ is an embedding.

*Closed image.* For $k \le n$, every point of $X_k$ maps into $j_n(X_n)$, so $j_k^{-1}(j_n(X_n)) = X_k$, which is closed in $X_k$. For $k > n$, injectivity of $j_k$ gives
$$j_k^{-1}(j_n(X_n)) = (i_{k-1} \circ \dots \circ i_n)(X_n),$$
which is closed in $X_k$ because each $i_m$ is a closed embedding. Since its preimage in every stage $X_k$ is closed, $j_n(X_n)$ is closed in the quotient topology on $X_\omega$. $\blacksquare$
