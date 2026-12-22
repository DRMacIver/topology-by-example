---
name: A countable closed set test for pseudonormality of products
kind: general
concerns: {properties: [pseudonormal, alexandrov, ultraconnected, countable]}
status: lean
lean: TopologyByExample.UltraconnectedProduct.pseudonormal_iff
---
## Statement

Let $X$ be [Alexandrov](../properties/alexandrov.md) and $Y$
[ultraconnected](../properties/ultraconnected.md). The
[product](../operators/product.md) $X\times Y$ is
[pseudonormal](../properties/pseudonormal.md) if and only if
$X$ is pseudonormal or every nonempty closed subset of $Y$ is
uncountable.

## Proof

If $X$ is pseudonormal, so is the
[product](product-alexandrov-ultraconnected-pseudonormal.md).
If every nonempty closed subset of $Y$ is uncountable, then
a nonempty closed set in $X\times Y$ is uncountable too. It meets
some vertical line in a nonempty closed subset of that line.
Pseudonormality follows since only the empty closed set is countable.

Conversely, suppose $X\times Y$ is pseudonormal and $K$ is a
nonempty countable closed subset of $Y$. Let $D,E$ be disjoint
closed subsets of $X$ with $D$ countable. Separate $D\times K$ and
$E\times K$ by disjoint open sets. Their sections at any point of
$K$ are disjoint open neighbourhoods of $D$ and $E$.
