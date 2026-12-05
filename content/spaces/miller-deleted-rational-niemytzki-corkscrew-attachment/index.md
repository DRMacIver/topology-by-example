---
name: Miller attachment of the deleted rational Niemytzki corkscrew
aliases: []
construction: base
requires: [ch]
conditions:
  - condition: nonempty
    status: lean
    lean: instance
    lean_proof: TopologyByExample.S2MillerRefinements.MillerDeletedRatNiemytzki.nonempty required_pos_ch
  - condition: nontrivial
    status: lean
    lean: instance
    lean_proof: TopologyByExample.S2MillerRefinements.MillerDeletedRatNiemytzki.nontrivial required_pos_ch
lean:
  type: TopologyByExample.S2MillerRefinements.MillerDeletedRatNiemytzki required_pos_ch
  module: TopologyByExample.Spaces.MillerCorkscrewAttachments
forms:
  subject: the Miller attachment of the deleted rational Niemytzki corkscrew
references:
  - source: steen-seebach-2e
    locator: Example 82, pp. 100–103; Example 131, pp. 148–150
    note: sources for the Niemytzki plane and Miller's biconnected set
---
## Definition

Assume the [continuum hypothesis](../../axioms/ch.md). Let $P$ be the subspace of the [Niemytzki plane](../niemytzki-plane/index.md) consisting of the entire real axis $\mathbb{R} \times \{0\}$ together with all rational points $\mathbb{Q} \times (\mathbb{Q} \cap (0, \infty))$ in the open upper half-plane. Fix a Bernstein subset $B \subseteq \mathbb{R}$ (so neither $B$ nor $\mathbb{R} \setminus B$ contains an uncountable closed subset of $\mathbb{R}$), and let $H = B \times \{0\}$ and $K = (\mathbb{R} \setminus B) \times \{0\}$ be the corresponding disjoint closed subsets of $P$.

Form the double Jones corkscrew $C(P, H, K)$ on $\mathbb{Z} \times P$ together with two ideal points $a^-$ and $a^+$: identify $(2k, h)$ with $(2k + 1, h)$ for $h \in H$ and $(2k - 1, w)$ with $(2k, w)$ for $w \in K$, equip the union of layers with the quotient topology, give $a^-$ basic neighbourhoods containing all layers with index $n \le -N$, and give $a^+$ basic neighbourhoods containing all layers with index $n \ge N$. Let $D = C(P, H, K) \setminus \{a^-\}$ be the *deleted rational Niemytzki corkscrew*, obtained by removing the negative ideal point $a^-$. Because $P$ is separable, regular, Hausdorff, and countably metacompact, $D$ is separable, regular, Hausdorff, totally disconnected, functionally Hausdorff, and countably metacompact, yet not completely regular.

Now let $M$ be [Miller's biconnected set](../miller-biconnected-set/index.md) with its Euclidean metric $d$, fix a point $p_0 \in M$ outside the countable dense seed $\Delta_0$, and set $M^{\circ} = M \setminus \{p_0\}$. Choose $q_0 \in M^{\circ}$, set $d_0 = d(p_0, q_0) > 0$, and for each $j \in \mathbb{N}$ choose a centre $c_j$ and radius $r_j > 0$ with $\overline{B}_M(c_j, 2 r_j) \subseteq A_j = \{z \in M^{\circ} : \frac{d_0}{2j + 4} < d(z, p_0) < \frac{d_0}{2j + 3}\}$. Fix a dense sequence $(d_n)_{n \in \mathbb{N}}$ in $D$ and index the annuli by Cantor pairs $\langle n, k \rangle$.

The **Miller attachment of the deleted rational Niemytzki corkscrew** is the disjoint union $X = M^{\circ} \sqcup D$, where $W \subseteq X$ is open if and only if $W \cap M^{\circ}$ is open in $M^{\circ}$ and every $x \in W \cap D$ admits an open neighbourhood $U \subseteq D$, a radius $\varepsilon > 0$, and a function $s : \mathbb{N}^2 \to (0, 1]$ such that the collar
$$C(U, \varepsilon, s) = U \cup \bigcup_{\substack{n, k \in \mathbb{N} \\ d_n \in U \\ d(c_{\langle n, k \rangle}, p_0) < \varepsilon}} B_M\bigl(c_{\langle n, k \rangle},\, s(n, k)\, r_{\langle n, k \rangle}\bigr)$$
is contained in $W$.

## Description

Under the [continuum hypothesis](../../axioms/ch.md), the Miller attachment of the deleted rational Niemytzki corkscrew is [Hausdorff](t2.md), [regular](regular.md), [functionally Hausdorff](functionally-hausdorff.md), [biconnected](biconnected.md), [dispersion-free](has-dispersion-point.md), and [countably metacompact](countably-metacompact.md), yet [not completely regular](completely-regular.md).

Because it is regular and Hausdorff, it is Urysohn. Being nontrivial, biconnected, and functionally Hausdorff, it is [connected](../../theorems/biconnected-implies-connected.md), [totally path disconnected](../../theorems/biconnected-t2-implies-totally-path-disconnected.md), not path connected, not locally connected (by [biconnected Hausdorff locally connected spaces have at most one point](../../theorems/biconnected-t2-locally-connected-implies-subsingleton.md)), and not strongly connected (by [strongly connected functionally Hausdorff spaces have at most one point](../../theorems/strongly-connected-functionally-hausdorff-implies-subsingleton.md)). Because it is not completely regular, it is neither normal, completely normal, perfectly normal, nor metrizable.
