---
name: "Indiscrete double preserves and reflects countable strong fan tightness"
kind: transfer
operator: indiscrete-double
rule: iff-all
property: countable-strong-fan-tightness
status: lean
lean: TopologyByExample.IndiscreteProd.fanTightness_iff
---
## Statement

The [indiscrete double](../operators/indiscrete-double.md) $X \times I_2$ has the property [countable strong fan tightness](../properties/countable-strong-fan-tightness.md)
if and only if $X$ does.

## Proof

For any subset $S \subseteq X \times I_2$, $(x, i) \in \overline{S}$ if and only if $x \in \overline{\pi_1(S)}$. Singleton selections from sequences of sets clustering at $(x, i)$ therefore correspond directly to singleton selections from their first-coordinate projections clustering at $x$. $\blacksquare$
