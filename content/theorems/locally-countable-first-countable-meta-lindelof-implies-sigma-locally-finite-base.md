---
name: First countable locally countable meta-Lindelöf spaces have a σ-locally finite basis
kind: implication
hypotheses: [locally-countable, first-countable, meta-lindelof]
conclusion: sigma-locally-finite-base
status: lean
lean: TopologyByExample.LadderSystems.sigmaLocallyFiniteBase_of_countable_charts
---
## Statement

A [locally countable](../properties/locally-countable.md),
[first countable](../properties/first-countable.md),
[meta-Lindelöf](../properties/meta-lindelof.md) space has a
[$\sigma$-locally finite basis](../properties/sigma-locally-finite-base.md).

## Proof

Cover the space by countable open neighbourhoods. Refine to a
point-countable open cover. A member of this refinement can meet
only countably many others, by counting those through each of its
points. Join two members by an edge if they intersect.
Every connected component of this graph is countable. Indeed, the
vertices within $n$ steps of a fixed vertex form a countable set by
induction on $n$.

Taking the union in each component gives a partition into countable
open sets. On each part the countable local bases of its points
combine to give a countable basis. Assign distinct natural numbers
to its members separately on each part. The sets with number $n$
form a locally finite family since each open part meets at most
one of them. The resulting countably many families together
form a basis. $\blacksquare$
