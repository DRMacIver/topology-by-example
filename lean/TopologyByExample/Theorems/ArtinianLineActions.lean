/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianActionEquiv
public import TopologyByExample.Theorems.ArtinianStemProduct
public import TopologyByExample.Theorems.ArtinianActions
import Mathlib.Topology.LocallyConstant.Basic
import Mathlib.Tactic.TypeStar

/-!
# Actions on products preserving the vertical lines

When comparable points in a fibre orbit coincide, the fibre map is
locally constant in the base. Over a connected base it is constant.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Function Topology TopologicalSpace

namespace TopologyByExample.RigidChainProduct.PreservesLines

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
  (s : PreservesLines X Y)

include s

/-- A fixed point on the base and a fixed point of the return map in
its fibre give a fixed point in the product. -/
theorem fixed [Nonempty Y] [HomeomorphismFixedPointProperty X]
    [HomeomorphismFixedPointProperty Y] : HomeomorphismFixedPointProperty (X × Y) := by
  refine ⟨fun e ↦ ?_⟩
  obtain ⟨y⟩ := (inferInstance : Nonempty Y)
  obtain ⟨x, hx⟩ := HomeomorphismFixedPointProperty.out (baseOfLines s e y)
  obtain ⟨z, hz⟩ := HomeomorphismFixedPointProperty.out (fibreOfLines s e x y)
  exact ⟨(x, z), Prod.ext ((s e x z y).trans hx) hz⟩

/-- Two finite groups give only finitely many maps on the product of
a finite base with a space of arbitrary size. -/
theorem finite [Finite X] [Nonempty Y] [FiniteHomeomorphismGroup X]
    [FiniteHomeomorphismGroup Y] : FiniteHomeomorphismGroup (X × Y) := by
  have := FiniteHomeomorphismGroup.out (X := X)
  have := FiniteHomeomorphismGroup.out (X := Y)
  obtain ⟨y⟩ := (inferInstance : Nonempty Y)
  refine ⟨Finite.of_injective
    (fun e : X × Y ≃ₜ X × Y ↦ (baseOfLines s e y, fun x ↦ fibreOfLines s e x y)) ?_⟩
  intro e f he
  apply Homeomorph.ext
  rintro ⟨x, z⟩
  have h := congrArg (fun p : (X ≃ₜ X) × (X → Y ≃ₜ Y) ↦ p.1 x) he
  have k := congrArg (fun p : (X ≃ₜ X) × (X → Y ≃ₜ Y) ↦ p.2 x z) he
  exact Prod.ext ((s e x z y).trans (h.trans (s f x y z))) k

/-- In the rigid case the fibre map is the identity everywhere. -/
theorem split_of_rigid [RigidSpace Y] [Nonempty Y] (e : X × Y ≃ₜ X × Y) :
    ∃ f : X ≃ₜ X, e = f.prodCongr (Homeomorph.refl Y) := by
  obtain ⟨y⟩ := (inferInstance : Nonempty Y)
  refine ⟨baseOfLines s e y, Homeomorph.ext ?_⟩
  rintro ⟨x, z⟩
  exact Prod.ext (s e x z y)
    (congrArg (fun h : Y ≃ₜ Y ↦ h z) (RigidSpace.out (fibreOfLines s e x y)))

/-- With a rigid second factor, nontrivial stabilizers reflect to the base. -/
theorem stabilizers [RigidSpace Y] [Nonempty Y] (h : Stabilizers (X × Y)) :
    Stabilizers X := by
  intro x
  obtain ⟨e, he, hn⟩ := h (x, Classical.arbitrary Y)
  obtain ⟨f, rfl⟩ := s.split_of_rigid e
  refine ⟨f, congrArg Prod.fst he, fun hf ↦ hn ?_⟩
  rw [hf]
  rfl

/-- Two rigid factors give a rigid product. -/
theorem rigid [RigidSpace X] [RigidSpace Y] [Nonempty Y] : RigidSpace (X × Y) := by
  refine ⟨fun e ↦ ?_⟩
  obtain ⟨f, rfl⟩ := s.split_of_rigid e
  rw [RigidSpace.out f]
  rfl

