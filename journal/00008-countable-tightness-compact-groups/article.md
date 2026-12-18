Every compact Hausdorff topological group of countable tightness is metrizable. Once a compact group is non-metrizable, therefore, its own topology cannot be countably tight—let alone sequential or Fréchet–Urysohn. A natural question, raised repeatedly by A. V. Arhangel'skii and M. G. Tkachenko, is whether one can always recover good convergence properties on a *dense* part of the group:

- Does every compact Hausdorff topological group contain a dense Fréchet–Urysohn subspace (Arhangel'skii, *Recent Progress in General Topology II*, 2002, Problem 10.21(b)), or at least a dense sequential or countably tight subspace (Arhangel'skii–Tkachenko, *Topological Groups and Related Structures*, 2008, Problems 4.1.1 and 4.1.2)?
- More strongly, does every compact Hausdorff topological group contain a dense *subgroup* of countable tightness, or a dense sequential subgroup (Arhangel'skii–Tkachenko, Problems 4.1.4, 9.8.1, and 9.8.2)?

### A sharp dichotomy in ZFC

In this paper we show that the answers to these two families of questions diverge completely in $\mathsf{ZFC}$:

1. **Positive theorem (dense subspaces).** Every compact Hausdorff topological group $G$ contains a dense, zero-dimensional, $\sigma$-compact, Fréchet–Urysohn subspace. Since every Fréchet–Urysohn space is sequential and every sequential space has countable tightness, this simultaneously settles the Fréchet–Urysohn, sequential, and countable-tightness subspace questions in the affirmative.
2. **Negative theorem (dense subgroups).** There exists a compact Hausdorff topological group $G$—a $2$-step nilpotent central extension of elementary abelian $2$-groups indexed by a set of cardinality greater than $\mathfrak{c}$—in which *no* dense subgroup has countable tightness. In particular, $G$ has no dense sequential subgroup and no dense countably compact subgroup of countable tightness.

### How the two arguments work

**Building a dense Fréchet–Urysohn subspace.** Every continuous real-valued function $f : G \to \mathbb{R}$ defines a closed normal subgroup $N_f = \{g \in G : f(agb) = f(ab) \text{ for all } a, b \in G\}$ whose quotient $M_f = G / N_f$ is a compact metrizable group, and Urysohn's lemma ensures that these quotients separate the points of $G$. Well-ordering the quotients $(q_i : G \to M_i)_{i \in I}$, we examine at each stage $i$ the *layer* $L_i \subseteq M_i$ obtained as the image under $q_i$ of the joint kernel of all earlier homomorphisms $q_j$ ($j < i$). Each $L_i$ is compact metrizable, so we may pick a countable dense subset $D_i \subseteq L_i$ containing $1$.

The finite-support product $P = \Sigma_{\mathrm{fin}}(D_i, 1)$ is zero-dimensional, $\sigma$-compact (hence Lindelöf), and Fréchet–Urysohn. Using a zero-dimensional Lindelöf continuous selection theorem—proved directly from countable clopen refinements and uniform convergence of $2^{-n}$-approximations—we construct by transfinite recursion a triangular system of continuous sections $s_i : P \to M_i$ depending only on coordinates strictly before $i$, together with a map $f : P \to G$ satisfying

$$
q_i(f(p)) \;=\; s_i(\tau_i(p)) \cdot p_i \qquad (p \in P,\; i \in I),
$$

where $\tau_i(p)$ truncates $p$ to coordinates $< i$. The triangular equations allow each coordinate $p_i$ to be recovered continuously by transfinite induction from $f(p)$, proving that $f$ is a topological embedding. Density follows by varying one parameter $p_i \in D_i$ at a time to fill out each compact layer $L_i$ inside the closure $\overline{f(P)}$, and then passing to all coordinates by compactness.

**Obstructing dense countably tight subgroups.** Fix an index set $I$ with $|I| > \mathfrak{c}$, and form the central extension $G = B \times Z$ where $B = \mathbb{Z}_2^I \times \mathbb{Z}_2^I \times \mathbb{Z}_2$ and $Z = \mathbb{Z}_2^{I \times I}$ is the space of $I \times I$ binary matrices, with multiplication twisted by the bilinear cocycle

$$
\omega\bigl((x, y, a), (x', y', a')\bigr)_{i,j} \;=\; x_i y'_j + a a' \delta_{i,j}.
$$

Every element $g = ((x, y, a), z) \in G$ has central square $g^2 = (0, x \otimes y + a \Delta)$, where $\Delta$ is the identity matrix. Now let $H \le G$ be any dense subgroup, and let $A \subseteq H$ be the subgroup of central elements of $H$ whose matrix has only finitely many distinct rows. Elements of $H$ with $a = 0$ square into rank-one matrices in $A$, so by continuity of squaring and density of $H$, the closure of $A$ contains all rank-one matrices—hence all finite sums of single rows, and by taking limits, the entire center $\{0\} \times Z$.

On the other hand, density of $H$ supplies an element $g = ((x, y, 1), z) \in H$ with $a = 1$, whose square $p = g^2 = (0, x \otimes y + \Delta)$ lies in $H \cap \overline{A}$. Yet for any countable subset $D \subseteq A$, each matrix in $D$ has only finitely many distinct rows, so the combined signature recording $x_i \in \mathbb{Z}_2$ and the row labels of $i$ across all matrices in $D$ takes at most $2 \cdot \aleph_0^{\aleph_0} = \mathfrak{c} < |I|$ values. Two distinct indices $i \neq j$ therefore share both $x_i = x_j$ and identical $i$-th and $j$-th rows in every matrix of $D$, hence also throughout $\overline{D}$. In $p = g^2$, however, the diagonal term $\Delta$ makes the $(i, i)$ and $(j, i)$ entries differ, so $p \notin \overline{D}$. Thus no dense subgroup of $G$ has countable tightness.
