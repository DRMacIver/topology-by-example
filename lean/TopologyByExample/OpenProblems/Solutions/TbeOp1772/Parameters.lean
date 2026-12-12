/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Theorems.LuzinSets
public import Mathlib.MeasureTheory.Constructions.Polish.Basic
public import Mathlib.MeasureTheory.Constructions.UnitInterval

/-!
# Parameters of the Cantor-square construction

Under CH the countable ordinals enumerate both the points of Cantor space and all
uncountable closed subsets of its square. A Borel isomorphism transports Lebesgue probability
from the unit interval to an atomless probability on Cantor space.

This file was written by Codex (OpenAI’s GPT-6) under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Filter MeasureTheory Function
open Cardinal
open scoped Cardinal
namespace TopologyByExample.OpenProblems.Solutions.TbeOp1772.Parameters

/-- Cantor space. -/
abbrev C := ℕ → Bool
/-- The square of Cantor space. -/
abbrev Z := C × C

/-- Cantor space has cardinality continuum. -/
theorem card_C : #C = 𝔠 := by simp [C]

/-- Cantor space is uncountable. -/
theorem not_countable_C : ¬ Countable C := by
  intro h
  exact (not_le_of_gt aleph0_lt_continuum) (card_C ▸ (mk_le_aleph0_iff.mpr h))

/-- Interleaving the coordinates identifies the Cantor square with Cantor space. -/
theorem square_homeo : Nonempty (Z ≃ₜ C) :=
  ⟨(Homeomorph.sumPiEquivProdPi ℕ ℕ (fun _ ↦ Bool)).symm.trans
    (Homeomorph.piCongrLeft (Y := fun _ : ℕ ↦ Bool) Equiv.natSumNatEquivNat)⟩

/-- Cantor space carries an atomless Borel probability measure. -/
theorem exists_measure : ∃ μ : Measure C, IsProbabilityMeasure μ ∧ NullSingletonClass μ := by
  have hI : ¬ Countable unitInterval := by
    intro h
    have hc : (univ : Set unitInterval).Countable := countable_univ
    have hm : (volume : Measure unitInterval) univ = 0 := hc.measure_zero _
    simp at hm
  let e := PolishSpace.measurableEquivNatBoolOfNotCountable hI
  refine ⟨volume.map e, Measure.isProbabilityMeasure_map_iff e.measurable.aemeasurable |>.2
    inferInstance, ⟨fun y ↦ ?_⟩⟩
  rw [Measure.map_apply e.measurable (measurableSet_singleton _)]
  have he : e ⁻¹' {y} = {e.symm y} := by
    ext a
    exact e.toEquiv.eq_symm_apply.symm
  rw [he, measure_singleton]

/-- CH gives an enumeration of Cantor space by the countable ordinals. -/
theorem exists_points (hCH : Cardinal.continuum.{0} = aleph 1) :
    ∃ x : OmegaOne → C, Surjective x := by
  have h : #C ≤ #OmegaOne := by rw [card_C, OrdinalCardinalities.omegaOne, hCH]
  obtain ⟨e⟩ := h
  exact ⟨invFun e, (leftInverse_invFun e.injective).surjective⟩

/-- CH gives an enumeration of the uncountable closed sets of the Cantor square. -/
theorem exists_closed (hCH : Cardinal.continuum.{0} = aleph 1) :
    ∃ H : OmegaOne → Set Z, (∀ a, ¬ (H a).Countable) ∧
      ∀ s : Set Z, IsClosed s → ¬ s.Countable → ∃ a, H a = s := by
  classical
  obtain ⟨V, hs⟩ := LuzinGeneric.exists_openSequences_enumeration (Y := Z) hCH
  have hu : ¬ (univ : Set Z).Countable := by
    intro h
    have : Countable Z := countable_univ_iff.mp h
    exact not_countable_C ((show Surjective (Prod.fst : Z → C) from Prod.fst_surjective).countable)
  let H (a : OmegaOne) :=
    if (↑(V a 0 0) : Set Z)ᶜ.Countable then Set.univ else (↑(V a 0 0) : Set Z)ᶜ
  refine ⟨H, fun a ↦ ?_, fun s hc hn ↦ ?_⟩
  · dsimp [H]
    split <;> assumption
  · obtain ⟨a, ha⟩ := hs (fun _ _ ↦ ⟨sᶜ, hc.isOpen_compl⟩)
    exact ⟨a, by simp [H, ha, hn]⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp1772.Parameters
