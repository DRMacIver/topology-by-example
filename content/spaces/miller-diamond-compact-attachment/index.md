---
name: Miller attachment of the diamond scattered compactification
aliases: []
construction: base
requires: [diamond]
conditions:
  - condition: nonempty
    status: lean
    lean: instance
    lean_proof: TopologyByExample.S2MillerRefinements.MillerDiamondCompact.nonempty required_pos_diamond
  - condition: nontrivial
    status: lean
    lean: instance
    lean_proof: TopologyByExample.S2MillerRefinements.MillerDiamondCompact.nontrivial required_pos_diamond
lean:
  type: TopologyByExample.S2MillerRefinements.MillerDiamondCompact required_pos_diamond
  module: TopologyByExample.Spaces.MillerDiamondCompactAttachment
forms:
  subject: the Miller attachment of the diamond scattered compactification
references:
  - source: steen-seebach-2e
    locator: Example 131, pp. 148–150
    note: source for Miller's biconnected set used in the attachment
---
## Definition

Assume [the diamond principle](../../axioms/diamond.md), which implies the [continuum hypothesis](../../axioms/ch.md).

First construct a locally compact, Hausdorff, separable, scattered, perfectly normal, noncompact space $Y$ by transfinite recursion on $\omega_1$. Fix a bijection $e : \omega_1 \to [0, 1]$ and a diamond sequence $(g_\alpha)_{\alpha < \omega_1}$ on the set $P = \{(\alpha, \xi, n) \in \omega_1 \times \omega_1 \times \mathbb{N} : \xi \le \alpha\}$ such that $g_\alpha \subseteq P_{<\alpha} = \{p \in P : p_1 < \alpha\}$ and for every $S \subseteq P$ the set $\{\alpha < \omega_1 : g_\alpha = S \cap P_{<\alpha}\}$ is stationary in $\omega_1$. Define the projection $\rho(\alpha, \xi, n) = e(\xi) \in [0, 1]$. Recursively assign to each $p \in P$ with first coordinate $\alpha$ a decreasing sequence $(N(p, k))_{k \in \mathbb{N}}$ of pairwise disjoint clopen compact neighbourhoods in $P_{<\alpha} \cup \{p\}$ whose images under $\rho$ lie in the ball of radius $1/(k + 1)$ around $\rho(p)$, such that for every $\gamma \le \alpha$, whenever the closure of $g_\gamma$ in $P_{<\alpha}$ fails to be compact near $\rho(p)$, every $N(p, k)$ meets that closure. Taking the sets $N(p, k)$ as a neighbourhood base at $p$ gives a locally compact, Hausdorff, zero-dimensional, scattered, perfectly normal space $Y$ on $P$ in which every countable closed subset is compact and every open initial segment $P_{<\alpha}$ is countable. Because a stationary set of limit ordinals $\gamma_0$ satisfies $g_{\gamma_0} = P_{<\gamma_0}$ with $\{e(\xi) : \xi < \gamma_0\}$ dense in $[0, 1]$, transfinite persistence shows that the countable set $P_{<\gamma_0}$ is dense in $Y$, so $Y$ is separable. Let $D = Y \cup \{\infty\}$ be the one-point compactification of $Y$; it is compact, Hausdorff, separable, totally disconnected, and completely normal, while $\{\infty\}$ is not a $G_\delta$ set.

Now let $M$ be [Miller's biconnected set](../miller-biconnected-set/index.md) with its Euclidean metric $d$, fix a point $p_0 \in M$ outside the countable dense seed $\Delta_0$, and set $M^{\circ} = M \setminus \{p_0\}$. Choose $q_0 \in M^{\circ}$, set $d_0 = d(p_0, q_0) > 0$, and for each $j \in \mathbb{N}$ choose a centre $c_j$ and radius $r_j > 0$ with $\overline{B}_M(c_j, 2 r_j) \subseteq A_j = \{z \in M^{\circ} : \frac{d_0}{2j + 4} < d(z, p_0) < \frac{d_0}{2j + 3}\}$. Fix a dense sequence $(d_n)_{n \in \mathbb{N}}$ in $D$ and index the annuli by Cantor pairs $\langle n, k \rangle$.

The **Miller attachment of the diamond scattered compactification** is the disjoint union $X = M^{\circ} \sqcup D$, where $W \subseteq X$ is open if and only if $W \cap M^{\circ}$ is open in $M^{\circ}$ and every $x \in W \cap D$ admits an open neighbourhood $U \subseteq D$, a radius $\varepsilon > 0$, and a function $s : \mathbb{N}^2 \to (0, 1]$ such that the collar
$$C(U, \varepsilon, s) = U \cup \bigcup_{\substack{n, k \in \mathbb{N} \\ d_n \in U \\ d(c_{\langle n, k \rangle}, p_0) < \varepsilon}} B_M\bigl(c_{\langle n, k \rangle},\, s(n, k)\, r_{\langle n, k \rangle}\bigr)$$
is contained in $W$.

## Description

Under [the diamond principle](../../axioms/diamond.md), the Miller attachment of the diamond scattered compactification is [Hausdorff](t2.md), [completely normal](completely-normal.md), [biconnected](biconnected.md), [dispersion-free](has-dispersion-point.md), and [countably metacompact](countably-metacompact.md), yet [not perfectly normal](perfectly-normal.md).

Because it is completely normal and Hausdorff, it is normal, completely regular, regular, functionally Hausdorff, and Urysohn. Being nontrivial, biconnected, and functionally Hausdorff, it is [connected](../../theorems/biconnected-implies-connected.md), [totally path disconnected](../../theorems/biconnected-t2-implies-totally-path-disconnected.md), not path connected, not locally connected (by [biconnected Hausdorff locally connected spaces have at most one point](../../theorems/biconnected-t2-locally-connected-implies-subsingleton.md)), and not strongly connected (by [strongly connected functionally Hausdorff spaces have at most one point](../../theorems/strongly-connected-functionally-hausdorff-implies-subsingleton.md)). Because it is not perfectly normal, it is not metrizable (by [metrizable spaces are perfectly normal](../../theorems/metrizable-implies-perfectly-normal.md)).
