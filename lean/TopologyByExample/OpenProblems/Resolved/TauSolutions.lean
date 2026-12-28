/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TauChoose
public import TopologyByExample.Theorems.GammaPowers
public import TopologyByExample.OpenProblems.SelectionAndReals
public import TopologyByExample.OpenProblems.Opit2Ch01To17
import TopologyByExample.Theorems.TinyBundle014

/-!
# Additivity and powers for selections of τ-covers

The classes `S₁(Γ, Τ)` and `S₁(Τ, Τ)` of sets of reals are closed under unions, and `S₁(Ω, Τ)`
is the Gerlits–Nagy property, hence implies the Hurewicz property and passes to finite powers.
The questions are Problems 7.3, 7.5 and 7.6 in Tsaban, *Selection principles and special sets of
reals* (Open Problems in Topology II, 2007). The power argument for `S₁(Ω, Γ)` is due to Gerlits
and Nagy, the passage from `S₁(Γ, Γ)` to the Hurewicz property to Scheepers.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Function

namespace TopologyByExample.OpenProblems.Resolved.TauSelections

open SelectionPrinciples

/-- The two inclusions into a union of two sets of reals. -/
private theorem pieces (X Y : Set ℝ) :
    ∃ f : ∀ b : Bool, ↥(bif b then X else Y) → ↥(X ∪ Y), (∀ b, Continuous (f b)) ∧
      ∀ x, ∃ b a, f b a = x := by
  have h (b : Bool) : (bif b then X else Y) ⊆ X ∪ Y := by
    cases b
    · exact subset_union_right
    · exact subset_union_left
  refine ⟨fun b ↦ inclusion (h b), fun b ↦ continuous_inclusion (h b), ?_⟩
  rintro ⟨x, hx | hx⟩
  · exact ⟨true, ⟨x, hx⟩, rfl⟩
  · exact ⟨false, ⟨x, hx⟩, rfl⟩

/-- TBE-OP-3739. The class `S₁(Γ, Τ)` of sets of reals is closed under unions of two sets. -/
theorem op3739 : Opit2Ch01To17.TsabanS1GammaTauAdditive := by
  intro X Y hX hY
  obtain ⟨f, hf, hc⟩ := pieces X Y
  refine selectionS1_mono (gammaGamma_of_selectsOn (selectsOn_of_pieces f hf hc fun b ↦ ?_))
    subset_rfl gammaCovers_subset_tauCovers
  cases b
  · exact selectsOn_univ_of_gammaTau hY
  · exact selectsOn_univ_of_gammaTau hX

/-- TBE-OP-4804. The class `S₁(Τ, Τ)` of sets of reals is closed under unions of two sets. -/
theorem op4804 : SelectionAndReals.S1TauTauAdditive := by
  intro X Y hX hY
  obtain ⟨f, hf, hc⟩ := pieces X Y
  exact tauTau_of_pieces f hf hc fun b ↦ by
    cases b
    · exact hY
    · exact hX

/-- TBE-OP-2176. For sets of reals `S₁(Ω, Τ)` implies the Hurewicz property. -/
theorem op2176 : SelectionAndReals.S1OmegaTauImpliesHurewicz := by
  intro X _ h
  have hg : GerlitsNagy X := omegaTau_iff_omegaGamma.mp h
  have hh : Hurewicz X := hurewicz_of_sOne_gamma_gamma fun U hU ↦
    hg U fun n ↦ gammaCovers_subset_omegaCovers (hU n)
  intro U hU
  obtain ⟨F, hF, hr⟩ := hh U (fun n ↦ (hU n).1) fun n ↦ (hU n).2
  exact ⟨fun n ↦ F n, fun n ↦ ⟨(F n).finite_toSet, hF n⟩, hr⟩

/-- TBE-OP-4789. For sets of reals `S₁(Ω, Τ)` passes to all positive finite powers. -/
theorem op4789 : SelectionAndReals.S1OmegaTauPreservedByFinitePowers := by
  intro X k h
  exact omegaTau_iff_omegaGamma.mpr (selectionS1_of_omegaGamma
    ((omegaGamma_of_selectionS1 (omegaTau_iff_omegaGamma.mp h)).pi_fin (k + 1)))

end TopologyByExample.OpenProblems.Resolved.TauSelections
