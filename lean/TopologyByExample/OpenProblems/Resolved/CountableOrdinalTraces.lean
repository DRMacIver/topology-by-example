/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch18To37
public import TopologyByExample.OpenProblems.SelectionAndReals
public import TopologyByExample.OpenProblems.PorterWoodsMonkSetTheory
import TopologyByExample.Axioms.Independence.MartinAxiomAleph1
import TopologyByExample.Theorems.OrdinalCardinalities

/-!
# Countable ordinal traces under CH

Transport the countable initial segments of ω₁ to the reals. Their traces on a
countable set stabilize at a countable ordinal. Two other consequences use the
failure of MA(ℵ₁) and the existence of a Luzin set under CH.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open Cardinal Set

namespace TopologyByExample.OpenProblems.Resolved.CountableOrdinalTraces

/-- TBE-OP-1706 holds under CH, using closed initial segments. -/
public theorem op1706 (h : continuum.{0} = ℵ₁) :
    Opit2Ch18To37.NyikosCofinalKurepaFamilyOnReals := by
  obtain ⟨e⟩ := Cardinal.eq.mp (mk_real.trans (h.trans OrdinalCardinalities.omegaOne.symm))
  let B : OmegaOne → Set ℝ := fun a ↦ e ⁻¹' Iic a
  have hb (A : Set ℝ) (ha : A.Countable) : ∃ a, A ⊆ B a := by
    obtain ⟨a, hu⟩ := OmegaOne.bddAbove_of_countable (ha.image e)
    exact ⟨a, fun x hx ↦ hu (mem_image_of_mem _ hx)⟩
  refine ⟨range B, ⟨?_, ?_, ?_⟩, ?_⟩
  · rintro _ ⟨a, rfl⟩
    exact (OmegaOne.countable_Iic a).preimage e.injective
  · intro A ha
    obtain ⟨a, hA⟩ := hb A ha
    exact ⟨B a, mem_range_self a, hA⟩
  · intro A ha
    obtain ⟨a, hA⟩ := hb A ha
    apply (((OmegaOne.countable_Iic a).image fun b ↦ A ∩ B b).insert A).mono
    rintro _ ⟨_, ⟨b, rfl⟩, rfl⟩
    rcases le_total b a with hba | hab
    · exact Or.inr ⟨b, hba, rfl⟩
    · exact Or.inl (inter_eq_left.mpr (hA.trans (preimage_mono (Iic_subset_Iic.mpr hab))))
  · have hi : Function.Injective B := by
      intro a b he
      have hx : ∀ a, e.symm a ∈ B a := fun a ↦ by simp [B]
      have ha := hx a
      have hb := hx b
      rw [he] at ha
      rw [← he] at hb
      exact le_antisymm (by simpa [B] using ha) (by simpa [B] using hb)
    rw [mk_range_eq B hi, OrdinalCardinalities.omegaOne, h]

/-- Under CH the first failure cardinal of Martin's axiom has cofinality at most ℵ₁. -/
public theorem not_op1329 (h : continuum.{0} = ℵ₁) :
    ¬ SelectionAndReals.MartinsAxiomNumberSingularCofAboveAlephOne := by
  rintro ⟨-, hc⟩
  exact hc.not_ge ((Ordinal.cof_ord_le _).trans
    (csInf_le' (show ¬ SetTheory.MartinsAxiomKappa ℵ₁ from
      fun hma ↦ Forcing.not_ch_of_martinsAxiomKappa_aleph1 hma h)))

/-- The Luzin set in TBE-OP-3024 exists outright under CH. -/
public theorem op3024 (h : continuum.{0} = ℵ₁) :
    PorterWoodsMonkSetTheory.HereditaryBorelOrderThreeImpliesLuzinSet :=
  fun _ ↦ SetTheory.existsLuzinSet_of_ch h

end TopologyByExample.OpenProblems.Resolved.CountableOrdinalTraces
