---
name: 'Regular star-compact spaces of size $\aleph_1$ have countable extent'
kind: implication
hypotheses: [regular, star-compact, cardinality-aleph-one]
conclusion: countable-extent
status: lean
lean: TopologyByExample.StarCover.StarCompact.countableExtent
---
## Statement

Every [regular](../properties/regular.md)
[star-compact](../properties/star-compact.md) space of
[size $\aleph_1$](../properties/cardinality-aleph-one.md)
has [countable extent](../properties/countable-extent.md).

## Proof

Every infinite closed discrete subset has
[strictly smaller cardinality](regular-star-compact-closed-discrete-bound.md)
than the whole space, so it is countable. $\blacksquare$
