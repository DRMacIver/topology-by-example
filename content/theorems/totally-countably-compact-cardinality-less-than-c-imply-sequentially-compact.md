---
name: Totally countably compact spaces smaller than the continuum are sequentially compact
kind: implication
hypotheses: [totally-countably-compact, cardinality-less-than-c]
conclusion: sequentially-compact
status: lean
lean: TopologyByExample.TotallyCountablyCompactSpace.seqCompact_of_lt_continuum
---
## Statement

Every [totally countably compact](../properties/totally-countably-compact.md)
space $X$ of [cardinality less than the continuum](../properties/cardinality-less-than-c.md)
is [sequentially compact](../properties/sequentially-compact.md).

## Proof

For every compact subspace $K$ of $X$ we have $|K|\leq |X|<\mathfrak c$.
Thus $K$ is [sequentially compact](compact-cardinality-less-than-c-implies-sequentially-compact.md).
The [compact subspace criterion](totally-countably-compact-sequentially-compact-subspaces.md)
now gives sequential compactness of $X$. $\blacksquare$
