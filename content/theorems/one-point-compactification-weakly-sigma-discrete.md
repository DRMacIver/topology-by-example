---
name: 'Weak σ-discreteness of the one-point compactification'
kind: transfer
operator: one-point-compactification
rule: iff-all
property: weakly-sigma-discrete
status: lean
lean: TopologyByExample.WeaklySigmaDiscreteSpace.onePoint_iff
---
## Statement

The [one-point compactification](../operators/one-point-compactification.md)
of $X$ is [weakly σ-discrete](../properties/weakly-sigma-discrete.md)
if and only if $X$ is.

## Proof

Restricting the discrete layers to $X$ preserves closedness of the finite
initial unions. Conversely, put the singleton at infinity first, followed
by the discrete layers of $X$ in their original order. The complement
of each nonempty finite initial union is open in $X$, hence in the
compactification. $\blacksquare$
