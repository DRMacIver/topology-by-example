---
name: Every punctured remainder is nonnormal under CH
kind: general
status: lean
axioms: [ch]
lean: TopologyByExample.StoneCechRemainder.not_normalSpace_puncture_of_ch
references:
  - {source: van-mill-1986-puncture, locator: 'Theorem and proof, pp. 81–83'}
concerns:
  spaces: [stone-cech-remainder, weak-p-point-deletion, deleted-ordinal-square]
  properties: [normal]
---
## Statement

Assume the [continuum hypothesis](../axioms/ch.md). For every $p \in \mathbb{N}^*$, the punctured remainder $\mathbb{N}^* \setminus \{p\}$ is not [normal](../properties/normal.md).

## Proof

*Constructing a P-point with a nonnormal puncture.* Let
$$K = [0, \omega_1] \times [0, \omega_1], \qquad q = (\omega_1, \omega_1).$$
The space $K$ is compact Hausdorff, zero-dimensional, and of weight at most $\mathfrak{c}$. The point $q$ is a nonisolated [P-point](ch-p-point-homogeneity.md) of $K$, because countably many countable ordinals have a common upper bound below $\omega_1$. Moreover, the [deleted ordinal square](../spaces/deleted-ordinal-square/index.md) $K \setminus \{q\}$ is not normal.

We construct a continuous surjection $f : \mathbb{N}^* \to K$ whose fibre $f^{-1}(\{q\})$ has empty interior. Under CH, enumerate all clopen sets of $K$ and all nonempty clopen sets of $\mathbb{N}^*$ in order type $\omega_1$. By transfinite recursion on $\alpha < \omega_1$, we build an increasing family of countable correspondences matching clopen subsets of $K$ with clopen subsets of $\mathbb{N}^*$ while preserving all finite Boolean combinations (a finite intersection of matched clopen sets and their complements is nonempty in $K$ if and only if the corresponding intersection is nonempty in $\mathbb{N}^*$).

At each successor stage, we first add the next clopen set of $K$ to the correspondence using the countable extension step from the [Parovičenko characterisation](parovicenko-characterization.md). Second, given the next nonempty clopen set $B \subseteq \mathbb{N}^*$, we add a matched pair $(U, V)$ such that $q \notin U$ and $V \cap B \ne \emptyset$ as follows.

Pick $y \in B$. By compactness of $K$ and preservation of finite Boolean combinations, the set $M_K \subseteq K$ of points sharing $y$'s membership in all previously matched clopen sets is nonempty. We may pick $x \in M_K \setminus \{q\}$: if $q \in M_K$, then $M_K$ is a countable intersection of neighbourhoods of the nonisolated P-point $q$, hence a neighbourhood of $q$, and therefore contains another point. Choose a clopen set $U \subseteq K$ with $x \in U$ and $q \notin U$.

Let $M_{\mathbb{N}^*} \subseteq \mathbb{N}^*$ be the set of points sharing $y$'s membership in all previously matched clopen sets. Then $M_{\mathbb{N}^*} \cap B$ is a nonempty $G_\delta$ subset of $\mathbb{N}^*$, so it has nonempty interior; choose a point $z$ in its interior. Let $V \subseteq \mathbb{N}^*$ be a clopen partner for $U$ produced by the ordinary extension step. If $z \in V$, then $V \cap B \ne \emptyset$ already. Otherwise, since $\mathbb{N}^*$ has no isolated points, choose a clopen neighbourhood $D$ of $z$ contained in $(M_{\mathbb{N}^*} \cap B) \setminus V$ such that $(M_{\mathbb{N}^*} \cap B) \setminus (V \cup D)$ still contains a point $z'$, and replace $V$ by $V' = V \cup D$. Every finite Boolean combination meeting $D$ is realised by $x \in U$, and any combination whose part outside $V$ lay inside $D$ still contains $z'$ outside $V'$; thus all finite Boolean combinations are preserved and $z \in V' \cap B$.

At limit stages take unions; every proper initial segment of $\omega_1$ is countable, so the extension steps remain applicable. The final correspondence matches every clopen set of $K$ with a clopen set of $\mathbb{N}^*$ while preserving all finite Boolean combinations. By compactness and zero-dimensional Hausdorffness, this induces a continuous surjection $f : \mathbb{N}^* \to K$. Because every nonempty clopen set $B \subseteq \mathbb{N}^*$ meets some $f^{-1}(U)$ with $q \notin U$, the closed fibre $F = f^{-1}(\{q\})$ has empty interior.

*Collapsing the fibre and reducing to an arbitrary point.* Since $f$ is a closed continuous surjection and $q$ is a P-point of $K$, the nonempty closed nowhere dense set $F$ is a [P-set](ch-p-set-collapse.md) of $\mathbb{N}^*$. By the [P-set collapse theorem](ch-p-set-collapse.md), collapsing $F$ to a point $\infty$ produces a space $Q \cong \mathbb{N}^*$ in which $\infty$ is a P-point and $Q \setminus \{\infty\} \cong \mathbb{N}^* \setminus F$. The restriction $\mathbb{N}^* \setminus F \to K \setminus \{q\}$ is a closed continuous surjection: any closed subset $E$ of $\mathbb{N}^* \setminus F$ has the form $C \setminus F$ with $C \subseteq \mathbb{N}^*$ closed, and its image $f(C) \setminus \{q\}$ is closed in $K \setminus \{q\}$. Since normality is preserved by closed continuous surjections (given disjoint closed subsets of the target, separate their closed preimages by disjoint open sets $G, H$ and take the open sets of points whose entire fibres lie in $G$ or $H$) and $K \setminus \{q\}$ is not normal, $\mathbb{N}^* \setminus F$ is not normal.

Thus there is a P-point of $\mathbb{N}^*$ whose puncture is not normal, and by [P-point homogeneity](ch-p-point-homogeneity.md) the puncture at every P-point of $\mathbb{N}^*$ is not normal. Finally, for an arbitrary $p \in \mathbb{N}^*$, the [closed-copy theorem](ch-closed-p-point-copy.md) gives a closed subspace $L \subseteq \mathbb{N}^*$ containing $p$ such that $L \cong \mathbb{N}^*$ and $p$ is a P-point of $L$. Then $L \setminus \{p\}$ is a nonnormal closed subspace of $\mathbb{N}^* \setminus \{p\}$, so $\mathbb{N}^* \setminus \{p\}$ is not normal. $\blacksquare$
