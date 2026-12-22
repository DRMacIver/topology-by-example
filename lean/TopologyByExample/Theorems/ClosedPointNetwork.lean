/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ClosedPointQuotient
public import TopologyByExample.Theorems.NetworkPairs

/-!
# Refining covers on the subspace of closed points

A continuous choice of closed specialisations pulls open refinements on
the closed points back to open refinements of the original cover. This
allows the regular network theorem to be applied under pseudonormality.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.ClosedPointRetraction

variable {X : Type*} [TopologicalSpace X]

/-- Closed points of a pseudonormal space form a regular subspace. -/
theorem regular [PseudonormalSpace X] : RegularSpace (Points X) := by
  apply RegularSpace.of_exists_mem_nhds_isClosed_subset
  intro p S hs
  obtain ⟨A, hAS, ha, hp⟩ := mem_nhds_iff.mp hs
  obtain ⟨U, hu, rfl⟩ := isOpen_induced_iff.mp ha
  obtain ⟨V, W, hv, hw, hpv, hW, hd⟩ := PseudonormalSpace.out
    (countable_singleton p.val) p.property hu.isClosed_compl
    (disjoint_compl_right.mono_left (singleton_subset_iff.mpr hp))
  refine ⟨Subtype.val ⁻¹' Wᶜ, ?_, hw.isClosed_compl.preimage continuous_subtypeVal, ?_⟩
  · exact Filter.mem_of_superset ((hv.preimage continuous_subtypeVal).mem_nhds (hpv rfl))
      (fun _ hy ↦ disjoint_left.mp hd hy)
  · exact (preimage_mono (compl_subset_comm.mp hW)).trans hAS

/-- Order-one refinements on the closed points pull back to the entire space. -/
theorem subparacompact (h : ClosedPointRetraction X) [hp : SubparacompactSpace (Points X)] :
    SubparacompactSpace X := by
  constructor
  intro U ho hc
  obtain ⟨V, hv, hpv⟩ := hp.refineCover (Set.preimage (Subtype.val : Points X → X) '' U)
    (by rintro _ ⟨u, hu, rfl⟩; exact (ho u hu).preimage continuous_subtypeVal)
    (by rw [sUnion_image, ← preimage_sUnion, hc, preimage_univ])
  refine ⟨fun n ↦ Set.preimage h.r '' V n, fun n ↦ ⟨?_, ?_, ?_⟩, ?_⟩
  · rintro _ ⟨v, hv', rfl⟩
    exact ((hv n).isOpen v hv').preimage h.continuous
  · rw [sUnion_image, ← preimage_sUnion, (hv n).cover, preimage_univ]
  · rintro _ ⟨v, hv', rfl⟩
    obtain ⟨_, ⟨u, hu, rfl⟩, hsub⟩ := (hv n).refines v hv'
    exact ⟨u, hu, fun x hx ↦ (h.specializes x).mem_open (ho u hu) (hsub hx)⟩
  · intro x
    obtain ⟨n, hn⟩ := hpv (h.r x)
    refine ⟨n, ?_⟩
    rintro _ ⟨⟨v, hv', rfl⟩, hx⟩ _ ⟨⟨w, hw', rfl⟩, hy⟩
    exact congrArg (Set.preimage h.r) (hn ⟨hv', hx⟩ ⟨hw', hy⟩)

/-- Pseudonormal D-spaces with a σ-locally finite network are subparacompact. -/
theorem subparacompact_network [PseudonormalSpace X] [SigmaLocallyFiniteNetwork X]
    (hd : VanDouwenDSpace X) : SubparacompactSpace X := by
  have : RegularSpace (Points X) := regular
  have : SigmaLocallyFiniteNetwork (Points X) :=
    SigmaLocallyFiniteNetwork.of_isInducing
      (IsInducing.subtypeVal (t := {x : X | IsClosed ({x} : Set X)}))
  have : SubparacompactSpace (Points X) := NetworkPairs.subpara_network
  exact (of_dSpace_pseudonormal hd).some.subparacompact

end TopologyByExample.ClosedPointRetraction
