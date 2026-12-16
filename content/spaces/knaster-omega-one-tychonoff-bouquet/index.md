---
name: 'Knaster–Kuratowski bouquet over $\omega_1 \sqcup T$'
aliases: []
construction: base
conditions:
  - condition: nonempty
    status: lean
    lean: TopologyByExample.KnasterOmegaOneTychonoffBouquet.nonempty
  - condition: nontrivial
    status: lean
    lean: TopologyByExample.KnasterOmegaOneTychonoffBouquet.nontrivial
lean:
  type: TopologyByExample.KnasterOmegaOneTychonoffBouquet
  module: TopologyByExample.Spaces.KnasterOmegaOneDispersionSpaces
forms:
  subject: 'the Knaster–Kuratowski bouquet over $\omega_1 \sqcup T$'
---
## Definition

Let $D = \omega_1 \sqcup T$ be the disjoint sum of the [first uncountable ordinal](../omega-one/index.md) $\omega_1$ and the [Tychonoff plank](../tychonoff-plank/index.md) $T = [0, \omega_1] \times [0, \omega]$, and let $K$ be the [Knaster–Kuratowski fan](../knaster-kuratowski-fan/index.md) with apex $p$ and a fixed non-apex basepoint $q \in K \setminus \{p\}$. Form the quotient space $X$ from $D \times K$ by identifying all points $(d, p)$ to a single global apex $a$, writing $b(d) = (d, q)$ for the foot of the $d$-th petal and $\operatorname{petal}(d, z)$ for $(d, z)$ with $z \in K \setminus \{p, q\}$.

Give $X$ the uniform-height bouquet topology: a subset $U \subseteq X$ is open if and only if
1. whenever $a \in U$, there is $r > 0$ such that $\operatorname{petal}(d, z) \in U$ for every $d \in D$ and every $z \in K \setminus \{p, q\}$ at Euclidean distance less than $r$ from $p$;
2. whenever $b(d) \in U$, there are an open neighbourhood $V \subseteq D$ of $d$ and $\varepsilon > 0$ such that $b(x) \in U$ for all $x \in V$ and $\operatorname{petal}(x, z) \in U$ for all $x \in V$ and all $z \in K \setminus \{p, q\}$ at Euclidean distance less than $\varepsilon$ from $q$; and
3. for every $d \in D$, $\{z \in K \setminus \{p, q\} : \operatorname{petal}(d, z) \in U\}$ is open in $K \setminus \{p, q\}$.

The map $b : D \to X$ is a closed embedding, and each open petal $K \setminus \{p, q\}$ embeds openly.

## Description

The Knaster–Kuratowski bouquet over $\omega_1 \sqcup T$ is [Hausdorff](t2.md), [normal](normal.md), and [countably metacompact](countably-metacompact.md) with a [dispersion point](has-dispersion-point.md) at $a$, while it is [not completely normal](completely-normal.md), [not paracompact](paracompact.md), [not strongly connected](strongly-connected.md), and [not locally connected](locally-connected.md). Since [a space with a dispersion point is biconnected](../../theorems/dispersion-point-implies-biconnected.md) and [Hausdorff biconnected spaces are totally path disconnected](../../theorems/biconnected-t2-implies-totally-path-disconnected.md), it is biconnected and totally path disconnected.
