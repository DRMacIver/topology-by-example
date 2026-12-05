---
name: Miller cone blow-up over Nyikos’s diamond Dowker space and the rational K-space
aliases: []
construction: base
requires: [diamond]
conditions:
- condition: nonempty
  status: lean
  lean: instance
  lean_proof: TopologyByExample.MillerNyikosRationalKBlowUp.nonempty required_pos_diamond
- condition: nontrivial
  status: lean
  lean: instance
  lean_proof: TopologyByExample.MillerNyikosRationalKBlowUp.nontrivial required_pos_diamond
lean:
  type: TopologyByExample.MillerNyikosRationalKBlowUp required_pos_diamond
  module: TopologyByExample.Spaces.MillerNyikosBlowUpSpaces
forms:
  subject: the Miller cone blow-up over Nyikos’s diamond Dowker space and the rational K-space
references:
- source: nyikos-1999-dowker
  locator: Section 1, pp. 264–271
  note: source for Nyikos's diamond Dowker space used in the fibre
- source: steen-seebach-2e
  locator: Example 131, pp. 148–150
  note: source for Miller's biconnected set used in the blow-up
---
## Definition

Assume [the diamond principle](../../axioms/diamond.md). Let $M$ be [Miller's biconnected set](../miller-biconnected-set/index.md) (which exists under the continuum hypothesis, a consequence of [the diamond principle](../../axioms/diamond.md)) with its Euclidean metric $d$, and fix a point $p \in M$. For a nonempty separable space $D$, let $(q_m)_{m \in \mathbb{N}}$ be a dense sequence in $D$, and let $C(D) = \{a\} \sqcup (D \times (0, 1])$ be the [uniform-height cone](../../operators/uniform-cone.md) over $D$, where $D \times (0, 1]$ is open with the product topology and basic neighbourhoods of the apex $a$ are $\{a\} \cup (D \times (0, \varepsilon))$ for $\varepsilon > 0$.

Fix a sequence $(v_k)_{k \in \mathbb{N}}$ of natural numbers taking every value infinitely often (the first coordinate of the Cantor unpairing of $k$). For each $k \in \mathbb{N}$, define the tent function $h_k : \mathbb{R} \to [0, 1]$ on $[\frac{1}{k+2}, \frac{1}{k+1}]$ rising linearly from $0$ at $\frac{1}{k+2}$ to $1$ at the midpoint $\frac{1}{2}(\frac{1}{k+2} + \frac{1}{k+1})$ and falling linearly back to $0$ at $\frac{1}{k+1}$, and vanishing elsewhere. Define $\gamma : (0, \infty) \to C(D)$ by $\gamma(t) = (q_{v_k}, h_k(t))$ when $\frac{1}{k+2} < t < \frac{1}{k+1}$, and $\gamma(t) = a$ when $t = \frac{1}{k+1}$ or $t \ge 1$. Because $h_k$ vanishes at the endpoints and neighbourhoods of $a$ are uniform height strips, $\gamma$ is continuous on $(0, \infty)$. Setting $g(x) = \gamma(d(x, p))$ for $x \in M \setminus \{p\}$, the *Miller cone blow-up* of $D$ is the subspace
$$
X(D) = \{(x, g(x)) : x \in M \setminus \{p\}\} \cup (\{p\} \times (D \times \{1\})) \subseteq M \times C(D).
$$
The map $d \mapsto (p, (d, 1))$ embeds $D$ as a closed subspace of $X(D)$, while $x \mapsto (x, g(x))$ embeds $M \setminus \{p\}$ as an open dense subspace.

Let $\mathbb{Q}_K$ be $\mathbb{Q}$ with the Euclidean neighbourhoods at every nonzero point and deleted-sequence neighbourhoods $\{y \in \mathbb{Q} : |y| < \varepsilon\} \setminus \{\frac{1}{n+1} : n \in \mathbb{N}\}$ at $0$. Then $\mathbb{Q}_K$ is countable, functionally Hausdorff, totally disconnected, and not regular. Set $D = N \sqcup \mathbb{Q}_K$, where $N$ is [Nyikos's diamond Dowker space](../nyikos-diamond-dowker/index.md). The **Miller cone blow-up over Nyikos's diamond Dowker space and the rational K-space** is $X(D)$.

## Description

Under [the diamond principle](../../axioms/diamond.md), this space is [functionally Hausdorff](functionally-hausdorff.md), [not regular](regular.md), [biconnected](biconnected.md), [dispersion-free](has-dispersion-point.md), and [not countably metacompact](countably-metacompact.md).
