/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.SpmAndArxivSurveys
public import TopologyByExample.OpenProblems.Solutions.CoSober.KernelExample

/-!
# Co-sober spaces do not form a reflective subcategory of `T₀` spaces

Problem TBE-OP-3104 (Xu and Zhao, *Some open problems on well-filtered spaces and sober spaces*,
Question 9.8 of the arXiv version) asks whether the co-sober spaces form a reflective full
subcategory of the `T₀` spaces. C. Shen, X. Xi and D. Zhao, *The reflectivity of some categories
of `T₀` spaces in domain theory*, Rocky Mountain J. Math. 54 (2024), Corollary 3.3 (numbering of
the arXiv version arXiv:2110.01138, whose statement was read), answered no. Their argument shows
that a reflective full subcategory of the `T₀` spaces containing a space that is not `T₁` contains
every sober space, and applies this to Wen and Xu's sober space that is not co-sober (Isbell's
lattice with the lower topology). The Lean proof takes a different route, through the
kernel-retract counterexample of Xu, Xu, Ji and Qiu (arXiv:2611.01531, an unrefereed preprint,
read directly).

* `retract_homeomorph`: the standard fact that a reflective full subcategory is closed under
  retracts, in the form needed here. If `μ : A → R` is a reflection of `A` into a class `ℋ` and
  `A` is a retract of a space `Y` in `ℋ`, then `μ` is a homeomorphism. Indeed the inclusion
  `e : A → Y` factors as `f ∘ μ`; then `g = r ∘ f` satisfies `g ∘ μ = id`, so `μ ∘ g` and the
  identity of `R` both extend `μ`, and uniqueness gives `μ ∘ g = id`.
* `disproved`: van Douwen's space `Z` is a `T₀` space that is a retract of its co-sober chain
  extension; a co-sober reflection of `Z` would therefore be homeomorphic to `Z`, making `Z`
  co-sober, which it is not.

The closure of reflective subcategories under retracts is standard category theory; its
combination with the preprint's example is the agents' own and is not stated in either paper.
Of the paper of Shen, Xi and Zhao, the definitions (Definition 1.3, reflectivity; Definition 3.1,
co-sobriety) and Corollary 3.3 with the paragraph preceding it were read; the proof of their
general theorem was not checked.

## Main results

* `retract_homeomorph`, `disproved`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3104

open SpmAndArxivSurveys CoSober CoSober.KernelExample

/-- If `μ : A → R` is a reflection of `A` into a class `ℋ` and `A` is a retract of a space `Y`
in `ℋ`, then `μ` underlies a homeomorphism `A ≃ₜ R`. -/
theorem retract_homeomorph {ℋ : ∀ (Y : Type), TopologicalSpace Y → Prop} {A R Y : Type}
    [TopologicalSpace A] [TopologicalSpace R] [TopologicalSpace Y] {μ : A → R}
    (hμ : IsReflectionIn ℋ A R μ) (hY : ℋ Y ‹_›) {e : A → Y} {r : Y → A} (he : Continuous e)
    (hr : Continuous r) (hre : ∀ a, r (e a) = a) : Nonempty (A ≃ₜ R) := by
  obtain ⟨hR, hμc, huniv⟩ := hμ
  obtain ⟨f, ⟨hfc, hfμ⟩, -⟩ := huniv Y hY e he
  let g : R → A := r ∘ f
  have hgμ : ∀ a, g (μ a) = a := fun a ↦ by
    simp only [g, Function.comp_apply]
    rw [show f (μ a) = e a from congrFun hfμ a, hre]
  have hgc : Continuous g := hr.comp hfc
  have h₁ : μ ∘ g = id := (huniv R hR μ hμc).unique
    ⟨hμc.comp hgc, funext fun a ↦ by simp [hgμ]⟩ ⟨continuous_id, rfl⟩
  exact ⟨⟨⟨μ, g, hgμ, fun x ↦ congrFun h₁ x⟩, hμc, hgc⟩⟩

/-- **TBE-OP-3104** fails: van Douwen's space has no reflection into the co-sober spaces. -/
theorem disproved : ¬XuZhaoCoSoberReflectiveInTop0 := by
  intro h
  obtain ⟨R, _, μ, hμ⟩ := h Z
  obtain ⟨e⟩ := retract_homeomorph hμ isCoSoberSpace_Y (ChainExt.continuous_mu z₀)
    (ChainExt.continuous_proj z₀) fun _ ↦ rfl
  exact not_isCoSoberSpace_Z (isCoSoberSpace_of_homeomorph e.symm hμ.1)

end TopologyByExample.OpenProblems.Solutions.TbeOp3104
