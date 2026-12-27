/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SplitSequenceTopology

/-!
# Clopen row and ray tails

The tails are open in their own right. To miss a given row or ray,
use the bounded intersections of rows and directions and the eventual
disjointness of different patches.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.SplitSequences.Data

open Set Space

variable {X F : Type} [TopologicalSpace F] (M : Data X F)

theorem row_trace (x : X) (k : ℕ) (u : X × ℕ) :
    IsClopen (site u ⁻¹' M.row x k) := by
  by_cases h : u.1 = x ∧ k ≤ u.2
  · have h' : site u ⁻¹' M.row x k = univ := by
      apply eq_univ_of_forall
      intro a
      exact (site_row (M := M) (a := a)).mpr h
    rw [h']
    exact isClopen_univ
  have h' : site u ⁻¹' M.row x k = ∅ := by
    apply eq_empty_of_forall_notMem
    intro a hp
    exact h ((site_row (M := M) (a := a)).mp hp)
  rw [h']
  exact isClopen_empty

theorem ray_trace (d : Direction X) (k : ℕ) (u : X × ℕ) :
    IsClopen (site u ⁻¹' M.ray d k) := by
  by_cases h : u ∈ d.cells ∧ k ≤ u.2
  · have h' : site u ⁻¹' M.ray d k = M.patch d u.2 := by
      ext a
      simp [h.1, h.2]
    rw [h']
    exact M.clopen d u.2
  have h' : site u ⁻¹' M.ray d k = ∅ := by
    apply eq_empty_of_forall_notMem
    intro a ha
    exact h ⟨(site_ray.mp ha).1, (site_ray.mp ha).2.1⟩
  rw [h']
  exact isClopen_empty

theorem row_clopen (x : X) (k : ℕ) : IsClopen (M.row x k) := by
  refine ⟨?_, isOpen_iff.mpr ⟨fun u ↦ (M.row_trace x k u).2, ?_, ?_⟩⟩
  · rw [← isOpen_compl_iff, isOpen_iff]
    refine ⟨fun u ↦ (M.row_trace x k u).1.isOpen_compl,
      fun y hy ↦ ⟨0, disjoint_left.mp (row_apart (mt tip_row.mpr hy))⟩, fun d _ ↦ ?_⟩
    obtain ⟨l, _, hl⟩ := M.row_ray x d
    exact ⟨l, disjoint_left.mp (hl.symm.mono_right (row_mono (Nat.zero_le _)))⟩
  · intro y hy
    obtain rfl := tip_row.mp hy
    exact ⟨k, Subset.rfl⟩
  exact fun _ h ↦ (limit_row h).elim

theorem ray_clopen (d : Direction X) (k : ℕ) : IsClopen (M.ray d k) := by
  refine ⟨?_, isOpen_iff.mpr ⟨fun u ↦ (M.ray_trace d k u).2, ?_, ?_⟩⟩
  · rw [← isOpen_compl_iff, isOpen_iff]
    refine ⟨fun u ↦ (M.ray_trace d k u).1.isOpen_compl, fun x _ ↦ ?_, fun e he ↦ ?_⟩
    · obtain ⟨l, hl, _⟩ := M.row_ray x d
      exact ⟨l, disjoint_left.mp (hl.mono_right (ray_mono (Nat.zero_le _)))⟩
    obtain ⟨l, hl⟩ := M.ray_apart (mt limit_ray.mpr he)
    exact ⟨l, disjoint_left.mp (hl.mono_right (ray_mono (Nat.zero_le _)))⟩
  · exact fun _ h ↦ (tip_ray h).elim
  intro e he
  obtain rfl := limit_ray.mp he
  exact ⟨k, Subset.rfl⟩

end TopologyByExample.SplitSequences.Data
