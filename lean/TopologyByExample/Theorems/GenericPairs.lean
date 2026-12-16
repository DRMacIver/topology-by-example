/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PairVectors
public import TopologyByExample.Theorems.PseudoProperties
public import TopologyByExample.Theorems.GenericPoints
public import TopologyByExample.Theorems.DomainTheoryProperties
import all TopologyByExample.Theorems.DomainTheoryProperties

/-!
# Generic points from minimal open sets and local pseudometrics

A directed set is irreducible. In a quasi-sober space a generic point of its
closure is an upper bound. This works without the Kolmogorov axiom.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- A minimal open set meeting an irreducible closed set picks out its generic points. -/
theorem ArtinianSpace.quasiSober_pairs [ArtinianSpace X] : QuasiSober X := by
  refine ⟨fun {F} hf hc ↦ ?_⟩
  let S := {U : Opens X | (F ∩ (U : Set X)).Nonempty}
  have hne : S.Nonempty := by
    obtain ⟨x, hx⟩ := hf.1
    exact ⟨⊤, x, hx, trivial⟩
  obtain ⟨U, ⟨x, hx, hU⟩, hmin⟩ := wellFounded_lt.has_min S hne
  refine ⟨x, Subset.antisymm (closure_minimal (singleton_subset_iff.mpr hx) hc) ?_⟩
  intro y hy
  apply specLE_iff_forall_isOpen.mpr
  intro V hv hyv
  let W : Opens X := ⟨V, hv⟩
  have hW : U ⊓ W ∈ S := hf.2 _ _ U.isOpen hv ⟨x, hx, hU⟩ ⟨y, hy, hyv⟩
  have eq : U ⊓ W = U := inf_le_left.eq_of_not_lt (hmin _ hW)
  exact (inf_eq_left.mp eq) hU

/-- Local pseudometrizability gives an open cover by quasi-sober subspaces. -/
theorem LocallyPseudoMetrizableSpace.quasiSober [h : LocallyPseudoMetrizableSpace X] :
    QuasiSober X := by
  let S := {U : Set X | IsOpen U ∧ PseudoMetrizableSpace U}
  have : ∀ U : S, QuasiSober U := by
    intro U
    have := U.property.2
    exact quasiSober_of_r1
  refine quasiSober_of_open_cover S (fun U ↦ U.property.1) (eq_univ_of_forall fun x ↦ ?_)
  obtain ⟨s, hs, ht⟩ := h.out x
  obtain ⟨U, hUs, ho, hxu⟩ := mem_nhds_iff.mp hs
  exact mem_sUnion.mpr
    ⟨U, ⟨ho, (IsEmbedding.inclusion hUs).isInducing.pseudoMetrizableSpace⟩, hxu⟩

/-- In a quasi-sober Alexandrov space the Scott topology recovers the open sets. -/
theorem scott_of_alexandrov_quasiSober [AlexandrovDiscrete X] [QuasiSober X] :
    ScottTopologySpace X where
  isOpen_iff_isScottOpenSpec U := by
    constructor
    · intro hu
      refine ⟨isSaturated_iff_forall_specLE.mpr fun x hx y hxy ↦
        specLE_iff_forall_isOpen.mp hxy U hu hx, ?_⟩
      intro D hne hd s hs hsu
      have hirr : IsIrreducible D := by
        refine ⟨hne, ?_⟩
        rintro V W hv hw ⟨v, hvd, hvv⟩ ⟨w, hwd, hww⟩
        obtain ⟨z, hz, hvz, hwz⟩ := hd v hvd w hwd
        exact ⟨z, hz, specLE_iff_forall_isOpen.mp hvz V hv hvv,
          specLE_iff_forall_isOpen.mp hwz W hw hww⟩
      obtain ⟨p, hp⟩ := QuasiSober.sober hirr.closure isClosed_closure
      have hsp : SpecLE s p := hs.2 p fun d hdD ↦ by
        rw [SpecLE, hp.def]
        exact subset_closure hdD
      obtain ⟨z, hzu, hzd⟩ := mem_closure_iff.mp hp.mem U hu
        (specLE_iff_forall_isOpen.mp hsp U hu hsu)
      exact ⟨z, hzd, hzu⟩
    · intro h
      rw [isOpen_iff_forall_mem_open]
      intro x hx
      let S := {V : Set X | IsOpen V ∧ x ∈ V}
      refine ⟨⋂₀ S, ?_, isOpen_sInter fun _ hv ↦ hv.1, fun _ hv ↦ hv.2⟩
      intro y hy
      exact isSaturated_iff_forall_specLE.mp h.1 x hx y
        (specLE_iff_forall_isOpen.mpr fun V hv hxV ↦ hy V ⟨hv, hxV⟩)

end TopologyByExample
