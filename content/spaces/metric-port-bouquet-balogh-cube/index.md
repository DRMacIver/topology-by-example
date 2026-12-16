---
name: Metric port bouquet over the Balogh space and a Cantor cube
construction: base
requires: [ch]
conditions:
  - condition: nonempty
    status: lean
    lean: instance
    lean_proof: TopologyByExample.CHBouquet.BaloghCube.nonempty required_pos_ch
  - condition: nontrivial
    status: lean
    lean: instance
    lean_proof: TopologyByExample.CHBouquet.BaloghCube.nontrivial required_pos_ch
lean:
  type: TopologyByExample.CHBouquet.BaloghCube required_pos_ch
  module: TopologyByExample.Spaces.SetTheoretic.Bundle08
forms:
  subject: the metric port bouquet over the Balogh space and a Cantor cube
---
## Definition

Assume the [continuum hypothesis](../../axioms/ch.md). In the [complete metric dispersion-free biconnected space](../complete-metric-biconnected-space/index.md) $M$, let $P$ be the common countably infinite closed discrete core of the metric amalgam and fix $p\in P$. Take $D$ to be the disjoint sum of [Balogh’s Dowker space](../balogh-dowker/index.md) and the compact Cantor cube $2^{\mathbb R}$. Start with $Z=D\sqcup (P\setminus\{p\})$, where the second summand is discrete. For each $d\in D$, attach a copy $M_d$ of $M$, identifying its port $p$ with $d$ and each remaining port with its namesake in $Z$. A subset of the resulting space is open exactly when its preimages in $Z$ and all the copies $M_d$ are open.
