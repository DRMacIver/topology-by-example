---
name: Spaces without at most one point are nondegenerate
kind: implication
hypotheses: [~subsingleton]
conclusion: nondegenerate
status: lean
lean: not_subsingleton_iff_nontrivial
lean_proof: not_subsingleton_iff_nontrivial.1 ‹¬ Subsingleton X›
---
## Statement

Every space that [has at least two points](../properties/subsingleton.md) is
[nondegenerate](../properties/nondegenerate.md).

## Proof

If not every two points of $X$ are equal, then $X$ contains two distinct points and is therefore
nondegenerate. $\blacksquare$
