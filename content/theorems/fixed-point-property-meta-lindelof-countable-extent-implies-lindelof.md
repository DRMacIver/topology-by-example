---
name: Lindelöfness from countable extent, meta-Lindelöfness and the fixed-point property
kind: implication
hypotheses: [fixed-point-property, meta-lindelof, countable-extent]
conclusion: lindelof
status: lean
lean: TopologyByExample.FixedPointProperty.lindelof_of_countableExtent
---
## Statement

Every [meta-Lindelöf](../properties/meta-lindelof.md) space with the
[fixed-point property](../properties/fixed-point-property.md)
and [countable extent](../properties/countable-extent.md)
is [Lindelöf](../properties/lindelof.md).

## Proof

By the [fixed-point property](fixed-point-property-closed-specialization.md),
every $x\in X$ specialises to a closed point.
Take a point-countable open refinement of a given open cover.
By Zorn's lemma choose a maximal set $D$ of closed points meeting each
member of the refinement at most once. Indeed, the union of a chain of
such sets has the same property.

The set $D$ has no accumulation point. Around any point take a member
of the refinement and remove the one possible point of $D$ distinct
from the given point. Hence $D$ is countable. Only countably many
members of the refinement meet $D$. By maximality they cover all closed
points and therefore the whole space. Passing to the original cover
gives a countable subcover. $\blacksquare$
