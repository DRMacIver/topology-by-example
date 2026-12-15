/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Compactness.CompactlyCoherentSpace
public import TopologyByExample.Theorems.DomainTheoryProperties

/-!
# Scott topologies are compactly coherent

A space carrying the Scott topology of its specialisation preorder is a `k₁`-space: a set which
meets every compact set in a relatively closed set is a down-set closed under directed suprema,
hence closed.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology

namespace TopologyByExample.SatM

universe u

variable {X : Type u} [TopologicalSpace X]

/-- A set with a least element for the specialisation preorder is compact. -/
theorem isCompact_of_forall_specLE {K : Set X} {m : X} (hm : m ∈ K) (h : ∀ x ∈ K, SpecLE m x) :
    IsCompact K := by
  refine isCompact_of_finite_subcover fun {ι} U hU hcov ↦ ?_
  obtain ⟨i, hi⟩ := mem_iUnion.1 (hcov hm)
  exact ⟨{i}, fun x hx ↦ by simpa using specLE_iff_forall_isOpen.1 (h x hx) (U i) (hU i) hi⟩

/-- If `A` meets the set `K` in a relatively closed set, a point of `K` in the closure of
`A ∩ K` lies in `A`. -/
theorem mem_of_mem_closure_inter {A K : Set X} (hA : IsClosed (Subtype.val ⁻¹' A : Set K))
    {z : X} (hzK : z ∈ K) (hz : z ∈ closure (A ∩ K)) : z ∈ A := by
  obtain ⟨C, hC, hCA⟩ := isClosed_induced_iff.1 hA
  have hsub : A ∩ K ⊆ C := fun a ⟨haA, haK⟩ ↦ by
    have : (⟨a, haK⟩ : K) ∈ Subtype.val ⁻¹' C := by rw [hCA]; exact haA
    exact this
  have hzC : z ∈ C := closure_minimal hsub hC hz
  have : (⟨z, hzK⟩ : K) ∈ Subtype.val ⁻¹' C := hzC
  rw [hCA] at this
  exact this

/-- A space with the Scott topology of its specialisation preorder is compactly coherent
(a `k₁`-space). -/
theorem compactlyCoherentSpace_of_scott [ScottTopologySpace X] : CompactlyCoherentSpace X := by
  refine CompactlyCoherentSpace.of_isClosed fun A hA ↦ ?_
  rw [← isOpen_compl_iff, ScottTopologySpace.isOpen_iff_isScottOpenSpec]
  refine ⟨isSaturated_iff_forall_specLE.2 fun x hx y hxy ↦ ?_, ?_⟩
  · -- the complement is an up-set
    by_contra hy
    have hyA : y ∈ A := not_not.1 hy
    have hxK : x ∈ ({x, y} : Set X) := by simp
    have hcl : x ∈ closure (A ∩ ({x, y} : Set X)) :=
      closure_mono (show ({y} : Set X) ⊆ A ∩ {x, y} from
        singleton_subset_iff.2 ⟨hyA, by simp⟩) hxy
    exact hx (mem_of_mem_closure_inter (hA _ (Set.toFinite _).isCompact) hxK hcl)
  · intro D hD hdir s hs hsc
    by_contra hno
    have hDA : D ⊆ A := fun d hd ↦ by
      by_contra hdA
      exact hno ⟨d, hd, hdA⟩
    obtain ⟨d₀, hd₀⟩ := hD
    set D' : Set X := D ∩ {x | SpecLE d₀ x} with hD'
    have hd₀' : d₀ ∈ D' := ⟨hd₀, specLE_refl d₀⟩
    have hdir' : DirectedOn SpecLE D' := by
      rintro x ⟨hxD, hx₀⟩ y ⟨hyD, hy₀⟩
      obtain ⟨z, hzD, hxz, hyz⟩ := hdir x hxD y hyD
      exact ⟨z, ⟨hzD, hx₀.trans hxz⟩, hxz, hyz⟩
    have hlub : IsSpecLUB D' s := by
      refine ⟨fun d hd ↦ hs.1 d hd.1, fun u hu ↦ hs.2 u fun d hd ↦ ?_⟩
      obtain ⟨z, hzD, hdz, hd₀z⟩ := hdir d hd d₀ hd₀
      exact hdz.trans (hu z ⟨hzD, hd₀z⟩)
    set K : Set X := D' ∪ {s} with hK
    have hKc : IsCompact K := by
      refine isCompact_of_forall_specLE (m := d₀) (Or.inl hd₀') fun x hx ↦ ?_
      rcases hx with hx | hx
      · exact hx.2
      · rw [mem_singleton_iff.1 hx]
        exact hs.1 d₀ hd₀
    have hsK : s ∈ K := Or.inr rfl
    have hcl : s ∈ closure (A ∩ K) := by
      rw [mem_closure_iff]
      intro U hU hsU
      have hUs := (ScottTopologySpace.isOpen_iff_isScottOpenSpec U).1 hU
      obtain ⟨d, hdD', hdU⟩ := hUs.2 D' ⟨d₀, hd₀'⟩ hdir' s hlub hsU
      exact ⟨d, hdU, hDA hdD'.1, Or.inl hdD'⟩
    exact hsc (mem_of_mem_closure_inter (hA K hKc) hsK hcl)

end TopologyByExample.SatM
