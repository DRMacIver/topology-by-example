---
name: Anticompact k₁-spaces are Alexandrov
kind: implication
hypotheses: [anticompact, k1-space]
conclusion: alexandrov
status: lean
lean: TopologyByExample.alexandrov_of_anticompact_k1
---
## Statement

Every [anticompact](../properties/anticompact.md)
[$k_1$-space](../properties/k1-space.md) is [Alexandrov](../properties/alexandrov.md).

## Proof

Let $U$ be an arbitrary intersection of open sets. Every compact subspace
is finite, so on it the intersection defining $U$ has only finitely
many distinct open traces. Hence $U$ has open trace on each compact
subspace. Applying the $k_1$ property to its complement shows that
$U$ is open. $\blacksquare$
