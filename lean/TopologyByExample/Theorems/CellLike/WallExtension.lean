/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.WallStart
public import TopologyByExample.Theorems.CellLike.MayerVietoris
public import TopologyByExample.Theorems.CellLike.TowerFilling

/-!
# Parametric extension of tower assignments

The relative product boundary with a simplex is an iterated
suspension in reduced cohomology, compatibly with operations.
The tower extension theorem therefore gives simultaneous
extensions relative to the parameter boundary.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

variable {X : SSet.{0}} {A : X.Subcomplex}

theorem Acyclic.resolves (h : Acyclic X) : Resolves X := by
  intro D _ i a ha _
  let zero : (D.obj i).Values X :=
    ⟨fun _ ↦ 0, fun n _ ↦ (Normal.zero n).pure, fun _ _ ↦ (map_zero _).symm⟩
  refine ⟨zero, fun _ ↦ rfl, fun n x ↦ ?_⟩
  exact ((Nat.eq_zero_or_pos n).elim (fun e ↦ by subst n; exact ha x)
    (h.zero (a.pure n x))).symm

namespace Cell

theorem wall_suspends (hx : Acyclic X) (ha : ScalarZero A) (h : Resolves A) (p : ℕ) :
    ScalarZero (wall p A) ∧ Resolves (wall p A) := by
  induction p with
  | zero => exact ⟨ha.retract (wall_start A), h.retract (wall_start A)⟩
  | succ p ih =>
    have hu := side_contracts A hx p
    have hv := hx.simplex p
    exact ⟨(wall_cover p A).scalar ih.1 hu.scalar hv.scalar,
      ((wall_cover p A).suspension ih.1 hu hv).resolves ih.2⟩

theorem wall_acyclic (hx : Acyclic X) (ha : Acyclic A) (p : ℕ) : Acyclic (wall p A) := by
  induction p with
  | zero => exact ha.retract (wall_start A)
  | succ p ih => exact (wall_cover p A).acyclic (side_contracts A hx p) (hx.simplex p) ih

end Cell

open Cell

namespace Adams.Tower

theorem extends_wall {m : ℕ} (hm : 2 ≤ m) {T : Tower m}
    (hx : Acyclic X) (ha : ScalarZero A) (h : Resolves A) (p : ℕ)
    (a : T.Assignment (wall p A)) :
    ∃ w : T.Assignment (Simplex p ⊗ X), w.pre (wall p A).ι = a :=
  extends_acyclic hm (hx.simplex p) (wall_suspends hx ha h p).2 a

end Adams.Tower

end TopologyByExample.CellLike
