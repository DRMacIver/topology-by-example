/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PointwisePermBasic

/-!
# Transpositions in pointwise permutation groups

Two disjointly supported permutations commute. A transposition with
one moved endpoint and a sufficiently fresh other endpoint detects
noncommutation. These facts yield tests for the group topologies.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.PointwisePerm

open Equiv

variable {I : Type}

theorem moved_mul (f g : Perm I) : moved (f * g) ⊆ moved f ∪ moved g := by
  intro x hx
  by_contra h
  have hf : f x = x := not_not.mp (mt Or.inl h)
  have hg : g x = x := not_not.mp (mt Or.inr h)
  exact hx (by simp [Perm.mul_apply, hf, hg])

@[simp] theorem moved_inv (f : Perm I) : moved f⁻¹ = moved f := by
  ext x
  change (f.symm x ≠ x) ↔ f x ≠ x
  rw [← f.injective.ne_iff, f.apply_symm_apply, ne_comm]

@[simp] theorem moved_one (I : Type) : moved (1 : Perm I) = ∅ := by
  ext x
  simp [moved]

theorem finite_swap [DecidableEq I] (a b : I) : (moved (swap a b)).Finite :=
  ((finite_singleton b).insert a).subset fun _ h ↦ eq_or_eq_of_swap_apply_ne_self h

theorem image_moved {f : Perm I} {x : I} (hx : x ∈ moved f) : f x ∈ moved f :=
  fun h ↦ hx (f.injective h)

theorem commutes {f g : Perm I} (hd : Disjoint (moved f) (moved g)) : f * g = g * f := by
  have h (x : I) (hx : x ∈ moved f) : g x = x :=
    not_not.mp (disjoint_left.mp hd hx)
  have h' (x : I) (hx : x ∈ moved g) : f x = x :=
    not_not.mp (disjoint_left.mp hd.symm hx)
  ext x
  change f (g x) = g (f x)
  by_cases hf : x ∈ moved f
  · rw [h x hf, h _ (image_moved hf)]
  by_cases hg : x ∈ moved g
  · rw [h' x hg, h' _ (image_moved hg)]
  simp only [show f x = x from not_not.mp hf, show g x = x from not_not.mp hg]

theorem swap_detects [DecidableEq I] {f : Perm I} {x y : I}
    (hx : f x ≠ x) (hy : f x ≠ y) (hxy : x ≠ y) :
    f * swap x y ≠ swap x y * f := by
  intro h
  have he : f (swap x y x) = swap x y (f x) := congrArg (fun t : Perm I ↦ t x) h
  rw [swap_apply_left, swap_apply_of_ne_of_ne hx hy] at he
  exact hxy (f.injective he.symm)

namespace Data

variable (d : Data)

/-- The transposition exchanging a and b, or the identity if they coincide. -/
def transposition (a b : d.I) : d.Space := by
  classical
  exact d.ofFinite _ (finite_swap a b)

open Classical in
@[simp] theorem act_transposition (a b) : d.act (d.transposition a b) = swap a b := rfl

theorem conjugate_swap (g : d.Space) (a b : d.I) :
    g * d.transposition a b * g⁻¹ = d.transposition (d.act g a) (d.act g b) := by
  classical
  apply d.act_injective
  simp only [act_mul, act_transposition, act_inv]
  rw [mul_inv_eq_iff_eq_mul]
  ext x
  exact ((d.act g).injective.swap_apply a b x).symm

end Data

end TopologyByExample.PointwisePerm
