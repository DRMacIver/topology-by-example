---
name: Metric port bouquet over the countable ordinals
construction: base
requires: [ch]
conditions:
  - condition: nonempty
    status: lean
    lean: instance
    lean_proof: TopologyByExample.CHBouquet.Ordinal.nonempty required_pos_ch
  - condition: nontrivial
    status: lean
    lean: instance
    lean_proof: TopologyByExample.CHBouquet.Ordinal.nontrivial required_pos_ch
lean:
  type: TopologyByExample.CHBouquet.Ordinal required_pos_ch
  module: TopologyByExample.Spaces.SetTheoretic.Bundle08
forms:
  subject: the metric port bouquet over the countable ordinals
---
## Definition

Assume the [continuum hypothesis](../../axioms/ch.md). In the [complete metric dispersion-free biconnected space](../complete-metric-biconnected-space/index.md) $M$, let $P$ be the common countably infinite closed discrete core of the metric amalgam and fix $p\in P$. Take $D$ to be the [countable ordinals](../omega-one/index.md) with the order topology. Start with $Z=D\sqcup (P\setminus\{p\})$, where the second summand is discrete. For each $d\in D$, attach a copy $M_d$ of $M$, identifying its port $p$ with $d$ and each remaining port with its namesake in $Z$. A subset of the resulting space is open exactly when its preimages in $Z$ and all the copies $M_d$ are open.
