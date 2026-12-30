---
name: Stationary sets of countable ordinals are never σ-discrete
kind: general
concerns: {properties: [sigma-discrete, locally-countable]}
status: lean
lean: TopologyByExample.ChartOrdinal.not_sigma
---
## Statement

A [stationary](../glossary/club-and-stationary-sets.md)
subset of $\omega_1$ with the order subspace
topology is never [σ-discrete](../properties/sigma-discrete.md).

## Proof

If a stationary set is a countable union, some member $T$ of the
union is stationary, since countably many closed unbounded sets
have closed unbounded intersection. For each $b$ choose $e(b)\in T$
above $b$. The ordinals $c>0$ satisfying $e(b)<c$ for all $b<c$
form a closed unbounded set. Choose such a $c\in T$. Then $c$
is the supremum of $T\cap[0,c)$, so $c$ is not isolated in $T$. $\blacksquare$
