/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.TightnessKept.InseparableSteps
import all TopologyByExample.Forcing.TightnessKept.InseparableSteps

/-!
# Two classes of steps of a tower

Let `A` be an increasing `ω₁`-tower. A pair `α < β` of countable ordinals gives the interval
`(α, β]` and the step `A β \ A α`. We consider two classes of pairs such that every interval of
the first class is disjoint from every interval of the second. A set of naturals separates the
classes if it almost contains all steps of the first class and is almost disjoint from all steps of
the second. If every increasing `ω₁`-tower has two such classes which no set separates, then every
separable completely normal compact Hausdorff space is countably tight.

This is a consequence of the existence of inseparable steps. It does not mention uncountable
subclasses, and it is therefore kept by more forcing iterations.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set TopologicalSpace Topology

namespace TopologyByExample

open CompactHausdorff OrdinalCombinatorics GammaNSpace

/-- Every increasing `ω₁`-tower `A` has two classes `S` and `T` of pairs `α < β` such that the
intervals `(α, β]` of `S` are disjoint from those of `T`, and no set of naturals almost contains
`A β \ A α` for all pairs in `S` and is almost disjoint from `A β \ A α` for all pairs in `T`. -/
@[expose] def UnseparatedSteps : Prop :=
  ∀ A : OmegaOne → Set ℕ, IsIncreasingOmega1Tower A → ∃ S T : OmegaOne → Set OmegaOne,
    (∀ α β, β ∈ S α → α < β) ∧ (∀ α β, β ∈ T α → α < β) ∧
    (∀ α β γ δ, β ∈ S α → δ ∈ T γ → β ≤ γ ∨ δ ≤ α) ∧
    ∀ W : Set ℕ, ¬((∀ α β, β ∈ S α → ((A β \ A α) \ W).Finite) ∧
      ∀ α β, β ∈ T α → ((A β \ A α) ∩ W).Finite)

variable {A : OmegaOne → Set ℕ}

/-- If a tower has two classes of steps with disjoint intervals which no set separates, then the
space `γ(A)` is not completely normal. -/
theorem not_completelyNormalSpace_gammaN_of_unseparated (hA : IsIncreasingOmega1Tower A)
    {S T : OmegaOne → Set OmegaOne}
    (hST : ∀ α β γ δ, β ∈ S α → δ ∈ T γ → β ≤ γ ∨ δ ≤ α)
    (h : ∀ W : Set ℕ, ¬((∀ α β, β ∈ S α → ((A β \ A α) \ W).Finite) ∧
      ∀ α β, β ∈ T α → ((A β \ A α) ∩ W).Finite)) : ¬CompletelyNormalSpace (GammaN A) := by
  intro hN
  let H (R : OmegaOne → Set OmegaOne) : Set (GammaN A) :=
    {x | ∃ α β, β ∈ R α ∧ ∃ γ, α < γ ∧ γ ≤ β ∧ x = idx γ}
  -- the unions of the intervals in the two classes are separated
  have hsep {R R' : OmegaOne → Set OmegaOne}
      (hd : ∀ α β γ δ, β ∈ R α → δ ∈ R' γ → β ≤ γ ∨ δ ≤ α) : Disjoint (H R) (closure (H R')) := by
    refine disjoint_left.mpr ?_
    rintro _ ⟨α, β, hβ, ξ, h1, h2, rfl⟩ hcl
    obtain ⟨_, hx, γ, δ, hδ, η, h3, h4, rfl⟩ := mem_closure_iff.mp hcl _ (isOpen_basic hA α ξ ∅)
      (idx_mem_basic.mpr ⟨WithBot.coe_lt_coe.mpr h1, le_rfl⟩)
    obtain ⟨h5, h6⟩ := idx_mem_basic.mp hx
    rcases hd α β γ δ hβ hδ with h | h
    · exact (h3.trans_le (h6.trans (h2.trans h))).false
    · exact ((WithBot.coe_lt_coe.mp h5).trans_le (h4.trans h)).false
  obtain ⟨U, V, hU, hV, hSU, hTV, hUV⟩ :=
    separatedNhds_iff_disjoint.mpr (CompletelyNormalSpace.completely_normal
      (hsep fun α β γ δ h h' ↦ (hST γ δ α β h' h).symm).symm (hsep hST))
  have hstep {R : OmegaOne → Set OmegaOne} {O : Set (GammaN A)} (hO : IsOpen O) (hR : H R ⊆ O)
      {α β : OmegaOne} (hβ : β ∈ R α) : ((A β \ A α) \ nat ⁻¹' O).Finite :=
    finite_step_diff hA hO fun γ h1 h2 ↦ hR ⟨α, β, hβ, γ, h1, h2, rfl⟩
  exact h (nat ⁻¹' U) ⟨fun α β hβ ↦ hstep hU hSU hβ, fun α β hβ ↦ (hstep hV hTV hβ).subset
    fun n hn ↦ ⟨hn.1, fun h' ↦ disjoint_left.mp hUV hn.2 h'⟩⟩

/-- If increasing `ω₁`-towers have two classes of steps with disjoint intervals which no set
separates, then every separable completely normal compact Hausdorff space is countably tight. -/
theorem UnseparatedSteps.separableCompletelyNormalTightness (h : UnseparatedSteps) :
    SeparableCompletelyNormalTightness := by
  by_contra hn
  obtain ⟨A, hA, hN⟩ := not_separableCompletelyNormalTightness_iff.mp hn
  obtain ⟨S, T, -, -, hST, hW⟩ := h A hA
  exact not_completelyNormalSpace_gammaN_of_unseparated hA hST hW hN

end TopologyByExample