/-- For a fixed point in the second coordinate its images form a locally
constant family over an Alexandrov base. -/
theorem locallyConstant [AlexandrovDiscrete X] [ArtinianSpace Y] [T0Space Y]
    (e : X × Y ≃ₜ X × Y) (y : Y) : IsLocallyConstant (fun x ↦ (e (x, y)).2) := by
  intro U
  refine isOpen_iff_forall_specializes.mpr fun x z hx hz ↦ ?_
  let f := fibreOfLines s e x y
  let g := fibreOfLines s e z y
  have h' : e (x, y) ⤳ e (z, y) :=
    (specializes_prod.mpr ⟨hx, specializes_rfl⟩).map e.continuous
  have h : f y ⤳ g y := (specializes_prod.mp h').2
  have r := ArtinianSpace.reverse_specializes (g.symm.trans f) (g y) (by
    simpa only [Homeomorph.trans_apply, Homeomorph.symm_apply_apply] using h)
  rw [Homeomorph.trans_apply, Homeomorph.symm_apply_apply] at r
  change f y ∈ U
  rw [(h.antisymm r).eq]
  exact hz

/-- With abelian factors a sufficient condition for commutativity is
that either the base is connected or one factor is rigid. -/
theorem abelian [AlexandrovDiscrete X] [ArtinianSpace Y] [T0Space Y]
    [AbelianHomeomorphismGroup X] [AbelianHomeomorphismGroup Y]
    (h : PreconnectedSpace X ∨ RigidSpace X ∨ RigidSpace Y) :
    AbelianHomeomorphismGroup (X × Y) := by
  refine ⟨fun e f ↦ Homeomorph.ext ?_⟩
  rintro ⟨x, y⟩
  have aux (d g : X × Y ≃ₜ X × Y) :
      (d (g (x, y))).2 = (d (x, (g (x, y)).2)).2 := by
    rcases h with h | h | h
    · exact (s.locallyConstant d (g (x, y)).2).apply_eq_of_preconnectedSpace _ _
    · have he : (g (x, y)).1 = x :=
        congrArg (fun p : X ≃ₜ X ↦ p x) (RigidSpace.out (baseOfLines s g y))
      exact congrArg (fun p ↦ (d p).2) (Prod.ext he rfl)
    · have hd (u : X) : (d (u, (g (x, y)).2)).2 = (g (x, y)).2 :=
        congrArg (fun p : Y ≃ₜ Y ↦ p (g (x, y)).2) (RigidSpace.out (fibreOfLines s d u y))
      exact (hd _).trans (hd x).symm
  have hb := congrArg (fun p : X ≃ₜ X ↦ p x)
    (AbelianHomeomorphismGroup.out (baseOfLines s e y) (baseOfLines s f y))
  have hv := congrArg (fun p : Y ≃ₜ Y ↦ p y)
    (AbelianHomeomorphismGroup.out (fibreOfLines s e x y) (fibreOfLines s f x y))
  exact Prod.ext ((s f _ _ y).trans (hb.trans (s e _ y _)))
    ((aux f e).trans (hv.trans (aux e f).symm))


/-- With a finite base, periodicity on both factors suffices.
Take a power fixing each vertical line, then a common period. -/
theorem torsion [Finite X] [Nonempty Y] [TorsionHomeomorphismGroup X]
    [TorsionHomeomorphismGroup Y] : TorsionHomeomorphismGroup (X × Y) := by
  classical
  let := Fintype.ofFinite X
  obtain ⟨y⟩ := (inferInstance : Nonempty Y)
  refine ⟨fun e ↦ ?_⟩
  let f := baseOfLines s e y
  obtain ⟨m, hm, hf⟩ := TorsionHomeomorphismGroup.out f
  have h : Semiconj Prod.fst e f := fun p ↦ s e p.1 p.2 y
  have hfix (p) : ((e ^ m) p).1 = p.1 := by
    rw [HomeoGroups.power_apply]
    exact (h.iterate_right m p).trans (congrFun hf p.1)
  let g (x) := fibreOfLines s (e ^ m) x y
  choose n hn hid using fun x ↦ TorsionHomeomorphismGroup.out (g x)
  refine ⟨m * ∏ x, n x, Nat.mul_pos hm (Finset.prod_pos fun x _ ↦ hn x), ?_⟩
  funext ⟨x, z⟩
  have h' : Semiconj (Prod.mk x) (g x) ⇑(e ^ m) := fun w ↦ Prod.ext (hfix (x, w)).symm rfl
  obtain ⟨k, hk⟩ := Finset.dvd_prod_of_mem n (Finset.mem_univ x)
  rw [← HomeoGroups.power_apply, pow_mul, HomeoGroups.power_apply, ← h'.iterate_right,
    hk, iterate_mul, hid, iterate_id]
  rfl

end TopologyByExample.RigidChainProduct.PreservesLines

namespace TopologyByExample.InitialChain

open RigidChainProduct

/-- Homeomorphism group properties for a product with a long initial chain. -/
theorem actions {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    [Finite X] [T0Space X] [ArtinianSpace Y] [T0Space Y] [Nonempty Y]
    (h : InitialChain Y (Nat.card X)) :
    (HomeomorphismFixedPointProperty X → HomeomorphismFixedPointProperty Y →
      HomeomorphismFixedPointProperty (X × Y)) ∧
    (FiniteHomeomorphismGroup X → FiniteHomeomorphismGroup Y →
      FiniteHomeomorphismGroup (X × Y)) ∧
    (RigidSpace X → RigidSpace Y → RigidSpace (X × Y)) ∧
    (RigidSpace Y → Stabilizers (X × Y) → Stabilizers X) ∧
    (AbelianHomeomorphismGroup X → AbelianHomeomorphismGroup Y →
      PreconnectedSpace X ∨ RigidSpace X ∨ RigidSpace Y → AbelianHomeomorphismGroup (X × Y)) ∧
    (TorsionHomeomorphismGroup X → TorsionHomeomorphismGroup Y →
      TorsionHomeomorphismGroup (X × Y)) := by
  have s := preserves h
  exact ⟨fun _ _ ↦ s.fixed, fun _ _ ↦ s.finite, fun _ _ ↦ s.rigid,
    fun _ ↦ s.stabilizers, fun _ _ ↦ s.abelian, fun _ _ ↦ s.torsion⟩

end TopologyByExample.InitialChain
