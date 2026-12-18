---
name: 'Compact coherence of retracts'
kind: general
concerns: {properties: [k1-space]}
status: lean
lean: TopologyByExample.CompactTests.coherent_retract
---
## Statement

Every retract of a [$k_1$-space](../properties/k1-space.md) is a $k_1$-space.

## Proof

Suppose $r:Y\to X$ and $i:X\to Y$ are continuous with $ri=\mathrm{id}_X$.
If $A\subseteq X$ has relatively open trace on every compact set, then
$r^{-1}(A)$ has the same property, since each compact subset of $Y$ has
compact image. Thus $r^{-1}(A)$ is open in $Y$ and
$A=i^{-1}(r^{-1}(A))$ is open in $X$. $\blacksquare$
