---
name: Open path components and the absence of Cantor sets imply basic disconnectedness
kind: implication
hypotheses: [open-path-components, ~contains-cantor-set]
conclusion: basically-disconnected
status: lean
lean: TopologyByExample.LocalHomotopy.OpenPathComponents.basicallyDisconnected
---
## Statement

Every space with [open path components](../properties/open-path-components.md)
and no [Cantor set](../properties/contains-cantor-set.md) is
[basically disconnected](../properties/basically-disconnected.md).

## Proof

Every continuous real-valued function is constant on each path component,
since [separating the endpoints of a path would give a Cantor set](separated-path-endpoints-imply-cantor-set.md).
Thus each [cozero set](../glossary/zero-and-cozero-sets.md) and its
complement are unions of open path components. The cozero set is
therefore clopen, so its closure is open. $\blacksquare$
