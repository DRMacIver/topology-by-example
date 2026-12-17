---
name: Miller attachment of the two-limit sequence and Mrówka–Isbell space
aliases: []
construction: base
requires: [ch]
conditions:
  - condition: nonempty
    status: lean
    lean: instance
    lean_proof: TopologyByExample.MillerTwoLimitMadPsi.nonempty required_pos_ch
  - condition: nontrivial
    status: lean
    lean: instance
    lean_proof: TopologyByExample.MillerTwoLimitMadPsi.nontrivial required_pos_ch
lean:
  type: TopologyByExample.MillerTwoLimitMadPsi required_pos_ch
  module: TopologyByExample.Spaces.NonHausdorffBiconnectedAndDispersion
forms:
  subject: the Miller attachment of the two-limit sequence and Mrówka–Isbell space
references:
  - source: steen-seebach-2e
    locator: Example 131, pp. 148–150
    note: source for Miller's biconnected set
---
## Definition

Assume the [continuum hypothesis](../../axioms/ch.md). Let $M$ be [Miller's biconnected set](../miller-biconnected-set/index.md) with its Euclidean metric $d$, fix a point $p_0 \in M$ outside the countable dense seed $\Delta_0$, and set $M^{\circ} = M \setminus \{p_0\}$. Choose $q_0 \in M^{\circ}$, put $d_0 = d(p_0, q_0) > 0$, and for each $j \in \mathbb{N}$ choose a centre $c_j \in M^{\circ}$ and radius $r_j > 0$ such that the closed ball of radius $2 r_j$ around $c_j$ in $M$ lies inside the open annulus $A_j = \{z \in M^{\circ} : \frac{d_0}{2j + 4} < d(z, p_0) < \frac{d_0}{2j + 3}\}$.

Let $D = T \sqcup \Psi$ be the topological sum of the [convergent sequence with two limits](../two-limit-sequence/index.md) $T$ and the [Mrówka–Isbell space](../mad-psi-space/index.md) $\Psi$. Because both summands are separable, $T_1$, totally disconnected, and countably metacompact, so is $D$. Fix a dense sequence $(d_n)_{n \in \mathbb{N}}$ in $D$ and index the annuli by Cantor pairs $\langle n, k \rangle$.

The **Miller attachment of the two-limit sequence and Mrówka–Isbell space** is the disjoint union $X = M^{\circ} \sqcup D$, where $W \subseteq X$ is open if and only if $W \cap M^{\circ}$ is open in $M^{\circ}$ and every $x \in W \cap D$ admits an open neighbourhood $U \subseteq D$ and real numbers $\varepsilon > 0$ and $0 < s \le 1$ such that the collar
$$C(U, \varepsilon, s) = U \cup \bigcup_{\substack{n, k \in \mathbb{N} \\ d_n \in U}} \Bigl(B_M(p_0, \varepsilon) \cap B_M\bigl(c_{\langle n, k \rangle},\, s r_{\langle n, k \rangle}\bigr)\Bigr)$$
is contained in $W$.

## Description

Under the [continuum hypothesis](../../axioms/ch.md), this space is [not Hausdorff](t2.md), [not paracompact](paracompact.md), [countably metacompact](countably-metacompact.md), [biconnected](biconnected.md), [dispersion-free](has-dispersion-point.md), and [not strongly connected](strongly-connected.md).

Because it is biconnected, dispersion-free, and infinite, it is T₁, connected, totally path disconnected, not path connected, and not locally connected. Because it is not paracompact, it is not compact; because it is T₁ and not Hausdorff, it fails all separation axioms from Hausdorff upward.
