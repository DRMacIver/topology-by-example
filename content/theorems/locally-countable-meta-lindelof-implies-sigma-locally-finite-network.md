---
name: Locally countable meta-Lindelöf spaces have a σ-locally finite network
kind: implication
hypotheses: [meta-lindelof, locally-countable]
conclusion: sigma-locally-finite-network
status: lean
lean: TopologyByExample.sigmaLocallyFiniteNetwork_of_locallyCountable_metaLindelof
---
## Statement

Every [locally countable](../properties/locally-countable.md)
[meta-Lindelöf](../properties/meta-lindelof.md) space has a
[σ-locally finite network](../properties/sigma-locally-finite-network.md).

## Proof

Choose a point-countable open cover by nonempty countable sets. As in the
[connected case](connected-locally-countable-meta-lindelof-implies-countable.md),
each component of its intersection graph is countable. Taking the union
within each component partitions the space into countable open sets.

Within each part assign distinct natural numbers to its points. For
each $n$ take the family of all singletons whose points have number $n$.
Every point has its own part as an open neighbourhood meeting at most
one member of this family. The resulting locally finite families together
contain all singletons, so their union is a network. $\blacksquare$
