---
name: σ-compact Scott spaces are hemicompact
kind: implication
hypotheses: [scott, sigma-compact]
conclusion: hemicompact
status: lean
lean: TopologyByExample.ScottCovers.hemicompact
---
## Statement

Every [σ-compact](../properties/sigma-compact.md) space with the
[Scott topology](../properties/scott.md) is
[hemicompact](../properties/hemicompact.md).

## Proof

Write the space as an increasing union of compact sets $K_n$,
taking successive finite unions if necessary. Replace each $K_n$
by its upward closure for the specialisation preorder. This is
still compact, since any finite family of open sets covering
$K_n$ also covers its upward closure.

These upper sets form an increasing cover. Hence
[each compact set lies in one of them](scott-saturated-compact-cover.md),
as required. $\blacksquare$
