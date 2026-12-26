---
name: 'The indiscrete double and the Volterra property'
kind: transfer
operator: indiscrete-double
rule: iff-all
property: volterra
status: lean
lean: TopologyByExample.IndiscreteProd.volterra_iff
---
## Statement

The [indiscrete double](../operators/indiscrete-double.md) of $X$
is [Volterra](../properties/volterra.md) if and only if $X$ is Volterra.

## Proof

The projection onto $X$ is onto since the extra factor is nonempty.
Each nonempty open rectangle uses the whole indiscrete factor, so
all open sets are preimages of open sets in $X$.
Apply [invariance under inducing surjections](volterra-inducing-surjections.md). $\blacksquare$
