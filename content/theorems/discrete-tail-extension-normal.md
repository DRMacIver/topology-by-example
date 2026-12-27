---
name: 'Normality of the discrete tail extension'
kind: transfer
operator: discrete-tail-extension
rule: iff-all
property: normal
status: lean
lean: TopologyByExample.DiscreteTailExtension.normal_iff
---
## Statement

The [discrete tail extension](../operators/discrete-tail-extension.md) of $X$ is
[normal](../properties/normal.md) if and only if $X$ is.

## Proof

Projection onto the roots is a continuous retraction onto a closed copy
of $X$. The remaining points are isolated, so the
[normality criterion](normality-retract-isolated-complement.md) applies. $\blacksquare$
