---
name: Infinite closed subsets of βℕ contain βℕ
kind: general
status: lean
lean: TopologyByExample.StoneCechNaturals.exists_closedEmbedding_of_infinite_isClosed
references:
- source: gillman-jerison
  locator: Problem 6O.6
concerns:
  spaces: [stone-cech-naturals, stone-cech-remainder]
---
## Statement

Every infinite closed subset $K$ of [$\beta\mathbb{N}$](../spaces/stone-cech-naturals/index.md) contains a closed subspace homeomorphic to $\beta\mathbb{N}$.

## Proof

Since $K$ is an infinite Hausdorff space, it contains [a sequence of pairwise disjoint infinite open sets](infinite-hausdorff-disjoint-open-sequence.md) $(U_n)_{n \in \mathbb{N}}$. Choose a point $p_n \in U_n$ for each $n \in \mathbb{N}$. The basic clopen sets $\widehat{A} = \{u \in \beta\mathbb{N} : A \in u\}$ ($A \subseteq \mathbb{N}$) form a base for $\beta\mathbb{N}$, so for each $n$ there is $A_n \subseteq \mathbb{N}$ with $p_n \in K \cap \widehat{A}_n \subseteq U_n$. Because the sets $U_n$ are pairwise disjoint, $A_n \in p_n$ while $A_m \notin p_n$ whenever $m \ne n$.

Set $B_n = A_n \setminus \bigcup_{i < n} A_i$. Since $p_n$ is an ultrafilter containing $A_n$ and omitting each $A_i$ ($i < n$), we have $B_n \in p_n$. Moreover, the sets $B_n$ are pairwise disjoint. Define $q : \mathbb{N} \to \mathbb{N}$ by $q(k) = n$ for $k \in B_n$, and $q(k) = 0$ for $k \notin \bigcup_{n \in \mathbb{N}} B_n$. The induced map $q_* : \beta\mathbb{N} \to \beta\mathbb{N}$ given by $q_*(u) = \{S \subseteq \mathbb{N} : q^{-1}(S) \in u\}$ is continuous (the preimage of $\widehat{S}$ is $\widehat{q^{-1}(S)}$). Since $B_n \subseteq q^{-1}(\{n\})$ and $B_n \in p_n$, we have $\{n\} \in q_*(p_n)$, so $q_*(p_n)$ is the principal ultrafilter at $n$.

Because $K$ is a closed subset of the compact Hausdorff space $\beta\mathbb{N}$, it is compact Hausdorff, so the map sending $n \in \mathbb{N}$ to $p_n \in K$ extends continuously to $g : \beta\mathbb{N} \to K$. The continuous composite $q_* \circ g : \beta\mathbb{N} \to \beta\mathbb{N}$ sends each principal ultrafilter at $n$ to $q_*(p_n)$, which is again the principal ultrafilter at $n$. Since the principal ultrafilters are dense in $\beta\mathbb{N}$ and $\beta\mathbb{N}$ is Hausdorff, $q_* \circ g$ is the identity on $\beta\mathbb{N}$. Hence $g$ is injective. As a continuous injection from a compact space to a Hausdorff space, $g$ is a closed topological embedding. $\blacksquare$
