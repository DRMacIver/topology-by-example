---
name: "Double-power-continuum indiscrete product preserves and reflects countable strong fan tightness"
kind: transfer
operator: indiscrete-super-prod
rule: iff-all
property: countable-strong-fan-tightness
status: lean
lean: TopologyByExample.IndiscreteProd.fanTightness_iff
---
## Statement

The [double-power-continuum indiscrete product](../operators/indiscrete-super-prod.md) $X \times I_{2^{2^{\mathfrak{c}}}}$ has the property [countable strong fan tightness](../properties/countable-strong-fan-tightness.md)
if and only if $X$ does.

## Proof

For any subset $S \subseteq X \times I_{2^{2^{\mathfrak{c}}}}$, $(x, i) \in \overline{S}$ if and only if $x \in \overline{\pi_1(S)}$. Singleton selections from sequences of sets clustering at $(x, i)$ therefore correspond directly to singleton selections from their first-coordinate projections clustering at $x$. $\blacksquare$
