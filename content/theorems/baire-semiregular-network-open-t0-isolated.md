---
name: Isolated points in open T₀ subspaces of semiregular Baire spaces
kind: general
concerns: {properties: [baire, semiregular, sigma-locally-finite-network, has-nontrivial-convergent-sequence, t0, has-isolated-point]}
status: lean
lean: TopologyByExample.NetworkSequences.isolated_in_open
---
## Statement

Let $X$ be a [semiregular](../properties/semiregular.md)
[Baire space](../properties/baire.md) with a
[σ-locally finite network](../properties/sigma-locally-finite-network.md)
and no [nontrivial convergent sequence](../properties/has-nontrivial-convergent-sequence.md).
Every nonempty open [T₀](../properties/t0.md) subspace of $X$ contains
an [isolated point](../properties/has-isolated-point.md) of $X$.

## Proof

Let $U$ be such a subspace. It contains a
[finite nonempty open set](baire-semiregular-network-finite-open-subsets.md)
$V$. As a subspace of $U$, the set $V$ is T₀. Hence it is
[scattered](finite-t0-implies-scattered.md), so some singleton is open in $V$.
Since $V$ is open in $X$, this singleton is open in $X$. $\blacksquare$
