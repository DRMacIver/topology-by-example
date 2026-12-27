---
name: "Lindelöf neighbourhoods in regular countably compact spaces"
kind: implication
hypotheses: [regular, countably-compact, locally-lindelof]
conclusion: weakly-locally-compact
status: lean
lean: TopologyByExample.LocallyLindelofSpace.of_countablyCompact
---
## Statement

A [regular](../properties/regular.md) [countably compact](../properties/countably-compact.md)
space that is [locally Lindelöf](../properties/locally-lindelof.md)
is [weakly locally compact](../properties/weakly-locally-compact.md).

## Proof

At each point shrink a Lindelöf neighbourhood to a closed
neighbourhood $K$. It is Lindelöf as a closed subset of the former
and countably compact as a closed subset of the whole space. Every
open cover of $K$ therefore has a countable subcover and hence a finite one. $\blacksquare$
