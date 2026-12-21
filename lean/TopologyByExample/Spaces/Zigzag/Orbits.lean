/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Zigzag.Base
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
import all TopologyByExample.Spaces.LeafBundle013

/-!
# Symmetries and real functions on the suspended zigzag

Translations and compatible rotations of the circles act transitively on
each type of point. Specialization through the poles and along the edges
forces a continuous real function to be constant.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Set Topology

namespace TopologyByExample.Zigzag

section

variable {X : Type} [TopologicalSpace X] (f : C(X, X)) (k : ℤ) (g : ℤ → X ≃ₜ X)

private def move : Zigzag f → Zigzag f
  | v i x => v (i + k) (g i x)
  | e i x => e (i + k) (g i x)

private theorem continuous_move (hg : ∀ i x, g (i + 1) (f x) = f (g i x)) :
    Continuous (move f k g) := by
  refine continuous_def.mpr fun U h ↦ ⟨fun i ↦ (h.1 (i + k)).preimage (g i).continuous,
    fun i ↦ (h.2.1 (i + k)).preimage (g i).continuous,
    fun i x ↦ h.2.2.1 (i + k) (g i x), fun i x hx ↦ ?_⟩
  apply h.2.2.2 (i + k) (g i x)
  change v (i + 1 + k) (g (i + 1) (f x)) ∈ U at hx
  rwa [add_right_comm i, hg] at hx

private def motion (hg : ∀ i x, g (i + 1) (f x) = f (g i x)) : Zigzag f ≃ₜ Zigzag f where
  toFun := move f k g
  invFun := move f (-k) fun i ↦ (g (i - k)).symm
  left_inv z := by cases z <;> simp [move]
  right_inv z := by cases z <;> simp [move, sub_eq_add_neg]
  continuous_toFun := continuous_move f k g hg
  continuous_invFun := continuous_move _ _ _ fun i x ↦ by
    rw [add_sub_right_comm]
    apply (g (i - k + 1)).symm_apply_eq.mpr
    rw [hg, Homeomorph.apply_symm_apply]

end

open TwoPoleExtension

private def rotate (w : Circle) : Fibre ≃ₜ Fibre :=
  TwoPoleExtension.congr (TwoPoleExtension.congr (Homeomorph.mulLeft w))

private theorem compatible (w : ℤ → Circle) (hw : ∀ i, w (i + 1) = w i ^ 2)
    (i : ℤ) (x : Fibre) : rotate (w (i + 1)) (dyadic x) = dyadic (rotate (w i) x) := by
  rcases x with (x | b) | b
  · change base (base (w (i + 1) * x ^ 2)) = base (base ((w i * x) ^ 2))
    rw [hw, mul_pow]
  · rfl
  · rfl

private def reps : Set Fibre :=
  {base (base 1), base (pole false), base (pole true), pole false, pole true}

private theorem rotate_from (x : Fibre) :
    ∃ y ∈ reps, ∃ w : ℤ → Circle, (∀ i, w (i + 1) = w i ^ 2) ∧ rotate (w 0) y = x := by
  rcases x with (x | b) | b
  · obtain ⟨w, hx, hw⟩ := CircleTower.rotations 0 1 x
    refine ⟨base (base 1), by simp [reps], w, hw, ?_⟩
    change base (base (w 0 * 1)) = base (base x)
    rw [hx]
  · exact ⟨base (pole b), by cases b <;> simp [reps], fun _ ↦ 1, by simp, rfl⟩
  · exact ⟨pole b, by cases b <;> simp [reps], fun _ ↦ 1, by simp, rfl⟩

/-- The four poles and one circle point in each copy at level zero suffice. -/
theorem orbits : FinitelyManyOrbitsSpace Space := by
  have hr : reps.Finite := by simp [reps]
  refine finitelyManyOrbitsSpace_iff_exists_finite_set.mpr
    ⟨v 0 '' reps ∪ e 0 '' reps, (hr.image _).union (hr.image _), fun z ↦ ?_⟩
  cases z with
  | v i x =>
    obtain ⟨y, hy, w, hw, hx⟩ := rotate_from x
    refine ⟨v 0 y, .inl (mem_image_of_mem _ hy),
      motion dyadic i (fun j ↦ rotate (w j)) (compatible w hw), ?_⟩
    change v (0 + i) (rotate (w 0) y) = (v i x : Space)
    rw [zero_add, hx]
  | e i x =>
    obtain ⟨y, hy, w, hw, hx⟩ := rotate_from x
    refine ⟨e 0 y, .inr (mem_image_of_mem _ hy),
      motion dyadic i (fun j ↦ rotate (w j)) (compatible w hw), ?_⟩
    change e (0 + i) (rotate (w 0) y) = (e i x : Space)
    rw [zero_add, hx]

/-- At each vertex all values agree through the outer poles. The edges
propagate this common value in both directions. -/
theorem strong : StronglyConnectedSpace Space := by
  constructor
  intro f
  have meet (i : ℤ) (x : TwoPoleExtension Circle) (b : Bool) :
      f (v i (base x)) = f (v i (pole b)) := by
    have h : base x ⤳ pole b := specializes_iff_forall_open.mpr fun _ hu hp ↦ hu.2 b hp x
    exact ((h.map (continuous_v dyadic i)).map f.continuous).eq
  have same (i : ℤ) (x : Fibre) : f (v i x) = f (v i (pole false)) := by
    cases x with
    | base x => exact meet i x false
    | pole b => exact (meet i (pole false) b).symm.trans (meet i _ false)
  have step (i : ℤ) : f (v (i + 1) (pole false)) = f (v i (pole false)) :=
    ((right dyadic i (pole false)).map f.continuous).eq.symm.trans
      ((left dyadic i (pole false)).map f.continuous).eq
  have spine (i : ℤ) : f (v i (pole false)) = f (v 0 (pole false)) := by
    induction i using Int.induction_on with
    | zero => rfl
    | succ n ih => exact (step _).trans ih
    | pred n ih =>
      have he := step (-(n : ℤ) - 1)
      rw [sub_add_cancel] at he
      exact he.symm.trans ih
  have all (z : Space) : f z = f (v 0 (pole false)) := by
    cases z with
    | v i x => exact (same i x).trans (spine i)
    | e i x => exact ((left dyadic i x).map f.continuous).eq.trans ((same i x).trans (spine i))
  exact fun x y ↦ (all x).trans (all y).symm

end TopologyByExample.Zigzag
