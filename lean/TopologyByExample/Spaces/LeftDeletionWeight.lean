/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LeftDeletionLocal
public import TopologyByExample.Cardinals.Basic
public import TopologyByExample.Theorems.SigmaCompactSubmetrizable
public import Mathlib.Analysis.Real.Cardinality

/-!
# The exact weight of left deletion lines

A basic open set is an ordinary open set with at most one additional
point. Conversely a basis member excluding an approaching sequence
and a right-hand rational marker determine that point.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LeftDeletion

open Cardinal Cardinals

namespace Line

theorem cardinality (I : Rule) : #(Line I) = 𝔠 :=
  (mk_congr (coord I)).trans mk_real

theorem weight_bound (I : Rule) : WeightAtMostContinuum (Line I) := by
  let S := {V : Set ℝ | IsOpen V}
  let d (p : ℝ × S) : Set (Line I) := interior (val ⁻¹' insert p.1 p.2.val)
  refine ⟨range d, ?_, mk_range_le.trans ?_⟩
  · refine isTopologicalBasis_of_isOpen_of_nhds ?_ ?_
    · rintro _ ⟨_, rfl⟩
      exact isOpen_interior
    intro x U hx ho
    obtain ⟨V, hv, hm, F, hf, hs⟩ := open_iff.mp ho x hx
    let W : S := ⟨V \ insert x.val F, hv.sdiff hf.closed⟩
    have he : insert x.val W.val = V \ F := by
      ext y
      by_cases hy : y = x.val
      · simp [hy, hm, hf.avoids]
      simp [W, hy]
    have hd : d (x.val, W) = val ⁻¹' (V \ F) := by
      dsimp only [d]
      rw [he, (basic hv hf).interior_eq]
    refine ⟨_, mem_range_self (x.val, W), ?_, ?_⟩
    · rw [hd]
      exact ⟨hm, hf.avoids⟩
    rwa [hd]
  have : CountableNetwork ℝ :=
    CountableNetwork.of_continuous_injective continuous_id Function.injective_id
  rw [mk_prod, lift_id, lift_id, mk_real]
  exact mul_le_of_le aleph0_le_continuum le_rfl CountableNetwork.mk_isOpen_le_continuum

theorem weight_eq (I : Rule) : weight (Line I) = 𝔠 := by
  classical
  apply le_antisymm (weight_le_continuum_iff.mpr (weight_bound I))
  obtain ⟨B, hb, hm⟩ := exists_basis_mk_le_weight (Line I)
  have hs (x : Line I) : ∃ U : B, ∃ q : ℚ, x.val < q ∧
      val ⁻¹' Ico x.val (q : ℝ) ⊆ U.val ∧ ∀ y : Line I, y.val < x.val →
        ∃ z ∉ U.val, z.val ∈ Ioo y.val x.val := by
    obtain ⟨W, hw, hx, he⟩ := barrier x
    obtain ⟨U, hu, hv, hsub⟩ := hb.exists_subset_of_mem_open hx hw
    obtain ⟨b, h, hi⟩ := right ((hb.isOpen hu).mem_nhds hv)
    obtain ⟨q, hq, ht⟩ := exists_rat_btwn h
    refine ⟨⟨U, hu⟩, q, hq, (preimage_mono (Ico_subset_Ico_right ht.le)).trans hi, ?_⟩
    intro y hy
    obtain ⟨z, hz, hz'⟩ := he y hy
    exact ⟨z, fun h' ↦ hz (hsub h'), hz'⟩
  choose U q hq hi he using hs
  have hj : Injective (fun x ↦ (U x, q x)) := by
    have hxy (x y : Line I) (h : (U x, q x) = (U y, q y)) : y.val ≤ x.val := by
      by_contra! hn
      obtain ⟨z, hz, ht⟩ := he y x hn
      obtain ⟨e₁, e₂⟩ := Prod.mk.inj h
      rw [← e₁] at hz
      exact hz (hi x ⟨ht.1.le, ht.2.trans (by rw [e₂]; exact hq y)⟩)
    intro x y h
    exact Line.ext ((hxy y x h.symm).antisymm (hxy x y h))
  rw [← cardinality I]
  apply (mk_le_of_injective hj).trans
  rw [mk_prod, lift_id, lift_id]
  exact mul_le_of_le (aleph0_le_weight _) hm (mk_le_aleph0.trans (aleph0_le_weight _))

end Line

end TopologyByExample.LeftDeletion
