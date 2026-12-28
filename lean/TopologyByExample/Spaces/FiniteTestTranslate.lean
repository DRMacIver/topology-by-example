/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FiniteTestWitnesses

/-!
# Encoding normality witnesses by tests

The label of a point in a particular test records which of the cuts
separated by that witness contain the point.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FiniteTests

open Set Cardinal

/-- Every subset of the index set is a union of classes from one column. -/
def Captures {Y I K : Type} (p : I → Y → K) : Prop :=
  ∀ A : Set Y, ∃ i : I, ∀ y ∈ A, ∀ z ∉ A, p i y ≠ p i z

/-- A matrix capturing every cut defines a finite test space. -/
def ofCaptures {Y I K : Type} (p : I → Y → K) (h : Captures p) : Data where
  Y := Y
  I := I
  K := K
  label := p
  distinguish y := by
    obtain ⟨i, hi⟩ := h {y}
    exact ⟨{i}, fun z hz ↦ ⟨i, Finset.mem_singleton_self _, hi y rfl z
      (fun he ↦ hz (Eq.symm he))⟩⟩

variable {X : Type} [TopologicalSpace X] {Y : Set X} {F : Set (Y → Set X)}
    (h : Witnesses Y F)

include h in
theorem captures_answers : Captures (fun f : F ↦ answers Y f.val) := by
  intro A
  obtain ⟨f, hf, hd⟩ := h.2 A
  refine ⟨⟨f, hf⟩, fun y hy z hz he ↦ ?_⟩
  have hm : A ∈ answers Y f y := ⟨hy, hd⟩
  change answers Y f y = answers Y f z at he
  exact hz ((show A ∈ answers Y f z from he ▸ hm).1)

/-- The finite test matrix corresponding to a list of witnesses. -/
def matrix : Data := ofCaptures _ (captures_answers h)

include h in
theorem basic_nbhd (f : F) (y : Y) : IsOpen (f.val y) ∧ y.val ∈ f.val y := by
  have hm : y.val ∈ f.val y ∩ Y := by rw [(h.1 f.val f.property y).2]; exact rfl
  exact ⟨(h.1 f.val f.property y).1, hm.1⟩

theorem separated_of_matrix (hs : (matrix h).Separates) : Separated Y := by
  obtain ⟨g, hg⟩ := hs
  refine ⟨fun y ↦ ⋂ f ∈ g y, (f : F).val y, fun y ↦
    ⟨isOpen_biInter_finset (fun f _ ↦ (basic_nbhd h f y).1),
      mem_iInter₂.mpr (fun f _ ↦ (basic_nbhd h f y).2)⟩, ?_⟩
  intro y z hn
  obtain ⟨f, hi, hj, he⟩ := hg y z hn
  exact (differing_answers Y (f := (f : F).val) (y := y) (z := z) he).mono
    (iInter₂_subset f hi) (iInter₂_subset f hj)

end TopologyByExample.FiniteTests
