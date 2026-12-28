---
name: Weakly locally compact quasi-H-closed spaces are compact-bounded
kind: implication
hypotheses: [quasi-h-closed, weakly-locally-compact]
conclusion: compact-bounded
status: lean
lean: TopologyByExample.QuasiHClosedSpace.compactBounded
---
## Statement

Every [weakly locally compact](../properties/weakly-locally-compact.md)
[quasi-H-closed](../properties/quasi-h-closed.md) space is
[compact-bounded](../properties/compact-bounded.md).

## Proof

There is a [dense compact set](quasi-h-closed-weakly-locally-compact-dense-compact.md),
which [meets all nonempty open sets](dense-compact-implies-compact-bounded.md). $\blacksquare$
