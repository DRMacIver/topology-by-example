---
name: 'The indiscrete double and the almost P property'
kind: transfer
operator: indiscrete-double
rule: iff-all
property: almost-p-space
status: lean
lean: TopologyByExample.IndiscreteProd.almostP_iff
---
## Statement

The [indiscrete double](../operators/indiscrete-double.md) of $X$
is [an almost P-space](../properties/almost-p-space.md) if and only if $X$ is an almost P-space.

## Proof

The projection onto $X$ is onto since the extra factor is nonempty.
Each nonempty open rectangle uses the whole indiscrete factor, so
all open sets are preimages of open sets in $X$.
Apply [invariance under inducing surjections](almost-p-space-inducing-surjections.md). $\blacksquare$
