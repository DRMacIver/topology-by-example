---
name: Products of weakly Lindelöf spaces with compact spaces
kind: transfer
operator: product
clauses:
  - [~arg1.weakly-lindelof, ~arg2.compact, result.weakly-lindelof]
  - [~arg1.compact, ~arg2.weakly-lindelof, result.weakly-lindelof]
status: lean
lean: TopologyByExample.weaklyLindelofSpace_prod_compact
lean_proof: >-
  ⟨fun _ _ ↦ TopologyByExample.weaklyLindelofSpace_prod_compact,
   fun _ _ ↦ TopologyByExample.weaklyLindelofSpace_compact_prod⟩
---
## Statement

The product of a [weakly Lindelöf](../properties/weakly-lindelof.md)
space and a [compact](../properties/compact.md) space is weakly Lindelöf.

## Proof

Let $X$ be weakly Lindelöf and $Y$ compact. Given an open cover of
$X\times Y$, cover each $\{x\}\times Y$ by finitely many members.
By the tube lemma their union contains $U_x\times Y$ for some open
neighbourhood $U_x$ of $x$. Choose countably many of the $U_x$ with
dense union in $X$. The corresponding finite families together are
countable and have dense union in the product. Exchanging the factors
gives the other order. $\blacksquare$
