/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch38To55
import Mathlib.Tactic

/-!
# Permutations and independent actions on a power

Take the unrestricted wreath product with the permutation group given
the discrete topology. Near any element the permutation is fixed, so
the formulas for multiplication and inversion reduce to continuous
operations on individual coordinates.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter TopologicalSpace Topology

namespace TopologyByExample.OpenProblems.Resolved.TransitiveWreath

/-- First reindex a tuple, then act at each coordinate. -/
@[ext] structure Wreath (G I : Type) where
  /-- The independent group elements at the output coordinates. -/
  val : I → G
  /-- The permutation applied before the coordinate actions. -/
  perm : Equiv.Perm I

namespace Wreath

variable {G I : Type}

section Algebra
variable [Group G]

instance : Mul (Wreath G I) :=
  ⟨fun w v ↦ ⟨fun i ↦ w.val i * v.val (w.perm⁻¹ i), w.perm * v.perm⟩⟩

instance : One (Wreath G I) := ⟨⟨fun _ ↦ 1, 1⟩⟩

instance : Inv (Wreath G I) :=
  ⟨fun w ↦ ⟨fun i ↦ (w.val (w.perm i))⁻¹, w.perm⁻¹⟩⟩

@[simp] theorem one_val (i : I) : (1 : Wreath G I).val i = 1 := rfl
@[simp] theorem one_perm : (1 : Wreath G I).perm = 1 := rfl
@[simp] theorem mul_val (u w : Wreath G I) (i : I) :
    (u * w).val i = u.val i * w.val (u.perm⁻¹ i) := rfl
@[simp] theorem mul_perm (u w : Wreath G I) : (u * w).perm = u.perm * w.perm := rfl
@[simp] theorem inv_val (u : Wreath G I) (i : I) :
    (u⁻¹).val i = (u.val (u.perm i))⁻¹ := rfl
@[simp] theorem inv_perm (u : Wreath G I) : (u⁻¹).perm = u.perm⁻¹ := rfl

instance : Group (Wreath G I) where
  mul_assoc a b c := by
    ext i <;> simp [Equiv.Perm.mul_apply, mul_assoc]
  one_mul a := by ext i <;> simp
  mul_one a := by ext i <;> simp
  inv_mul_cancel a := by ext i <;> simp

end Algebra

variable [TopologicalSpace G]

/-- Give the permutation factor the discrete topology. -/
local instance : TopologicalSpace (Equiv.Perm I) := ⊥
local instance : DiscreteTopology (Equiv.Perm I) := ⟨rfl⟩

/-- Coordinates giving the product topology. -/
def coords (w : Wreath G I) : (I → G) × Equiv.Perm I := (w.val, w.perm)

instance : TopologicalSpace (Wreath G I) := .induced coords inferInstance

theorem embedding : IsEmbedding (coords (G := G) (I := I)) :=
  ⟨⟨rfl⟩, fun _ _ h ↦ Wreath.ext (congrArg Prod.fst h) (congrArg Prod.snd h)⟩

instance [T2Space G] : T2Space (Wreath G I) := embedding.t2Space

theorem continuous_val : Continuous (val (G := G) (I := I)) := embedding.continuous.fst

theorem continuous_perm : Continuous (perm (G := G) (I := I)) := embedding.continuous.snd

theorem continuous_iff {T : Type} [TopologicalSpace T] {f : T → Wreath G I} :
    Continuous f ↔ (∀ i, Continuous fun x ↦ (f x).val i) ∧ Continuous fun x ↦ (f x).perm := by
  rw [embedding.continuous_iff]
  exact ⟨fun h ↦ ⟨continuous_pi_iff.mp h.fst, h.snd⟩,
    fun h ↦ (continuous_pi h.1).prodMk h.2⟩

theorem vary {X T : Type} [TopologicalSpace X] [TopologicalSpace T]
    {w : T → Wreath G I} (hw : Continuous w) (k : Equiv.Perm I → I)
    {x : T → I → X} (hx : Continuous x) :
    Continuous fun t ↦ x t (k (w t).perm) := by
  apply continuous_iff_continuousAt.mpr
  intro t
  have he : ∀ᶠ u in 𝓝 t, (w u).perm = (w t).perm :=
    (isOpen_discrete {(w t).perm}).preimage (continuous_perm.comp hw) |>.mem_nhds rfl
  apply ((continuous_apply (k (w t).perm)).comp hx).continuousAt.congr
  filter_upwards [he] with u hu
  simp [hu]

instance [Group G] [IsTopologicalGroup G] : IsTopologicalGroup (Wreath G I) where
  continuous_mul := by
    apply continuous_iff.mpr
    refine ⟨fun i ↦ ?_, ?_⟩
    · exact ((continuous_apply i).comp (continuous_val.comp continuous_fst)).mul
        (vary continuous_fst (fun p ↦ p.symm i) (continuous_val.comp continuous_snd))
    · exact (continuous_of_discreteTopology (f := fun p : Equiv.Perm I × Equiv.Perm I ↦
        p.1 * p.2)).comp
        ((continuous_perm.comp continuous_fst).prodMk (continuous_perm.comp continuous_snd))
  continuous_inv := by
    apply continuous_iff.mpr
    exact ⟨fun i ↦ (vary continuous_id (fun p ↦ p i) continuous_val).inv,
      (continuous_of_discreteTopology (f := fun p : Equiv.Perm I ↦ p⁻¹)).comp continuous_perm⟩

end Wreath

end TopologyByExample.OpenProblems.Resolved.TransitiveWreath
