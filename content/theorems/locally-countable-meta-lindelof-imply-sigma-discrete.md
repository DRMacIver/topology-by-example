---
name: Discrete layers in locally countable meta-Lindelöf spaces
kind: implication
hypotheses: [locally-countable, meta-lindelof]
conclusion: sigma-discrete
status: lean
lean: TopologyByExample.sigmaDiscrete_of_locallyCountable_metaLindelof
---
## Statement

Every [locally countable](../properties/locally-countable.md)
[meta-Lindelöf](../properties/meta-lindelof.md) space is
[σ-discrete](../properties/sigma-discrete.md).

## Proof

Take a point-countable open refinement of a cover by countable open
sets. Join two members of the refinement when they intersect. Each
member meets only countably many others, since it has only countably
many points and each belongs to only countably many members.
Consequently only countably many members are reachable from any one
of them by finite paths.

Taking the union within each component of this graph gives a
partition into countable open pieces. Within each piece label its
points by distinct natural numbers. Each label gives a discrete
subspace, since each piece contains at most one point with that
label. $\blacksquare$
