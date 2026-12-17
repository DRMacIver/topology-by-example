/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.CofiniteTopology
public import TopologyByExample.Theorems.PolishSpacesProperties
import Mathlib.Tactic.TypeStar

/-!
# Homogeneity and weight of the cofinite topology

Every permutation of a type is a homeomorphism of its cofinite topology, so the cofinite
topology is homogeneous. If `B` is a base of the cofinite topology on a type with at least two
points, then for every point `x` and any other point `y` some member of `B` contains `y` and
misses `x`; that member is nonempty, so its complement is finite and contains `x`. Hence the type
is the union of the finite complements of the nonempty members of `B`, and its cardinality is at
most `#B * ℵ₀`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology TopologicalSpace Cardinal

namespace TopologyByExample

namespace CofiniteTopology

variable {X : Type*}

/-- Every permutation of the underlying type is a homeomorphism of the cofinite topology. -/
def homeomorphOfEquiv (e : CofiniteTopology X ≃ CofiniteTopology X) :
    CofiniteTopology X ≃ₜ CofiniteTopology X where
  toEquiv := e
  continuous_toFun := by
    refine continuous_def.2 fun U hU ↦ ?_
    rw [CofiniteTopology.isOpen_iff] at hU ⊢
    intro hne
    obtain ⟨x, hx⟩ := hne
    have hfin := hU ⟨e x, hx⟩
    rw [← preimage_compl]
    exact hfin.preimage e.injective.injOn
  continuous_invFun := by
    refine continuous_def.2 fun U hU ↦ ?_
    rw [CofiniteTopology.isOpen_iff] at hU ⊢
    intro hne
    obtain ⟨x, hx⟩ := hne
    have hfin := hU ⟨e.symm x, hx⟩
    rw [← preimage_compl]
    exact hfin.preimage e.symm.injective.injOn

/-- The cofinite topology on any type is homogeneous. -/
theorem homogeneousSpace : HomogeneousSpace (CofiniteTopology X) := by
  classical
  exact ⟨fun x y ↦ ⟨homeomorphOfEquiv (Equiv.swap x y), Equiv.swap_apply_left x y⟩⟩

/-- In the cofinite topology on a type with at least two points, every base has cardinality at
least that of the type, up to a factor `ℵ₀`. -/
theorem mk_le_mul_aleph0 [Nontrivial (CofiniteTopology X)] {B : Set (Set (CofiniteTopology X))}
    (hB : IsTopologicalBasis B) : #(CofiniteTopology X) ≤ #B * ℵ₀ := by
  let S : Set (Set (CofiniteTopology X)) := {U | U ∈ B ∧ U.Nonempty}
  have hcover : (univ : Set (CofiniteTopology X)) ⊆ ⋃ U ∈ S, Uᶜ := by
    intro x _
    obtain ⟨y, hy⟩ := exists_ne x
    have hopen : IsOpen ({x}ᶜ : Set (CofiniteTopology X)) := isOpen_compl_singleton
    obtain ⟨U, hUB, hyU, hUx⟩ := hB.exists_subset_of_mem_open (a := y) hy hopen
    exact mem_biUnion (x := U) ⟨hUB, y, hyU⟩ fun hxU ↦ hUx hxU rfl
  have hle : #(univ : Set (CofiniteTopology X)) ≤ #S * ℵ₀ := by
    refine (mk_le_mk_of_subset hcover).trans ((mk_biUnion_le _ _).trans ?_)
    refine mul_le_mul' le_rfl (ciSup_le' fun U ↦ ?_)
    exact (lt_aleph0_iff_set_finite.2
      (CofiniteTopology.isOpen_iff.1 (hB.isOpen U.property.1) U.property.2)).le
  have hS : #S ≤ #B := mk_le_mk_of_subset fun U hU ↦ hU.1
  calc #(CofiniteTopology X) = #(univ : Set (CofiniteTopology X)) :=
        (mk_univ (α := CofiniteTopology X)).symm
    _ ≤ #S * ℵ₀ := hle
    _ ≤ #B * ℵ₀ := mul_le_mul' hS le_rfl

end CofiniteTopology

end TopologyByExample
