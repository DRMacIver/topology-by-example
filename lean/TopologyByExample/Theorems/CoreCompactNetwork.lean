/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.Networks
import TopologyByExample.Theorems.CompactHausdorffCore

/-!
# Networks in core-compact spaces

An open set way below the whole space meets only finitely many members of any
locally finite family. A σ-locally finite network thus restricts to a countable
network on each such open set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X] {V U : Set X}

/-- The members meeting a set way below an open set form a finite subfamily. -/
theorem WayBelowOpen.finite_meeting {ι : Type*} {f : ι → Set X}
    (h : WayBelowOpen V U) (hf : LocallyFinite f) :
    {i | (f i ∩ V).Nonempty}.Finite := by
  let hits (W : Set X) := {i | (f i ∩ W).Nonempty}
  let 𝒰 := {W : Set X | IsOpen W ∧ (hits W).Finite}
  have hcov : U ⊆ ⋃₀ 𝒰 := by
    intro x _
    obtain ⟨W, hx, hw⟩ := hf x
    refine mem_sUnion.mpr ⟨interior W, ⟨isOpen_interior, hw.subset ?_⟩,
      mem_interior_iff_mem_nhds.mpr hx⟩
    exact fun _ hi ↦ hi.mono (inter_subset_inter_right _ interior_subset)
  obtain ⟨F, hF, hfin, hV⟩ := h.2 𝒰 (fun _ hW ↦ hW.1) hcov
  refine (hfin.biUnion (t := hits) fun _ hW ↦ (hF hW).2).subset ?_
  rintro i ⟨x, hi, hx⟩
  obtain ⟨W, hw, hxw⟩ := mem_sUnion.mp (hV hx)
  exact mem_iUnion₂.mpr ⟨W, hw, x, hi, hxw⟩

variable [SigmaLocallyFiniteNetwork X]

/-- On a set way below an open set each layer of the network has only finitely many traces. -/
theorem WayBelowOpen.countableNetwork (h : WayBelowOpen V U) : CountableNetwork V := by
  obtain ⟨B, hn, hf⟩ := SigmaLocallyFiniteNetwork.out (X := X)
  refine ⟨⟨_, ?_, network_preimage (IsInducing.subtypeVal (t := V)) hn⟩⟩
  rw [image_iUnion]
  refine countable_iUnion fun n ↦ ?_
  let tr (b : B n) := ((↑) : V → X) ⁻¹' (b : Set X)
  refine (((h.finite_meeting (hf n)).image tr).insert ∅).countable.mono ?_
  rintro _ ⟨b, hb, rfl⟩
  rcases (tr ⟨b, hb⟩).eq_empty_or_nonempty with he | ⟨x, hx⟩
  · exact Or.inl he
  · exact Or.inr ⟨⟨b, hb⟩, ⟨x, hx, x.property⟩, rfl⟩

variable [CoreCompactSpace X]

/-- Each point has a neighbourhood carrying a countable network. -/
theorem exists_countableNetwork_nhds_of_coreCompact_network (x : X) :
    ∃ V ∈ 𝓝 x, CountableNetwork V := by
  obtain ⟨V, ho, hx, h⟩ := CoreCompactSpace.exists_wayBelowOpen univ isOpen_univ x (mem_univ _)
  exact ⟨V, ho.mem_nhds hx, h.countableNetwork⟩

/-- Every point has a separable neighbourhood. -/
theorem exists_separable_nhds_of_coreCompact_network (x : X) :
    ∃ V ∈ 𝓝 x, SeparableSpace V := by
  obtain ⟨V, hx, hn⟩ := exists_countableNetwork_nhds_of_coreCompact_network x
  have := CountableNetwork.hereditarilySeparable (X := V)
  exact ⟨V, hx, CompactHausdorff.hereditarilySeparable_separable⟩

/-- A core-compact space with a σ-locally finite network has countable tightness. -/
theorem countablyTight_of_coreCompact_network : CountablyTightSpace X := by
  refine ⟨fun A x hx ↦ ?_⟩
  obtain ⟨V, hv, hn⟩ := exists_countableNetwork_nhds_of_coreCompact_network x
  have := CountableNetwork.hereditarilySeparable (X := V)
  let y : V := ⟨x, mem_of_mem_nhds hv⟩
  have hy : y ∈ closure (((↑) : V → X) ⁻¹' A) := by
    refine closure_subtype.mpr (mem_closure_iff_nhds.mpr fun W hw ↦ ?_)
    obtain ⟨z, ⟨hz, hzV⟩, hzA⟩ := mem_closure_iff_nhds.mp hx _ (inter_mem hw hv)
    exact ⟨z, hz, ⟨z, hzV⟩, hzA, rfl⟩
  obtain ⟨D, hd, hc, hyD⟩ := CompactHausdorff.hereditarilySeparable_countablyTight.out _ y hy
  exact ⟨Subtype.val '' D, image_subset_iff.mpr hd, hc.image _, closure_subtype.mp hyD⟩

end TopologyByExample
