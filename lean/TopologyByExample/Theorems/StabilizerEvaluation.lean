/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.RigidT0
public import Mathlib.SetTheory.Cardinal.Basic

/-!
# Spaces with a trivial point stabilizer

Evaluation at such a point embeds the homeomorphism group in the underlying set.
If the space fails to be T₀, a transposition of indistinguishable points must move
every point of the orbit. This leaves just two possible homeomorphisms.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set

namespace TopologyByExample.PointStabilizers

variable {X : Type*} [TopologicalSpace X]

/-- Evaluation at a point with trivial stabilizer distinguishes all homeomorphisms. -/
theorem exists_injective_eval
    (h : ¬ ∀ x : X, ∃ e : X ≃ₜ X, e x = x ∧ e ≠ Homeomorph.refl X) :
    ∃ x : X, Function.Injective (fun e : X ≃ₜ X ↦ e x) := by
  obtain ⟨x, hx⟩ := not_forall.mp h
  refine ⟨x, fun f g he ↦ ?_⟩
  have hid : f.trans g.symm = Homeomorph.refl X :=
    by_contra fun hn ↦ hx ⟨f.trans g.symm, g.symm_apply_eq.mpr he, hn⟩
  ext y
  exact g.symm_apply_eq.mp (congrArg (fun k : X ≃ₜ X ↦ k y) hid)

/-- In a non-T₀ space with a trivial point stabilizer, the only homeomorphisms
are the identity and the transposition of two indistinguishable points. -/
theorem two_of_not_t0_of_trivial [DecidableEq X]
    (h : ¬ ∀ x : X, ∃ e : X ≃ₜ X, e x = x ∧ e ≠ Homeomorph.refl X) (ht : ¬ T0Space X) :
    ∃ a b : X, a ≠ b ∧ ∃ hab : Inseparable a b, ∀ f : X ≃ₜ X,
      f = Homeomorph.refl X ∨ f = RigidT0.swapHomeomorph hab := by
  obtain ⟨x, hx⟩ := exists_injective_eval h
  rw [t0Space_iff_inseparable] at ht
  push Not at ht
  obtain ⟨a, b, hab, hne⟩ := ht
  let τ := RigidT0.swapHomeomorph hab
  have hτa : τ a = b := Equiv.swap_apply_left a b
  have hτb : τ b = a := Equiv.swap_apply_right a b
  have orbit (f : X ≃ₜ X) : f x = a ∨ f x = b := by
    apply Equiv.eq_or_eq_of_swap_apply_ne_self
    intro he
    have hf : f.trans τ = f := hx he
    obtain ⟨y, hy⟩ := f.surjective a
    have hk : τ (f y) = f y := congrArg (fun k : X ≃ₜ X ↦ k y) hf
    rw [hy, hτa] at hk
    exact hne hk.symm
  refine ⟨a, b, hne, hab, fun f ↦ ?_⟩
  have hx' : x = a ∨ x = b := orbit (Homeomorph.refl X)
  rcases hx' with rfl | rfl
  · exact (orbit f).imp (fun he ↦ hx he) (fun he ↦ hx (he.trans hτa.symm))
  · exact (orbit f).symm.imp (fun he ↦ hx he) (fun he ↦ hx (he.trans hτb.symm))

/-- Failure of T₀ and a trivial point stabilizer force a finite homeomorphism group. -/
theorem finite_of_not_t0
    (h : ¬ ∀ x : X, ∃ e : X ≃ₜ X, e x = x ∧ e ≠ Homeomorph.refl X) (ht : ¬ T0Space X) :
    FiniteHomeomorphismGroup X := by
  classical
  obtain ⟨a, b, -, hab, hf⟩ := two_of_not_t0_of_trivial h ht
  have hs : (univ : Set (X ≃ₜ X)) ⊆ {Homeomorph.refl X, RigidT0.swapHomeomorph hab} :=
    fun f _ ↦ hf f
  exact ⟨finite_univ_iff.mp (((finite_singleton _).insert _).subset hs)⟩

