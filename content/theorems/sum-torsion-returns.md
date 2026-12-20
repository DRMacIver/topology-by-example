---
name: A return criterion for torsion in the homeomorphism group of a sum
kind: general
concerns: {properties: [torsion-homeomorphism-group], operators: [sum]}
status: lean
lean: TopologyByExample.IndependentProjection.torsionHomeomorphismGroup_sum_iff_returns
---
## Statement

The [sum](../operators/sum.md) $X\sqcup Y$ has a
[torsion homeomorphism group](../properties/torsion-homeomorphism-group.md)
if and only if both summands have torsion homeomorphism groups and for
every self-homeomorphism $h$ of the sum there exists $n>0$ with
$h^n(X)=X$.

## Proof

If every $h$ has finite order, taking $n$ equal to its order gives the
required return. The homeomorphisms of each summand extend by the identity,
so they too have finite order.

Conversely, $h^n$ preserves $X$ and hence also its complement $Y$.
Its restrictions to the two summands have finite orders, say $j$ and $k$.
Then $h^{njk}$ is the identity on both summands. $\blacksquare$
