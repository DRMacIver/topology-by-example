---
name: Submetacompactness descends from a crossed extension
kind: transfer
operator: crossed-extension
clauses:
  - [~result.submetacompact, arg1.submetacompact]
status: lean
lean: TopologyByExample.CrossedExtension.submetacompact_of_extension
---
## Statement

If the [crossed extension](../operators/crossed-extension.md) of $X$ is
[submetacompact](../properties/submetacompact.md), so is $X$.

## Proof

Given an open cover of $X$, extend each member to an open set in the
extension, and add the open complement of $X$. Take a sequence of
open refinements witnessing submetacompactness. At every stage take
the nonempty traces on $X$. These form open refinements of the
original cover. At a point of $X$, any stage with only finitely many
members through the point still has this property after taking traces.
$\blacksquare$
