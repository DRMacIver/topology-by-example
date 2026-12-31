---
name: Compactness from limit point compactness and a countable homeomorphism group
kind: implication
hypotheses: [countable-homeomorphism-group, meta-lindelof, countably-metacompact, limit-point-compact]
conclusion: compact
status: lean
lean: TopologyByExample.ExceptionalClosedPoints.compact_of_meta_countablyMetacompact
---
## Statement

Every [countably metacompact](../properties/countably-metacompact.md)
[meta-Lindelöf](../properties/meta-lindelof.md)
[limit point compact](../properties/limit-point-compact.md)
space with a [countable homeomorphism group](../properties/countable-homeomorphism-group.md)
is [compact](../properties/compact.md).

## Proof

Limit point compactness gives [countable extent](limit-point-compact-implies-countable-extent.md).
Hence the space is [Lindelöf](countable-homeo-meta-metacompact-extent.md).
As in that proof each singleton closure contains a closed point
or meets a fixed finite set $E$.

Suppose an open cover has no finite subcover. Take a countable
subcover and arrange that its first finitely many members cover $E$.
The union of any longer finite initial segment still misses a closed
point, since the closure of a missed point is disjoint from that union.
Thus one can choose distinct closed points escaping successive initial
segments, each segment long enough to cover all points already chosen.

The resulting infinite set meets each member of the countable subcover
in finitely many points. Removing these closed points except for the
point under consideration shows that the set has no accumulation point.
This contradicts limit point compactness. $\blacksquare$
