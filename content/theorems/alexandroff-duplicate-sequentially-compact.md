---
name: Sequential compactness and Alexandroff duplicates
kind: transfer
operator: alexandroff-duplicate
rule: iff-all
property: sequentially-compact
status: lean
lean: TopologyByExample.AlexandroffDuplicate.seqCompactSpace_iff
---
## Statement

The [Alexandroff duplicate](../operators/alexandroff-duplicate.md) $D(X)$ is
[sequentially compact](../properties/sequentially-compact.md) if and only if $X$ is
sequentially compact.

## Proof

The inner copy is closed, so it inherits sequential compactness.

Suppose $X$ is sequentially compact. Given a sequence in $D(X)$, take a constant
subsequence if an outer point occurs infinitely often. Otherwise choose a subsequence
whose projection converges to some $x$. This subsequence converges to $i(x)$, since
its projections eventually belong to each neighbourhood of $x$ and its terms
eventually avoid each finite set of outer points. $\blacksquare$
