---
name: Miller attachment of the countable power of the Franklin–Rajagopalan space
aliases: []
construction: base
requires: [ch]
conditions:
  - condition: nonempty
    status: lean
    lean: instance
    lean_proof: TopologyByExample.S2MillerRefinements.MillerFranklinPower.nonempty required_pos_ch
  - condition: nontrivial
    status: lean
    lean: instance
    lean_proof: TopologyByExample.S2MillerRefinements.MillerFranklinPower.nontrivial required_pos_ch
lean:
  type: TopologyByExample.S2MillerRefinements.MillerFranklinPower required_pos_ch
  module: TopologyByExample.Spaces.MillerAttachmentSpaces
forms:
  subject: the Miller attachment of the countable power of the Franklin–Rajagopalan space
references:
  - source: steen-seebach-2e
    locator: Example 131, pp. 148–150
    note: source for Miller's biconnected set used in the attachment
---
## Definition

Assume the [continuum hypothesis](../../axioms/ch.md). Let $M$ be [Miller's biconnected set](../miller-biconnected-set/index.md) with its Euclidean metric $d$, fix a point $p_0 \in M$ outside the countable dense seed $\Delta_0$, and set $M^{\circ} = M \setminus \{p_0\}$. Choose $q_0 \in M^{\circ}$, put $d_0 = d(p_0, q_0) > 0$, and for each $j \in \mathbb{N}$ pick a centre $c_j$ and radius $r_j > 0$ with $\overline{B}_M(c_j, 2 r_j) \subseteq A_j = \{z \in M^{\circ} : \frac{d_0}{2j + 4} < d(z, p_0) < \frac{d_0}{2j + 3}\}$.

Let $D$ be the [countable power of the Franklin–Rajagopalan space](../franklin-rajagopalan-power/index.md), which is Hausdorff, separable, sequentially compact (hence countably compact and countably metacompact), totally disconnected, [normal](../franklin-rajagopalan-power/normal.md), and [not completely normal](../franklin-rajagopalan-power/completely-normal.md). Fix a dense sequence $(d_n)_{n \in \mathbb{N}}$ in $D$ and index the annuli by Cantor pairs $\langle n, k \rangle$.

The **Miller attachment of the countable power of the Franklin–Rajagopalan space** is the disjoint union $X = M^{\circ} \sqcup D$, where $W \subseteq X$ is open if and only if $W \cap M^{\circ}$ is open in $M^{\circ}$ and every $x \in W \cap D$ admits an open neighbourhood $U \subseteq D$, a radius $\varepsilon > 0$, and a function $s : \mathbb{N}^2 \to (0, 1]$ such that the collar
$$C(U, \varepsilon, s) = U \cup \bigcup_{\substack{n, k \in \mathbb{N} \\ d_n \in U \\ d(c_{\langle n, k \rangle}, p_0) < \varepsilon}} B_M\bigl(c_{\langle n, k \rangle},\, s(n, k)\, r_{\langle n, k \rangle}\bigr)$$
is contained in $W$.

## Description

Under the [continuum hypothesis](../../axioms/ch.md), the Miller attachment of the countable power of the Franklin–Rajagopalan space is [Hausdorff](t2.md), [normal](normal.md), [biconnected](biconnected.md), [dispersion-free](has-dispersion-point.md), and [countably metacompact](countably-metacompact.md), yet [not completely normal](completely-normal.md).

Because it is normal and Hausdorff, it is completely regular, regular, functionally Hausdorff, and Urysohn. Being nontrivial, biconnected, and functionally Hausdorff, it is [connected](../../theorems/biconnected-implies-connected.md), [totally path disconnected](../../theorems/biconnected-t2-implies-totally-path-disconnected.md), not path connected, not locally connected (by [biconnected Hausdorff locally connected spaces have at most one point](../../theorems/biconnected-t2-locally-connected-implies-subsingleton.md)), and not strongly connected (by [strongly connected functionally Hausdorff spaces have at most one point](../../theorems/strongly-connected-functionally-hausdorff-implies-subsingleton.md)). Because it is not completely normal, it is neither perfectly normal nor metrizable.
