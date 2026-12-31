---
name: 'The countable power of a space with dense isolated points is Baire'
kind: transfer
operator: countable-power
clauses:
  - [~arg1.dense-isolated-points, result.baire]
status: lean
lean: TopologyByExample.DenseIsolatedPoints.baire_power
lean_proof: TopologyByExample.DenseIsolatedPoints.baire_power (I := ℕ)
---
## Statement

Suppose $X$ has [dense isolated points](../properties/dense-isolated-points.md).
Then its [countable power](../operators/countable-power.md)
is [Baire](../properties/baire.md).

## Proof

Let $D$ consist of the isolated points of $X$. Then $D$ is discrete
and completely metrizable. Thus $D^{\mathbb N}$ is completely
metrizable and Baire. It is dense in $X^{\mathbb N}$ because each
nonempty basic open set restricts only finitely many coordinates
and $D$ meets every nonempty open subset of $X$.

A countable family of dense open sets of $X^{\mathbb N}$ restricts
to dense open sets of $D^{\mathbb N}$. Their intersection is dense
there and hence dense in $X^{\mathbb N}$. $\blacksquare$
