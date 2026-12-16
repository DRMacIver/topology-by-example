---
name: Miller cone blow-up over the continuum power of the naturals and the deleted Sorgenfrey corkscrew
aliases: []
construction: base
requires: [ch]
conditions:
- condition: nonempty
  status: lean
  lean: instance
  lean_proof: TopologyByExample.MillerPowerDeletedCorkscrewBlowUp.nonempty required_pos_ch
- condition: nontrivial
  status: lean
  lean: instance
  lean_proof: TopologyByExample.MillerPowerDeletedCorkscrewBlowUp.nontrivial required_pos_ch
lean:
  type: TopologyByExample.MillerPowerDeletedCorkscrewBlowUp required_pos_ch
  module: TopologyByExample.Spaces.SetTheoretic.Bundle07
forms:
  subject: the Miller cone blow-up over the continuum power of the naturals and the deleted Sorgenfrey corkscrew
references:
- source: steen-seebach-2e
  locator: Example 131, pp. 148–150
  note: source for Miller's biconnected set used in the blow-up
---
## Definition

Assume [the continuum hypothesis](../../axioms/ch.md). Let $M$ be [Miller's biconnected set](../miller-biconnected-set/index.md) with the metric $d$ induced by the maximum metric on the plane, and fix a point $p \in M$. For a nonempty separable space $D$, let $(q_m)_{m \in \mathbb{N}}$ be a dense sequence in $D$, and let $C(D) = \{a\} \sqcup (D \times (0, 1])$ be the [uniform-height cone](../../operators/uniform-cone.md) over $D$, where $D \times (0, 1]$ is open with the product topology and basic neighbourhoods of the apex $a$ are $\{a\} \cup (D \times (0, \varepsilon))$ for $0 < \varepsilon \le 1$.

Fix a sequence $(v_k)_{k \in \mathbb{N}}$ of natural numbers taking every value infinitely often (the first coordinate of the Cantor unpairing of $k$). For each $k \in \mathbb{N}$, define the tent function $h_k : \mathbb{R} \to [0, 1]$ on $[\frac{1}{k+2}, \frac{1}{k+1}]$ rising linearly from $0$ at $\frac{1}{k+2}$ to $1$ at the midpoint $\frac{1}{2}(\frac{1}{k+2} + \frac{1}{k+1})$ and falling linearly back to $0$ at $\frac{1}{k+1}$, and vanishing elsewhere. Define $\gamma : (0, \infty) \to C(D)$ by $\gamma(t) = (q_{v_k}, h_k(t))$ when $\frac{1}{k+2} < t < \frac{1}{k+1}$, and $\gamma(t) = a$ when $t = \frac{1}{k+1}$ or $t \ge 1$. Because $h_k$ vanishes at the endpoints and neighbourhoods of $a$ are uniform height strips, $\gamma$ is continuous on $(0, \infty)$. Setting $g(x) = \gamma(d(x, p))$ for $x \in M \setminus \{p\}$, the *Miller cone blow-up* of $D$ is the subspace
$$
X(D) = \{(x, g(x)) : x \in M \setminus \{p\}\} \cup (\{p\} \times (D \times \{1\})) \subseteq M \times C(D).
$$
The map $d \mapsto (p, (d, 1))$ embeds $D$ as a closed subspace of $X(D)$, while $x \mapsto (x, g(x))$ embeds $M \setminus \{p\}$ as an open dense subspace.

Choose disjoint subsets $A,B\subseteq\mathbb R$ that are each non-meagre in every nonempty open interval. In integer-indexed copies of the [Sorgenfrey plane](../sorgenfrey-plane/index.md), identify the two copies of $(x,-x)$ at levels $2n$ and $2n+1$ for $x\in A$, and at levels $2n-1$ and $2n$ for $x\in B$. Add two points $a^-$ and $a^+$. A set is open if its inverse image in each level is open and, whenever it contains $a^-$ or $a^+$, it contains all levels sufficiently far in the corresponding direction. This gives the double Jones corkscrew $K$. Deleting $a^-$ gives a separable, regular, functionally Hausdorff, totally disconnected space $K^\circ$ that is not completely regular. Set $D = N \sqcup K^\circ$, where $N$ is [the continuum power of the naturals](../naturals-continuum-power/index.md). The **Miller cone blow-up over the continuum power of the naturals and the deleted Sorgenfrey corkscrew** is $X(D)$.

## Description

Under [the continuum hypothesis](../../axioms/ch.md), this space is [Hausdorff](t2.md), [regular](regular.md), [functionally Hausdorff](functionally-hausdorff.md), [not completely regular](completely-regular.md), [biconnected](biconnected.md), [dispersion-free](has-dispersion-point.md), and [not countably metacompact](countably-metacompact.md).
