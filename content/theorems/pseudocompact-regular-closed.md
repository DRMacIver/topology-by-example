---
name: 'Regular closed subspaces of pseudocompact spaces'
kind: general
concerns:
  properties: [completely-regular, pseudocompact]
status: lean
lean: TopologyByExample.OpenClusters.regular_closed
---
## Statement

In a completely regular pseudocompact space the closure of every
open set is [pseudocompact](../properties/pseudocompact.md).

## Proof

Let $F=\overline U$ with $U$ open. If $f\colon F\to\mathbb R$ is
continuous and unbounded in absolute value, the sets
$$
 V_n=\{x\in U: |f(x)|>n\}
$$
are open in the ambient space. Each is nonempty since $U$ is
dense in $F$. The closures have a [common point](pseudocompact-open-intersection.md),
which belongs to $F$ and satisfies $|f(x)|\ge n$ for every $n$. $\blacksquare$
