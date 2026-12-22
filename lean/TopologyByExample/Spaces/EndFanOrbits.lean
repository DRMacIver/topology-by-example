/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.EndFan
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.HomeomorphismGroupProperties

/-!
# Symmetries and continuous real functions on the fan with an end

Translation of the spine and permutation of the pendants preserve
incidence and the neighbourhoods of the end. A real-valued continuous
function agrees at both ends of each edge and hence on the entire fan.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.EndFan

open Space

instance : Countable Space := by
  let code : Space → Option (ℤ × Bool × Option ℕ)
    | v n => some (n, false, none)
    | e n => some (n, true, none)
    | w n k => some (n, false, some k)
    | s n k => some (n, true, some k)
    | tip => none
  apply Function.Injective.countable (f := code)
  intro x y
  cases x <;> cases y <;> simp [code]

private def move (d : ℤ) (σ : Equiv.Perm ℕ) : Space → Space
  | v n => v (n + d)
  | e n => e (n + d)
  | w n k => w (n + d) (σ k)
  | s n k => s (n + d) (σ k)
  | tip => tip

private theorem move_near (d : ℤ) (σ : Equiv.Perm ℕ) {x y : Space} (h : y ∈ near x) :
    move d σ y ∈ near (move d σ x) := by
  cases x <;> cases y <;> simp_all [move, near]
  omega

private theorem continuous_move (d : ℤ) (σ : Equiv.Perm ℕ) : Continuous (move d σ) := by
  refine continuous_def.mpr fun U hu ↦ ⟨fun x hx _ hy ↦ hu.1 _ hx (move_near d σ hy), ?_⟩
  intro ht
  obtain ⟨m, hm⟩ := hu.2 ht
  refine ⟨m - d, fun z hz ↦ hm ?_⟩
  cases z <;> simp_all [move, tail]
  omega

private def motion (d : ℤ) (σ : Equiv.Perm ℕ) : Space ≃ₜ Space where
  toFun := move d σ
  invFun := move (-d) σ.symm
  left_inv z := by cases z <;> simp [move]
  right_inv z := by cases z <;> simp [move]
  continuous_toFun := continuous_move d σ
  continuous_invFun := continuous_move (-d) σ.symm

/-- The five types of points each lie in one orbit. -/
theorem finitelyManyOrbits : FinitelyManyOrbitsSpace Space := by
  refine finitelyManyOrbitsSpace_iff_exists_finite_set.mpr
    ⟨{v 0, e 0, w 0 0, s 0 0, tip}, toFinite _, fun z ↦ ?_⟩
  cases z with
  | v n => exact ⟨v 0, by simp, motion n 1, by simp [motion, move]⟩
  | e n => exact ⟨e 0, by simp, motion n 1, by simp [motion, move]⟩
  | w n k => exact ⟨w 0 0, by simp, motion n (Equiv.swap 0 k), by simp [motion, move]⟩
  | s n k => exact ⟨s 0 0, by simp, motion n (Equiv.swap 0 k), by simp [motion, move]⟩
  | tip => exact ⟨tip, by simp, Homeomorph.refl _, rfl⟩

/-- The edges force agreement on the vertices, which approach the end. -/
theorem strong : StronglyConnectedSpace Space := by
  constructor
  intro f
  have eq {x y : Space} (h : y ∈ near x) : f y = f x := by
    have hs : y ⤳ x := specializes_iff_forall_open.mpr fun _ ho hx ↦ near_sub ho hx h
    exact (hs.map f.continuous).eq
  have step (n : ℤ) : f (v (n + 1)) = f (v n) :=
    (eq (y := e n) (by simp [near])).symm.trans (eq (by simp [near]))
  have spine (n : ℤ) : f (v n) = f (v 0) := by
    induction n using Int.induction_on with
    | zero => rfl
    | succ i ih => exact (step _).trans ih
    | pred i ih =>
      have he := step (-(i : ℤ) - 1)
      rw [sub_add_cancel] at he
      exact he.symm.trans ih
  have spoke (n : ℤ) (k : ℕ) : f (s n k) = f (v 0) :=
    (eq (x := v n) (by simp [near])).trans (spine n)
  have same (z : Space) : f z = f (v 0) := by
    cases z with
    | v n => exact spine n
    | e n => exact (eq (x := v n) (by simp [near])).trans (spine n)
    | w n k => exact (eq (y := s n k) (by simp [near])).symm.trans (spoke n k)
    | s n k => exact spoke n k
    | tip =>
      by_contra ht
      have ho := (isOpen_compl_singleton (x := f (v 0))).preimage f.continuous
      obtain ⟨n, hn⟩ := ho.2 ht
      exact hn (show v n ∈ tail n by simp [tail]) (spine n)
  exact fun x y ↦ (same x).trans (same y).symm

end TopologyByExample.EndFan
