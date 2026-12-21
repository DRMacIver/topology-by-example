/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TripleBasic
public import Mathlib.Topology.Sober
import Mathlib.Topology.DiscreteSubset
import Mathlib.Topology.Separation.Hausdorff

/-!
# Compact and irreducible subsets of the triple incidence space

Countably many edges form a closed discrete set, as do all the markers
together. Consequently each compact set meets the union of those strata
in finitely many points. Every irreducible closed set meeting an edge or
a marker has a relatively isolated point. The remaining irreducible sets
are singletons when the original space is Hausdorff.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.TripleSpace

open Space

variable {X : Type} [TopologicalSpace X]

private theorem compact_edges {K : Set (Space X)} (h : IsCompact K) :
    (K ∩ range edge).Finite := by
  by_contra hi
  obtain ⟨S, hS, hsc, hsi⟩ := Set.Infinite.exists_subset_countable_infinite hi
  have he : S ⊆ range edge := hS.trans inter_subset_right
  have hcl : IsClosed S := by
    apply isOpen_compl_iff.mp
    apply Basic.isOpen
    constructor
    · have ho : old ⁻¹' Sᶜ = univ := by
        refine eq_univ_of_forall fun x hx ↦ ?_
        obtain ⟨_, heq⟩ := he hx
        contradiction
      rw [ho]
      exact isOpen_univ
    · have hinj : Function.Injective (edge (X := X)) := fun _ _ h ↦ edge.inj h
      exact (hsc.preimage hinj).mono fun _ ha ↦ not_not.mp ha.2
  have hk : IsCompact S := by
    rw [← inter_eq_self_of_subset_right (hS.trans inter_subset_left)]
    exact h.inter_right hcl
  refine hsi (hk.finite (isDiscrete_iff_forall_mem_exists_isOpen.mpr ?_))
  intro x hx
  obtain ⟨a, rfl⟩ := he hx
  exact ⟨_, open_edge a, inter_eq_self_of_subset_left (singleton_subset_iff.mpr hx)⟩

/-- Only finitely many points of a compact set lie outside the original copy. -/
theorem compact_outside {K : Set (Space X)} (h : IsCompact K) :
    (K \ range old).Finite := by
  have ho : IsOpen (range old ∪ range edge : Set (Space X)) := by
    simpa using open_old (univ : Set X) isOpen_univ
  have hd : IsDiscrete (K ∩ (range old ∪ range edge)ᶜ) := by
    refine isDiscrete_iff_forall_mem_exists_isOpen.mpr fun x hx ↦ ?_
    obtain ⟨U, hU, hxU, hu⟩ := neighbourhood (fun he ↦ hx.2 (Or.inl he))
    refine ⟨U, hU, Subset.antisymm ?_ (singleton_subset_iff.mpr ⟨hxU, hx⟩)⟩
    exact fun _ hy ↦ (hu hy.1).resolve_right fun he ↦ hy.2.2 (Or.inr he)
  refine ((compact_edges h).union ((h.inter_right ho.isClosed_compl).finite hd)).subset ?_
  intro x hx
  by_cases he : x ∈ range edge
  · exact Or.inl ⟨hx.1, he⟩
  exact Or.inr ⟨hx.1, fun hu ↦ hu.elim hx.2 he⟩

private theorem generic_of_relative_singleton {S U : Set (Space X)} {x : Space X}
    (hi : IsIrreducible S) (hc : IsClosed S) (ho : IsOpen U)
    (hx : x ∈ S ∩ U) (hu : S ∩ U ⊆ {x}) : IsGenericPoint x S :=
  Subset.antisymm (closure_minimal (singleton_subset_iff.mpr hx.1) hc)
    ((subset_closure_inter_of_isPreirreducible_of_isOpen hi.2 ho ⟨x, hx⟩).trans (closure_mono hu))

/-- For Hausdorff input, every irreducible closed subset has a generic point. -/
theorem quasiSober [T2Space X] : QuasiSober (Space X) where
  sober {S} hi hc := by
    by_cases he : ∃ a, edge a ∈ S
    · obtain ⟨a, ha⟩ := he
      exact ⟨_, generic_of_relative_singleton hi hc (open_edge a) ⟨ha, rfl⟩ inter_subset_right⟩
    by_cases hs : S ⊆ range old
    · obtain ⟨z, hz⟩ := hi.nonempty
      obtain ⟨x, rfl⟩ := hs hz
      refine ⟨old x, generic_of_relative_singleton hi hc isOpen_univ
        ⟨hz, mem_univ _⟩ ?_⟩
      rintro y ⟨hy, _⟩
      obtain ⟨y, rfl⟩ := hs hy
      by_contra hne
      obtain ⟨U, V, hu, hv, hxU, hyV, hd⟩ :=
        t2_separation (show x ≠ y from fun h ↦ hne (congrArg old h.symm))
      obtain ⟨w, hw, hwU, hwV⟩ := hi.2 _ _ (open_old U hu) (open_old V hv)
        ⟨_, hz, Or.inl (mem_image_of_mem old hxU)⟩ ⟨_, hy, Or.inl (mem_image_of_mem old hyV)⟩
      obtain ⟨w, rfl⟩ := hs hw
      exact disjoint_left.mp hd (show w ∈ U by simpa [mem_image] using hwU)
        (by simpa [mem_image] using hwV)
    obtain ⟨x, hx, ho⟩ := not_subset.mp hs
    obtain ⟨U, hu, hxU, hsU⟩ := neighbourhood ho
    refine ⟨x, generic_of_relative_singleton hi hc hu ⟨hx, hxU⟩ ?_⟩
    intro y hy
    rcases hsU hy.2 with hy' | ⟨a, rfl⟩
    · exact hy'
    exact (he ⟨a, hy.1⟩).elim

end TopologyByExample.TripleSpace
