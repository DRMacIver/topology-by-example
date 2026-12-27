---
name: 'An open Cantor space of singleton components'
status: lean
lean: TopologyByExample.exists_isOpenEmbedding_connectedComponents_markedMandelbrotSet
order: 16
when: [noncritical]
---
## Statement

For $z\ne0$ the space of connected components of $M_z$ contains
an open copy of the Cantor set.

## Proof

Choose a nonempty [clopen Cantor patch](patches.md) $W$ outside $M$.
Each component meeting $W$ is a singleton. Thus the quotient map
is injective on $W$, and every open subset of $W$ is open in $M_z$
and is a union of whole components. Its image is therefore open in
the quotient topology. $\blacksquare$
