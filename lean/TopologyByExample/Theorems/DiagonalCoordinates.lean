/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Compactness.Lindelof
public import Mathlib.Topology.GDelta.Basic
public import Mathlib.Topology.Constructions
import Mathlib.Tactic.TypeStar

/-!
# Separating coordinates and a Gδ diagonal

A countable family of coordinates separates the points of any Lindelöf
subspace of a product with a relative Gδ diagonal.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample

variable {X I : Type*} {Y : I → Type*} [TopologicalSpace X] [∀ i, TopologicalSpace (Y i)]
    {f : X → ∀ i, Y i}

private theorem diagonal_cylinder (hf : IsInducing f) {U : Set (X × X)} (hu : IsOpen U)
    (x : X) (hx : (x, x) ∈ U) :
    ∃ (V : Set X) (K : Set I), IsOpen V ∧ x ∈ V ∧ K.Finite ∧
      ∀ a ∈ V, ∀ b, (∀ i ∈ K, f a i = f b i) → (a, b) ∈ U := by
  obtain ⟨A, B, ha, hb, hxa, hxb, hs⟩ := isOpen_prod_iff.mp hu x x hx
  obtain ⟨W, hw, rfl⟩ := hf.isOpen_iff.mp hb
  obtain ⟨K, Z, hz, h⟩ := isOpen_pi_iff.mp hw (f x) hxb
  refine ⟨A ∩ f ⁻¹' pi K Z, K, ha.inter
    ((isOpen_set_pi K.finite_toSet fun i hi ↦ (hz i hi).1).preimage hf.continuous),
    ⟨hxa, fun i hi ↦ (hz i hi).2⟩, K.finite_toSet, fun a hA b he ↦ hs ⟨hA.1, h ?_⟩⟩
  intro i hi
  rw [← he i hi]
  exact hA.2 i hi

/-- For a Lindelöf space induced from a product, a Gδ diagonal is already
detected by countably many coordinates. -/
theorem separating_coordinates [LindelofSpace X] (hf : IsInducing f)
    (hd : IsGδ (diagonal X)) :
    ∃ M : Set I, M.Countable ∧ ∀ x y, (∀ i ∈ M, f x i = f y i) → x = y := by
  obtain ⟨U, ho, he⟩ := isGδ_iff_eq_iInter_nat.mp hd
  have hx (n : ℕ) (x : X) : (x, x) ∈ U n :=
    mem_iInter.mp (he ▸ (show (x, x) ∈ diagonal X from rfl)) n
  choose V K hv hm hk hp using fun n x ↦ diagonal_cylinder hf (ho n) x (hx n x)
  choose S hs hc using fun n ↦ isLindelof_univ.elim_countable_subcover (V n) (hv n)
    (fun x _ ↦ mem_iUnion.mpr ⟨x, hm n x⟩)
  refine ⟨⋃ n, ⋃ x ∈ S n, K n x, countable_iUnion fun n ↦
    (hs n).biUnion fun x _ ↦ (hk n x).countable, fun x y hag ↦ ?_⟩
  change (x, y) ∈ diagonal X
  rw [he]
  refine mem_iInter.mpr fun n ↦ ?_
  obtain ⟨z, hz, hxz⟩ := mem_iUnion₂.mp (hc n (mem_univ x))
  exact hp n z x hxz y fun i hi ↦ hag i (mem_iUnion.mpr ⟨n, mem_biUnion hz hi⟩)

end TopologyByExample
