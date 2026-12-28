---
name: Hereditary paracompactness of duplicates with uncountable fibres
kind: transfer
operator: uncountable-duplicate
rule: iff-all
property: hereditarily-paracompact
status: lean
lean: TopologyByExample.UncountableDuplicate.hereditaryParacompact_iff
---
## Statement

The [duplicate with uncountable fibres](../operators/uncountable-duplicate.md)
of $X$ is [hereditarily paracompact](../properties/hereditarily-paracompact.md)
if and only if $X$ is.

## Proof

The projection onto the original copy is a retraction and all leaves
are isolated. Thus hereditary paracompactness lifts by the
[retraction criterion](hereditarily-paracompact-retract-isolated-complement.md).
It passes back to the original copy by restriction to subspaces. $\blacksquare$
