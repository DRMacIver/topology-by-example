/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.Dimension.WageProduct
public import TopologyByExample.OpenProblems.Solutions.Dimension.WageRecursion

/-!
# Two strongly zero-dimensional spaces with a positive-dimensional product

A ZFC example: a Hausdorff zero-dimensional space `wageC₁`, all of whose finite powers are
Lindelöf, and a subspace `wageS₂` of the Cantor space `ℕ → Bool`, whose product is not strongly
zero-dimensional. The construction is M. Wage's Example 1 (Proc. Natl. Acad. Sci. USA 75 (1978),
4671–4672), with T. Przymusiński's `n`-cardinality condition (Topology Proc. 2 (1977), 233–241)
added to the recursion that chooses `wageS₂`, so that all finite powers of `wageC₁` are Lindelöf
(as in O. Sipacheva, arXiv:2207.04961, Lemma 2).

* `wageC₁` is the Cantor space with its topology refined at the points of a Bernstein-type set
  `wageS₂` by convergent-sequence neighbourhoods (`Refined wageData`);
* `wageS₂` carries the subspace topology of the Cantor space, so it is separable metrizable and
  strongly zero-dimensional;
* `not_stronglyZeroDimensional_wage`: `wageC₁ × wageS₂` is not strongly zero-dimensional;
* `lindelofSpace_pi_wageC₁`: every finite power of `wageC₁` is Lindelöf;
* `exists_isTopologicalBasis_wageC₁`: the identity map `wageC₁ → ℕ → Bool` is continuous and
  `wageC₁` has a base of clopen sets that are closed in the Cantor space.

`wageC₁` is Hausdorff, zero-dimensional and Lindelöf by the instances on `Refined`.

## Relation to the literature

Sipacheva's examples (arXiv:2303.08878, arXiv:2507.14889) take their spaces `C₁` and `S₂` from
M. G. Charalambous, *Dimension Theory* (Springer, 2019), Theorem 27.5 and Example 27.8. That book
was not consulted; the spaces here are Wage's instead, and only the properties that Sipacheva's
construction uses are proved for them (`SipachevaSpaces`). Wage's paper describes the construction
and the function on the product, but does not give the proof that the product is not strongly
zero-dimensional. The proof formalized in `WageFrontier`, `WageInfConv`, `WageCore` and
`WageProduct` follows a reconstruction of that argument produced by an OpenAI Codex literature
run, which was checked by hand and then formalized; it is not a transcription of a published
proof.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.Dimension.Wage

/-- The refined Cantor space of Wage's example. -/
abbrev wageC₁ : Type := Refined wageData

/-- The separable metrizable factor of Wage's example, a subset of the Cantor space. -/
def wageS₂ : Set (ℕ → Bool) := wageData.A

/-- **The product of Wage's two spaces is not strongly zero-dimensional.** -/
theorem not_stronglyZeroDimensional_wage :
    ¬ TopologyByExample.OpenProblems.StronglyZeroDimensional (wageC₁ × wageS₂) :=
  not_stronglyZeroDimensional_prod wageData

/-- Every finite power of the refined Cantor space is Lindelöf. -/
theorem lindelofSpace_pi_wageC₁ (n : ℕ) : LindelofSpace (Fin n → wageC₁) :=
  lindelofSpace_pi wageData n

/-- The refined Cantor space is finer than the Cantor space and has a base of clopen sets that are
closed in the Cantor space. -/
theorem exists_isTopologicalBasis_wageC₁ :
    Continuous (toRefined wageData).symm ∧ ∃ B : Set (Set wageC₁), IsTopologicalBasis B ∧
      ∀ U ∈ B, IsClopen U ∧ IsClosed ((toRefined wageData).symm '' U) :=
  ⟨continuous_toRefined_symm wageData, exists_isTopologicalBasis_isClosed_cantor wageData⟩

example : T2Space wageC₁ := inferInstance
example : ZeroDimensionalSpace wageC₁ := inferInstance
example : LindelofSpace wageC₁ := inferInstance

end TopologyByExample.Dimension.Wage
