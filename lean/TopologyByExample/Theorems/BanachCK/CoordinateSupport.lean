/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BanachCK.CoordinateBounds
public import TopologyByExample.Cardinals.Basic
import TopologyByExample.Theorems.Banach.Norming
import TopologyByExample.Theorems.BanachCK.TensorElementary

/-!
# Cardinal bounds on the coordinates seen by operators on c₀

An operator from c₀(I) into a normed space with a separating family
of functionals of cardinality κ can see at most max(κ, ℵ₀) coordinates.
In particular for functions with separable coefficients the density
of the domain gives a bound, even for injections whose ranges need
not be closed.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Function Set Cardinal TopologicalSpace
open scoped ZeroAtInfty

namespace TopologyByExample.BanachCK.C0

open Banach Cardinals

universe u v

variable {I : Type u} [TopologicalSpace I] [DiscreteTopology I]
  {F : Type*} [NormedAddCommGroup F] [NormedSpace ℝ F]

/-- The nonzero columns are covered by countable sets indexed by any separating family. -/
theorem unit_support_subset_iUnion {A : Type*} (T : C₀(I, ℝ) →L[ℝ] F)
    (p : A → F →L[ℝ] ℝ) (hp : ∀ x, (∀ a, p a x = 0) → x = 0) :
    {i : I | T (c0Unit i) ≠ 0} ⊆ ⋃ a, {i : I | p a (T (c0Unit i)) ≠ 0} := by
  intro i hi
  by_contra hn
  exact hi (hp _ fun a ↦ by_contra fun h ↦ hn (mem_iUnion.mpr ⟨a, h⟩))

/-- Support bound for an arbitrary separating family of continuous functionals. -/
theorem lift_mk_unit_support_le {A : Type v} (T : C₀(I, ℝ) →L[ℝ] F)
    (p : A → F →L[ℝ] ℝ) (hp : ∀ x, (∀ a, p a x = 0) → x = 0) :
    lift.{v} #{i : I | T (c0Unit i) ≠ 0} ≤ max (lift.{u} #A) ℵ₀ := by
  let U (a : A) := {i : I | p a (T (c0Unit i)) ≠ 0}
  have hc (a) : (U a).Countable := countable_unit_support ((p a).comp T)
  calc
    _ ≤ lift.{v} #(⋃ a, U a) := lift_le.mpr
      (mk_le_mk_of_subset (unit_support_subset_iUnion T p hp))
    _ ≤ Cardinal.sum (fun a ↦ #(U a)) := mk_iUnion_le_sum_mk_lift
    _ ≤ Cardinal.sum (fun _ : A ↦ (ℵ₀ : Cardinal.{u})) :=
      Cardinal.sum_le_sum _ _ fun a ↦ le_aleph0_iff_set_countable.mpr (hc a)
    _ = lift.{u} #A * ℵ₀ := by rw [Cardinal.sum_const, lift_aleph0]
    _ ≤ max (lift.{u} #A) ℵ₀ * ℵ₀ := mul_le_mul_left (le_max_left _ _) _
    _ = _ := mul_aleph0_eq (le_max_right _ _)

/-- All but countably many coordinates are annihilated by any operator
from c₀ into a separable real normed space. -/
theorem countable_image_unit_support [SeparableSpace F] (T : C₀(I, ℝ) →L[ℝ] F) :
    {i : I | T (c0Unit i) ≠ 0}.Countable := by
  obtain ⟨p, -, hp⟩ := exists_norming_sequence F
  refine (countable_iUnion fun n ↦ countable_unit_support ((p n).comp T)).mono
    (unit_support_subset_iUnion T p ?_)
  intro x hx
  by_contra h
  obtain ⟨n, hn⟩ := hp x 0 (norm_pos_iff.mpr h)
  exact hn.ne' (hx n)

/-- An injective operator has all coordinates in its support. -/
theorem unit_support_eq_univ {T : C₀(I, ℝ) →L[ℝ] F} (ht : Injective T) :
    {i : I | T (c0Unit i) ≠ 0} = Set.univ := by
  refine eq_univ_of_forall fun i h ↦ ?_
  have he := ht (show T (c0Unit i) = T 0 from h.trans T.map_zero.symm)
  simpa [he] using norm_c0Unit i

variable {X : Type v} [TopologicalSpace X] {E : Type*} [NormedAddCommGroup E]
  [NormedSpace ℝ E] [SeparableSpace E]

/-- A dense set of evaluation points suffices to bound all nonzero columns
when the coefficient space is separable. -/
theorem lift_mk_unit_support_le_density (T : C₀(I, ℝ) →L[ℝ] C₀(X, E)) :
    lift.{v} #{i : I | T (c0Unit i) ≠ 0} ≤ lift.{u} (density X) := by
  obtain ⟨D, hd, hc⟩ := exists_dense_mk_le_density X
  obtain ⟨p, -, hp⟩ := exists_norming_sequence E
  let q (a : D × ℕ) := (eval a.1.val).comp (postcompose (X := X) (p a.2))
  have hq (f : C₀(X, E)) (hf : ∀ a, q a f = 0) : f = 0 := by
    have he : EqOn f (0 : X → E) D := by
      intro x hx
      change f x = 0
      by_contra hn
      obtain ⟨n, hv⟩ := hp (f x) 0 (norm_pos_iff.mpr hn)
      exact hv.ne' (hf (⟨x, hx⟩, n))
    exact DFunLike.ext' (Continuous.ext_on hd f.continuous continuous_const he)
  refine (lift_mk_unit_support_le T q hq).trans (max_le (lift_le.mpr ?_)
    (aleph0_le_lift.mpr (aleph0_le_density _)))
  rw [mk_prod, lift_uzero, mk_nat, lift_aleph0]
  exact (mul_le_mul_left hc _).trans_eq (mul_aleph0_eq (aleph0_le_density _))

/-- Even an injective operator, without a closed range assumption, imposes
a density bound on the number of coordinates. -/
theorem lift_mk_le_density_of_injective {T : C₀(I, ℝ) →L[ℝ] C₀(X, E)} (ht : Injective T) :
    lift.{v} #I ≤ lift.{u} (density X) := by
  have h := lift_mk_unit_support_le_density T
  rwa [unit_support_eq_univ ht, mk_univ] at h

/-- No uncountable c₀ admits a bounded linear injection when both the domain
of the target functions and their coefficient space are separable. -/
theorem countable_of_injective [SeparableSpace X] {T : C₀(I, ℝ) →L[ℝ] C₀(X, E)}
    (ht : Injective T) : Countable I := by
  have h := lift_mk_le_density_of_injective ht
  rw [density_eq_aleph0_iff.mpr ‹SeparableSpace X›, lift_aleph0, lift_le_aleph0] at h
  exact mk_le_aleph0_iff.mp h

end TopologyByExample.BanachCK.C0
