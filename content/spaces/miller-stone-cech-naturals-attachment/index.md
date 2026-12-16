---
name: 'Miller attachment of $\beta\mathbb{N}$'
aliases: []
construction: base
requires: [ch]
conditions:
  - condition: nonempty
    status: lean
    lean: instance
    lean_proof: TopologyByExample.S2MillerRefinements.MillerStoneCechNaturals.nonempty required_pos_ch
  - condition: nontrivial
    status: lean
    lean: instance
    lean_proof: TopologyByExample.S2MillerRefinements.MillerStoneCechNaturals.nontrivial required_pos_ch
lean:
  type: TopologyByExample.S2MillerRefinements.MillerStoneCechNaturals required_pos_ch
  module: TopologyByExample.Spaces.HausdorffNormalCompactParacompactSpaces
forms:
  subject: 'the Miller attachment of $\beta\mathbb{N}$'
references:
  - source: steen-seebach-2e
    locator: Example 131, pp. 148–150
    note: source for Miller's biconnected set used in the attachment
---
## Definition

Assume the [continuum hypothesis](../../axioms/ch.md). Let $M$ be [Miller's biconnected set](../miller-biconnected-set/index.md) with its Euclidean metric $d$, fix a point $p_0 \in M$ outside the countable dense seed $\Delta_0$, and set $M^{\circ} = M \setminus \{p_0\}$. Choose $q_0 \in M^{\circ}$, set $d_0 = d(p_0, q_0) > 0$, and for each $j \in \mathbb{N}$ choose a centre $c_j$ and radius $r_j > 0$ with $\overline{B}_M(c_j, 2 r_j) \subseteq A_j = \{z \in M^{\circ} : \frac{d_0}{2j + 4} < d(z, p_0) < \frac{d_0}{2j + 3}\}$.

Let $D = \beta\mathbb{N}$ be the [Stone–Čech compactification of $\mathbb{N}$](../stone-cech-naturals/index.md), which is [compact](../stone-cech-naturals/compact.md), [Hausdorff](../stone-cech-naturals/t2.md), [separable](../stone-cech-naturals/separable.md), totally disconnected, and [not completely normal](../stone-cech-naturals/completely-normal.md). Fix a dense sequence $(d_n)_{n \in \mathbb{N}}$ in $D$ and index the annuli by Cantor pairs $\langle n, k \rangle$.

The **Miller attachment of $\beta\mathbb{N}$** is the disjoint union $X = M^{\circ} \sqcup D$, where $W \subseteq X$ is open if and only if $W \cap M^{\circ}$ is open in $M^{\circ}$ and every $x \in W \cap D$ admits an open neighbourhood $U \subseteq D$, a radius $\varepsilon > 0$, and a scale $s \in (0, 1]$ such that the collar
$$
C(U, \varepsilon, s) = U \cup \bigcup_{\substack{n, k \in \mathbb{N} \\ d_n \in U}} \Bigl(B_M(p_0, \varepsilon) \cap B_M\bigl(c_{\langle n, k \rangle},\, s\, r_{\langle n, k \rangle}\bigr)\Bigr)
$$
is contained in $W$. This defines a topology in which $M^{\circ}$ is open and dense and $D$ is closed with its original subspace topology.

## Description

Under the [continuum hypothesis](../../axioms/ch.md), the Miller attachment of $\beta\mathbb{N}$ is [Hausdorff](t2.md), [paracompact](paracompact.md), [biconnected](biconnected.md), and [dispersion-free](has-dispersion-point.md), yet [not completely normal](completely-normal.md). Because it is paracompact and Hausdorff, it is [normal](../../theorems/paracompact-t2-implies-normal.md) and countably metacompact. Being biconnected, Hausdorff, and nontrivial, it is [connected](../../theorems/biconnected-implies-connected.md), [totally path disconnected](../../theorems/biconnected-t2-implies-totally-path-disconnected.md), not compact (since [compact Hausdorff biconnected spaces have at most one point](../../theorems/compact-t2-biconnected-implies-subsingleton.md)), not locally connected (since [locally connected Hausdorff biconnected spaces have at most one point](../../theorems/biconnected-t2-locally-connected-implies-subsingleton.md)), and not strongly connected (since [strongly connected functionally Hausdorff spaces have at most one point](../../theorems/strongly-connected-functionally-hausdorff-implies-subsingleton.md)). Failing complete normality, it is not perfectly normal and hence not metrizable (since [metrizable spaces are perfectly normal](../../theorems/metrizable-implies-perfectly-normal.md)).
