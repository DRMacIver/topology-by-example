---
name: Testing pseudocompactness by countable clopen partitions
kind: general
concerns:
  properties: [strongly-zero-dimensional, pseudocompact]
status: lean
lean: TopologyByExample.ClopenPartitions.pseudocompact_of_finite_range
---
## Statement

Suppose $X$ is [strongly zero-dimensional](../properties/strongly-zero-dimensional.md).
If every locally constant function $X\to\mathbb N$ has finite image,
then $X$ is [pseudocompact](../properties/pseudocompact.md).

## Proof

Let $f\colon X\to\mathbb R$ be continuous. For each $n\in\mathbb N$
the disjoint sets $\{|f|\le n\}$ and $\{|f|\ge n+1\}$ are zero sets,
witnessed by $\max(|f|-n,0)$ and $\max(n+1-|f|,0)$.
Choose a clopen set $U_n$ containing the first and missing the second.

Assign to $x$ the least $n$ with $x\in U_n$. The fibre at $n$ is
$U_n\setminus\bigcup_{k<n}U_k$, so this function is locally constant
and therefore has finite image. Choose an upper bound $N$ for the
indices attained. Then $|f|<N+1$ everywhere. $\blacksquare$
