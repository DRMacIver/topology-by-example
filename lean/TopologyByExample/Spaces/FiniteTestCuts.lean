/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FiniteTestTips

/-!
# Reading a cut by local finite choices

For a single cut the common tests need to give a conflict only
on pairs on opposite sides.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FiniteTests.Data

open Set Topology TopologicalSpace

variable (D : Data)

open Space

/-- Local tests separating the tips of a designated cut. -/
def LocalCut (A : Set D.Y) : Prop :=
  ∃ h : D.Y → Finset D.I, ∀ y ∈ A, ∀ z ∉ A, D.Conflict y z (h y) (h z)

theorem local_of_reads {A : Set D.Y} {i : D.I} (h : D.Reads A i) : D.LocalCut A :=
  ⟨fun _ ↦ {i}, fun y hy z hz ↦
    ⟨i, Finset.mem_singleton_self _, Finset.mem_singleton_self _, h y hy z hz⟩⟩

theorem cut_iff {A : Set D.Y} : D.LocalCut A ↔
    SeparatedNhds (tip '' A : Set D.Space) (tip '' Aᶜ) := by
  classical
  constructor
  · rintro ⟨h, hh⟩
    let U (y) := D.patch y (h y) 0
    have hu (y) := D.patch_open y (h y) 0
    refine ⟨⋃ y ∈ A, U y, ⋃ y ∈ Aᶜ, U y, isOpen_biUnion fun y _ ↦ hu y,
      isOpen_biUnion fun y _ ↦ hu y, ?_, ?_, ?_⟩
    · rintro _ ⟨y, hy, rfl⟩
      exact mem_biUnion hy (D.mem_patch _ _ _)
    · rintro _ ⟨y, hy, rfl⟩
      exact mem_biUnion hy (D.mem_patch _ _ _)
    refine disjoint_left.mpr fun x hx hy ↦ ?_
    obtain ⟨y, hya, hx⟩ := mem_iUnion₂.mp hx
    obtain ⟨z, hza, hy⟩ := mem_iUnion₂.mp hy
    exact disjoint_left.mp (D.disjoint_iff.mpr (hh y hya z hza)) hx hy
  rintro ⟨U, V, hu, hv, hs, ht, hd⟩
  let W (y) := if y ∈ A then U else V
  have hw (y) : ∃ J k, D.patch y J k ⊆ W y := by
    by_cases hy : y ∈ A
    · rw [show W y = U from ite_eq_left hy]
      exact D.open_iff.mp hu y (hs (mem_image_of_mem _ hy))
    rw [show W y = V from ite_eq_right hy]
    exact D.open_iff.mp hv y (ht (mem_image_of_mem _ (mem_compl hy)))
  choose h k hh using hw
  refine ⟨h, fun y hy z hz ↦ D.disjoint_iff.mp ((show Disjoint (W y) (W z) from ?_).mono
    (hh y) (hh z))⟩
  simpa only [W, ite_eq_left hy, ite_eq_right hz] using hd

end TopologyByExample.FiniteTests.Data