/-- The two homeomorphisms in the non-T₀ case commute. -/
theorem abelian_of_not_t0_of_trivial
    (h : ¬ ∀ x : X, ∃ e : X ≃ₜ X, e x = x ∧ e ≠ Homeomorph.refl X) (ht : ¬ T0Space X) :
    AbelianHomeomorphismGroup X := by
  classical
  obtain ⟨a, b, -, hab, hf⟩ := two_of_not_t0_of_trivial h ht
  constructor
  intro f g
  rcases hf f with rfl | rfl <;> rcases hf g with rfl | rfl <;> rfl

/-- Every homeomorphism in the non-T₀ case fixes any third point. -/
theorem fixedPoint_of_not_t0
    (h : ¬ ∀ x : X, ∃ e : X ≃ₜ X, e x = x ∧ e ≠ Homeomorph.refl X) (ht : ¬ T0Space X)
    (h3 : 3 ≤ Cardinal.mk X) : HomeomorphismFixedPointProperty X := by
  classical
  obtain ⟨a, b, -, hab, hf⟩ := two_of_not_t0_of_trivial h ht
  obtain ⟨z, hza, hzb⟩ := Cardinal.exists_ne_ne_of_three_le h3 a b
  refine ⟨fun f ↦ ⟨z, ?_⟩⟩
  rcases hf f with rfl | rfl
  · rfl
  exact Equiv.swap_apply_of_ne_of_ne hza hzb

/-- A countable space with a trivial point stabilizer has countably many homeomorphisms. -/
theorem countable_of_trivial [Countable X]
    (h : ¬ ∀ x : X, ∃ e : X ≃ₜ X, e x = x ∧ e ≠ Homeomorph.refl X) :
    CountableHomeomorphismGroup X := by
  obtain ⟨x, hx⟩ := exists_injective_eval h
  exact ⟨hx.countable⟩

/-- In a homogeneous space a single trivial point stabilizer gives unique homogeneity. -/
theorem uniquelyHomogeneous_of_trivial [HomogeneousSpace X]
    (h : ¬ ∀ x : X, ∃ e : X ≃ₜ X, e x = x ∧ e ≠ Homeomorph.refl X) :
    UniquelyHomogeneousSpace X := by
  obtain ⟨x, hx⟩ := exists_injective_eval h
  constructor
  intro y z
  obtain ⟨e, he⟩ := HomogeneousSpace.out x y
  obtain ⟨f, hf⟩ := HomogeneousSpace.out y z
  refine ⟨f, hf, fun g hg ↦ ?_⟩
  have heq : e.trans g = e.trans f := by
    apply hx
    change g (e x) = f (e x)
    rw [he, hg, hf]
  ext a
  obtain ⟨b, rfl⟩ := e.surjective a
  exact congrArg (fun k : X ≃ₜ X ↦ k b) heq

/-- Nonempty uniquely homogeneous spaces have a trivial point stabilizer. -/
theorem trivial_of_uniquelyHomogeneous [UniquelyHomogeneousSpace X] (h : ¬ IsEmpty X) :
    ¬ ∀ x : X, ∃ e : X ≃ₜ X, e x = x ∧ e ≠ Homeomorph.refl X := by
  obtain ⟨x⟩ := not_isEmpty_iff.mp h
  intro hs
  obtain ⟨e, he, hn⟩ := hs x
  exact hn ((UniquelyHomogeneousSpace.out x x).unique he rfl)

/-- Nonempty rigid spaces have a trivial point stabilizer. -/
theorem trivial_of_rigid [RigidSpace X] (h : ¬ IsEmpty X) :
    ¬ ∀ x : X, ∃ e : X ≃ₜ X, e x = x ∧ e ≠ Homeomorph.refl X := by
  obtain ⟨x⟩ := not_isEmpty_iff.mp h
  intro hs
  obtain ⟨e, -, hn⟩ := hs x
  exact hn (RigidSpace.out e)

end TopologyByExample.PointStabilizers
