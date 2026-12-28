---
name: Countable deletions preserve Hurewicz selection in finite powers
kind: transfer
operator: cocountable-refinement
clauses:
  - [~result.hurewicz, arg1.hurewicz]
  - [~arg1.hurewicz, result.hurewicz]
  - [~result.omega-hurewicz, arg1.omega-hurewicz]
  - [~arg1.omega-hurewicz, result.omega-hurewicz]
status: lean
lean: TopologyByExample.CocountableRefinement.omega_hurewicz_iff
lean_proof: >-
  let h := TopologyByExample.CocountableRefinement.hurewicz_iff (X := X);
  let oh := TopologyByExample.CocountableRefinement.omega_hurewicz_iff (X := X);
  ⟨h.1, h.2, oh.1, oh.2⟩
---
## Statement

A space and its [cocountable refinement](../operators/cocountable-refinement.md)
agree on the [Hurewicz](../properties/hurewicz.md) and
[$\omega$-Hurewicz](../properties/omega-hurewicz.md) properties.

## Proof

In each finite power refine one coordinate at a time, taking the
product of the remaining factors as $Y$ in the
[product theorem](cocountable-refinement-hurewicz-product.md).
For the first power take $Y$ to be a singleton. This preserves
the Hurewicz property at every step. Conversely, the identity from
the refined product onto the original one is continuous, and
[continuous images](hurewicz-continuous-images.md) of Hurewicz
spaces are Hurewicz. $\blacksquare$
