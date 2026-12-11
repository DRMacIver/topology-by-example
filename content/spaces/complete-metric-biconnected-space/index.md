---
name: Complete metric dispersion-free biconnected space
aliases: []
construction: base
requires: [ch]
conditions:
  - condition: nonempty
    status: lean
    lean: instance
    lean_proof: TopologyByExample.CompleteMetricBiconnected.nonempty required_pos_ch
  - condition: nontrivial
    status: lean
    lean: instance
    lean_proof: TopologyByExample.CompleteMetricBiconnected.nontrivial required_pos_ch
lean:
  type: TopologyByExample.CompleteMetricBiconnected.Space required_pos_ch
  module: TopologyByExample.Spaces.CompleteMetricBiconnectedProfile
forms:
  subject: the complete metric dispersion-free biconnected space
references:
  - {source: lipham-2016-dissertation, locator: "Section 2.2, Question 1, p. 22", note: "poses the existence question without assuming separability"}
  - {source: miller-1937-biconnected, locator: "Theorem 8, p. 128", note: "the planar biconnected construction adapted in the carrier"}
  - {source: dijkstra-lipham-2021, locator: "Section 5.1", note: "the strip construction adapted for the attached pieces"}
---
## Definition

Assume the [continuum hypothesis](../../axioms/ch.md). The construction proceeds in two stages: first a modified Miller-type planar carrier $M$ containing compact Cantor witnesses for every non-constant colouring of its countable dense core, and second a complete metric amalgam of totally disconnected Polish pieces fibred over $M$.

*Stage 1: the planar carrier $M$.* Embed the [bucket-handle continuum](../bucket-handle/index.md) as a compact planar indecomposable continuum $K \subseteq \mathbb{R}^2$ whose intersection with $[0, 1] \times [-1, 1]$ is the vertical Cantor strip $C \times [-1, 1]$, where $C \subseteq [0, 1]$ is the middle-thirds Cantor set, closed above $y = 1$ and below $y = -1$ by concentric polygonal arches. Fix a countable dense subset $D \subseteq K$ whose points lie in pairwise distinct composants of $K$. Under the continuum hypothesis, enumerate all good planar separators $(B_\alpha)_{\alpha < \omega_1}$ disjoint from $D$, all good traces $(\delta_\alpha)_{\alpha < \omega_1}$ in $D$, and all pairs $(P_\alpha, \chi_\alpha)_{\alpha < \omega_1}$ consisting of a finite subset $P_\alpha \subseteq D$ and a non-constant colouring $\chi_\alpha : D \to \{0, 1\}$ that takes both values on $D \setminus P_\alpha$.

By transfinite recursion on $\alpha < \omega_1$, build a point $p_\alpha \in B_\alpha \cap K$, a separating local curve $J_\alpha$ for $\delta_\alpha$, and a Cantor set $C_\alpha \subseteq K$ such that:

1. $D \cap C_\alpha$ is dense in $C_\alpha$, disjoint from $P_\alpha$, and contains two disjoint sequences converging to a common limit point in $C_\alpha \setminus D$ on which $\chi_\alpha$ takes the two values $0$ and $1$;
2. each $C_\alpha$ is composant-independent (distinct points of $C_\alpha$ lie in distinct composants of $K$), and its composant saturation is meagre and $F_\sigma$ in $K$;
3. at every stage $\alpha$, the new point $p_\alpha$ and the new Cantor set $C_\alpha \setminus D$ lie outside all earlier local curves $J_\beta$ and outside the composants of all earlier points $p_\beta$ and earlier Cantor sets $C_\beta$ ($\beta < \alpha$), while $J_\alpha$ avoids all points $p_\beta$ and all points of $C_\beta \setminus D$ ($\beta \le \alpha$) as well as $D \setminus \delta_\alpha$.

The relative Cantor extension is carried out by a fusion construction inside $K$, and compact graph avoidance allows each local curve $J_\alpha$ to stay disjoint from the countably many earlier Cantor sets $C_\beta \setminus D$. Let
$$M = D \cup \bigcup_{\alpha < \omega_1} \bigl(\{p_\alpha\} \cup C_\alpha\bigr),$$
equipped with the bounded metric $d_M(x, y) = \min(1, \|x - y\|)$ inherited from $\mathbb{R}^2$. Because every nondegenerate connected subset of $M$ is dense in $K$ and every local curve $J_\alpha$ separates $K$ with trace in $\delta_\alpha$, any two nondegenerate connected subsets of $M$ intersect at a point of the countable core $D$.

