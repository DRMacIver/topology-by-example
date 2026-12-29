/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.BorelSquare.SilverDifference
public import TopologyByExample.OpenProblems.SelectionAndReals

/-!
# The Borel γ-property need not pass to the square

The combined endpoint set has the Borel γ-property under CH. Pulling back
the support tests by the difference map on its square prevents even finite
selection for Borel ω-covers.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function
open Cardinal hiding univ

namespace TopologyByExample.OpenProblems.Resolved.SilverSelection

open TopologicalSpace

open SelectionPrinciples TranslatedGamma SelectionAndReals
open scoped MeasureTheory

private theorem no_selection {X : Type} [TopologicalSpace X] (g : X → ℝ)
    (hg : Continuous g)
    (h : ∀ f : ℕ → ℕ, ∃ x, g x ∉ forbidden ∧ ∀ n, g x ∈ test n (f n)) :
    ¬ SelectionSfin (Rows X) (Rows X) := by
  let V (n k : ℕ) := g ⁻¹' (forbidden ∪ (test n k)ᶜ)
  have hm (n : ℕ) : Monotone (V n) := fun _ _ h ↦
    preimage_mono (union_subset_union (Subset.refl _) (compl_subset_compl.mpr (anti_test n h)))
  have hv (n : ℕ) : range (V n) ∈ Rows X := by
    have hp (k : ℕ) : V n k ≠ univ := by
      obtain ⟨x, hx, ht⟩ := h (fun _ ↦ k)
      intro he
      have h' : x ∈ V n k := he.symm ▸ mem_univ _
      exact h'.elim hx fun h' ↦ h' (ht n)
    have he (x : X) : ∀ᶠ k in atTop, x ∈ V n k := by
      by_cases hx : g x ∈ forbidden
      · exact Eventually.of_forall fun _ ↦ Or.inl hx
      exact (escape_test hx n).mono fun _ hk ↦ Or.inr hk
    refine ⟨isOmegaCover_range_of_eventually (V n) hp he, countable_range _, ?_⟩
    rintro _ ⟨k, rfl⟩
    exact BorelPowers.borel_iff.mpr (hg.borel_measurable
      (countable_forbidden.measurableSet.union (closed_test n k).measurableSet.compl))
  intro hs
  obtain ⟨F, hf, hω⟩ := hs _ hv
  choose f hbound using fun n ↦ exists_bound_finite_subfamily (hm n) (hf n).1.toFinset
    (by rw [(hf n).1.coe_toFinset]; exact (hf n).2)
  obtain ⟨x, hx, ht⟩ := h f
  obtain ⟨W, hw, hW⟩ := hω.1.covers x
  obtain ⟨n, hnW⟩ := mem_iUnion.mp hw
  have hmem := hbound n (show x ∈ ⋃₀ ((hf n).1.toFinset : Set (Set X)) from
    ⟨W, (hf n).1.mem_toFinset.mpr hnW, hW⟩)
  exact hmem.elim hx fun h' ↦ h' (ht n)

/-- Under CH the Borel γ-property of a subset of the line need not even
give finite Borel ω-selection on its square. -/
theorem failure (hCH : 𝔠 = (ℵ₁ : Cardinal.{0})) :
    ∃ X : Set ℝ, SelectionS1 (Rows X) (SpmAndArxivSurveys.borelGammaCovers X) ∧
      ¬ SelectionSfin (Rows (Fin 2 → X)) (Rows (Fin 2 → X)) := by
  obtain ⟨S, hs, hthin⟩ := exists_family hCH
  obtain ⟨g, hg, he⟩ := difference_square hthin
  exact ⟨_, hs.image mark_embedding.continuous, no_selection g hg he⟩

/-- TBE-OP-1004 fails under CH. -/
theorem not_powers (hCH : 𝔠 = (ℵ₁ : Cardinal.{0})) :
    ¬ S1BorelOmegaGammaPreservedByFinitePowers := by
  obtain ⟨X, hs, hf⟩ := failure hCH
  intro h
  apply hf
  apply finite_of_one
  intro U hu
  obtain ⟨V, hv, hγ⟩ := h X 1 hs U hu
  exact ⟨V, hv, hγ.1.isOmegaCover, hγ.2⟩

end TopologyByExample.OpenProblems.Resolved.SilverSelection
