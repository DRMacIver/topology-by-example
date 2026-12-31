---
name: Locally compact Hausdorff hereditarily paracompact spaces of finite Cantor–Bendixson rank are proximal
kind: implication
hypotheses:
  - finite-cantor-bendixson-rank
  - hereditarily-paracompact
  - locally-compact
  - t2
conclusion: proximal
status: lean
lean: TopologyByExample.proximalSpace_of_finiteCBRank_of_hereditarilyParacompact_of_locallyCompact_of_t2
---
## Statement

Every [locally compact](../properties/locally-compact.md), [Hausdorff](../properties/t2.md), [hereditarily paracompact](../properties/hereditarily-paracompact.md) space of [finite Cantor–Bendixson rank](../properties/finite-cantor-bendixson-rank.md) is [proximal](../properties/proximal.md).

## Proof

Write $s^{(k)}$ for the $k$-th iterated derived set of $s \subseteq X$. We first prove by induction on $n \in \mathbb{N}$ that every locally compact, Hausdorff, hereditarily paracompact space $X$ with $X^{(n)} = \emptyset$ admits a partition $\mathcal{A}$ into pairwise disjoint compact open subsets.

- For $n = 0$, $X = \emptyset$ and $\mathcal{A} = \emptyset$ suffices.
- For $n + 1$, since $X$ is hereditarily paracompact and Hausdorff, it is [paracompact](hereditarily-paracompact-implies-paracompact.md), normal, regular, and collectionwise normal, and [finite Cantor–Bendixson rank makes it zero-dimensional](regular-normal-finite-cantor-bendixson-rank-implies-zero-dimensional.md) (having a base of clopen sets). Because the derived set of a closed set is closed, the top layer $L = X^{(n)}$ is closed by induction and satisfies $L' = X^{(n+1)} = \emptyset$, so the singletons $\{\{p\} : p \in L\}$ form a discrete family of closed sets. By collectionwise normality, choose a pairwise disjoint family $(U_p)_{p \in L}$ of open sets with $p \in U_p$, and by normality choose disjoint open sets $G, H$ with $L \subseteq G$ and $X \setminus \bigcup_{p \in L} U_p \subseteq H$. For each $p \in L$, local compactness and zero-dimensionality yield a compact open neighbourhood $K_p \subseteq U_p \cap G$ of $p$. The sets $K_p$ are pairwise disjoint, and their union is closed (a point in $H$ misses $\bigcup_{p \in L} K_p$, while a point in $U_{p_0} \setminus K_{p_0}$ has the open neighbourhood $U_{p_0} \setminus K_{p_0}$ missing all $K_q$), so $R = X \setminus \bigcup_{p \in L} K_p$ is open. Then $R$ is locally compact, Hausdorff, and hereditarily paracompact, and because iterated derived sets in a subspace are contained in those of the ambient space, $R^{(n)} \subseteq X^{(n)} \cap R = L \cap R = \emptyset$. Applying the induction hypothesis to $R$ and adjoining $\{K_p : p \in L\}$ yields the desired compact open partition $\mathcal{A}$ of $X$.

Now let $X$ be as in the statement, and fix a partition $\mathcal{A}$ of $X$ into pairwise disjoint compact open sets. Each piece $K \in \mathcal{A}$ is compact, Hausdorff, hereditarily paracompact, and [scattered](finite-cantor-bendixson-rank-implies-scattered.md), hence [Eberlein compact](compact-t2-hereditarily-paracompact-scattered-implies-eberlein-compact.md) and therefore [Corson compact](eberlein-compact-implies-corson-compact.md). Thus for each $K \in \mathcal{A}$ there is an index set $\Gamma_K$ and an embedding $e_K : K \to \mathbb{R}^{\Gamma_K}$ whose values all have countable support.

Let $\Gamma = \mathcal{A} \sqcup \bigsqcup_{K \in \mathcal{A}} \Gamma_K$, and define $g_0 : X \to \mathbb{R}^\Gamma$ by assigning to $x \in K$ the value $1$ on the coordinate $K \in \mathcal{A}$, the value $e_K(x)(\gamma)$ on $(K, \gamma)$, and $0$ on all other coordinates. Because the sets $K \in \mathcal{A}$ form a clopen partition of $X$, the map $g_0$ is continuous, injective, and an embedding (with every image having countable support), so it lifts to an embedding $g : X \to \Sigma(\Gamma)$ into the Hausdorff subspace $\Sigma(\Gamma) \subseteq \mathbb{R}^\Gamma$ of functions with countable support.

Write $p(x) \in \mathcal{A}$ for the unique piece containing $x$, and equip $\mathcal{A}$ with the discrete topology. The map $\Phi(x) = (p(x), g(x))$ from $X$ to $\mathcal{A} \times \Sigma(\Gamma)$ is continuous, injective, and a closed map (for any closed $C \subseteq X$ and any $(K, y) \notin \Phi(C)$, the set $g(C \cap K)$ is compact hence closed in the Hausdorff space $\Sigma(\Gamma)$, so $\{K\} \times (\Sigma(\Gamma) \setminus g(C \cap K))$ is an open neighbourhood of $(K, y)$ disjoint from $\Phi(C)$). Thus $\Phi$ is a closed embedding.
The discrete factor is [proximal](pseudometrizable-implies-proximal.md), as is the
[$\Sigma$-product](sigma-products-proximal.md), so their
[product is proximal](product-proximal.md). On a closed subspace, restrict the
winning strategy's entourages to the subspace. Each play is legal in the ambient
space, an empty intersection stays empty, and any limit of the play lies in the
closed subspace. This gives a winning strategy on $\Phi(X)$. $\blacksquare$
