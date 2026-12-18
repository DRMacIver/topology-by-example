---
name: Scattered T₁ spaces satisfying the countable chain condition are cozero complemented
kind: implication
hypotheses: [t1, scattered, countable-chain-condition]
conclusion: cozero-complemented
status: lean
lean: TopologyByExample.CozeroMore.scattered_ccc_complemented
---
## Statement

Every [scattered](../properties/scattered.md) [T₁](../properties/t1.md)
space satisfying the [countable chain condition](../properties/countable-chain-condition.md)
is [cozero complemented](../properties/cozero-complemented.md).

## Proof

Let $I$ be the set of isolated points. It is dense since each nonempty
open set has a relatively isolated point, which is isolated in the whole
space. The singletons of points in $I$ form a pairwise disjoint family
of nonempty open sets, so $I$ is countable. They are also closed by $T_1$.
Every subset of $I$ is thus a countable union of clopen sets and hence
a cozero set.

Given a cozero set $U$, take $I\setminus U$. It is cozero, disjoint
from $U$, and its union with $U$ contains the dense set $I$.
$\blacksquare$
