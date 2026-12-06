---
name: Scattered dyadic compacta are countable
kind: implication
hypotheses:
- dyadic
- scattered
conclusion: countable
status: lean
lean: TopologyByExample.CompactHausdorff.dyadic_scattered_countable
---
## Statement

Every [scattered](../properties/scattered.md) [dyadic](../properties/dyadic.md) compactum is [countable](../properties/countable.md).

## Proof

Every non-metrizable dyadic compactum contains a topological copy of $\{0, 1\}^{\omega_1}$, which has no isolated points and is therefore not scattered. Since scatteredness is hereditary, any scattered dyadic compactum $X$ must be metrizable and in particular first countable. Every first-countable compact Hausdorff scattered space is countable (by well-founded induction on its Cantor–Bendixson height, since the top finite derivative has a countable clopen neighbourhood base whose complementary shells have strictly smaller height). Hence $X$ is countable. $\blacksquare$
