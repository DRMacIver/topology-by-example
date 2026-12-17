---
name: Miller attachment of the diamond scattered sum
aliases: []
construction: base
requires: [diamond]
conditions:
  - condition: nonempty
    status: lean
    lean: instance
    lean_proof: TopologyByExample.S2MillerRefinements.MillerDiamondSum.nonempty required_pos_diamond
  - condition: nontrivial
    status: lean
    lean: instance
    lean_proof: TopologyByExample.S2MillerRefinements.MillerDiamondSum.nontrivial required_pos_diamond
lean:
  type: TopologyByExample.S2MillerRefinements.MillerDiamondSum required_pos_diamond
  module: TopologyByExample.Spaces.HausdorffNormalCompactParacompactSpaces
forms:
  subject: the Miller attachment of the diamond scattered sum
references:
  - source: steen-seebach-2e
    locator: Example 131, pp. 148–150
    note: source for Miller's biconnected set used in the attachment
---
## Definition

Assume [the diamond principle](../../axioms/diamond.md), which implies the [continuum hypothesis](../../axioms/ch.md).

First construct the locally compact, Hausdorff, separable, scattered, perfectly normal, noncompact space $Y$ on $P = \{(\alpha, \xi, n) \in \omega_1 \times \omega_1 \times \mathbb{N} : \xi \le \alpha\}$ by transfinite recursion on $\omega_1$, exactly as in the [Miller attachment of the diamond scattered compactification](../miller-diamond-compact-attachment/index.md): fix a bijection $e : \omega_1 \to [0, 1]$, a diamond sequence $(g_\alpha)_{\alpha < \omega_1}$ on $P$ with $g_\alpha \subseteq P_{<\alpha} = \{p \in P : p_1 < \alpha\}$, and the projection $\rho(\alpha, \xi, n) = e(\xi)$, and assign to each $p \in P$ a decreasing local base $(N(p, k))_{k \in \mathbb{N}}$ of compact clopen sets in $P_{<\alpha} \cup \{p\}$ whose closures meet every $g_\gamma$ ($\gamma \le \alpha$) that is non-compact near $\rho(p)$ in $P_{<\alpha}$. Each initial segment $P_{<\alpha}$ is open and countable, and $Y$ is separable, totally disconnected, and perfectly normal. Let $K = Y \cup \{\infty\}$ be the one-point compactification of $Y$, and set
$$
D = K \sqcup Y,
$$
the disjoint sum of $K$ and $Y$. Then $D$ is Hausdorff, separable, totally disconnected, completely normal, and countably metacompact.

Now let $M$ be [Miller's biconnected set](../miller-biconnected-set/index.md) with its Euclidean metric $d$, fix a point $p_0 \in M$ outside the countable dense seed $\Delta_0$, and set $M^{\circ} = M \setminus \{p_0\}$. Choose $q_0 \in M^{\circ}$, set $d_0 = d(p_0, q_0) > 0$, and for each $j \in \mathbb{N}$ choose a centre $c_j$ and radius $r_j > 0$ with $\overline{B}_M(c_j, 2 r_j) \subseteq A_j = \{z \in M^{\circ} : \frac{d_0}{2j + 4} < d(z, p_0) < \frac{d_0}{2j + 3}\}$. Fix a dense sequence $(d_n)_{n \in \mathbb{N}}$ in $D$ and index the annuli by Cantor pairs $\langle n, k \rangle$.

The **Miller attachment of the diamond scattered sum** is the disjoint union $X = M^{\circ} \sqcup D$, where $W \subseteq X$ is open if and only if $W \cap M^{\circ}$ is open in $M^{\circ}$ and every $x \in W \cap D$ admits an open neighbourhood $U \subseteq D$, a radius $\varepsilon > 0$, and a scale $s \in (0, 1]$ such that the collar
$$
C(U, \varepsilon, s) = U \cup \bigcup_{\substack{n, k \in \mathbb{N} \\ d_n \in U}} \Bigl(B_M(p_0, \varepsilon) \cap B_M\bigl(c_{\langle n, k \rangle},\, s\, r_{\langle n, k \rangle}\bigr)\Bigr)
$$
is contained in $W$. This defines a topology in which $M^{\circ}$ is open and dense and $D$ (hence both $K$ and $Y$) embeds as a closed subspace.

## Description

Under [the diamond principle](../../axioms/diamond.md), the Miller attachment of the diamond scattered sum is [completely normal](completely-normal.md), [biconnected](biconnected.md), [dispersion-free](has-dispersion-point.md), and [countably metacompact](countably-metacompact.md), while it is [not perfectly normal](perfectly-normal.md) and [not paracompact](paracompact.md). Because it is not paracompact, it is not compact (since [compact spaces are paracompact](../../theorems/compact-implies-paracompact.md)) and infinite, hence T₁ (by [a biconnected space with no dispersion point that is not T₁ is finite](../../theorems/not-t1-biconnected-not-dispersion-implies-finite.md)) and Hausdorff. Being biconnected, Hausdorff, and nontrivial, it is [connected](../../theorems/biconnected-implies-connected.md), [totally path disconnected](../../theorems/biconnected-t2-implies-totally-path-disconnected.md), not locally connected (since [locally connected Hausdorff biconnected spaces have at most one point](../../theorems/biconnected-t2-locally-connected-implies-subsingleton.md)), and not strongly connected (since [strongly connected functionally Hausdorff spaces have at most one point](../../theorems/strongly-connected-functionally-hausdorff-implies-subsingleton.md)). Failing perfect normality, it is not metrizable (since [metrizable spaces are perfectly normal](../../theorems/metrizable-implies-perfectly-normal.md)).
