---
name: 'The $d$-space property of a cofinite layer extension'
kind: transfer
operator: cofinite-layer
rule: iff-all
property: d-space
status: lean
lean: TopologyByExample.CofiniteLayer.dSpace_iff
---
## Statement

The [cofinite layer extension](../operators/cofinite-layer.md) $L(X)$ is
a [$d$-space](../properties/d-space.md) if and only if $X$ is a $d$-space.

## Proof

The [T₀ axiom](cofinite-layer-t0.md) passes both ways. The
[specialisation preorder](cofinite-layer-saturated-trace.md) on $X$
is unchanged, and each added point is comparable only to itself.

*From $X$ to $L(X)$.* Suppose $X$ is a $d$-space. A directed set
containing a new point is a singleton, so its supremum belongs to it.
Otherwise the set lies in $X$ and its supremum in $X$ is still its
supremum in $L(X)$, since no added point bounds it. The supremum lies
in its closure.

*From $L(X)$ to $X$.* A nonempty directed subset of $X$ is directed in
$L(X)$. Its supremum there belongs to its closure and so to $X$, which
is closed. This gives the required supremum in $X$. $\blacksquare$
