---
name: Nondegenerate spaces do not have at most one point
kind: implication
hypotheses: [nondegenerate]
conclusion: ~subsingleton
status: lean
lean: not_subsingleton_iff_nontrivial
lean_proof: not_subsingleton_iff_nontrivial.2 inferInstance
---
## Statement

Every [nondegenerate](../properties/nondegenerate.md) space
[has at least two points](../properties/subsingleton.md).

## Proof

A nondegenerate space contains two distinct points, so it cannot have at most one point.
$\blacksquare$
