/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TreeLike.SmallDisplacement.StairDef
public import Mathlib.Topology.Homeomorph.Lemmas
public import Mathlib.Topology.Separation.Basic

/-!
# Pieces of a staircase

Elementary facts about the staircase `stair c C n` (see `StairDef`), used to show that it has
tree covers by induction on `n`.

* `stair_zero`: the staircase in `T ^ 1` is everything.
* `isClosed_stair`: for closed `C` in a T1 space the staircase is closed (a finite union of
  closed sets).
* `stair_succ`: the staircase in `T ^ (n + 2)` is the union of `stairTop c n` (the tuples equal to
  `c` in every coordinate but the last) with the pieces `stairPiece c C n c'`, `c' ∈ C` (tuples
  whose initial part lies in the staircase in `T ^ (n + 1)` and whose last coordinate is `c'`).
* `stairTop_inter_stairPiece`, `stairPiece_inter_stairPiece`: the top meets each piece in the
  single tuple `Fin.snoc (fun _ ↦ c) c'`, and distinct pieces are disjoint.
* `stairTopHomeomorph`, `stairPieceHomeomorph`: the top is homeomorphic to `T` and each piece to
  the staircase in `T ^ (n + 1)`.

All of this is elementary.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set

namespace TopologyByExample.TreeLike.SmallDisplacement

variable {T : Type*} (c : T) (C : Set T)

/-- The staircase in `T ^ 1` is the whole space. -/
theorem stair_zero : stair c C 0 = univ := by
  refine eq_univ_of_forall fun v ↦ ⟨0, fun j hj ↦ ?_, fun j hj ↦ ?_⟩
  · exact absurd hj (Fin.not_lt_zero j)
  · exact absurd hj (by rw [Fin.fin_one_eq_zero j]; exact lt_irrefl _)

/-- The top of the staircase in `T ^ (n + 2)`: tuples equal to `c` except in the last
coordinate. -/
def stairTop (n : ℕ) : Set (Fin (n + 2) → T) :=
  {v | ∀ j : Fin (n + 1), v j.castSucc = c}

