---
name: Cantor sets in duplicates with uncountable fibres
kind: transfer
operator: uncountable-duplicate
rule: iff-all
property: contains-cantor-set
status: lean
lean: TopologyByExample.UncountableDuplicate.cantor_iff
---
## Statement

The [duplicate with uncountable fibres](../operators/uncountable-duplicate.md)
of $X$ [contains a Cantor set](../properties/contains-cantor-set.md)
if and only if $X$ does.

## Proof

The Cantor set has no isolated points. A copy in the duplicate must
therefore avoid the leaves and lie in $i(X)$. Conversely the embedding
$i$ carries any Cantor set in $X$ into the duplicate. $\blacksquare$
