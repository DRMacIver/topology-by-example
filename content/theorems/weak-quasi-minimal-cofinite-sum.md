---
name: Weak quasi-minimality of sums of cofinite spaces
kind: general
concerns:
  properties: [finite, has-cofinite-topology, toronto]
status: lean
lean: TopologyByExample.TorontoStudy.weak_cofiniteSum
---
## Statement

Let $|X|=\kappa$ be infinite and $p:X\to I$ satisfy
$|I|=\operatorname{cf}(\kappa)<\kappa$. Suppose each fibre has
size less than $\kappa$. Make the fibres open with the
[cofinite topology](../properties/has-cofinite-topology.md).
Then $X$ embeds in every subspace of size $\kappa$.

## Proof

Given $A\subseteq X$ of size $\kappa$, we can [map the fibres
injectively into distinct fibres](singular-copy-partition.md)
with image in $A$. Such a map [embeds the sum of cofinite spaces](cofinite-sum-embedding.md)
into itself, hence into $A$. $\blacksquare$
