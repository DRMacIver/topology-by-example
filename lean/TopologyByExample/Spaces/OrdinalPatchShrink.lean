/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OrdinalPatchTests

/-!
# Shrinking a previously chosen patch

A clopen cut of an earlier patch enforces finitely many independence
requirements and any prescribed open tests that hold near its apex.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OrdinalPatches.Construction

open Set Filter Topology

variable {F : Rows} {x a : OmegaOne} {K : OmegaOne → Set OmegaOne}

/-- A test that applies to both the point and the entry at the apex
continues to hold for the entries at the points of the block. -/
def Pass (F : Rows) (x y : OmegaOne) (i : ℕ) (O : Set OmegaOne) : Prop :=
  x ∈ O → (F x).val i ∈ O → (F y).val i ∈ O

theorem Valid.pass (h : Valid F K x (K x)) (i : ℕ) {O : Set OmegaOne} (ho : IsOpen O) :
    ∀ᶠ y in 𝓝[K x] x, Pass F x y i O := by
  by_cases hm : x ∈ O ∧ (F x).val i ∈ O
  · exact (h.upper i O ho hm.1 hm.2).mono fun _ hy _ _ ↦ hy
  exact Eventually.of_forall fun _ hx hi ↦ (hm ⟨hx, hi⟩).elim

theorem Valid.shrink (h : Valid F K x (K x)) (j : ℕ)
    {P : OmegaOne → Prop} (hp : ∀ᶠ y in 𝓝[K x] x, P y) :
    ∃ B : Set OmegaOne, x ∈ B ∧ B ⊆ Iic x ∧ IsCompact B ∧
      (∀ y ∈ B, 𝓝[B] y = 𝓝[K y] y) ∧ (∀ i ≤ j, Independent F i B) ∧ ∀ y ∈ B, P y := by
  choose V hv hi using h.independent
  have he : ∀ᶠ y in 𝓝[K x] x, ∀ i ≤ j, y ∈ V i :=
    (eventually_all_finite (finite_Iic j)).mpr fun i _ ↦ hv i
  obtain ⟨U, hu, hs⟩ := mem_nhdsWithin_iff_exists_mem_nhds_inter.mp (hp.and he)
  obtain ⟨W, hw, hx, hwu⟩ := exists_isClopen_mem_of_isOpen isOpen_interior
    (mem_interior_iff_mem_nhds.mpr hu)
  have hall (y) (hy : y ∈ W ∩ K x) : P y ∧ ∀ i ≤ j, y ∈ V i :=
    hs ⟨interior_subset (hwu hy.1), hy.2⟩
  refine ⟨W ∩ K x, ⟨hx, h.mem⟩, fun _ hy ↦ h.bounded hy.2,
    h.compact.inter_left hw.isClosed, ?_, fun i hij ↦
      (hi i).mono fun y hy ↦ (hall y hy).2 i hij, fun y hy ↦ (hall y hy).1⟩
  intro y hy
  rw [nhdsWithin_inter_of_mem (mem_nhdsWithin_of_mem_nhds (hw.isOpen.mem_nhds hy.1))]
  rcases (mem_Iic.mp (h.bounded hy.2)).eq_or_lt with rfl | hlt
  · rfl
  exact h.coherent y hlt hy.2

namespace Match

variable (M : Match F a (F a))

/-- The upper-semicontinuity and gap tests imposed on a point of a block. -/
def checks (j : ℕ) (y : OmegaOne) : Prop :=
  ∀ i ≤ j, Pass F (M.ladder.seq j) y i (M.fence i j) ∧
    ∀ n ≤ j, Pass F (M.ladder.seq j) y i (test a (M.limit i) n)

theorem nearby (j : ℕ) (h : Valid F K (M.ladder.seq j) (K (M.ladder.seq j))) :
    ∀ᶠ y in 𝓝[K (M.ladder.seq j)] (M.ladder.seq j), y ∈ M.ladder.gap j ∧ M.checks j y := by
  refine Eventually.and (mem_nhdsWithin_of_mem_nhds
    ((M.ladder.gap_open j).mem_nhds (M.ladder.mem_gap j))) ?_
  exact (eventually_all_finite (finite_Iic j)).mpr fun i _ ↦ (h.pass i (M.fence_open i j)).and
    ((eventually_all_finite (finite_Iic j)).mpr fun n _ ↦ h.pass i (test_open _ _ n))

end Match

end TopologyByExample.OrdinalPatches.Construction
