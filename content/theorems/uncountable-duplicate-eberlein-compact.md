---
name: Eberlein compactness of duplicates with uncountable fibres
kind: transfer
operator: uncountable-duplicate
rule: iff-all
property: eberlein-compact
status: lean
lean: TopologyByExample.UncountableDuplicate.eberlein_iff
---
## Statement

The [duplicate with uncountable fibres](../operators/uncountable-duplicate.md)
of $X$ is [Eberlein compact](../properties/eberlein-compact.md)
if and only if $X$ is.

## Proof

Suppose $X$ is Eberlein compact. The one-point compactification of
the discrete set $E=X\times\mathbb R$ is Eberlein compact too.
Sending each point of $E$ to the corresponding unit vector in
$\mathbb R^E$ and infinity to zero is a continuous injection of
a compact space into a Hausdorff space. Every vector in the image
has support of size at most one.

The duplicate is a [compact](uncountable-duplicate-compact.md)
subspace of the [product](product-eberlein-compact.md) of these two
Eberlein compacta. Restricting the coordinate embedding to it preserves
finite supports above every positive threshold. Conversely, $X$ is a closed copy inside the
duplicate, so the same restriction argument applies. $\blacksquare$
