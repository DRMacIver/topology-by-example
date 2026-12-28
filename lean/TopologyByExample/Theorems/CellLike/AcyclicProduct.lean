/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.ArrayFrame

/-!
# Restriction over an acyclic base

A class on a product of an acyclic simplicial set and a space
having a degreewise finite cohomology basis is determined by
its restriction to any one fibre. We use the product basis
and do not require a contraction of the first factor.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

/-- Nonempty, with the cohomology of a point. -/
structure Acyclic (B : SSet.{0}) : Prop where
  point : Nonempty (Simplex 0 ⟶ B)
  scalar : ScalarZero B
  positive : PositiveAcyclic B

variable {B X : SSet.{0}} {I : Type*} {n : ℕ}

theorem Acyclic.zero (h : Acyclic B) {x : H B} (hx : Pure n x.val)
    (hn : 0 < n) : x = 0 := by
  cases n with
  | zero => omega
  | succ n =>
    exact x.cl_val_eq.symm.trans (positiveAcyclic_iff.mp h.positive hx x.d_val)

theorem Acyclic.basis (h : Acyclic B) : (Family.unit B).Basis := by
  constructor
  · intro n x hx
    cases n with
    | zero => exact (Family.unit_basis_zero h.scalar).1 _ hx
    | succ n =>
      rw [h.zero hx (Nat.succ_pos _)]
      exact ⟨∅, fun _ hi ↦ (Finset.notMem_empty _ hi).elim, Family.total_empty _⟩
  · intro n
    cases n with
    | zero => exact (Family.unit_basis_zero h.scalar).2
    | succ n =>
      intro s hs _
      exact Finset.eq_empty_iff_forall_notMem.mpr fun i hi ↦ Nat.zero_ne_add_one n (hs i hi)

/-- The map including the second factor at a given vertex. -/
def fibreAt (b : Simplex 0 ⟶ B) (X : SSet.{0}) : X ⟶ B ⊗ X :=
  lift (toPoint X ≫ b) (𝟙 X)

theorem fibreAt_fst (b : Simplex 0 ⟶ B) (X : SSet.{0}) :
    fibreAt b X ≫ fst B X = toPoint X ≫ b := lift_fst _ _

theorem fibreAt_snd (b : Simplex 0 ⟶ B) (X : SSet.{0}) :
    fibreAt b X ≫ snd B X = 𝟙 X := lift_snd _ _

theorem Acyclic.restrict (h : Acyclic B) (b : Simplex 0 ⟶ B) {V : Family X I}
    (hv : V.Basis) (hf : V.LocallyFinite) {x : H (B ⊗ X)} (hx : Pure n x.val) :
    x = act (snd B X) (act (fibreAt b X) x) := by
  obtain ⟨s, _, rfl⟩ := ((joint_product B X).basis h.basis hv hf).spans n x hx
  rw [Family.total, map_sum, map_sum]
  refine Finset.sum_congr rfl fun i _ ↦ ?_
  simp only [Family.times, Family.pull, Family.unit, act_one, one_mul, ← act_comp,
    fibreAt_snd, act_id]

theorem Acyclic.classifier (h : Acyclic B) (b : Simplex 0 ⟶ B)
    {K : Type} {g : K → ℕ} (hg : FiniteDegrees g) (hp : ∀ i, 0 < g i)
    {x : H (B ⊗ EM g)} (hx : Pure n x.val) :
    x = act (snd B (EM g)) (act (fibreAt b (EM g)) x) :=
  h.restrict b ((EM.frames hp).simple_basis hg) ((EM.frames hp).simple_finite hg).simple hx

end TopologyByExample.CellLike
