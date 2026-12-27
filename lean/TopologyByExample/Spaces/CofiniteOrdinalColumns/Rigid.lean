/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CofiniteOrdinalColumns.Basic
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.OrdinalCardinalities
public import TopologyByExample.Theorems.HasClosedPoint
import Mathlib.Tactic.TypeStar

/-!
# Rigidity of the cofinite ordinal columns

Homeomorphisms preserve positions in the well-ordered columns.
Their different lengths then rule out all column permutations.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Cardinal hiding univ
open Set Topology TopologicalSpace

namespace TopologyByExample.CofiniteOrdinalColumns


private theorem col_eq (e : Space ≃ₜ Space) {x y : Space} (h : x.col = y.col) :
    (e x).col = (e y).col := by
  rcases le_total x.rank y.rank with hl | hl
  · exact (specializes_iff.mp ((specializes_iff.mpr ⟨h, hl⟩).map e.continuous)).1
  exact (specializes_iff.mp ((specializes_iff.mpr ⟨h.symm, hl⟩).map e.continuous)).1.symm

private theorem map_lt (e : Space ≃ₜ Space) {x y : Space} (h : x.col = y.col)
    (hl : x.rank < y.rank) :
    (e x).rank < (e y).rank := by
  obtain ⟨he, hs⟩ := specializes_iff.mp ((specializes_iff.mpr ⟨h, hl.le⟩).map e.continuous)
  exact hs.lt_of_ne fun hr ↦ hl.ne (congrArg Space.rank (e.injective (Space.ext he hr)))

private theorem rank_le (e : Space ≃ₜ Space) (x : Space) : x.rank ≤ (e x).rank := by
  by_contra! h
  let C := {r | ∃ y : Space, y.rank = r ∧ (e y).rank < y.rank}
  obtain ⟨r, ⟨y, rfl, hy⟩, hm⟩ :=
    WellFounded.has_min (wellFounded_lt (α := Rank)) C ⟨_, x, rfl, h⟩
  let z : Space := ⟨y.col, (e y).rank, (Prod.Lex.lt_iff'.mp hy).1.trans y.bound⟩
  exact hm z.rank ⟨z, rfl, map_lt (x := z) (y := y) e rfl hy⟩ hy

private theorem rank_eq (e : Space ≃ₜ Space) (x : Space) : x.rank = (e x).rank :=
  le_antisymm (rank_le e x) (by simpa only [e.symm_apply_apply] using rank_le e.symm (e x))

private theorem col_le (e : Space ≃ₜ Space) (x : Space) : x.col ≤ (e x).col := by
  let y := last x.col ⊥
  have h := (e y).bound
  rw [← rank_eq, col_eq (x := y) (y := x) e rfl] at h
  exact h

/-- The well-order in each column and their different lengths force rigidity. -/
theorem rigid : RigidSpace Space := by
  refine ⟨fun e ↦ Homeomorph.ext fun x ↦ ?_⟩
  have h : (e x).col ≤ x.col := by simpa only [e.symm_apply_apply] using col_le e.symm (e x)
  exact Space.ext (le_antisymm h (col_le e x)) (rank_eq e x).symm

/-- Every point has a distinct specialisation further along its column. -/
theorem no_closed : ¬ HasClosedPoint Space := by
  intro h
  obtain ⟨x, hx⟩ := h.exists_isClosed
  obtain ⟨a, ha⟩ := exists_gt (ofLex x.rank).2
  have hl : x.rank < (last x.col a).rank :=
    Prod.Lex.lt_iff'.mpr ⟨x.bound, fun _ ↦ ha⟩
  have hs : x ⤳ last x.col a := specializes_iff.mpr ⟨rfl, hl.le⟩
  have he : last x.col a = x := hs.mem_closed hx rfl
  exact hl.ne (congrArg Space.rank he.symm)

/-- Pick the least point in each occupied column to obtain a countable dense subset. -/
theorem hereditarilySeparable : HereditarilySeparableSpace Space := by
  refine ⟨fun S ↦ ?_⟩
  let I := range (fun x : S ↦ x.val.col)
  have pick (i : I) : ∃ x : S, x.val.col = i.val ∧
      ∀ y : S, y.val.col = i.val → x.val.rank ≤ y.val.rank := by
    let C := {r | ∃ x : S, x.val.rank = r ∧ x.val.col = i.val}
    obtain ⟨y, hy⟩ := i.property
    obtain ⟨r, ⟨x, rfl, hx⟩, hm⟩ := WellFounded.has_min (wellFounded_lt (α := Rank)) C
      ⟨y.val.rank, y, rfl, hy⟩
    exact ⟨x, hx, fun z hz ↦ le_of_not_gt (hm z.val.rank ⟨z, rfl, hz⟩)⟩
  choose f hf hs using pick
  refine ⟨⟨range f, countable_range _, dense_iff_inter_open.mpr ?_⟩⟩
  rintro U ho ⟨x, hx⟩
  obtain ⟨V, hv, rfl⟩ := isOpen_induced_iff.mp ho
  let i : I := ⟨_, mem_range_self x⟩
  exact ⟨_, hv.1 x.val hx _ (hf i) (hs i x rfl), mem_range_self _⟩

/-- The set of points has cardinality aleph one. -/
theorem cardinality : #Space = aleph 1 := by
  refine le_antisymm ?_ (OrdinalCardinalities.omegaOne.symm.le.trans
    (mk_le_of_injective (last_injective 0)))
  let f (x : Space) := (x.col, ofLex x.rank)
  have hi : Function.Injective f := by
    intro x y he
    exact Space.ext (congrArg Prod.fst he) (congrArg toLex (congrArg Prod.snd he))
  refine (mk_le_of_injective hi).trans ?_
  simp only [mk_prod, lift_id, mk_nat, OrdinalCardinalities.omegaOne]
  exact (mul_le_mul' (aleph0_le_aleph _) ((mul_le_mul' (aleph0_le_aleph _) le_rfl).trans_eq
    (Cardinal.mul_eq_self (aleph0_le_aleph _)))).trans_eq (Cardinal.mul_eq_self (aleph0_le_aleph _))

end TopologyByExample.CofiniteOrdinalColumns
