---
name: The square of every homeomorphism of a sum of two rigid spaces is the identity
kind: general
concerns: {properties: [rigid, torsion-homeomorphism-group], operators: [sum]}
status: lean
lean: TopologyByExample.IndependentProjection.square_eq_one_of_rigid
---
## Statement

If $X$ and $Y$ are [rigid](../properties/rigid.md), then every
self-homeomorphism $h$ of the [sum](../operators/sum.md) $X\sqcup Y$
satisfies $h^2=\mathrm{id}$.

## Proof

The sum has [commuting homeomorphisms](sum-rigid-abelian.md).
As in the [clopen subspace criterion](sum-clopen-match-abelian.md),
the square $h^2$ preserves both summands. Its restriction to each
is therefore the identity by rigidity. $\blacksquare$
