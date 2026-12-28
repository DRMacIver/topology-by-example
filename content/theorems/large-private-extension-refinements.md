---
name: Cover refinements on large private extensions
kind: transfer
operator: large-private-extension
clauses:
  - [~result.meta-lindelof, arg1.meta-lindelof]
  - [~result.para-lindelof, arg1.para-lindelof]
  - [~result.submetacompact, arg1.submetacompact]
status: lean
lean: TopologyByExample.LargePrivateExtension.submetacompact
lean_proof: >-
  ⟨TopologyByExample.LargePrivateExtension.metaLindelof,
  TopologyByExample.LargePrivateExtension.paraLindelof,
  TopologyByExample.LargePrivateExtension.submetacompact⟩
---
## Statement

Each of the following properties of the
[large private extension](../operators/large-private-extension.md)
of $X$ passes to $X$.

* [Meta-Lindelöfness](../properties/meta-lindelof.md)
* [Para-Lindelöfness](../properties/para-lindelof.md)
* [Submetacompactness](../properties/submetacompact.md)

## Proof

Extend an open cover of $i(X)$ to an open cover of the extension
by adjoining the open complement of $i(X)$ to each member and
including this complement itself. Restrict the resulting open
refinement, or sequence of open refinements, to $i(X)$ and discard
empty traces. Each point belongs to at most as many members after
restriction as before, and each neighbourhood meets at most as many
members after taking traces. This preserves point-countability, local
countability and the condition that each point has finite order in
some refinement of the sequence. $\blacksquare$
