/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.Horn

/-!
# The face opposite the initial vertex

The boundary of a simplex is the union of its initial horn and its
opposite face. On the opposite face the horn restricts to the boundary.
Here these assertions are made for products relative to a fixed pair.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

namespace Cell

variable {X : SSet.{0}} {m p : ℕ}

theorem missing_iff (x : Simplex (p + 1) _⦋m⦌) (i : Fin (p + 2)) :
    i ∉ Set.range x ↔ ∃ y, (SSet.stdSimplex.δ i).app _ y = x := by
  change _ ↔ x ∈ (SSet.Subcomplex.range (SSet.stdSimplex.δ i)).obj _
  rw [SSet.stdSimplex.range_δ, SSet.stdSimplex.mem_face_iff]
  simp

/-- Inclusion of the opposite face, with the second coordinate fixed. -/
abbrev opposite (p : ℕ) (X : SSet.{0}) : Simplex p ⊗ X ⟶ Simplex (p + 1) ⊗ X :=
  SSet.stdSimplex.δ 0 ▷ X

theorem opposite_apply (x : (Simplex p ⊗ X) _⦋m⦌) (j : Fin (m + 1)) :
    ((opposite p X).app _ x).1 j = (x.1 j).succ := by
  change Fin.succAbove (0 : Fin (p + 2)) (x.1 j) = _
  rw [Fin.zero_succAbove]

instance opposite_mono (p : ℕ) (X : SSet.{0}) : Mono (opposite p X) := by
  rw [NatTrans.mono_iff_mono_app]
  intro k
  rw [mono_iff_injective]
  intro x y h
  have h₁ := congrArg Prod.fst h
  have h₂ := congrArg Prod.snd h
  refine Prod.ext ?_ h₂
  exact (mono_iff_injective ((SSet.stdSimplex.δ (0 : Fin (p + 2))).app k)).mp
    inferInstance h₁

variable {A : X.Subcomplex} {a : Co (Simplex (p + 1) ⊗ X)} {b : Co (Simplex p ⊗ X)}

theorem wall_side (p : ℕ) (A : X.Subcomplex) :
    (side p A).preimage (opposite p X) = wall p A := by
  ext k x
  induction k using Opposite.rec with
  | _ k =>
    induction k using SimplexCategory.rec with
    | _ m =>
      change (opposite p X).app _ x ∈ (side p A).obj _ ↔ _
      rw [side, wall, SSet.Subcomplex.mem_unionProd_iff, SSet.Subcomplex.mem_unionProd_iff,
        SSet.mem_horn_iff_notMem_range, SSet.mem_boundary_iff_notMem_range]
      apply or_congr Iff.rfl
      constructor
      · rintro ⟨j, hj, he⟩
        obtain ⟨j, rfl⟩ := Fin.exists_succ_eq.mpr hj
        refine ⟨j, ?_⟩
        rintro ⟨l, rfl⟩
        exact he ⟨l, opposite_apply x l⟩
      · rintro ⟨j, hj⟩
        refine ⟨j.succ, Fin.succ_ne_zero _, ?_⟩
        rintro ⟨l, hl⟩
        rw [opposite_apply] at hl
        exact hj ⟨l, Fin.succ_injective _ hl⟩

theorem side_pull (h : Rel (side p A) a) : Rel (wall p A) (pull (opposite p X) a) := by
  rw [← wall_side]
  exact h.on_pull _

theorem side_extend (h : Rel (wall p A) b) :
    ∃ c, Rel (side p A) c ∧ pull (opposite p X) c = b := by
  refine ⟨_, Rel.ext_zero (opposite p X) ?_, pull_extZero _ b⟩
  rwa [wall_side]

theorem side_of_wall (h : Rel (wall (p + 1) A) a) : Rel (side p A) a := by
  refine rel_iff.mpr fun x hx ↦ rel_iff.mp h _ ?_
  rw [side, SSet.Subcomplex.mem_unionProd_iff, SSet.mem_horn_iff_notMem_range] at hx
  rw [wall, SSet.Subcomplex.mem_unionProd_iff, SSet.mem_boundary_iff_notMem_range]
  exact hx.imp_right fun ⟨j, _, hj⟩ ↦ ⟨j, hj⟩

theorem opposite_zero (h : Rel (wall (p + 1) A) a) : pull (opposite p X) a = 0 := by
  funext t
  refine rel_iff.mp h (t.map _) ?_
  rw [wall, SSet.Subcomplex.mem_unionProd_iff, SSet.mem_boundary_iff_notMem_range]
  right
  refine ⟨0, ?_⟩
  rintro ⟨i, hi⟩
  exact Fin.succ_ne_zero _ ((opposite_apply t.simplex i).symm.trans hi)

theorem wall_of_side (h : Rel (side p A) a) (he : pull (opposite p X) a = 0) :
    Rel (wall (p + 1) A) a := by
  refine rel_iff.mpr fun x hx ↦ ?_
  rw [wall, SSet.Subcomplex.mem_unionProd_iff, SSet.mem_boundary_iff_notMem_range] at hx
  by_cases h0 : (0 : Fin (p + 2)) ∈ Set.range x.simplex.1
  · apply rel_iff.mp h
    rw [side, SSet.Subcomplex.mem_unionProd_iff, SSet.mem_horn_iff_notMem_range]
    exact hx.imp_right fun ⟨j, hj⟩ ↦ ⟨j, fun e ↦ hj (e.symm ▸ h0), hj⟩
  · obtain ⟨y, hy⟩ := (missing_iff _ _).mp h0
    have e : (opposite p X).app _ (y, x.simplex.2) = x.simplex := Prod.ext hy rfl
    have hz := congrFun he (.mk (y, x.simplex.2))
    rw [pull_mk, e] at hz
    exact hz

end Cell

end TopologyByExample.CellLike
