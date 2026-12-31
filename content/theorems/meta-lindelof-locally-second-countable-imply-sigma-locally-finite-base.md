---
name: 'A σ-locally finite base from local second countability'
kind: implication
hypotheses: [meta-lindelof, locally-second-countable]
conclusion: sigma-locally-finite-base
status: lean
lean: TopologyByExample.LocallySecondCountableSpace.sigmaLocallyFiniteBase
---
## Statement

Every [locally second countable](../properties/locally-second-countable.md)
[meta-Lindelöf](../properties/meta-lindelof.md) space has a
[σ-locally finite base](../properties/sigma-locally-finite-base.md).

## Proof

Take a point-countable open refinement of the cover by interiors of
second countable neighbourhoods. Each member is second countable
and hence separable, so the
[intersection graph has countable components](meta-lindelof-locally-countable-network-imply-sigma-locally-finite-network.md).

Choose a countable base in each member of the refinement. Their
union is a base for the space because the members of the refinement
are open. Within each component assign distinct natural numbers to
the chosen basic sets. Every point has an open neighbourhood in
the refinement meeting at most one basic set with each number.
Thus each numbered family is locally finite. $\blacksquare$
