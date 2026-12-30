---
name: Testing sequential compactness on compact subspaces
kind: general
concerns:
  properties: [compact, totally-countably-compact, sequentially-compact]
status: lean
lean: TopologyByExample.TotallyCountablyCompactSpace.iff_seqCompact_of_compact_subspaces
---
## Statement

Suppose every [compact](../properties/compact.md) subspace of $X$ is
[sequentially compact](../properties/sequentially-compact.md). Then $X$ is
[totally countably compact](../properties/totally-countably-compact.md)
if and only if it is sequentially compact.

## Proof

*From total countable compactness.* Given a sequence $(x_n)$ in $X$,
choose a compact set $K$ that contains $x_n$ for infinitely many indices
$n$. List those indices in increasing order as $n_0<n_1<\cdots$.
By hypothesis $(x_{n_k})$ has a subsequence converging in $K$.
It also converges in $X$, since the inclusion is continuous.

*From sequential compactness.* Given any sequence, take a convergent
subsequence. Its range together with its limit is
[compact](sequentially-compact-implies-totally-countably-compact.md)
and contains terms of the original sequence at infinitely many indices.
$\blacksquare$
