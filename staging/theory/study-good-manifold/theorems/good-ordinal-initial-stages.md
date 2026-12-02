---
name: Countable metrizable initial stages of Good’s space
kind: general
status: lean
lean: TopologyByExample.GoodDowker.ordinal_initial_segments
references:
- {source: good-1996-dowker-manifolds, locator: "the rigid-limit construction, p. 3; Example 2.1, p. 4"}
---
## Statement

Every proper closed ordinal initial segment of
[Good’s ordinal Dowker space](good-ordinal-dowker.md) is countable, clopen,
and metrizable with the induced topology.

## Proof

Basic neighbourhoods lie below their centres and can be chosen to avoid any
earlier ordinal initial segment. Thus each closed initial segment and its
complement are open. It is countable because its ordinal bound is countable.
First countability makes a countable space second countable. The inherited
regular Hausdorff topology is therefore metrizable.
$\blacksquare$
