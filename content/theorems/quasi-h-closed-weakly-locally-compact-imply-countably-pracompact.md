---
name: Weakly locally compact quasi-H-closed spaces are countably pracompact
kind: implication
hypotheses: [quasi-h-closed, weakly-locally-compact]
conclusion: countably-pracompact
status: lean
lean: TopologyByExample.QuasiHClosedSpace.countablyPracompact
---
## Statement

Every [weakly locally compact](../properties/weakly-locally-compact.md)
[quasi-H-closed](../properties/quasi-h-closed.md) space is
[countably pracompact](../properties/countably-pracompact.md).

## Proof

There is a [dense compact set](quasi-h-closed-weakly-locally-compact-dense-compact.md),
and [every sequence in it has a cluster point](dense-compact-implies-countably-pracompact.md). $\blacksquare$
