/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OpcArensSpace
public import TopologyByExample.Theorems.ClosedRetracts

/-!
# A dense subspace with a nonclosed retract

Delete the column limits from the one-point compactification of Arens space.
Every neighbourhood of infinity contains all the grid points in sufficiently
late columns. Consequently sending the apex to infinity and fixing every other
remaining point is continuous. The image omits just the nonisolated apex.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Filter Topology OnePoint

namespace TopologyByExample.SubspaceExperiment.DeletedLimits

open ArensSpace

/-- Retain both the apex and infinity, and all isolated grid points. -/
abbrev space : Set (OnePoint ArensSpace) := (range fun m ↦ ↑(ArensSpace.lim m))ᶜ

private def apex : space := ⟨↑top, by simp [space]⟩
private def extra : space := ⟨∞, by simp [space]⟩
private def grid (m n : ℕ) : space := ⟨↑(pt m n), by simp [space]⟩

/-- Each omitted point is still a limit of a column of grid points. -/
theorem dense : Dense space := by
  intro x
  by_cases hx : x ∈ space
  · exact subset_closure hx
  obtain ⟨m, rfl⟩ := not_not.mp hx
  exact mem_closure_of_tendsto ((continuous_coe.tendsto _).comp
    (tendsto_pt_lim m Function.injective_id)) (.of_forall fun n ↦ (grid m n).property)

/-- No ambient neighbourhood of the apex can omit all column limits. -/
theorem not_open : ¬IsOpen space := by
  intro ho
  obtain ⟨m, hm⟩ := ((ArensSpace.isOpen_iff.mp (ho.preimage continuous_coe)).2 apex.property).exists
  exact hm (mem_range_self m)

private theorem closed_apex : IsClosed {apex} := by
  have hc : IsClosed {((top : ArensSpace) : OnePoint ArensSpace)} := by
    rw [← image_singleton, isClosed_image_coe]
    refine ⟨?_, isCompact_singleton⟩
    rw [← isOpen_compl_iff, ArensSpace.isOpen_iff]
    simp
  rw [← Subtype.val_injective.preimage_image {apex}, image_singleton]
  exact hc.preimage continuous_subtypeVal

private theorem not_closed_compl : ¬IsClosed {apex}ᶜ := by
  intro hc
  obtain ⟨U, hu, he⟩ := IsEmbedding.subtypeVal.isOpen_iff.mp (isClosed_compl_iff.mp hc)
  have ho := ArensSpace.isOpen_iff.mp (hu.preimage continuous_coe)
  have ht : apex ∈ Subtype.val ⁻¹' U := by rw [he]; exact rfl
  obtain ⟨m, hm⟩ := (ho.2 ht).exists
  obtain ⟨n, hn⟩ := (ho.1 m hm).exists
  have h : grid m n ∈ Subtype.val ⁻¹' U := hn
  rw [he] at h
  exact ArensSpace.noConfusion (OnePoint.coe_injective (congrArg Subtype.val
    (show grid m n = apex from h)))

private theorem tail_open (N : ℕ) :
    IsOpen {x : ArensSpace | ∀ m, x.column = Option.some m → N ≤ m} := by
  rw [ArensSpace.isOpen_iff]
  refine ⟨fun _ hm ↦ .of_forall fun _ ↦ hm, fun _ ↦ ?_⟩
  rw [Nat.cofinite_eq_atTop]
  filter_upwards [eventually_ge_atTop N] with m hm k hk
  exact Option.some.inj hk ▸ hm

/-- The complement of the apex is a retract which is not closed. -/
theorem not_closedRetracts : ¬ClosedRetracts space := by
  classical
  intro h
  let f (x : space) := if x = apex then extra else x
  have hne : extra ≠ apex := fun e ↦ infty_ne_coe top (congrArg Subtype.val e)
  refine not_closed_compl (h.out _ f ?_ (fun x ↦ ?_) (fun x hx ↦ ite_eq_right hx))
  · refine continuous_def.mpr fun U hu ↦ isOpen_iff_forall_mem_open.mpr fun x hx ↦ ?_
    by_cases he : x = apex
    · subst x
      have hi : extra ∈ U := by simpa [f] using hx
      obtain ⟨W, hw, rfl⟩ := IsEmbedding.subtypeVal.isOpen_iff.mp hu
      obtain ⟨N, hN⟩ := OpcArensSpace.exists_column_bound ((isOpen_def.mp hw).1 hi)
      refine ⟨_, ?_, (isOpen_image_coe.mpr (tail_open N)).preimage continuous_subtypeVal,
        ⟨top, by simp, rfl⟩⟩
      rintro y ⟨a, ha, he⟩
      by_cases hy : y = apex
      · simpa [f, hy] using hi
      rw [mem_preimage, show f y = y from ite_eq_right hy, mem_preimage, ← he]
      cases a with
      | top => exact (hy (Subtype.ext he.symm)).elim
      | lim m => exact (y.property ⟨m, he⟩).elim
      | pt m n => exact not_not.mp (hN m n (ha m rfl))
    · refine ⟨U ∩ {apex}ᶜ, ?_, hu.inter closed_apex.isOpen_compl, by simpa [f, he] using hx, he⟩
      exact fun y hy ↦ by rw [mem_preimage, show f y = y from ite_eq_right hy.2]; exact hy.1
  · by_cases hx : x = apex <;> simp [f, hx, hne]

end TopologyByExample.SubspaceExperiment.DeletedLimits
