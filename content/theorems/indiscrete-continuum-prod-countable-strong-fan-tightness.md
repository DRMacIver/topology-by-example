---
name: "Continuum indiscrete product preserves and reflects countable strong fan tightness"
kind: transfer
operator: indiscrete-continuum-prod
rule: iff-all
property: countable-strong-fan-tightness
status: lean
lean: TopologyByExample.IndiscreteProd.fanTightness_iff
---
## Statement

The [continuum indiscrete product](../operators/indiscrete-continuum-prod.md) $X \times I_{\mathfrak{c}}$ has the property [countable strong fan tightness](../properties/countable-strong-fan-tightness.md)
if and only if $X$ does.

## Proof

For any subset $S \subseteq X \times I_{\mathfrak{c}}$, $(x, i) \in \overline{S}$ if and only if $x \in \overline{\pi_1(S)}$. Singleton selections from sequences of sets clustering at $(x, i)$ therefore correspond directly to singleton selections from their first-coordinate projections clustering at $x$. $\blacksquare$
