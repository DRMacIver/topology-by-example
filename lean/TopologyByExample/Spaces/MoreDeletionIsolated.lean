/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Sequences
public import Mathlib.Topology.Compactness.Compact
public import Mathlib.Topology.Separation.Hausdorff
public import Mathlib.Algebra.Group.End
public import Mathlib.Topology.DiscreteSubset
public import Mathlib.Topology.Homeomorph.Defs

/-!
# Permutations of isolated points

Isolated points of an infinite sequence converging outside its range
can be permuted arbitrarily by homeomorphisms fixing the complement.
The same is true of any infinite clopen discrete subset.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.CountableDeletion

namespace IsolatedActions

variable {X : Type} [TopologicalSpace X]

/-- A discrete set on which permutations extend by fixing its complement. -/
def Supports (S : Set X) : Prop :=
  IsDiscrete S ∧ S.Infinite ∧ ∀ f : S ≃ₜ S, ∃ g : X ≃ₜ X,
    (∀ x : S, g x = f x) ∧ ∀ y ∉ S, g y = y

/-- A union of isolated points whose boundary points see cofinitely much
of the union supports arbitrary permutations. -/
theorem supports [T1Space X] {S : Set X} (hi : S.Infinite)
    (ho : ∀ x ∈ S, IsOpen ({x} : Set X))
    (hb : ∀ x ∈ closure S \ S, ∀ U ∈ 𝓝 x, (S \ U).Finite) : Supports S := by
  classical
  refine ⟨isDiscrete_iff_forall_mem_exists_isOpen.mpr fun x hx ↦
    ⟨{x}, ho x hx, singleton_inter_of_mem hx⟩, hi, fun f ↦ ?_⟩
  have hc (e : Equiv.Perm S) : Continuous (Equiv.Perm.ofSubtype e : X → X) := by
    let g := Equiv.Perm.ofSubtype e
    apply continuous_def.mpr
    intro U hu
    apply isOpen_iff_mem_nhds.mpr
    intro x hx
    by_cases h : x ∈ S
    · exact mem_of_superset ((ho _ h).mem_nhds rfl) (singleton_subset_iff.mpr hx)
    have hfix (y : X) (hy : y ∉ S) : g y = y := Equiv.Perm.ofSubtype_apply_of_not_mem e hy
    have hxU : x ∈ U := hfix x h ▸ (show g x ∈ U from hx)
    by_cases hcl : x ∈ closure S
    · have ht : (g ⁻¹' (S \ U)).Finite := (hb _ ⟨hcl, h⟩ U (hu.mem_nhds hxU)).preimage
        g.injective.injOn
      have he : x ∈ (g ⁻¹' (S \ U))ᶜ := fun hy ↦ hy.2 hx
      apply mem_of_superset (inter_mem (hu.mem_nhds hxU) (ht.isClosed.isOpen_compl.mem_nhds he))
      intro y hy
      change g y ∈ U
      by_cases hys : y ∈ S
      · exact by_contra fun hn ↦ hy.2 ⟨(Equiv.Perm.ofSubtype_apply_mem_iff_mem e y).mpr hys, hn⟩
      rw [hfix _ hys]
      exact hy.1
    apply mem_of_superset (inter_mem (hu.mem_nhds hxU)
      (isClosed_closure.isOpen_compl.mem_nhds hcl))
    intro y hy
    change g y ∈ U
    rw [hfix _ fun hs ↦ hy.2 (subset_closure hs)]
    exact hy.1
  let g := Equiv.Perm.ofSubtype f.toEquiv
  have hg : Continuous (g.symm : X → X) := by
    change Continuous (g⁻¹ : Equiv.Perm X)
    unfold g
    rw [← map_inv]
    exact hc _
  exact ⟨⟨g, hc _, hg⟩, Equiv.Perm.ofSubtype_apply_coe f.toEquiv,
    fun _ hy ↦ Equiv.Perm.ofSubtype_apply_of_not_mem f.toEquiv hy⟩

/-- In a Hausdorff Fréchet–Urysohn space an infinite set of isolated
points always includes an infinite subset supporting permutations. -/
theorem exists_supports [T2Space X] [FrechetUrysohnSpace X]
    {A : Set X} (hi : A.Infinite) (ho : ∀ x ∈ A, IsOpen ({x} : Set X)) :
    ∃ S : Set X, Supports S := by
  by_cases h : closure A ⊆ A
  · exact ⟨A, supports hi ho fun _ hx ↦ (hx.2 (h hx.1)).elim⟩
  obtain ⟨x, hx, hn⟩ := not_subset.mp h
  obtain ⟨u, hu, ht⟩ := mem_closure_iff_seq_limit.mp hx
  have hs := range_subset_iff.mpr hu
  have hi' : (range u).Infinite := by
    intro hf
    exact hn (hs (hf.isClosed.mem_of_tendsto ht (Eventually.of_forall fun n ↦ mem_range_self n)))
  refine ⟨range u, supports hi' (fun y hy ↦ ho y (hs hy)) ?_⟩
  rintro y ⟨hy, hn⟩ U hU
  rcases closure_minimal (subset_insert x (range u)) ht.isCompact_insert_range.isClosed hy
    with rfl | h
  · obtain ⟨n, h⟩ := eventually_atTop.1 (ht.eventually hU)
    apply ((finite_Iio n).image u).subset
    rintro _ ⟨⟨m, rfl⟩, hm⟩
    exact ⟨m, lt_of_not_ge (fun e ↦ hm (h m e)), rfl⟩
  exact (hn h).elim

end IsolatedActions

end TopologyByExample.CountableDeletion
