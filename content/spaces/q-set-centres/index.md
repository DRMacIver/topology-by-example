---
name: 'A $Q$-set with a layer of centres'
construction: base
requires: [martins-axiom-sigma-centred, ~ch]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.QSetCentres.Space
  module: TopologyByExample.Spaces.QSetCentres
forms:
  subject: 'the $Q$-set with a layer of centres'
---
## Definition

Assume [Martin’s axiom for $\sigma$-centred posets](../../axioms/martins-axiom-sigma-centred.md)
and the negation of [the continuum hypothesis](../../axioms/ch.md).
Choose a subset $Q$ of Cantor space $\{0,1\}^{\mathbb N}$ of cardinality
$\aleph_1$, with its subspace topology. It is a *$Q$-set*, meaning that
[every subset is a countable intersection of relative open sets](../../theorems/cantor-subsets-relative-gdelta.md).

Take two points $b_i$ and $c_i$ for each $i\in Q$. Call $b_i$ a *base
point* and $c_i$ its *centre*. A set $U$ is open if
$\{i:b_i\in U\}$ is open in $Q$ and $b_i\in U$ whenever $c_i\in U$.
Both conditions pass to arbitrary unions and finite intersections.

## Description

The space is [countably metacompact](countably-metacompact.md)
and has a [σ-locally finite $k$-network](sigma-locally-finite-k-network.md).
For the cover by all sets consisting of the base points and a single
centre, each open refinement has finite order at only countably
many base points. Thus the space is
[not submetacompact](submetacompact.md).
