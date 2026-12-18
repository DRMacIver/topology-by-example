---
name: A $\sigma$-locally finite base implies the meta-Lindelöf property
kind: implication
hypotheses: [sigma-locally-finite-base]
conclusion: meta-lindelof
status: lean
lean: TopologyByExample.SigmaLocallyFiniteBase.metaLindelof
---
## Statement

Every space with a
[$\sigma$-locally finite base](../properties/sigma-locally-finite-base.md)
is [meta-Lindelöf](../properties/meta-lindelof.md).

## Proof

Given an open cover, take all basic sets contained in some member of
the cover. These form an open refinement covering the space. Each
point belongs to only finitely many sets from each locally finite
family in the decomposition of the base, hence to only countably
many members of the refinement. $\blacksquare$
