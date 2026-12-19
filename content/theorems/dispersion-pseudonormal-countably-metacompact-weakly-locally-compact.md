---
name: Compact neighbourhood closures in weakly locally compact pseudonormal spaces with countable dispersion
kind: implication
hypotheses: [has-countable-dispersion-set, countably-metacompact, pseudonormal, weakly-locally-compact]
conclusion: locally-relatively-compact
status: lean
lean: TopologyByExample.DispersionMinimal.weak
---
## Statement

Let $X$ be a [countably metacompact](../properties/countably-metacompact.md) space
with a [countable dispersion set](../properties/has-countable-dispersion-set.md).
If $X$ is [pseudonormal](../properties/pseudonormal.md) and
[weakly locally compact](../properties/weakly-locally-compact.md), then it is
[locally relatively compact](../properties/locally-relatively-compact.md).

## Proof

Each point closure contains a
[countable closed indistinguishability class](dispersion-minimal-closed-classes.md).
The [shrinking argument at such a class](countable-closed-classes-pseudonormal-weakly-locally-compact.md)
therefore gives each point an open neighbourhood with compact closure. $\blacksquare$
