---
name: Local covering obstructions in large private extensions
kind: transfer
operator: large-private-extension
conditions: [arg1.nonempty]
clauses:
  - [~result.locally-lindelof]
  - [~result.locally-ccc]
status: lean
lean: TopologyByExample.LargePrivateExtension.not_local
---
## Statement

The [large private extension](../operators/large-private-extension.md)
of a nonempty space is neither
[locally Lindelöf](../properties/locally-lindelof.md) nor
[locally ccc](../properties/locally-ccc.md).

## Proof

Fix $x\in X$. Any neighbourhood of $i(x)$ contains a leaf
$d(x,r,A_r)$ for each $r\in\mathbb R$ since the $2^{\mathfrak c}$
possible choices outnumber the allowed omissions.
The chosen leaves form an uncountable closed discrete subspace of
the neighbourhood, ruling out Lindelöfness. Their singletons form
an uncountable disjoint family of nonempty open sets in the
neighbourhood. $\blacksquare$
