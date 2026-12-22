---
name: 'A cofinite layer extension is sequentially compact if and only if the original space is'
kind: transfer
operator: cofinite-layer
rule: iff-all
property: sequentially-compact
status: lean
lean: TopologyByExample.CofiniteLayer.seqCompactSpace_iff
---
## Statement

The [cofinite layer extension](../operators/cofinite-layer.md) $L(X)$ is
[sequentially compact](../properties/sequentially-compact.md) if and only if $X$ is sequentially compact.

## Proof

*From $X$ to $L(X)$.* Suppose $X$ is sequentially compact. Any sequence
in the added layer has either a constant subsequence or only finitely
many terms equal to each given point. In the latter case it eventually
avoids any finite set, so it converges to every point of the layer.
The extension is therefore a
[union of two sequentially compact sets](union-sequentially-compact.md)
and is sequentially compact.

*From $L(X)$ to $X$.* A sequence in $X$ with a convergent subsequence
in $L(X)$ has that subsequence converging in $X$, since $X$ is closed. $\blacksquare$
