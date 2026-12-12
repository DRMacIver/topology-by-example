---
name: Sequential compactness and cofinite refinement
kind: transfer
operator: cofinite-refinement
rule: iff-all
property: sequentially-compact
status: lean
lean: TopologyByExample.CofiniteRefinement.seqCompactSpace_iff
---
## Statement

The [cofinite refinement](../operators/cofinite-refinement.md) $R(X)$ is [sequentially
compact](../properties/sequentially-compact.md) if and only if $X$ is sequentially
compact.

## Proof

A sequence convergent in $R(X)$ converges in $X$. Conversely, given a sequence in
$R(X)$, take a subsequence convergent in $X$. If some point occurs infinitely often in
this subsequence, take a constant subsequence. Otherwise it eventually avoids each
finite set and so converges to the same point in $R(X)$. $\blacksquare$
