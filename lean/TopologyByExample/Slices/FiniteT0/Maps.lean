/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Data.Fintype.Perm
public import Mathlib.Topology.Order.UpperLowerSetTopology
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# Order-theoretic tests for maps of finite spaces

For the topology of upper sets, finite quantification over functions and permutations suffices
to decide the fixed-point and symmetry properties used in the finite-space search.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset

open Topology

variable {α : Type*} [Preorder α]

/-- Every order-preserving endomap fixes a point. -/
def OrderFixedPointProperty (α : Type*) [Preorder α] : Prop :=
  ∀ f : α → α, (∀ a b, a ≤ b → f a ≤ f b) → ∃ a, f a = a

/-- The permutation preserves and reflects the order. -/
def PreservesOrder (e : Equiv.Perm α) : Prop :=
  ∀ a b, e a ≤ e b ↔ a ≤ b

/-- The inverse of an order automorphism is an order automorphism. -/
theorem PreservesOrder.symm {e : Equiv.Perm α} (he : PreservesOrder e) :
    PreservesOrder e.symm := fun a b ↦ by
  rw [← he, Equiv.apply_symm_apply, Equiv.apply_symm_apply]

/-- Every order-preserving and order-reflecting permutation fixes a point. -/
def OrderAutomorphismFixedPointProperty (α : Type*) [Preorder α] : Prop :=
  ∀ e : Equiv.Perm α, PreservesOrder e → ∃ a, e a = a

/-- Every order automorphism fixes every point. -/
def OrderRigid (α : Type*) [Preorder α] : Prop :=
  ∀ e : Equiv.Perm α, PreservesOrder e → ∀ a, e a = a

/-- All order automorphisms commute. -/
def OrderAutomorphismsCommute (α : Type*) [Preorder α] : Prop :=
  ∀ e f : Equiv.Perm α, PreservesOrder e → PreservesOrder f → ∀ a, e (f a) = f (e a)

section Decidable

variable [Fintype α] [DecidableEq α] [DecidableLE α]

instance (e : Equiv.Perm α) : Decidable (PreservesOrder e) := by
  unfold PreservesOrder
  infer_instance

instance : Decidable (OrderFixedPointProperty α) := by
  unfold OrderFixedPointProperty
  infer_instance

instance : Decidable (OrderAutomorphismFixedPointProperty α) := by
  unfold OrderAutomorphismFixedPointProperty
  infer_instance

instance : Decidable (OrderRigid α) := by
  unfold OrderRigid
  infer_instance

instance : Decidable (OrderAutomorphismsCommute α) := by
  unfold OrderAutomorphismsCommute
  infer_instance

end Decidable

section UpperSet

variable [TopologicalSpace α] [Topology.IsUpperSet α]

/-- A homeomorphism in the upper set topology preserves and reflects the order. -/
theorem preservesOrder_toEquiv (e : α ≃ₜ α) : PreservesOrder e.toEquiv := by
  intro a b
  have forward : Monotone (e : α → α) :=
    Topology.IsUpperSet.monotone_iff_continuous.mpr e.continuous_toFun
  have backward : Monotone (e.symm : α → α) :=
    Topology.IsUpperSet.monotone_iff_continuous.mpr e.symm.continuous_toFun
  refine ⟨fun h ↦ ?_, fun h ↦ forward h⟩
  change e a ≤ e b at h
  simpa only [e.symm_apply_apply] using backward h

/-- An order-preserving and order-reflecting permutation is a homeomorphism. -/
def toHomeomorph (e : Equiv.Perm α) (h : PreservesOrder e) : α ≃ₜ α where
  toEquiv := e
  continuous_toFun := Topology.IsUpperSet.monotone_iff_continuous.mp fun _ _ hab ↦
    (h _ _).mpr hab
  continuous_invFun := Topology.IsUpperSet.monotone_iff_continuous.mp fun a b hab ↦
    (h (e.symm a) (e.symm b)).mp (by simpa only [e.apply_symm_apply])

/-- The topological fixed-point property is the test over monotone self-maps. -/
theorem fixedPointProperty_iff : FixedPointProperty α ↔ OrderFixedPointProperty α := by
  constructor
  · intro h f hf
    exact h.out f (Topology.IsUpperSet.monotone_iff_continuous.mp fun a b ↦ hf a b)
  · intro h
    exact ⟨fun f hf ↦ h f fun _ _ hab ↦
      (Topology.IsUpperSet.monotone_iff_continuous.mpr hf) hab⟩

/-- The homeomorphism fixed-point property is the test over order automorphisms. -/
theorem homeomorphismFixedPointProperty_iff :
    HomeomorphismFixedPointProperty α ↔ OrderAutomorphismFixedPointProperty α := by
  constructor
  · intro h e he
    exact h.out (toHomeomorph e he)
  · exact fun h ↦ ⟨fun e ↦ h e.toEquiv (preservesOrder_toEquiv e)⟩

/-- Topological rigidity is equivalent to having only the identity order automorphism. -/
theorem rigidSpace_iff : RigidSpace α ↔ OrderRigid α := by
  constructor
  · intro h e he a
    exact DFunLike.congr_fun (h.out (toHomeomorph e he)) a
  · exact fun h ↦ ⟨fun e ↦ Homeomorph.ext (h e.toEquiv (preservesOrder_toEquiv e))⟩

/-- An abelian homeomorphism group is equivalent to commuting order automorphisms. -/
theorem abelianHomeomorphismGroup_iff :
    AbelianHomeomorphismGroup α ↔ OrderAutomorphismsCommute α := by
  constructor
  · intro h e f he hf a
    exact DFunLike.congr_fun (h.out (toHomeomorph f hf) (toHomeomorph e he)) a
  · intro h
    exact ⟨fun e f ↦ Homeomorph.ext
      (h f.toEquiv e.toEquiv (preservesOrder_toEquiv f) (preservesOrder_toEquiv e))⟩

end UpperSet

example : FixedPointProperty (WithUpperSet (Fin 2)) := by
  apply fixedPointProperty_iff.mpr
  change OrderFixedPointProperty (Fin 2)
  decide

example : ¬ FixedPointProperty (WithUpperSet (Fin 0)) := by
  rw [fixedPointProperty_iff]
  change ¬ OrderFixedPointProperty (Fin 0)
  decide

end TopologyByExample.FinitePoset
