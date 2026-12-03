---
name: Sequentially compact T1 P-spaces are finite
kind: general
status: lean
lean: TopologyByExample.PSpace.finite_of_seqCompactSpace
references:
- source: misra-1972
  locator: Proposition 4.1
concerns:
  properties:
  - p-space
---
## Statement

Every [sequentially compact](../properties/sequentially-compact.md) [T₁](../properties/t1.md) [P-space](../properties/p-space.md) is finite.

## Proof

Suppose for a contradiction that $X$ is infinite, and choose an injective sequence $(x_n)_{n \in \mathbb{N}}$ in $X$. By sequential compactness, $(x_n)$ has a convergent subsequence. Because every T₁ P-space is [sequentially discrete](p-space-sequentially-discrete.md), that subsequence is eventually constant, contradicting that a subsequence of an injective sequence is injective. $\blacksquare$
