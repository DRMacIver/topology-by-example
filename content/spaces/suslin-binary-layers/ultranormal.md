---
value: independent
cases:
  - axioms: [martins-axiom-sigma-centred, ~ch]
    value: true
    status: lean
    lean: TopologyByExample.PrefixLayers.Example.ultra
    lean_proof: TopologyByExample.PrefixLayers.Example.ultra required_pos_binary_2d_souslin_2d_tree
  - axioms: [ch]
    value: false
    status: lean
    lean: TopologyByExample.PrefixLayers.Example.not_ultra
    lean_proof: TopologyByExample.PrefixLayers.Example.not_ultra required_pos_binary_2d_souslin_2d_tree
---
## Proof

Under [Martin’s axiom for $\sigma$-centred posets](../../axioms/martins-axiom-sigma-centred.md)
and [failure of CH](../../axioms/ch.md), two ingredients are available.

* The [Cantor-tree space](../mrowka-qset/index.md) on the chosen branches
  is [completely normal](../mrowka-qset/completely-normal.md). Hence all
  sets of tips have [binary codes](../../theorems/cantor-tree-tip-codes.md).
* [Bell’s theorem](../../theorems/bell-sigma-centred.md) gives
  $\mathfrak p=\mathfrak c$ for the pseudo-intersection number $\mathfrak p$.
  The bounding number $\mathfrak b$ satisfies
  [$\mathfrak p\le\mathfrak b$](../../theorems/pseudo-intersection-number-le-bounding-number.md),
  so $\mathfrak b=\mathfrak c>\aleph_1$. Hence any $\aleph_1$ functions from $\omega$ to $\omega$ have a common
  eventual upper bound.

Use [clopen separation on binary layers](../../theorems/binary-layers-ultranormal.md).
Under CH even [normality fails](results/ch.md). $\blacksquare$
