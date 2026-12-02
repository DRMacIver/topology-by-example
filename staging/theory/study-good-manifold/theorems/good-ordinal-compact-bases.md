---
name: Compact clopen bases for Good’s ordinal space
kind: general
status: lean
lean: TopologyByExample.GoodDowker.ordinal_compact_bases
references:
- {source: good-1996-dowker-manifolds, locator: "the rigid-limit construction and Example 2.1, p. 3"}
---
## Statement

The recursively constructed neighbourhoods of
[Good’s ordinal Dowker space](good-ordinal-dowker.md) form a countable compact
clopen neighbourhood basis at each point.

## Proof

The neighbourhoods decrease as their tail index increases. Every point of one
has a basic neighbourhood contained in it, so they are open and give the stated
local bases. Given an open cover of a basic neighbourhood, one member covers
its centre and a whole tail of its pieces. The remaining finitely many pieces
are compact by ordinal induction. This gives a finite subcover. Hausdorffness
then makes each basic neighbourhood closed.
$\blacksquare$
