/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BranchHedgehog.Shuffle
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
import TopologyByExample.Theorems.LeafBundle017

/-!
# Three representatives for the homeomorphism orbits

The root, a tip and one interior point of an arm meet all
orbits. Homeomorphisms exchanging two arms and changing one
height parameter suffice.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.BranchHedgehog

open scoped unitInterval

/-- A chosen interior height. -/
def middle : I := ⟨1 / 2, by norm_num, by norm_num⟩

theorem middle_interior : middle.val ∈ Ioo (0 : ℝ) 1 := by norm_num [middle]

theorem interval_move {s t : I} (hs : s.val ∈ Ioo (0 : ℝ) 1)
    (ht : t.val ∈ Ioo (0 : ℝ) 1) : ∃ e : I ≃ₜ I, e 0 = 0 ∧ e s = t := by
  obtain ⟨f, hf, hfix⟩ := HomeoGroups.move_in_interval hs ht
  have hm (z : ℝ) : z ∈ Icc (0 : ℝ) 1 ↔ f z ∈ Icc (0 : ℝ) 1 := by
    by_cases hz : z ∈ Icc (0 : ℝ) 1
    · refine iff_of_true hz ?_
      by_contra hn
      have he : f z = z := f.injective (hfix (f z) (fun h ↦ hn (Ioo_subset_Icc_self h)))
      exact hn (he.symm ▸ hz)
    rw [hfix z (fun h ↦ hz (Ioo_subset_Icc_self h))]
  exact ⟨f.subtype hm, Subtype.ext (hfix 0 (by simp)), Subtype.ext hf⟩

/-- Exchange two arms without changing heights. -/
def exchange (v w : Word) : Space ≃ₜ Space :=
  shuffle (e := Homeomorph.refl I) rfl v w

theorem exchange_arm (v w u : Word) (t : I) :
    exchange v w (arm u t) = arm (Equiv.swap v w u) t := by
  unfold exchange
  rw [shuffle_arm (e := Homeomorph.refl I) rfl]
  simp

theorem representatives (x : Space) :
    ∃ s ∈ ({root, arm [] 1, arm [] middle} : Set Space), ∃ h : Space ≃ₜ Space, h s = x := by
  obtain ⟨w, t, rfl⟩ := exists_arm x
  by_cases h₀ : t = 0
  · exact ⟨root, by simp, Homeomorph.refl _, by simp [h₀]⟩
  by_cases h₁ : t = 1
  · exact ⟨arm [] 1, by simp, exchange [] w, by simp [exchange_arm, h₁]⟩
  have ht : t.val ∈ Ioo (0 : ℝ) 1 :=
    ⟨lt_of_le_of_ne t.property.1 (fun h ↦ h₀ (Subtype.ext h.symm)),
      lt_of_le_of_ne t.property.2 (fun h ↦ h₁ (Subtype.ext h))⟩
  obtain ⟨e, he, hm⟩ := interval_move middle_interior ht
  exact ⟨arm [] middle, by simp, shuffle he [] w, by rw [shuffle_source (e := e) he, hm]⟩

theorem finite_orbits : FinitelyManyOrbitsSpace Space :=
  finitelyManyOrbitsSpace_iff_exists_finite_set.mpr ⟨_, by simp, representatives⟩

end TopologyByExample.BranchHedgehog
