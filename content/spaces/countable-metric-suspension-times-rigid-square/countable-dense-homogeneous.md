---
value: false
status: lean
lean: TopologyByExample.UniformSpikes.Product.square_not_cdh
lean_proof: >-
  TopologyByExample.UniformSpikes.Product.square_not_cdh (ℕ × Bool) true
---
Take a countable dense set in $H$ that
[avoids the poles](../countable-metric-suspension/countable-dense-homogeneous.md).
Its product with a countable dense set in $K$, which exists by
[compactness](../rigid-square/compact.md) and
[metrizability](../rigid-square/metrizable.md),
is a countable dense subset of $H\times K$ missing the
[invariant set over the poles](finitely-many-orbits.md).
Adjoin one point of that invariant set. No homeomorphism can send
the enlarged set onto the original one. $\blacksquare$