/-- A piece of the staircase in `T ^ (n + 2)`: tuples whose initial part lies in the staircase in
`T ^ (n + 1)` and whose last coordinate is `c'`. -/
def stairPiece (n : ℕ) (c' : T) : Set (Fin (n + 2) → T) :=
  {v | Fin.init v ∈ stair c C n ∧ v (Fin.last _) = c'}

/-- The constant tuple lies in the staircase. -/
theorem const_mem_stair (n : ℕ) : (fun _ ↦ c) ∈ stair c C n :=
  ⟨Fin.last n, fun _ _ ↦ rfl, fun j hj ↦ absurd hj (not_lt.mpr (Fin.le_last j))⟩

/-- The staircase in `T ^ (n + 2)` is its top together with its pieces. -/
theorem stair_succ (n : ℕ) :
    stair c C (n + 1) = stairTop c n ∪ ⋃ c' ∈ C, stairPiece c C n c' := by
  ext v
  simp only [mem_union, mem_iUnion, exists_prop]
  constructor
  · rintro ⟨k, hlt, hgt⟩
    induction k using Fin.lastCases with
    | last => exact Or.inl fun j ↦ hlt _ (Fin.castSucc_lt_last j)
    | cast k =>
      refine Or.inr ⟨v (Fin.last _), hgt _ (Fin.castSucc_lt_last k), ⟨k, fun j hj ↦ ?_,
        fun j hj ↦ ?_⟩, rfl⟩
      · exact hlt _ (Fin.castSucc_lt_castSucc_iff.mpr hj)
      · exact hgt _ (Fin.castSucc_lt_castSucc_iff.mpr hj)
  · rintro (hv | ⟨c', hc', ⟨k, hlt, hgt⟩, hlast⟩)
    · refine ⟨Fin.last _, fun j hj ↦ ?_, fun j hj ↦ absurd hj (not_lt.mpr (Fin.le_last j))⟩
      induction j using Fin.lastCases with
      | last => exact absurd hj (lt_irrefl _)
      | cast j => exact hv j
    · refine ⟨k.castSucc, fun j hj ↦ ?_, fun j hj ↦ ?_⟩
      · induction j using Fin.lastCases with
        | last => exact absurd (hj.trans (Fin.castSucc_lt_last k)) (lt_irrefl _)
        | cast j => exact hlt j (Fin.castSucc_lt_castSucc_iff.mp hj)
      · induction j using Fin.lastCases with
        | last => exact hlast ▸ hc'
        | cast j => exact hgt j (Fin.castSucc_lt_castSucc_iff.mp hj)

/-- The top meets each piece in a single tuple. -/
theorem stairTop_inter_stairPiece (n : ℕ) (c' : T) :
    stairTop c n ∩ stairPiece c C n c' = {Fin.snoc (α := fun _ ↦ T) (fun _ ↦ c) c'} := by
  ext v
  simp only [mem_inter_iff, mem_singleton_iff]
  constructor
  · rintro ⟨hv, -, hlast⟩
    rw [← Fin.snoc_init_self v, hlast]
    congr 1
    funext j
    exact hv j
  · rintro rfl
    refine ⟨fun j ↦ by simp, ?_, by simp⟩
    rw [Fin.init_snoc]
    exact const_mem_stair c C n

/-- Distinct pieces are disjoint. -/
theorem stairPiece_inter_stairPiece (n : ℕ) {c' c'' : T} (h : c' ≠ c'') :
    stairPiece c C n c' ∩ stairPiece c C n c'' = ∅ :=
  eq_empty_of_forall_notMem fun _ ⟨⟨_, h'⟩, ⟨_, h''⟩⟩ ↦ h (h'.symm.trans h'')

variable [TopologicalSpace T]

/-- For closed `C` in a T1 space, the staircase is closed. -/
theorem isClosed_stair [T1Space T] {C : Set T} (hC : IsClosed C) (n : ℕ) :
    IsClosed (stair c C n) := by
  have : stair c C n = ⋃ k : Fin (n + 1),
      ((⋂ j, ⋂ (_ : j < k), {v : Fin (n + 1) → T | v j = c}) ∩
        ⋂ j, ⋂ (_ : k < j), {v : Fin (n + 1) → T | v j ∈ C}) := by
    ext v
    simp [stair]
  rw [this]
  refine isClosed_iUnion_of_finite fun k ↦ IsClosed.inter ?_ ?_
  · exact isClosed_iInter fun j ↦ isClosed_iInter fun _ ↦
      IsClosed.preimage (f := fun v : Fin (n + 1) → T ↦ v j) (continuous_apply j)
        (isClosed_singleton (x := c))
  · exact isClosed_iInter fun j ↦ isClosed_iInter fun _ ↦ hC.preimage (continuous_apply j)

/-- The top of the staircase is closed. -/
theorem isClosed_stairTop [T1Space T] (n : ℕ) : IsClosed (stairTop c n) := by
  rw [stairTop, ofPred_forall]
  exact isClosed_iInter fun j ↦ IsClosed.preimage (f := fun v : Fin (n + 2) → T ↦ v j.castSucc)
    (continuous_apply _) (isClosed_singleton (x := c))

/-- For closed `C` in a T1 space, each piece of the staircase is closed. -/
theorem isClosed_stairPiece [T1Space T] {C : Set T} (hC : IsClosed C) (n : ℕ) (c' : T) :
    IsClosed (stairPiece c C n c') := by
  have h1 : IsClosed (Fin.init ⁻¹' stair c C n : Set (Fin (n + 2) → T)) :=
    (isClosed_stair c hC n).preimage (Continuous.finInit (A := fun _ ↦ T) continuous_id)
  have h2 : IsClosed ((fun v : Fin (n + 2) → T ↦ v (Fin.last _)) ⁻¹' {c'}) :=
    isClosed_singleton.preimage (continuous_apply _)
  exact h1.inter h2

/-- The top of the staircase is homeomorphic to `T`, through the last coordinate. -/
def stairTopHomeomorph (n : ℕ) : stairTop c n ≃ₜ T where
  toFun v := (v : Fin (n + 2) → T) (Fin.last _)
  invFun t := ⟨Fin.snoc (α := fun _ ↦ T) (fun _ ↦ c) t, fun j ↦ by simp⟩
  left_inv v := by
    ext1
    funext j
    induction j using Fin.lastCases with
    | last => simp
    | cast j => simpa using (v.property j).symm
  right_inv t := by simp
  continuous_toFun := (continuous_apply _).comp continuous_subtypeVal
  continuous_invFun :=
    (Continuous.finSnoc (A := fun _ ↦ T) continuous_const continuous_id).subtype_mk _

/-- Each piece of the staircase is homeomorphic to the staircase one dimension down, through the
initial part. -/
def stairPieceHomeomorph (n : ℕ) (c' : T) : stairPiece c C n c' ≃ₜ stair c C n where
  toFun v := ⟨Fin.init (v : Fin (n + 2) → T), v.property.1⟩
  invFun w := ⟨Fin.snoc (α := fun _ ↦ T) (w : Fin (n + 1) → T) c',
    ⟨by rw [Fin.init_snoc]; exact w.property, by simp⟩⟩
  left_inv v := by
    ext1
    conv_rhs => rw [← Fin.snoc_init_self (v : Fin (n + 2) → T), v.property.2]
  right_inv w := by
    ext1
    simp
  continuous_toFun :=
    (Continuous.finInit (A := fun _ ↦ T) continuous_subtypeVal).subtype_mk _
  continuous_invFun :=
    (Continuous.finSnoc (A := fun _ ↦ T) continuous_subtypeVal continuous_const).subtype_mk _

end TopologyByExample.TreeLike.SmallDisplacement
