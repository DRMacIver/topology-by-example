---
name: Corson compactness of duplicates with uncountable fibres
kind: transfer
operator: uncountable-duplicate
rule: iff-all
property: corson-compact
status: lean
lean: TopologyByExample.UncountableDuplicate.corson_iff
---
## Statement

The [duplicate with uncountable fibres](../operators/uncountable-duplicate.md)
of $X$ is [Corson compact](../properties/corson-compact.md)
if and only if $X$ is.

## Proof

Suppose $X$ is Corson compact. The one-point compactification of
the discrete set $E=X\times\mathbb R$ is Corson compact too.
Sending each point of $E$ to the corresponding unit vector in
$\mathbb R^E$ and infinity to zero is a continuous injection of
a compact space into a Hausdorff space. Every vector in the image
has support of size at most one.

The duplicate is a [compact](uncountable-duplicate-compact.md)
subspace of the [product](product-corson-compact.md) of these two
Corson compacta. Restricting the coordinate embedding to it preserves
countable supports. Conversely, $X$ is a closed copy inside the
duplicate, so the same restriction argument applies. $\blacksquare$
