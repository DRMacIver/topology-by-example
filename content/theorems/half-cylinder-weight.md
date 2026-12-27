---
name: Weight of a half-cylinder remainder
kind: general
concerns: {properties: [second-countable, weight-at-most-c]}
status: lean
lean: TopologyByExample.HalfCylinder.weightAtMostContinuum
---
## Statement

If $K$ is [second countable](../properties/second-countable.md), the
remainder $R(K)$ of $H(K)=[0,\infty)\times K$ has
[weight at most $\mathfrak c$](../properties/weight-at-most-c.md).

## Proof

The product $H(K)$ is second countable and hence separable. Its image
is dense in the [Stone–Čech compactification](../glossary/stone-cech-compactification.md),
so the compactification is separable too. It is regular, hence has
[a basis of size at most $\mathfrak c$](separable-regular-implies-weight-at-most-c.md).
The traces form a basis of the remainder. $\blacksquare$
