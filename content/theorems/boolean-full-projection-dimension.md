---
name: 'Subspaces with full small projections are strongly zero-dimensional exactly when the compact factor is zero-dimensional'
kind: general
concerns: {properties: [strongly-zero-dimensional, zero-dimensional, compact, t2]}
status: lean
lean: TopologyByExample.StarUltrafilters.Full.strong_iff
---
## Statement

Let $K$ be a [compact](../properties/compact.md)
[Hausdorff](../properties/t2.md) space, $J$ a set and $\kappa$ an infinite
cardinal with $|K|\le\kappa$. Let $e:X\to K\times 2^J$ induce the topology
of $X$ and have [full projections up to $\kappa$](boolean-full-projection-extension.md),
that is, $e(X)$ projects onto $K\times 2^F$ whenever $|F|\le\kappa$. Then $X$ is
[strongly zero-dimensional](../properties/strongly-zero-dimensional.md)
if and only if $K$ is [zero-dimensional](../properties/zero-dimensional.md).

## Proof

Suppose $K$ is zero-dimensional. For two disjoint zero sets in $X$,
extend the pair of real defining functions as a single map to
$\mathbb R^2$ by [range-preserving extension](boolean-full-projection-extension.md).
The range is unchanged, so it misses $(0,0)$ and the extended zero sets
are disjoint. A finite clopen cover of the first
missing the second exists by compactness and zero-dimensionality of the
product. Pull the union back along $e$.

Conversely, take disjoint zero sets in $K$. Pull them back to $X$
using the first coordinate and separate there by a clopen set.
Extend its indicator as a continuous map $g:K\times 2^J\to 2$.
For any $(k,b)$ a neighbourhood on which $g$ is constant contains
some $e(x)$ with first coordinate $k$, since matching finitely many
bits suffices. Thus over the two zero sets the indicator takes the
required values on entire fibres. Fixing all bits at zero gives a
clopen separator in $K$. Thus $K$ is strongly zero-dimensional. It is
completely regular, so it is
[zero-dimensional](completely-regular-strongly-zero-dimensional-implies-zero-dimensional.md). $\blacksquare$