*Stage 2: thinned Polish pieces and the complete metric amalgam.* Fix an explicit Cantor-indexed strip in $C \times \mathbb{R}$ obtained by enumerating distinct Cantor coordinates $(b_j)_{j \in \mathbb{N}}$ with a dense subsequence for every rational height $q_m$, setting $w_j = 2^{-j}/64$, forming the continuous strictly increasing tilt
$$g(c) = \sum_{j=0}^{\infty} w_j \bigl(\sqrt{\max(c - b_j, 0)} - \sqrt{\max(b_j - c, 0)}\bigr),$$
and applying the completed height transformation
$$F(c, t) = t + \sum_{j=0}^{\infty} w_j \frac{t - z_{j,2}}{|c - b_j| + |t - z_{j,2}|}, \qquad z_j = (b_j, q_{m(j)} + g(b_j)),$$
whose singular summand splits at each centre into lower and upper limits $-w_j$ and $w_j$. Restricting the completion to the graphs $t = q_m + g(c)$ produces compact, pairwise disjoint rows with dense vertical union and oriented jump limits at every centre. Thinning along a residual set yields a completely metrizable, totally disconnected Polish seed $S$ equipped with a countable closed discrete set of *ports* and a continuous projection onto a Cantor set that maps the ports injectively onto a dense subset with singleton fibres over the port images, such that after deleting any finite set of non-port points every clopen subset of the punctured seed is detected on the surviving ports, and for any non-constant two-colouring of the ports witnessing a two-colour limit there is a Cantor homeomorphism parametrising $S$ so that no clopen partition agrees with that colouring on the ports.

For each stage witness $(C_\alpha, P_\alpha, \chi_\alpha)$ choose such an obstructing parametrisation $Q$ of the thinned seed over $C_\alpha$, and repeat each parametrized piece over $\mathbb{R}$, forming an uncountable index family $I$. On each piece $Y_i$, bound the inherited carrier metric by $1$, combine a continuous real function separating its closed discrete ports by at least $1$ with a compatible complete metric and the carrier coordinate distance, truncate at $1$ so distinct ports lie at distance exactly $1$, and adjoin all remaining points of $D$ as isolated points at unit distance. Every piece $Y_i$ then contains the countable unit-discrete core $(D, \rho)$ (with $\rho(d, e) = 1$ for $d \neq e$) isometrically as a closed subset, and carries a $1$-Lipschitz map $\pi_i : Y_i \to M$ extending the inclusion $D \hookrightarrow M$ with singleton fibres over $D$.

The **complete metric dispersion-free biconnected space** $X$ is the metric amalgam of the family $(Y_i)_{i \in I}$ along the common isometric core $D$: take the quotient of $\bigsqcup_{i \in I} Y_i$ identifying all copies of each $d \in D$, equipped with the shortest-path metric where points in the same piece $Y_i$ keep their piece distance and points $x \in Y_i$, $y \in Y_j$ in distinct pieces have distance
$$d(x, y) = \inf_{u, v \in D} \bigl(d_{Y_i}(x, u) + \rho(u, v) + d_{Y_j}(v, y)\bigr).$$

## Description

Under the [continuum hypothesis](../../axioms/ch.md), this space is a nontrivial [completely metrizable](completely-metrizable.md), [biconnected](biconnected.md) space that [has no dispersion point](has-dispersion-point.md) and is [not separable](separable.md); indeed, the complement of every finite subset of $X$ remains connected.

Because it is completely metrizable, it is [metrizable](../../theorems/completely-metrizable-implies-metrizable.md), hence Hausdorff, [perfectly normal](../../theorems/metrizable-implies-perfectly-normal.md), [countably paracompact](../../theorems/perfectly-normal-implies-countably-paracompact.md), and [countably metacompact](../../theorems/countably-paracompact-implies-countably-metacompact.md). Being biconnected and Hausdorff, it is [connected](../../theorems/biconnected-implies-connected.md) and [totally path disconnected](../../theorems/biconnected-t2-implies-totally-path-disconnected.md). Because it is nontrivial, biconnected, and Hausdorff, it is not locally connected (by [biconnected Hausdorff locally connected spaces have at most one point](../../theorems/biconnected-t2-locally-connected-implies-subsingleton.md)), not path connected, and not strongly connected (by [strongly connected functionally Hausdorff spaces have at most one point](../../theorems/strongly-connected-functionally-hausdorff-implies-subsingleton.md)).
