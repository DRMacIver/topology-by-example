/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BranchHedgehog.Shuffle
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.HomeomorphismGroupExamples
import Mathlib.Topology.Maps.Proper.Basic

/-!
# Compact-open convergence of single-arm compressions

Square the height on one arm at a time. On any compact set,
the part outside a chosen neighbourhood of the root sees at
most finitely many arms. Use neighbourhoods preserved by
inward radial motion.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.BranchHedgehog

open scoped unitInterval

/-- The homeomorphism of the unit interval which squares each height. -/
def compress : I ≃ₜ I := HomeoGroups.unitIntervalPow 2 (by norm_num)

theorem compress_val (t : I) : (compress t).val = t.val ^ 2 := by
  change t.val ^ (2 : ℝ) = t.val ^ 2
  exact_mod_cast Real.rpow_natCast t.val 2

theorem compress_zero : compress 0 = 0 := Subtype.ext (by simp [compress_val])

/-- Square the height on arm `w` and fix all other arms. -/
def press (w : Word) : Space ≃ₜ Space := shuffle compress_zero w w

theorem press_arm (w v : Word) (t : I) :
    press w (arm v t) = arm v (if v = w then compress t else t) := by
  unfold press
  rw [shuffle_arm (e := compress) compress_zero]
  simp

theorem press_inward (w : Word) (x : Space) : ∃ s, press w x = shrink s x := by
  obtain ⟨v, t, rfl⟩ := exists_arm x
  by_cases he : v = w
  · refine ⟨t, ?_⟩
    have ht : compress t = t * t := Subtype.ext (by simp [compress_val, pow_two])
    rw [press_arm, ite_eq_left he, ht, shrink_arm]
  exact ⟨1, by rw [press_arm, ite_eq_right he, shrink_one]⟩

theorem eventually_fixed {K : Set Space} (hk : IsCompact K) (hr : root ∉ K) :
    ∀ᶠ w in cofinite, ∀ x ∈ K, press w x = x := by
  have ha : K ⊆ ⋃ v, sector v := by
    intro x hx
    exact mem_iUnion.mpr (away (fun h ↦ hr (h ▸ hx)))
  obtain ⟨F, hf⟩ := hk.elim_finite_subcover _ open_sector ha
  filter_upwards [F.finite_toSet.eventually_cofinite_notMem] with w hw
  intro x hx
  obtain ⟨v, hv, hm⟩ := mem_iUnion₂.mp (hf hx)
  have hn : v ≠ w := fun e ↦ hw (e ▸ hv)
  rw [← on_arm hm, press_arm, ite_eq_right hn]

theorem eventually_maps {K U : Set Space} (hk : IsCompact K) (hu : IsOpen U) (hs : K ⊆ U) :
    ∀ᶠ w in cofinite, MapsTo (press w) K U := by
  let V := {x | ∀ s, shrink s x ∈ U}
  have hv : IsOpen V := by
    let F := uncurry shrink ⁻¹' Uᶜ
    have he : V = (Prod.snd '' F)ᶜ := by
      ext x
      simp [V, F, uncurry, mem_image]
    rw [he]
    have hc : IsClosed F := hu.isClosed_compl.preimage continuous_shrink
    exact (isClosedMap_snd_of_compactSpace _ hc).isOpen_compl
  have hr : root ∉ K ∩ Vᶜ :=
    fun h ↦ h.2 (fun s ↦ (shrink_root s).symm ▸ hs h.1)
  filter_upwards [eventually_fixed (hk.inter_right hv.isClosed_compl) hr] with w hw
  intro x hx
  by_cases hm : x ∈ V
  · obtain ⟨s, he⟩ := press_inward w x
    exact he.symm ▸ hm s
  rw [hw x ⟨hx, hm⟩]
  exact hs hx

end TopologyByExample.BranchHedgehog
