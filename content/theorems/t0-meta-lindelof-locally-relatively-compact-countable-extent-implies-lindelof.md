---
name: T₀ meta-Lindelöf locally relatively compact spaces of countable extent are Lindelöf
kind: implication
hypotheses: [t0, meta-lindelof, locally-relatively-compact, countable-extent]
conclusion: lindelof
status: lean
lean: TopologyByExample.lindelof_of_countableExtent_t0_meta_locallyRelativelyCompact
---
## Statement

Every [T₀](../properties/t0.md) [meta-Lindelöf](../properties/meta-lindelof.md)
[locally relatively compact](../properties/locally-relatively-compact.md) space of
[countable extent](../properties/countable-extent.md) is [Lindelöf](../properties/lindelof.md).

## Proof

Every point [specialises to a closed point](locally-relatively-compact-t0-not-empty-space-property-implies-has-closed-point.md).
Thus an open family covering the closed points covers the whole space.

Restrict the [point-countable selector argument](t0-meta-lindelof-countably-metacompact-countable-extent-implies-lindelof.md)
to the closed points. A maximal set of them meeting each member of a
point-countable open refinement at most once has no accumulation points,
since one can remove any single closed point from an open neighbourhood.
It is countable by countable extent. The refinement members meeting this
set cover every closed point by maximality, and there are only countably
many of them. Enlarging each to an original member gives a countable
subcover. $\blacksquare$
