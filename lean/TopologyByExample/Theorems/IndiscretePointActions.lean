/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.IndiscreteBlowUps
public import TopologyByExample.Theorems.HasClosedPoint
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.GridProperties
import TopologyByExample.Theorems.RigidT0
import all TopologyByExample.Theorems.DoubleRecognition
import all TopologyByExample.Theorems.FiberBounds
import all TopologyByExample.Theorems.InseparableActions

/-!
# Point stabilizers and permutations in an indiscrete product

A nontrivial indiscrete factor precludes isolated and closed points. A
permutation without fixed points in one factor lifts to the product. Swapping
two points in another fibre fixes any prescribed point.

In a double, centrality of fibre swaps forces the original space to be rigid.
Conversely every symmetry over a rigid base acts in each two-point fibre, so
all such symmetries commute.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Function Topology

namespace TopologyByExample.IndiscreteProd

universe u v

variable {X : Type u} {I : Type v} [TopologicalSpace X] [TopologicalSpace I]
  [IndiscreteTopology I]

private theorem partners (x : X) (i j : I) : Inseparable (x, i) (x, j) :=
  (Inseparable.refl x).prod
    (TopologicalSpace.indiscrete_iff_forall_inseparable.mp inferInstance i j)

/-- A nontrivial indiscrete factor rules out isolated points, closed points
and the homeomorphism fixed-point property. -/
theorem point_obstructions [Nontrivial I] :
    (¬ HasIsolatedPoint (X × I)) ∧ (¬ HasClosedPoint (X × I)) ∧
      ¬ HomeomorphismFixedPointProperty (X × I) := by
  refine ⟨fun h ↦ ?_, fun h ↦ ?_, fun h ↦ ?_⟩
  · obtain ⟨⟨x, i⟩, hxi⟩ := h.exists_isOpen_singleton
    obtain ⟨j, hj⟩ := exists_ne i
    exact hj (congrArg Prod.snd (Set.mem_singleton_iff.mp
      ((partners x i j).mem_open_iff hxi |>.mp rfl)))
  · obtain ⟨⟨x, i⟩, hxi⟩ := h.exists_isClosed
    obtain ⟨j, hj⟩ := exists_ne i
    exact hj (congrArg Prod.snd (Set.mem_singleton_iff.mp
      ((partners x i j).mem_closed_iff hxi |>.mp rfl)))
  · obtain ⟨σ, hσ⟩ := HomeoGroups.exists_derangement I
    let e : I ≃ₜ I :=
      ⟨σ, continuous_of_indiscreteTopology, continuous_of_indiscreteTopology⟩
    obtain ⟨⟨_, i⟩, he⟩ := h.out ((Homeomorph.refl X).prodCongr e)
    exact hσ i (congrArg Prod.snd he)

/-- With at least two fibres of size at least two, each point stabilizer
contains a nonidentity transposition. -/
theorem stabilizers [Nontrivial I] [Nontrivial X] (p : X × I) :
    ∃ f : X × I ≃ₜ X × I, f p = p ∧ f ≠ Homeomorph.refl _ := by
  classical
  obtain ⟨x, hx⟩ := exists_ne p.1
  obtain ⟨i, j, hij⟩ := exists_pair_ne I
  obtain ⟨f, hf⟩ := DoubleRecognition.swap (partners x i j)
  refine ⟨f, ?_, fun he ↦ ?_⟩
  · rw [hf, Equiv.swap_apply_of_ne_of_ne (fun h ↦ hx (congrArg Prod.fst h.symm))
      (fun h ↦ hx (congrArg Prod.fst h.symm))]
  · have ha := hf (x, i)
    rw [he, Equiv.swap_apply_left] at ha
    exact hij (congrArg Prod.snd ha)

/-- An infinite indiscrete factor over a nonempty base provides a symmetry of
infinite order and two noncommuting symmetries. -/
theorem infinite_actions [Nonempty X] [Infinite I] :
    (¬ AbelianHomeomorphismGroup (X × I)) ∧ ¬ TorsionHomeomorphismGroup (X × I) := by
  obtain ⟨x⟩ := ‹Nonempty X›
  obtain ⟨i⟩ := (inferInstance : Nonempty I)
  have hn : ¬ Finite (HomeoGroups.Fiber (𝓝 (x, i))) := by
    intro h
    let f : I → HomeoGroups.Fiber (𝓝 (x, i)) := fun j ↦ ⟨(x, j), partners x j i⟩
    have : Finite I := Finite.of_injective f fun _ _ he ↦
      congrArg (fun y ↦ y.val.2) he
    exact not_finite I
  exact ⟨fun _ ↦ hn (HomeoGroups.finite_fiber_abelian _),
    fun _ ↦ hn (HomeoGroups.finite_fiber_torsion _)⟩

