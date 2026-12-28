/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.Universal

/-!
# Point maps, cones and endpoint cochains

Positive-degree cochains pull back to zero at a vertex after normalization.
The characteristic cochain of the final endpoint interpolates cochains
over the interval without changing their degree.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

variable {X Y : SSet.{0}} {n p : ℕ}

/-- Collapse to the point simplex. -/
def toPoint (X : SSet.{0}) : X ⟶ Simplex 0 where
  app n := ↾fun _ ↦ SSet.stdSimplex.const 0 0 n
  naturality _ _ _ := rfl

/-- Inclusion of a vertex of a simplex. -/
def vertex (i : Fin (p + 1)) : Simplex 0 ⟶ Simplex p where
  app n := ↾fun _ ↦ SSet.stdSimplex.const p i n
  naturality _ _ _ := rfl

theorem along_fst (i : Fin (p + 1)) (X : SSet.{0}) :
    along i X ≫ fst _ _ = toPoint X ≫ vertex i := rfl

theorem Normal.vertex_zero {a : Co (Simplex p)} (ha : Normal n a)
    (hn : 0 < n) (i : Fin (p + 1)) (X : SSet.{0}) :
    CellLike.pull (along i X) (CellLike.pull (fst _ X) a) = 0 := by
  rw [← pull_comp, along_fst, pull_comp,
    Simplex.high_zero (ha.pure.pull _) (ha.nrm.pull _) hn, map_zero]

theorem Simplex.positive_acyclic (p : ℕ) : PositiveAcyclic (Simplex p) := by
  rw [positiveAcyclic_iff]
  intro n a ha hd
  have hr : retract a = 0 := by
    funext z
    obtain ⟨m, x, rfl⟩ := z.mk_surjective
    rw [retract_apply, ha _ (Nat.succ_ne_zero _).symm, ite_self]
    rfl
  have he := contraction a
  rw [hd, hr, map_zero, zero_add, add_zero] at he
  rw [← he, cl_d]

theorem positive_acyclic_of_homotopy (u : Simplex 1 ⊗ X ⟶ X) (e : Simplex 0 ⟶ X)
    (h₀ : along (0 : Fin 2) X ≫ u = toPoint X ≫ e) (h₁ : along (1 : Fin 2) X ≫ u = 𝟙 X) :
    PositiveAcyclic X := by
  rw [positiveAcyclic_iff]
  intro n a ha hd
  have he := act_homotopy u (cl a)
  rw [h₁, act_id, h₀, act_comp] at he
  have hz := (positiveAcyclic_iff.mp (Simplex.positive_acyclic 0))
    (ha.pull e) (by rw [d_pull, hd, map_zero])
  rwa [act_cl e hd, hz, map_zero, eq_comm] at he

/-- Endpoint indicator in degree zero. -/
def endpoint : Co (Simplex 1) :=
  part 0 (fun x ↦ if x.simplex 0 = 0 then 0 else 1)

theorem normal_endpoint : Normal 0 endpoint := by
  refine ⟨pure_part _ _, ?_⟩
  rintro x ⟨n, hn, _⟩
  exact pure_part _ _ _ (Nat.ne_of_gt ((Nat.zero_le _).trans_lt hn))

theorem endpoint_zero (X : SSet.{0}) :
    pull (along (0 : Fin 2) X) (pull (fst _ X) endpoint) = 0 := by
  funext x
  change (if x.dim = 0 then if (0 : Fin 2) = 0 then (0 : F) else 1 else 0) = 0
  simp

theorem endpoint_one (X : SSet.{0}) :
    pull (along (1 : Fin 2) X) (pull (fst _ X) endpoint) = unitCo X := by
  funext x
  change (if x.dim = 0 then if (1 : Fin 2) = 0 then (0 : F) else 1 else 0) =
    if x.dim = 0 then 1 else 0
  simp

/-- Extend zero on the initial end to a specified cochain on the final end. -/
def interpolate (a : Co X) : Co (Simplex 1 ⊗ X) :=
  cup (pull (fst _ X) endpoint) (pull (snd _ X) a)

theorem Normal.interpolate {a : Co X} (ha : Normal n a) : Normal n (CellLike.interpolate a) := by
  simpa only [zero_add, CellLike.interpolate] using
    (normal_endpoint.pull (fst _ X)).cup (ha.pull (snd (Simplex 1) X))

theorem interpolate_zero (a : Co X) :
    pull (along (0 : Fin 2) X) (interpolate a) = 0 := by
  rw [interpolate, ← cup_pull, endpoint_zero, map_zero, LinearMap.zero_apply]

theorem interpolate_one (a : Co X) :
    pull (along (1 : Fin 2) X) (interpolate a) = a := by
  rw [interpolate, ← cup_pull, endpoint_one, unitCo_cup, ← pull_comp, along_snd, pull_id]

end TopologyByExample.CellLike
