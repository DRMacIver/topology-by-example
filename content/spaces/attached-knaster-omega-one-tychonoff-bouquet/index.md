---
name: 'Knaster–Kuratowski bouquet over $\omega_1 \sqcup T$ with an attached open point'
aliases: []
construction: base
conditions:
  - condition: nonempty
    status: lean
    lean: TopologyByExample.AttachedKnasterOmegaOneTychonoffBouquet.nonempty
  - condition: nontrivial
    status: lean
    lean: TopologyByExample.AttachedKnasterOmegaOneTychonoffBouquet.nontrivial
lean:
  type: TopologyByExample.AttachedKnasterOmegaOneTychonoffBouquet
  module: TopologyByExample.Spaces.KnasterOmegaOneDispersionSpaces
forms:
  subject: 'the Knaster–Kuratowski bouquet over $\omega_1 \sqcup T$ with an attached open point'
---
## Definition

Let $B$ be the [Knaster–Kuratowski bouquet over $\omega_1 \sqcup T$](../knaster-omega-one-tychonoff-bouquet/index.md) with global apex $a$, and let $S = \{0, 1\}$ be the [Sierpiński space](../sierpinski-space/index.md) with open sets $\emptyset$, $\{1\}$, and $\{0, 1\}$. The **Knaster–Kuratowski bouquet over $\omega_1 \sqcup T$ with an attached open point** is the subspace
$$
X = (B \times \{0\}) \cup \{(a, 1)\} \subseteq B \times S
$$
with the subspace topology. Write $B_0 = B \times \{0\}$, $a_0 = (a, 0)$, and $a_1 = (a, 1)$. The singleton $\{a_1\}$ is open in $X$, $B_0$ is a closed subspace homeomorphic to $B$, every open neighbourhood of $a_0$ contains $a_1$, and the first-coordinate projection $r : X \to B$ is a continuous retraction.

## Description

This space is [T₀](t0.md), [normal](normal.md), and [countably metacompact](countably-metacompact.md) with a [dispersion point](has-dispersion-point.md) at $a_0$, while it is [not T₁](t1.md), [not completely normal](completely-normal.md), [not paracompact](paracompact.md), [not strongly connected](strongly-connected.md), [not path connected](path-connected.md), [not locally connected](locally-connected.md), and [not scattered](scattered.md).
