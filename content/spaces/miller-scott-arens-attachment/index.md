---
name: Miller attachment of Scott's modified Arens square
aliases: []
construction: base
requires: [ch]
conditions:
  - condition: nonempty
    status: lean
    lean: instance
    lean_proof: TopologyByExample.S2MillerRefinements.MillerScottArens.nonempty required_pos_ch
  - condition: nontrivial
    status: lean
    lean: instance
    lean_proof: TopologyByExample.S2MillerRefinements.MillerScottArens.nontrivial required_pos_ch
lean:
  type: TopologyByExample.S2MillerRefinements.MillerScottArens required_pos_ch
  module: TopologyByExample.Spaces.MillerAttachmentSpaces
forms:
  subject: the Miller attachment of Scott's modified Arens square
references:
  - source: steen-seebach-2e
    locator: Example 131, pp. 148–150
    note: source for Miller's biconnected set used in the attachment
---
## Definition

Assume the [continuum hypothesis](../../axioms/ch.md). Let $M$ be [Miller's biconnected set](../miller-biconnected-set/index.md) with its Euclidean metric $d$, fix a point $p_0 \in M$ outside the countable dense seed $\Delta_0$, and set $M^{\circ} = M \setminus \{p_0\}$. Choose $q_0 \in M^{\circ}$, set $d_0 = d(p_0, q_0) > 0$, and for each $j \in \mathbb{N}$ choose a centre $c_j$ and radius $r_j > 0$ with $\overline{B}_M(c_j, 2 r_j) \subseteq A_j = \{z \in M^{\circ} : \frac{d_0}{2j + 4} < d(z, p_0) < \frac{d_0}{2j + 3}\}$.

Let $D$ be [Scott's modified Arens square](../scott-arens-square/index.md), which is countable (hence separable), Urysohn, totally disconnected, not functionally Hausdorff, and not regular. Fix a surjection $(d_n)_{n \in \mathbb{N}}$ from $\mathbb{N}$ onto $D$ and index the annuli by Cantor pairs $\langle n, k \rangle$.

The **Miller attachment of Scott's modified Arens square** is the disjoint union $X = M^{\circ} \sqcup D$, where $W \subseteq X$ is open if and only if $W \cap M^{\circ}$ is open in $M^{\circ}$ and every $x \in W \cap D$ admits an open neighbourhood $U \subseteq D$, a radius $\varepsilon > 0$, and a function $s : \mathbb{N}^2 \to (0, 1]$ such that the collar
$$C(U, \varepsilon, s) = U \cup \bigcup_{\substack{n, k \in \mathbb{N} \\ d_n \in U \\ d(c_{\langle n, k \rangle}, p_0) < \varepsilon}} B_M\bigl(c_{\langle n, k \rangle},\, s(n, k)\, r_{\langle n, k \rangle}\bigr)$$
is contained in $W$.

## Description

Under the [continuum hypothesis](../../axioms/ch.md), the Miller attachment of Scott's modified Arens square is [Urysohn](urysohn.md), [biconnected](biconnected.md), [dispersion-free](has-dispersion-point.md), [not strongly connected](strongly-connected.md), and [countably metacompact](countably-metacompact.md), yet [not functionally Hausdorff](functionally-hausdorff.md) and [not regular](regular.md).

Because it is Urysohn, it is Hausdorff. Being nontrivial, biconnected, and Hausdorff, it is [connected](../../theorems/biconnected-implies-connected.md), [totally path disconnected](../../theorems/biconnected-t2-implies-totally-path-disconnected.md), not path connected, and not locally connected (by [biconnected Hausdorff locally connected spaces have at most one point](../../theorems/biconnected-t2-locally-connected-implies-subsingleton.md)). Because it is not regular and not functionally Hausdorff, it is neither completely regular, normal, completely normal, perfectly normal, nor metrizable.
