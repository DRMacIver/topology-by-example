---
name: Miller cone blow-up over Nyikos’s diamond Dowker space and the convergent sequence with two limits
aliases: []
construction: base
requires: [diamond]
conditions:
  - condition: nonempty
    status: lean
    lean: instance
    lean_proof: TopologyByExample.T1NonLocallyConnectedBiconnected.MillerNyikosTwoLimitBlowUp.nonempty required_pos_diamond
  - condition: nontrivial
    status: lean
    lean: instance
    lean_proof: TopologyByExample.T1NonLocallyConnectedBiconnected.MillerNyikosTwoLimitBlowUp.nontrivial required_pos_diamond
lean:
  type: TopologyByExample.T1NonLocallyConnectedBiconnected.MillerNyikosTwoLimitBlowUp required_pos_diamond
  module: TopologyByExample.Spaces.T1NonLocallyConnectedBiconnected
forms:
  subject: the Miller cone blow-up over Nyikos’s diamond Dowker space and the convergent sequence with two limits
references:
  - source: nyikos-1999-dowker
    locator: Section 1, pp. 264–271
    note: source for Nyikos's diamond Dowker space used in the fibre
  - source: steen-seebach-2e
    locator: Example 131, pp. 148–150
    note: source for Miller's biconnected set used in the blow-up
---
## Definition

Assume [the diamond principle](../../axioms/diamond.md). Let $M$ be [Miller's biconnected set](../miller-biconnected-set/index.md) (which exists under the continuum hypothesis, a consequence of [the diamond principle](../../axioms/diamond.md)) with its Euclidean metric $d$, and fix a point $p \in M$. For a nonempty separable space $D$, let $(q_m)_{m \in \mathbb{N} }$ be a dense sequence in $D$, and let $C(D) = \{a\} \sqcup (D \times (0, 1])$ be the [uniform-height cone](../../operators/uniform-cone.md) over $D$, where $D \times (0, 1]$ is open with the product topology and basic neighbourhoods of the apex $a$ are $\{a\} \cup (D \times (0, \varepsilon))$ for $\varepsilon > 0$.

Fix a sequence $(v_k)_{k \in \mathbb{N} }$ of natural numbers taking every value infinitely often (the first coordinate of the Cantor unpairing of $k$). For each $k \in \mathbb{N}$, define the tent function $h_k : \mathbb{R} \to [0, 1]$ on $[\frac{1}{k+2}, \frac{1}{k+1}]$ rising linearly from $0$ at $\frac{1}{k+2}$ to $1$ at the midpoint $\frac{1}{2}(\frac{1}{k+2} + \frac{1}{k+1})$ and falling linearly back to $0$ at $\frac{1}{k+1}$, and vanishing elsewhere. Define $\gamma : (0, \infty) \to C(D)$ by $\gamma(t) = (q_{v_k}, h_k(t))$ when $\frac{1}{k+2} < t < \frac{1}{k+1}$, and $\gamma(t) = a$ when $t = \frac{1}{k+1}$ or $t \ge 1$. Because $h_k$ vanishes at the endpoints and neighbourhoods of $a$ are uniform height strips, $\gamma$ is continuous on $(0, \infty)$. Setting $g(x) = \gamma(d(x, p))$ for $x \in M \setminus \{p\}$, the *Miller cone blow-up* of $D$ is the subspace
$$X(D) = \{(x, g(x)) : x \in M \setminus \{p\}\} \cup (\{p\} \times (D \times \{1\})) \subseteq M \times C(D).$$
The map $d \mapsto (p, (d, 1))$ embeds $D$ as a closed subspace of $X(D)$, while $x \mapsto (x, g(x))$ embeds $M \setminus \{p\}$ as an open dense subspace.

Let $D = N \sqcup L$, where $N$ is [Nyikos's diamond Dowker space](../nyikos-diamond-dowker/index.md) and $L$ is the [convergent sequence with two limits](../two-limit-sequence/index.md), which is countable, $T_1$, totally disconnected, and not Hausdorff. The **Miller cone blow-up over Nyikos's diamond Dowker space and the convergent sequence with two limits** is $X(D)$.

## Description

Under [the diamond principle](../../axioms/diamond.md), this space is [$T_1$](t1.md), [not Hausdorff](t2.md), [not strongly connected](strongly-connected.md), [biconnected](biconnected.md), [dispersion-free](has-dispersion-point.md), and [not countably metacompact](countably-metacompact.md).

Because it is nontrivial, $T_1$, and biconnected, it is [connected](../../theorems/biconnected-implies-connected.md), [totally path disconnected](../../theorems/t1-biconnected-implies-totally-path-disconnected.md), not path connected, and not locally connected (by [locally connected biconnected spaces are strongly connected](../../theorems/biconnected-locally-connected-implies-strongly-connected.md)). Being $T_1$ and not Hausdorff, it is not Urysohn, not functionally Hausdorff, not regular, not completely regular, not normal, not completely normal, not perfectly normal, and not metrizable.
