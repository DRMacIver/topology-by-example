---
name: Complete Baireness of private co-countable extensions
kind: transfer
operator: private-cocountable-extension
conditions: [arg1.nonempty]
rule: iff-all
property: completely-baire
status: lean
lean: TopologyByExample.PrivateCocountableExtension.completelyBaire_iff
---
## Statement

Let $X$ be nonempty. The
[private co-countable extension](../operators/private-cocountable-extension.md)
$P(X,N)$ is [completely Baire](../properties/completely-baire.md)
if and only if both $X$ and $N$ are completely Baire.

## Proof

The original space $X$ and any copy of $N$ belonging to a point of
$X$ are closed and therefore
[inherit complete Baireness](completely-baire-closed-embeddings.md).
Conversely, the copies of $N$ are open and cover all points outside $X$,
so the [open neighbourhood criterion](completely-baire-open-outside.md)
applies. $\blacksquare$
