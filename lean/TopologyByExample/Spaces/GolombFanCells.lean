/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SparseTwin034
public import TopologyByExample.Operators.Product
public import Mathlib.Data.Nat.Pairing

/-!
# Disjoint open squares in the Golomb plane

Although disjoint Golomb opens can have intersecting closures, arbitrary unions
of the corresponding diagonal squares of regular opens remain regular open.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.GolombFan

private abbrev Piece := {V : Set GolombSpace // IsOpen V ∧ V.Nonempty}

private theorem avoid (V : Piece) (x : GolombSpace) :
    ∃ W : Piece, W.val ⊆ V.val ∧ x ∉ closure W.val := by
  obtain ⟨y, hy, hn⟩ : ∃ y ∈ V.val, y ≠ x := by
    by_contra! h
    have he : V.val = {x} := V.property.2.subset_singleton_iff.mp (fun z hz ↦ h z hz)
    exact GolombSpace.not_hasIsolatedPoint ⟨x, he ▸ V.property.1⟩
  obtain ⟨U, D, hu, hd, hyu, hxd, h⟩ := t2_separation hn
  exact ⟨⟨V.val ∩ U, V.property.1.inter hu, y, hy, hyu⟩, inter_subset_left,
    fun he ↦ by
      obtain ⟨z, hz, _, hzu⟩ := mem_closure_iff.mp he D hd hxd
      exact disjoint_left.mp h hzu hz⟩

private theorem split (V : Piece) (x : GolombSpace) :
    ∃ W : Piece, ∃ U : Set GolombSpace, W.val ⊆ V.val ∧ x ∉ closure W.val ∧
      U ⊆ V.val ∧ IsRegularOpen U ∧ U.Nonempty ∧ Disjoint U W.val := by
  obtain ⟨D, hs, hx⟩ := avoid V x
  obtain ⟨y, hy⟩ := D.property.2
  obtain ⟨W, hw, hn⟩ := avoid D y
  obtain ⟨U, hu, hyu, hsub⟩ := (semiregularSpace_iff_isRegularOpen.mp
    (inferInstance : SemiregularSpace GolombSpace)).exists_subset_of_mem_open
      (show y ∈ V.val ∩ (closure W.val)ᶜ from ⟨hs hy, hn⟩)
      (V.property.1.inter isClosed_closure.isOpen_compl)
  exact ⟨W, U, hw.trans hs, fun h ↦ hx (closure_mono hw h), hsub.trans inter_subset_left,
    hu, ⟨y, hyu⟩, disjoint_left.mpr fun _ h k ↦ (hsub h).2 (subset_closure k)⟩

private theorem pieces : ∃ U : ℕ → Set GolombSpace,
    (∀ i, IsRegularOpen (U i) ∧ (U i).Nonempty) ∧
    Pairwise (fun i j ↦ Disjoint (U i) (U j)) ∧
    ∀ x, ∃ V : Set GolombSpace, IsOpen V ∧ x ∈ V ∧ ∃ n : ℕ, ∀ k ≥ n, Disjoint V (U k) := by
  obtain ⟨e, he⟩ := exists_surjective_nat GolombSpace
  choose W U h using split
  let R : ℕ → Piece := Nat.rec ⟨univ, isOpen_univ, univ_nonempty⟩ fun n V ↦ W V (e n)
  have step (n : ℕ) : (R (n + 1)).val ⊆ (R n).val := (h (R n) (e n)).1
  have anti : Antitone (fun n ↦ (R n).val) := antitone_nat_of_succ_le step
  let P := fun n ↦ U (R n) (e n)
  have sub (n : ℕ) : P n ⊆ (R n).val := (h (R n) (e n)).2.2.1
  have dis (i j : ℕ) (hij : i < j) : Disjoint (P i) (P j) :=
    (h (R i) (e i)).2.2.2.2.2.mono_right ((sub j).trans (anti hij))
  refine ⟨P, fun n ↦ ⟨(h (R n) (e n)).2.2.2.1, (h (R n) (e n)).2.2.2.2.1⟩,
    fun i j hij ↦ (lt_or_gt_of_ne hij).elim (dis i j) (fun h ↦ (dis j i h).symm), ?_⟩
  intro x
  obtain ⟨n, rfl⟩ := he x
  refine ⟨(closure (R (n+1)).val)ᶜ, isClosed_closure.isOpen_compl,
    (h (R n) (e n)).2.1, n+1, fun k hk ↦ disjoint_left.mpr fun y hy he ↦ ?_⟩
  exact hy (subset_closure (anti hk (sub k he)))

/-- The disjoint regular open pieces of the Golomb line. -/
noncomputable def piece : ℕ → Set GolombSpace := pieces.choose

theorem regular_piece (n : ℕ) : IsRegularOpen (piece n) := (pieces.choose_spec.1 n).1

theorem nonempty_piece (n : ℕ) : (piece n).Nonempty := (pieces.choose_spec.1 n).2

theorem unique_piece {x : GolombSpace} {i j : ℕ} (hi : x ∈ piece i) (hj : x ∈ piece j) :
    i = j := by
  by_contra hn
  exact disjoint_left.mp (pieces.choose_spec.2.1 hn) hi hj

/-- The original connected open subspace. -/
abbrev Plane := GolombSpace × GolombSpace

/-- A union of diagonal squares with the given indices. -/
@[expose] def squares (S : Set ℕ) : Set Plane := {p | ∃ i ∈ S, p.1 ∈ piece i ∧ p.2 ∈ piece i}

theorem open_squares (S : Set ℕ) : IsOpen (squares S) := by
  refine isOpen_iff_mem_nhds.mpr ?_
  rintro p ⟨i, hi, hx, hy⟩
  have ho := (regular_piece i).isOpen
  exact mem_of_superset ((ho.prod ho).mem_nhds ⟨hx, hy⟩) fun _ h ↦ ⟨i, hi, h⟩

theorem avoid_squares (x : Plane) :
    ∃ V : Set Plane, IsOpen V ∧ x ∈ V ∧ ∃ n : ℕ, Disjoint V (squares (Ici n)) := by
  obtain ⟨W, ho, hx, n, hd⟩ := pieces.choose_spec.2.2 x.1
  refine ⟨Prod.fst ⁻¹' W, ho.preimage continuous_fst, hx, n, disjoint_left.mpr ?_⟩
  rintro y hy ⟨k, hk, he, _⟩
  exact disjoint_left.mp (hd k hk) hy he

/-- Rectangles meeting one selected square must stay in that square if contained
in the closure of the union. -/
theorem regular_squares (S : Set ℕ) : IsRegularOpen (squares S) := by
  refine Subset.antisymm ?_ (interior_maximal subset_closure (open_squares S))
  rintro ⟨x, y⟩ h
  obtain ⟨U, V, hu, hv, hx, hy, hs⟩ := isOpen_prod_iff.mp isOpen_interior x y h
  obtain ⟨⟨a, b⟩, ⟨ha, hb⟩, i, hi, hai, hbi⟩ :=
    mem_closure_iff.mp (interior_subset h) _ (hu.prod hv) ⟨hx, hy⟩
  refine ⟨i, hi, ?_, ?_⟩
  · rw [← (regular_piece i : interior (closure (piece i)) = piece i)]
    refine interior_maximal (t := U) ?_ hu hx
    intro z hz
    refine mem_closure_iff.mpr fun D hd hzd ↦ ?_
    obtain ⟨p, ⟨hp, hq⟩, j, _, hpj, hqj⟩ :=
      mem_closure_iff.mp (interior_subset (hs (show (z, b) ∈ U ×ˢ V from ⟨hz, hb⟩))) _
        (hd.prod (regular_piece i).isOpen) ⟨hzd, hbi⟩
    exact ⟨p.1, hp, unique_piece hqj hq ▸ hpj⟩
  rw [← (regular_piece i : interior (closure (piece i)) = piece i)]
  refine interior_maximal (t := V) ?_ hv hy
  intro z hz
  refine mem_closure_iff.mpr fun D hd hzd ↦ ?_
  obtain ⟨p, ⟨hp, hq⟩, j, _, hpj, hqj⟩ :=
    mem_closure_iff.mp (interior_subset (hs (show (a, z) ∈ U ×ˢ V from ⟨ha, hz⟩))) _
      ((regular_piece i).isOpen.prod hd) ⟨hai, hzd⟩
  exact ⟨p.2, hq, unique_piece hpj hp ▸ hqj⟩

end TopologyByExample.GolombFan
