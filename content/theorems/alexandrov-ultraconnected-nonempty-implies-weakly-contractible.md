---
name: Nonempty ultraconnected Alexandrov spaces are weakly contractible
kind: implication
hypotheses: [alexandrov, ultraconnected]
conditions: [nonempty]
conclusion: weakly-contractible
status: lean
lean: TopologyByExample.LocalHomotopy.weak_of_ultraconnected
---
## Statement

Every nonempty [ultraconnected](../properties/ultraconnected.md)
[Alexandrov](../properties/alexandrov.md) space is
[weakly contractible](../properties/weakly-contractible.md).

## Proof

Each finite-dimensional sphere is compact, so every continuous map
from it to the space
[is nullhomotopic](alexandrov-ultraconnected-nullhomotopy.md).
$\blacksquare$
