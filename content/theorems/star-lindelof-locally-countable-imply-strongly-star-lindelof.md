---
name: Star-Lindelöfness of locally countable spaces
kind: implication
hypotheses: [locally-countable, star-lindelof]
conclusion: strongly-star-lindelof
status: lean
lean: TopologyByExample.StarCover.StarLindelof.strongly_of_locallyCountable
---
## Statement

Every [locally countable](../properties/locally-countable.md)
[star-Lindelöf](../properties/star-lindelof.md) space is
[strongly star-Lindelöf](../properties/strongly-star-lindelof.md).

## Proof

Refine an open cover by countable open sets. Choose countably many
members of this refinement whose union $A$ has full star in the
refinement. Then $A$ is countable. Every point belongs to a member
of the refinement meeting $A$, so it belongs to a member of the
original cover meeting $A$. Thus $A$ has full star in the original
cover. $\blacksquare$
