---
name: Countable deletions preserve Menger and Rothberger selection
kind: transfer
operator: cocountable-refinement
clauses:
  - [~result.menger, arg1.menger]
  - [~arg1.menger, result.menger]
  - [~result.rothberger, arg1.rothberger]
  - [~arg1.rothberger, result.rothberger]
  - [~result.omega-menger, arg1.omega-menger]
  - [~arg1.omega-menger, result.omega-menger]
  - [~result.omega-rothberger, arg1.omega-rothberger]
  - [~arg1.omega-rothberger, result.omega-rothberger]
status: lean
lean: TopologyByExample.CocountableRefinement.omega_selection_iff
lean_proof: >-
  let m := TopologyByExample.CocountableRefinement.point_selection_iff (X := X) (r := .fin);
  let r := TopologyByExample.CocountableRefinement.point_selection_iff (X := X) (r := .one);
  let om := TopologyByExample.CocountableRefinement.omega_selection_iff (X := X) (r := .fin);
  let or' := TopologyByExample.CocountableRefinement.omega_selection_iff (X := X) (r := .one);
  ⟨m.1, m.2, r.1, r.2, om.1, om.2, or'.1, or'.2⟩
---
## Statement

A space and its [cocountable refinement](../operators/cocountable-refinement.md)
agree on the [Menger](../properties/menger.md),
[Rothberger](../properties/rothberger.md),
[$\omega$-Menger](../properties/omega-menger.md) and
[$\omega$-Rothberger](../properties/omega-rothberger.md) properties.

## Proof

In each nonempty finite list of factors, refine the factors one at a
time. The [product theorem](cocountable-refinement-product-selections.md)
preserves Menger and Rothberger selection at each step, taking a
one-point space for the other factor in the case of the first power.
The continuous identity maps in the reverse direction preserve both
properties too. Apply the [finite power criterion](omega-selection-powers.md)
to obtain the two $\omega$ versions. $\blacksquare$
