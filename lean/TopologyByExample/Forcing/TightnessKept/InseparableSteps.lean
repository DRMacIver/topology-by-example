/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompletelyNormalTightness
import Mathlib.Data.Set.Card.Arithmetic

/-!
# Inseparable steps of towers and countable tightness

Let `A` be an increasing `ω₁`-tower and let `g α > α` for each `α < ω₁`. The *steps* of `A` are the
sets `A (g α) \ A α`. They are *inseparable* if no set of naturals almost contains uncountably many
steps and is almost disjoint from uncountably many others. If each increasing `ω₁`-tower has
inseparable steps, then every separable completely normal compact Hausdorff space is countably
tight.

It suffices that no space `γ(A)` is completely normal. Choose uncountably many disjoint intervals
`(α, g α]` and divide them into two uncountable classes. The unions of the two classes are separated
in `γ(A)`. If they have disjoint open neighbourhoods, then the naturals in the first neighbourhood
almost contain the steps of the first class and are almost disjoint from those of the second.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set TopologicalSpace Topology

namespace TopologyByExample

open CompactHausdorff OrdinalCombinatorics GammaNSpace

/-- Every increasing `ω₁`-tower `A` has *inseparable steps*: for some `g` with `α < g α`, no set of
naturals almost contains `A (g α) \ A α` for uncountably many `α` and is almost disjoint from
`A (g α) \ A α` for uncountably many `α`. -/
@[expose] def InseparableSteps : Prop :=
  ∀ A : OmegaOne → Set ℕ, IsIncreasingOmega1Tower A → ∃ g : OmegaOne → OmegaOne,
    (∀ α, α < g α) ∧ ∀ W : Set ℕ, {α | ((A (g α) \ A α) \ W).Finite}.Countable ∨
      {α | ((A (g α) \ A α) ∩ W).Finite}.Countable

variable {A : OmegaOne → Set ℕ}

