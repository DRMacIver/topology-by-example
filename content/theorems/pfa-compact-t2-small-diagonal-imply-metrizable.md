---
name: Small diagonals in compact Hausdorff spaces under PFA
kind: implication
axioms: [pfa]
hypotheses: [compact, t2, small-diagonal]
conclusion: metrizable
status: lean
lean: TopologyByExample.SmallDiagonal.metrizable_of_pfa
lean_proof: "TopologyByExample.SmallDiagonal.metrizable_of_pfa (TopologyByExample.SetTheory.PFAFor.base a1) h3"
references:
- source: dow-pavlov-2006
  locator: Theorem 9
---
## Statement

Assume the [Proper Forcing Axiom](../axioms/pfa.md).
Every [compact](../properties/compact.md)
[Hausdorff](../properties/t2.md) space with a
[small diagonal](../properties/small-diagonal.md) is
[metrizable](../properties/metrizable.md).

## Proof

The space has
[countable tightness](compact-t2-small-diagonal-imply-countable-tightness.md),
so under the Proper Forcing Axiom it is
[sequentially compact](pfa-compact-countably-tight-sequentially-compact.md).
The same axiom [implies the Open Coloring Axiom](pfa-implies-oca.md).
Hence the [colouring argument](oca-compact-t2-sequentially-compact-small-diagonal-imply-metrizable.md)
gives metrizability. $\blacksquare$
