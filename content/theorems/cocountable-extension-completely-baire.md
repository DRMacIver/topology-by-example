---
name: Complete Baireness of co-countable extensions
kind: transfer
operator: cocountable-extension
rule: iff-all
property: completely-baire
status: lean
lean: TopologyByExample.CocountableExtension.completelyBaire_iff
---
## Statement

The [co-countable extension](../operators/cocountable-extension.md)
$C(X,N)$ is [completely Baire](../properties/completely-baire.md)
if and only if both $X$ and $N$ are completely Baire.

## Proof

The copy of $X$ and each free copy of $N$ are closed, so
[inherit complete Baireness](completely-baire-closed-embeddings.md).
Conversely, each point outside $X$ lies in an open copy of $N$.
Apply the [open neighbourhood criterion](completely-baire-open-outside.md).
$\blacksquare$