/-- An open set which contains the points of an interval almost contains the step. -/
private theorem finite_step_diff (hA : IsIncreasingOmega1Tower A) {U : Set (GammaN A)}
    (hU : IsOpen U) {α β : OmegaOne} (h : ∀ γ, α < γ → γ ≤ β → idx γ ∈ U) :
    ((A β \ A α) \ nat ⁻¹' U).Finite := by
  induction β using WellFoundedLT.induction with | ind β ih
  rcases le_or_gt β α with hβ | hβ
  · exact (tower_almostSubset_le hA hβ).subset sdiff_subset
  obtain ⟨⟨δ, F⟩, hδ, hs⟩ := (hasBasis_nhds_idx hA β).mem_iff.mp (hU.mem_nhds (h β hβ le_rfl))
  -- all but finitely many points of the step outside `U` belong to an earlier step
  have key {γ : OmegaOne} (hγ : γ < β) (hl : δ ≤ γ) : ((A β \ A α) \ nat ⁻¹' U).Finite := by
    refine ((ih γ hγ fun ε h1 h2 ↦ h ε h1 (h2.trans hγ.le)).union
      ((lowA_almostSubset hA hl).union F.finite_toSet)).subset ?_
    rintro n ⟨⟨hn, hnα⟩, hnU⟩
    by_cases hnF : n ∈ F
    · exact .inr (.inr hnF)
    by_cases hnδ : n ∈ lowA A δ
    · by_cases hnγ : n ∈ A γ
      · exact .inl ⟨⟨hnγ, hnα⟩, hnU⟩
      · exact .inr (.inl ⟨hnδ, hnγ⟩)
    · exact (hnU (hs (nat_mem_basic.mpr ⟨hn, hnδ, hnF⟩))).elim
  induction δ with
  | bot => exact key hβ bot_le
  | coe δ => exact key (WithBot.coe_lt_coe.mp hδ) le_rfl

/-- Uncountably many of the intervals `(α, g α]` are disjoint. -/
private theorem exists_disjoint_intervals (g : OmegaOne → OmegaOne) :
    ∃ c : OmegaOne → OmegaOne, ∀ ξ η, ξ < η → g (c ξ) ≤ c η := by
  have h (ξ : OmegaOne) (f : ∀ η, η < ξ → OmegaOne) : ∃ β, ∀ η hη, g (f η hη) ≤ β := by
    have : Countable (Iio ξ) := Cardinal.mk_le_aleph0_iff.mp <|
      (OmegaOne.countable_Iio ξ).le_aleph0
    obtain ⟨β, hβ⟩ := OmegaOne.bddAbove_of_countable
      (countable_range fun η : Iio ξ ↦ g (f η η.property))
    exact ⟨β, fun η hη ↦ hβ ⟨⟨η, hη⟩, rfl⟩⟩
  choose F hF using h
  let c := WellFoundedLT.fix F
  refine ⟨c, fun ξ η hξ ↦ ?_⟩
  have := hF η (fun η _ ↦ c η) ξ hξ
  rwa [show c η = F η fun η _ ↦ c η from WellFoundedLT.fix_eq F η]

/-- If a tower has inseparable steps, then the space `γ(A)` is not completely normal. -/
theorem not_completelyNormalSpace_gammaN_of_steps (hA : IsIncreasingOmega1Tower A)
    {g : OmegaOne → OmegaOne} (hg : ∀ α, α < g α)
    (h : ∀ W : Set ℕ, {α | ((A (g α) \ A α) \ W).Finite}.Countable ∨
      {α | ((A (g α) \ A α) ∩ W).Finite}.Countable) : ¬CompletelyNormalSpace (GammaN A) := by
  intro hN
  obtain ⟨c, hc⟩ := exists_disjoint_intervals g
  have hcm : StrictMono c := fun ξ η h ↦ (hg _).trans_le (hc ξ η h)
  obtain ⟨S, T, hu, hST, hcard⟩ :=
    Set.Infinite.exists_union_disjoint_cardinal_eq_of_infinite (infinite_univ (α := OmegaOne))
  have hiff : S.Countable ↔ T.Countable := by
    rw [← Cardinal.le_aleph0_iff_set_countable, hcard, Cardinal.le_aleph0_iff_set_countable]
  have hS : ¬S.Countable := fun h ↦ not_countable_univ (α := OmegaOne) (hu ▸ h.union (hiff.mp h))
  have hT : ¬T.Countable := fun h ↦ hS (hiff.mpr h)
  have hun {R : Set OmegaOne} (hR : ¬R.Countable) : ¬(c '' R).Countable := fun h ↦
    hR ((h.preimage hcm.injective).mono (subset_preimage_image c R))
  let H (R : Set OmegaOne) : Set (GammaN A) := {x | ∃ ξ ∈ R, ∃ γ, c ξ < γ ∧ γ ≤ g (c ξ) ∧ x = idx γ}
  -- the unions of the intervals in two disjoint classes are separated
  have hsep {R R' : Set OmegaOne} (hd : Disjoint R R') : Disjoint (H R) (closure (H R')) := by
    refine disjoint_left.mpr ?_
    rintro _ ⟨ξ, hξ, γ, h1, h2, rfl⟩ hcl
    obtain ⟨_, hx, η, hη, δ, h3, h4, rfl⟩ := mem_closure_iff.mp hcl _ (isOpen_basic hA (c ξ) γ ∅)
      (idx_mem_basic.mpr ⟨WithBot.coe_lt_coe.mpr h1, le_rfl⟩)
    obtain ⟨h5, h6⟩ := idx_mem_basic.mp hx
    rcases lt_trichotomy ξ η with h | rfl | h
    · exact (h3.trans_le (h6.trans (h2.trans (hc _ _ h)))).false
    · exact disjoint_left.mp hd hξ hη
    · exact ((WithBot.coe_lt_coe.mp h5).trans_le (h4.trans (hc _ _ h))).false
  obtain ⟨U, V, hU, hV, hSU, hTV, hUV⟩ :=
    separatedNhds_iff_disjoint.mpr
      (CompletelyNormalSpace.completely_normal (hsep hST.symm).symm (hsep hST))
  have hstep {R : Set OmegaOne} {O : Set (GammaN A)} (hO : IsOpen O) (hR : H R ⊆ O)
      {ξ : OmegaOne} (hξ : ξ ∈ R) : ((A (g (c ξ)) \ A (c ξ)) \ nat ⁻¹' O).Finite :=
    finite_step_diff hA hO fun γ h1 h2 ↦ hR ⟨ξ, hξ, γ, h1, h2, rfl⟩
  rcases h (nat ⁻¹' U) with h | h
  · refine hun hS (h.mono ?_)
    rintro _ ⟨ξ, hξ, rfl⟩
    exact hstep hU hSU hξ
  · refine hun hT (h.mono ?_)
    rintro _ ⟨ξ, hξ, rfl⟩
    exact (hstep hV hTV hξ).subset fun n hn ↦ ⟨hn.1, fun h' ↦ disjoint_left.mp hUV hn.2 h'⟩

/-- If increasing `ω₁`-towers have inseparable steps, then every separable completely normal compact
Hausdorff space is countably tight. -/
theorem InseparableSteps.separableCompletelyNormalTightness (h : InseparableSteps) :
    SeparableCompletelyNormalTightness := by
  by_contra hn
  obtain ⟨A, hA, hN⟩ := not_separableCompletelyNormalTightness_iff.mp hn
  obtain ⟨g, hg, hW⟩ := h A hA
  exact not_completelyNormalSpace_gammaN_of_steps hA hg hW hN

end TopologyByExample
