---
name: Collapsing a nowhere dense P-set of the remainder
kind: general
status: lean
axioms: [ch]
lean: TopologyByExample.ClosedSetCollapse.exists_homeomorph_remainder
references:
  - {source: van-mill-1986-puncture, locator: 'Example 1, pp. 82–83'}
concerns:
  spaces: [stone-cech-remainder]
---
## Statement

A subset $F$ of a space is a *P-set* if every countable intersection of neighbourhoods of $F$ is again a neighbourhood of $F$.

Assume the [continuum hypothesis](../axioms/ch.md). Let $F$ be a nonempty closed nowhere dense P-set of $\mathbb{N}^*$. Then the one-point compactification
$$Q = \bigl(\mathbb{N}^* \setminus F\bigr) \cup \{\infty\}$$
is homeomorphic to $\mathbb{N}^*$, and $\infty$ is a [P-point](ch-p-point-homogeneity.md) of $Q$. Equivalently, $Q$ is homeomorphic to the quotient $\mathbb{N}^* / F$ obtained by collapsing $F$ to a single point, via the map sending the collapsed class of $F$ to $\infty$ and fixing each point outside $F$.

## Proof

Let $r : \mathbb{N}^* \to Q$ be the map collapsing $F$ to $\infty$ and fixing every point of $\mathbb{N}^* \setminus F$. It is continuous: away from $\infty$ this follows from the open subspace topology, and any neighbourhood of $\infty$ in $Q$ has compact complement in $\mathbb{N}^* \setminus F$, hence closed complement in $\mathbb{N}^*$. Because $\mathbb{N}^*$ is compact and $Q$ is Hausdorff, $r$ is a closed continuous surjection, identifying $Q$ with the quotient $\mathbb{N}^* / F$.

For any closed continuous map $r : \mathbb{N}^* \to Q$, a set $N \subseteq Q$ is a neighbourhood of $\infty$ if and only if $r^{-1}(N)$ is a neighbourhood of $r^{-1}(\{\infty\}) = F$: indeed, if $U \subseteq \mathbb{N}^*$ is open and contains $F$, then $Q \setminus r(\mathbb{N}^* \setminus U)$ is an open neighbourhood of $\infty$ whose preimage lies in $U$. Because $F$ is a P-set in $\mathbb{N}^*$, it follows immediately that $\infty$ is a P-point of $Q$.

As the one-point compactification of the locally compact, Hausdorff, zero-dimensional space $\mathbb{N}^* \setminus F$, the space $Q$ is compact Hausdorff and zero-dimensional. We verify the remaining hypotheses of the [Parovičenko characterisation](parovicenko-characterization.md).

*Countable clopen separation.* Let $U$ and $V$ be disjoint countable unions of clopen subsets of $Q$. Their preimages $r^{-1}(U)$ and $r^{-1}(V)$ are disjoint countable unions of clopen subsets of $\mathbb{N}^*$, so the F-space property of $\mathbb{N}^*$ gives a clopen set $C \subseteq \mathbb{N}^*$ containing $r^{-1}(U)$ and disjoint from $r^{-1}(V)$. If $\infty \in U$ then $F \subseteq C$, and if $\infty \in V$ then $F \cap C = \emptyset$; in either case $C$ is saturated under $r$ and descends to a clopen set in $Q$ separating $U$ from $V$. If $\infty \notin U \cup V$, then $\mathbb{N}^* \setminus (r^{-1}(U) \cup r^{-1}(V))$ is a countable intersection of open neighbourhoods of $F$; since $F$ is a P-set and $\mathbb{N}^*$ is compact and zero-dimensional, there is a clopen neighbourhood $W$ of $F$ avoiding $r^{-1}(U) \cup r^{-1}(V)$. Replacing $C$ by $C \setminus W$ preserves separation and makes it disjoint from $F$, so it descends to a clopen separator in $Q$.

*Infinite interiors of $G_\delta$ sets.* Let $G \subseteq Q$ be a nonempty $G_\delta$ set. Then $r^{-1}(G)$ is a nonempty $G_\delta$ set in $\mathbb{N}^*$ and therefore has infinite interior in $\mathbb{N}^*$. Because $F$ is nowhere dense, $\operatorname{int}_{\mathbb{N}^*}(r^{-1}(G)) \setminus F$ is a nonempty open subset of $\mathbb{N}^*$ (hence infinite, since $\mathbb{N}^*$ has no isolated points) lying in the common open subspace $\mathbb{N}^* \setminus F$, so its image under $r$ is an infinite open subset of $Q$ contained in $G$.

*Weight bound.* Pulling back clopen sets along the surjection $r$ injects the clopen sets of $Q$ into those of $\mathbb{N}^*$. Since $\mathbb{N}^*$ has a base of size $\mathfrak{c}$ and every clopen set is a finite union of basic open sets, $\mathbb{N}^*$ has at most $\mathfrak{c}$ clopen sets; hence $Q$ has weight at most $\mathfrak{c}$. Under CH, the [Parovičenko characterisation](parovicenko-characterization.md) yields $Q \cong \mathbb{N}^*$. $\blacksquare$
