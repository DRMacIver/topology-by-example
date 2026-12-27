/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.Binary

/-!
# Comparison on three cochain inputs

Use the acyclic models theorem to prove associativity in cohomology.
This avoids reindexing a double sum in the product over all degrees.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open scoped TensorProduct

variable {X Y : SSet.{0}}

/-- Three cochain inputs. -/
abbrev triple := pair.tensor Test.single

namespace Op

/-- Collect a natural trilinear operation into one map of systems. -/
def ofTri (f : ∀ {X}, Co X →ₗ[F] Co X →ₗ[F] Co X →ₗ[F] Co X)
    (h : ∀ {X Y} (g : X ⟶ Y) (a b c : Co Y),
      f (pull g a) (pull g b) (pull g c) = pull g (f a b c)) : Op triple :=
  ofBin (A := pair) (B := Test.single) (fun {_} ↦ TensorProduct.lift f) (by
    intro X Y g t c
    induction t using TensorProduct.inductionOn with
    | tmul a b => exact h g a b c
    | add u v hu hv =>
      rw [map_add, map_add, LinearMap.add_apply, hu, hv, map_add, LinearMap.add_apply, map_add])

variable (T : Op triple)

/-- Evaluation at three separate cochains. -/
def tri (a b c : Co X) := T.bin (a ⊗ₜ[F] b) c

theorem tri_boundary (a b c : Co X) :
    T.boundary.tri a b c = d (T.tri a b c) +
      (T.tri (d a) b c + T.tri a (d b) c + T.tri a b (d c)) := by
  unfold tri
  rw [bin_boundary]
  have he : pair.D (a ⊗ₜ[F] b) = d a ⊗ₜ[F] b + a ⊗ₜ[F] d b := rfl
  rw [he, map_add, LinearMap.add_apply]
  rfl

theorem closed_tri (h : ∀ ⦃X⦄ (a b c : Co X), T.boundary.tri a b c = 0) : T.Closed := by
  rw [closed_iff]
  intro X t c
  induction t using TensorProduct.inductionOn with
  | tmul a b => exact h a b c
  | add u v hu hv => rw [map_add, LinearMap.add_apply, hu, hv, add_zero]

theorem tri_exact (h : T.Closed) (hr : T.Reduced)
    {a b c : Co X} (ha : d a = 0) (hb : d b = 0) (hc : d c = 0) :
    ∃ u, T.tri a b c = d u := by
  let z := (a ⊗ₜ[F] b) ⊗ₜ[F] c
  have hz : triple.D z = 0 := by
    have e : pair.D (a ⊗ₜ[F] b) = d a ⊗ₜ[F] b + a ⊗ₜ[F] d b := rfl
    have ec : Test.single.D c = 0 := hc
    unfold z triple
    rw [Test.tensor_D, e, ha, hb, ec]
    simp
  exact ⟨T.primitive.app z, by
    change T.app z = _
    rw [← T.primitive_boundary hr h z, hz, map_zero, add_zero]⟩

end Op

/-- The two associations of a triple product, added together. -/
def associator : Op triple :=
  Op.ofTri (fun {_} ↦ LinearMap.mk₂ F (fun a b ↦ cup (cup a b) + (cup a).comp (cup b))
    (by intro a b c; ext; simp; ac_rfl)
    (by intro r a b; ext; simp)
    (by intro a b c; ext; simp; ac_rfl)
    (by intro r a b; ext; simp)) (by
      intro X Y f a b c
      simp [cup_pull])

theorem associator_tri (a b c : Co X) :
    associator.tri a b c = cup (cup a b) c + cup a (cup b c) := rfl

theorem associator_closed : associator.Closed := by
  apply Op.closed_tri
  intro X a b c
  rw [Op.tri_boundary, associator_tri, associator_tri, associator_tri, associator_tri]
  refine (congrArg (· + _) ?_).trans (twice_zero _)
  simp only [d_cup, map_add, LinearMap.add_apply]
  ac_rfl

theorem cl_cup_assoc {a b c : Co X} (ha : d a = 0) (hb : d b = 0) (hc : d c = 0) :
    cl (cup (cup a b) c) = cl (cup a (cup b c)) := by
  have hr : associator.Reduced := by
    intro Y
    change associator.tri (unitCo Y) (unitCo Y) (unitCo Y) = _
    rw [associator_tri, unitCo_cup, unitCo_cup, twice_zero]
  apply eq_of_sum_zero
  rw [← map_add, ← associator_tri]
  exact cl_zero_of_exact (associator.tri_exact associator_closed hr ha hb hc)

end TopologyByExample.CellLike
