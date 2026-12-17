---
name: An indiscrete double is anticompact iff the space is
kind: transfer
operator: indiscrete-double
rule: iff-all
property: anticompact
status: lean
lean: TopologyByExample.IndiscreteDouble.anticompactSpace_iff
---
## Statement

The [indiscrete double](../operators/indiscrete-double.md) $X \times I_2$ [is anticompact](../properties/anticompact.md) if and only if $X$ does.

## Proof

Because $I_2$ is finite and compact, $K \subseteq X \times I_2$ is compact if and only if its projection to $X$ is compact, and finite if and only if its projection is finite. $\blacksquare$