/-- Over a T₀ space, every symmetry induces a symmetry of the base. -/
noncomputable def baseMap [T0Space X] (f : X × I ≃ₜ X × I) (i : I) : X ≃ₜ X where
  toFun x := (f (x, i)).1
  invFun x := (f.symm (x, i)).1
  left_inv x := by
    have h := ((partners (f (x, i)).1 i (f (x, i)).2).map
      f.symm.continuous).map continuous_fst
    simpa using h.eq
  right_inv x := by
    have h := ((partners (f.symm (x, i)).1 i (f.symm (x, i)).2).map
      f.continuous).map continuous_fst
    simpa using h.eq
  continuous_toFun := (f.continuous.comp (continuous_id.prodMk continuous_const)).fst
  continuous_invFun := (f.symm.continuous.comp (continuous_id.prodMk continuous_const)).fst

/-- Over a rigid base, every homeomorphism preserves all the fibres. -/
theorem fst_eq [RigidSpace X] (f : X × I ≃ₜ X × I) (x : X) (i : I) :
    (f (x, i)).1 = x := by
  let : T0Space X := RigidT0.t0Space_of_rigidSpace
  exact congrArg (fun e : X ≃ₜ X ↦ e x) (RigidSpace.out (baseMap f i))

/-- An abelian homeomorphism group of a product with a nontrivial indiscrete
space forces the base to be rigid. -/
theorem rigid_of_abelian [Nontrivial I] [AbelianHomeomorphismGroup (X × I)] :
    RigidSpace X := by
  obtain ⟨i, j, hij⟩ := exists_pair_ne I
  refine ⟨fun f ↦ Homeomorph.ext fun x ↦ ?_⟩
  have h := DoubleRecognition.support (fun h ↦ hij (congrArg Prod.snd h.symm))
    (partners x i j) (f.prodCongr (Homeomorph.refl I))
  exact h.elim (congrArg Prod.fst) (congrArg Prod.fst)

end TopologyByExample.IndiscreteProd

namespace TopologyByExample.IndiscreteDouble

universe u

variable {X : Type u} [TopologicalSpace X]

private instance : Nontrivial IndiscreteBool.{u} :=
  ⟨⟨⟨false⟩, ⟨true⟩, fun h ↦ Bool.false_ne_true (congrArg IndiscreteBool.val h)⟩⟩

/-- The point obstructions in an indiscrete double. -/
theorem point_obstructions :
    (¬ HasIsolatedPoint (IndiscreteDouble X)) ∧ (¬ HasClosedPoint (IndiscreteDouble X)) ∧
      ¬ HomeomorphismFixedPointProperty (IndiscreteDouble X) :=
  IndiscreteProd.point_obstructions

/-- Point stabilizers of the double over a nontrivial space. -/
theorem stabilizers [Nontrivial X] (p : IndiscreteDouble X) :
    ∃ f : IndiscreteDouble X ≃ₜ IndiscreteDouble X, f p = p ∧ f ≠ Homeomorph.refl _ :=
  IndiscreteProd.stabilizers p

/-- The homeomorphism group of the double is abelian exactly for rigid bases. -/
theorem abelian_iff : AbelianHomeomorphismGroup (IndiscreteDouble X) ↔ RigidSpace X := by
  refine ⟨fun _ ↦ IndiscreteProd.rigid_of_abelian (I := IndiscreteBool.{u}), fun _ ↦ ?_⟩
  constructor
  intro f g
  refine Homeomorph.ext fun ⟨x, i⟩ ↦ ?_
  let b := IndiscreteBool.equivBool.{u}
  let act (e : IndiscreteDouble X ≃ₜ IndiscreteDouble X) (j : Bool) :=
    b (e (x, b.symm j)).2
  have ha (e : IndiscreteDouble X ≃ₜ IndiscreteDouble X) (j : IndiscreteBool.{u}) :
      e (x, j) = (x, b.symm (act e (b j))) := by
    apply Prod.ext
    · exact IndiscreteProd.fst_eq e x j
    · simp [act]
  have hi (e : IndiscreteDouble X ≃ₜ IndiscreteDouble X) : Injective (act e) := by
    intro j k hjk
    have he : e (x, b.symm j) = e (x, b.symm k) := by
      rw [ha e (b.symm j), ha e (b.symm k)]
      simp only [Equiv.apply_symm_apply, hjk]
    exact b.symm.injective (congrArg Prod.snd (e.injective he))
  change g (f (x, i)) = f (g (x, i))
  rw [ha f i, ha g i, ha g, ha f]
  simp only [Equiv.apply_symm_apply, DoubleRecognition.bool_commute _ _ (hi g) (hi f)]

/-- The two implications for the homeomorphism group of a double. -/
theorem abelian_rigid :
    (AbelianHomeomorphismGroup (IndiscreteDouble X) → RigidSpace X) ∧
      (RigidSpace X → AbelianHomeomorphismGroup (IndiscreteDouble X)) :=
  ⟨abelian_iff.mp, abelian_iff.mpr⟩

end TopologyByExample.IndiscreteDouble
