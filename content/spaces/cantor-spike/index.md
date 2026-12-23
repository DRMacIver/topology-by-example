---
name: "Cantor spike space"
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance, lean_proof: "by nonempty_of_literal (TopologyByExample.CantorSpike.not_regularSpace)"}
  - {condition: nontrivial, status: lean, lean: instance, lean_proof: "by nontrivial_of_literal (TopologyByExample.CantorSpike.not_regularSpace)"}
lean:
  type: TopologyByExample.CantorSpike
  module: TopologyByExample.Spaces.SpikeSpace
forms:
  subject: the Cantor spike space
---
## Definition

Let $C = \{0, 1\}^{\mathbb{N}}$ be the Cantor space and let $D \subseteq C$ be the range of a countable dense sequence in $C$. The *Cantor spike space* is formed from $C$ by adjoining, for each $d \in D$, a sequence of new isolated points $(s_{d,k})_{k \in \mathbb{N}}$. A subset $O$ is open if every $x \in O \cap C$ has a neighbourhood $V$ in $C$ with $V \setminus D \subseteq O$, and for every $d \in O \cap D$ the points $s_{d,k}$ belong to $O$ for all sufficiently large $k$.

## Description

The Cantor spike space is [second countable](second-countable.md), [totally separated](totally-separated.md), and [semiregular](semiregular.md), yet [not regular](regular.md) and [not countably metacompact](countably-metacompact.md).
