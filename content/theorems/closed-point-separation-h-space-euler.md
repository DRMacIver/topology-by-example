---
name: 'Vanishing Euler characteristic with compact point closures and countable separation in the quotient'
kind: implication
hypotheses: [compact-point-closures, finite-dimensional, path-connected, h-space, semilocally-contractible, '~rationally-acyclic', countable-closed-point-separation]
conclusion: euler-characteristic-zero
status: lean
lean: TopologyByExample.HSpaceEuler.closures
lean_proof: >-
  TopologyByExample.HSpaceEuler.closures h5 h6
    (TopologyByExample.CountableClosedPointSeparation.simplex h7 h1)
---
## Statement

Let $X$ be a [finite-dimensional](../properties/finite-dimensional.md),
[path connected](../properties/path-connected.md),
[semilocally contractible](../properties/semilocally-contractible.md)
[H-space](../properties/h-space.md) with [compact point closures](../properties/compact-point-closures.md)
and [countable separation at closed points of its Kolmogorov quotient](../properties/countable-closed-point-separation.md).
If $X$ is not [rationally acyclic](../properties/rationally-acyclic.md),
then its [Euler characteristic is zero](../properties/euler-characteristic-zero.md).

## Proof

Every standard simplex is compact and metrizable, hence sequential.
The [closure of the image of each singular simplex is therefore compact](closed-point-separation-sequential-images.md).

Let $K$ be the union of the closures of finitely many simplex images.
It is compact and closed. Given an open neighbourhood assignment, use
finitely many of the assigned sets to cover $K$ and add $X\setminus K$.
Shrink this cover to multiplicity at most $\dim X+1$ and discard the
set assigned to $X\setminus K$. The remaining sets still cover $K$, as
required in the [Euler characteristic criterion](h-space-euler-bounded-refinements.md). $\blacksquare$
