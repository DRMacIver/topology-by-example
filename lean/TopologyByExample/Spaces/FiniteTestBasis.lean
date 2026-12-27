/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FiniteTestTopology

/-!
# Clopen bases at the tips

Record any finite prescription identifying the tip, alongside
the prescribed neighbourhood tests.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FiniteTests.Data

open Set Topology TopologicalSpace

variable (D : Data)

open Space

/-- A finite set of tests distinguishing the indicated tip. -/
def Identifies (y : D.Y) (J : Finset D.I) : Prop :=
  ∀ z : D.Y, y ≠ z → ∃ i ∈ J, D.label i y ≠ D.label i z

theorem clopen {y : D.Y} {J : Finset D.I} (h : D.Identifies y J) (k : ℕ) :
    IsClopen (D.patch y J k) := by
  refine ⟨isOpen_compl_iff.mp (D.open_iff.mpr fun z hz ↦ ?_), D.patch_open _ _ _⟩
  obtain ⟨i, hi, hne⟩ := h z (fun he ↦ hz he.symm)
  exact ⟨{i}, 0, Disjoint.subset_compl_right
    (D.disjoint_iff.mpr ⟨i, Finset.mem_singleton_self _, hi, hne.symm⟩)⟩

theorem refine {U : Set D.Space} (hu : IsOpen U) {y : D.Y} (hy : tip y ∈ U) :
    ∃ J k, D.Identifies y J ∧ D.patch y J k ⊆ U := by
  classical
  obtain ⟨J, k, hj⟩ := D.open_iff.mp hu y hy
  obtain ⟨L, hl⟩ := D.distinguish y
  refine ⟨J ∪ L, k, fun z hz ↦ ?_, (D.patch_mono y Finset.subset_union_left le_rfl).trans hj⟩
  obtain ⟨i, hi, hne⟩ := hl z hz
  exact ⟨i, Finset.mem_union_right _ hi, hne⟩

theorem patch_subset_nhds {y : D.Y} {W : Set D.Space} (hw : W ∈ 𝓝 (tip y)) :
    ∃ J k, D.patch y J k ⊆ W := by
  obtain ⟨U, hs, ho, hm⟩ := mem_nhds_iff.mp hw
  obtain ⟨J, k, hu⟩ := D.open_iff.mp ho y hm
  exact ⟨J, k, hu.trans hs⟩

theorem zeroDimensional : ZeroDimensionalSpace D.Space := by
  rw [zeroDimensionalSpace_iff_isTopologicalBasis_isClopen]
  refine isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ h.2) ?_
  rintro (y | r) U hx hu
  · obtain ⟨J, k, h, hs⟩ := D.refine hu hx
    exact ⟨_, D.clopen h k, D.mem_patch y J k, hs⟩
  exact ⟨_, D.row_clopen r, mem_singleton _, singleton_subset_iff.mpr hx⟩

theorem tips_closed (A : Set D.Y) : IsClosed (tip '' A : Set D.Space) := by
  refine isOpen_compl_iff.mp (D.open_iff.mpr fun y hy ↦ ⟨∅, 0, ?_⟩)
  rintro _ hx ⟨z, hz, rfl⟩
  exact hy ⟨z, hz, congrArg tip (show z = y from hx)⟩

instance : T1Space D.Space where
  t1 := by
    rintro (y | r)
    · simpa only [image_singleton] using D.tips_closed {y}
    exact (D.row_clopen r).1

theorem t2 : T2Space D.Space := by
  have := D.zeroDimensional
  infer_instance

end TopologyByExample.FiniteTests.Data
