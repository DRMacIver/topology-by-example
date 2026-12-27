/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SelectionRefinement
public import TopologyByExample.Theorems.StrategicSelectionTests
public import TopologyByExample.Theorems.HurewiczPowerCriterion
public import TopologyByExample.Theorems.GroupableSums
public import TopologyByExample.Theorems.TargetSumsTransfers
import all TopologyByExample.Theorems.CoverGames

/-!
# Selection principles on sums with strategic summands

On a strategically Rothberger summand, countable tests on the traces of a
countable ω-subcover reduce that summand to a countable subset. For the
Hurewicz property in all finite powers we use groupability instead.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function

namespace TopologyByExample.SelectionPrinciples

open CoverGames

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Replace a strategically Rothberger summand by countably many points,
for the purposes of a single ω-cover. -/
theorem omega_test_sum (hx : Wins .point .one .history X) (hy : CountableSubcover .omega Y)
    {U : Set (Set (X ⊕ Y))} (hu : U ∈ omegaCovers (X ⊕ Y)) :
    ∃ D : Set X, D.Countable ∧ ∃ q : X ⊕ Y → D ⊕ Y,
      {V | IsOpen V ∧ ∃ W ∈ U, q ⁻¹' V ⊆ W} ∈ omegaCovers _ := by
  classical
  have hl : Legal .omega U := by
    refine ⟨hu.1.nonempty, hu.1.isOpen, fun _ ↦ hu.1.not_univ, ?_⟩
    intro s hs
    change s.Finite at hs
    simpa only [Finite.coe_toFinset] using hu.2.finite_subset hs.toFinset
  obtain ⟨T, ht, hc, hw⟩ := (TargetTransfers.sum_omega_countable hx.finite hy).out _ hl
  let trace (V : Set (X ⊕ Y)) := Sum.inl ⁻¹' V
  obtain ⟨D, hd, he⟩ := hx.countable_tests (hc.image trace) (by
    rintro _ ⟨W, hW, rfl⟩
    exact (hu.1.isOpen _ (ht hW)).preimage continuous_inl)
  choose d hm hf using he
  let q : X ⊕ Y → D ⊕ Y := Sum.elim (fun x ↦ .inl ⟨d x, hm x⟩) Sum.inr
  let i : D ⊕ Y → X ⊕ Y := Sum.elim (Sum.inl ∘ Subtype.val) Sum.inr
  have hi : Continuous i :=
    (continuous_inl.comp continuous_subtypeVal).sumElim continuous_inr
  refine ⟨D, hd, q, mem_omegaCovers_of_forall_finset_subset (fun _ h ↦ h.1) ?_ ?_⟩
  · rintro ⟨_, W, hW, hs⟩
    exact hu.1.not_univ ((univ_subset_iff.mp hs) ▸ hW)
  intro F
  obtain ⟨W, hW, hs⟩ := hw _ (F.finite_toSet.image i)
  refine ⟨i ⁻¹' W, ⟨(hu.1.isOpen _ (ht hW)).preimage hi, W, ht hW, ?_⟩,
    fun _ ha ↦ hs (mem_image_of_mem i ha)⟩
  rintro (x | y) ha
  · exact hf x (trace W) (mem_image_of_mem trace hW) ha
  · exact ha

/-- A strategically Rothberger summand preserves the γ property. -/
theorem OmegaGamma.sum_strategic (h : OmegaGamma X) (hy : Wins .point .one .history Y) :
    OmegaGamma (X ⊕ Y) := by
  apply (OmegaGamma.invariant (Homeomorph.sumComm X Y)).mpr
  intro U hu
  obtain ⟨D, hd, q, hv⟩ := omega_test_sum hy h.omegaRothberger.finite.countable hu
  have := hd.to_subtype
  exact ((OmegaGamma.invariant (Homeomorph.sumComm X D)).mp h.sum_countable).of_refinement hu hv

/-- A strategically Rothberger summand preserves the δ property. -/
theorem GerlitsNagyDelta.sum_strategic (h : GerlitsNagyDelta X)
    (hy : Wins .point .one .history Y) : GerlitsNagyDelta (X ⊕ Y) := by
  apply (GerlitsNagyDelta.invariant (Homeomorph.sumComm X Y)).mpr
  intro U hu
  obtain ⟨D, hd, q, hv⟩ := omega_test_sum hy h.omegaLindelof hu
  have := hd.to_subtype
  exact ((GerlitsNagyDelta.invariant (Homeomorph.sumComm X D)).mp
    h.sum_countable).of_refinement hv

/-- A strategically Menger summand preserves the Hurewicz property in finite powers. -/
theorem OmegaHurewicz.sum_strategic (h : OmegaHurewicz X)
    (hy : Wins .point .fin .history Y) : OmegaHurewicz (X ⊕ Y) := by
  have hm := h.omegaMenger
  have hg := OmegaChooseGroupable.of_hurewicz_powers hm.countable h
  exact (OmegaChooseGroupable.sum_of_strategicMenger hy hm hg).omegaHurewicz
    ((wins_iff (Homeomorph.sumComm Y X)).mp (TargetTransfers.sum_omega hy hm))

end TopologyByExample.SelectionPrinciples
