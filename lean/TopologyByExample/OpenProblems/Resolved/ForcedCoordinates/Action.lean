/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Definitions
public import Mathlib.Topology.Algebra.FilterBasis
import Mathlib.Topology.Algebra.Group.Pointwise
import Mathlib.Tactic

/-!
# The topology of a family of actions on countable sets

Finite point stabilizers define an ω-narrow group topology. Faithfulness
of the whole family gives Hausdorffness.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter TopologicalSpace Topology

namespace TopologyByExample.OpenProblems.Resolved.ForcedCoordinates

namespace Action

variable {G I : Type} [Group G] {X : I → Type} (p : ∀ i, G →* Equiv.Perm (X i))

/-- Fix all the specified points in their respective actions. -/
def fix (s : Finset (Σ i, X i)) : Set G :=
  {g | ∀ a ∈ s, p a.1 g a.2 = a.2}

/-- Neighborhoods of the identity for pointwise convergence. -/
@[instance_reducible] def basis : GroupFilterBasis G where
  sets := range (fix p)
  nonempty := ⟨_, ∅, rfl⟩
  inter_sets := by
    classical
    rintro _ _ ⟨s, rfl⟩ ⟨t, rfl⟩
    exact ⟨_, ⟨s ∪ t, rfl⟩, fun g hg ↦ ⟨fun a ha ↦ hg a (Finset.mem_union_left _ ha),
      fun a ha ↦ hg a (Finset.mem_union_right _ ha)⟩⟩
  one' := by
    rintro _ ⟨s, rfl⟩ a _
    simp
  mul' := by
    rintro _ ⟨s, rfl⟩
    refine ⟨_, ⟨s, rfl⟩, ?_⟩
    rintro _ ⟨g, hg, h, hh, rfl⟩ a ha
    rw [map_mul, Equiv.Perm.mul_apply, hh a ha, hg a ha]
  inv' := by
    rintro _ ⟨s, rfl⟩
    refine ⟨_, ⟨s, rfl⟩, fun g hg a ha ↦ ?_⟩
    rw [map_inv, Equiv.Perm.inv_eq_iff_eq, hg a ha]
  conj' := by
    classical
    rintro g _ ⟨s, rfl⟩
    let f (a : Σ i, X i) : Σ i, X i := ⟨a.1, p a.1 g⁻¹ a.2⟩
    refine ⟨_, ⟨s.image f, rfl⟩, fun h hh a ha ↦ ?_⟩
    have he : p a.1 h (p a.1 g⁻¹ a.2) = p a.1 g⁻¹ a.2 := hh (f a) (Finset.mem_image_of_mem f ha)
    rw [map_mul, map_mul, Equiv.Perm.mul_apply, Equiv.Perm.mul_apply, he, map_inv]
    simp

theorem narrow [∀ i, Countable (X i)] (hp : ∀ g, (∀ i x, p i g x = x) → g = 1) :
    ∃ t : TopologicalSpace G, @IsOmegaNarrowGroup G _ t ∧ @T2Space G t := by
  classical
  let b := basis p
  let := b.topology
  have : IsTopologicalGroup G := b.isTopologicalGroup
  refine ⟨b.topology, ⟨this, ?_⟩, ?_⟩
  · intro U hu he
    obtain ⟨_, ⟨s, rfl⟩, hs⟩ := b.nhds_one_hasBasis.mem_iff.mp (hu.mem_nhds he)
    let v (g : G) (a : ↥s) := p a.val.1 g a.val.2
    have : Countable (range v) := inferInstance
    refine ⟨range (rangeSplitting v), countable_range _, eq_univ_of_forall fun g ↦ ?_⟩
    let h := rangeSplitting v (rangeFactorization v g)
    have hv : v h = v g := apply_rangeSplitting _ _
    refine mem_iUnion₂.mpr ⟨h, mem_range_self _, h⁻¹ * g, hs ?_, mul_inv_cancel_left _ _⟩
    intro a ha
    rw [map_mul, map_inv, Equiv.Perm.mul_apply, Equiv.Perm.inv_eq_iff_eq]
    exact (congrFun hv ⟨a, ha⟩).symm
  rw [b.t2Space_iff_sInter_subset (t := b.topology) rfl]
  intro g hg
  exact hp g fun i x ↦ hg _ ⟨{⟨i, x⟩}, rfl⟩ ⟨i, x⟩ (Finset.mem_singleton_self _)

end Action

end TopologyByExample.OpenProblems.Resolved.ForcedCoordinates
