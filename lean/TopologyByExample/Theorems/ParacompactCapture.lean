/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ParacompactLimits
public import TopologyByExample.Theorems.AlphaCompactCovers
import all TopologyByExample.Theorems.AlphaCompactCoherence

/-!
# Irreducible components of the set of ultrafilter limits

In a hereditarily paracompact space the limit set is Noetherian.
Use an open set meeting just one of its finitely many components.
This replaces the directedness assumption in the coherent case.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.Alpha.CapturesLimits

variable {X : Type*} [TopologicalSpace X]

/-- Inside a closed set with finitely many irreducible components, a component
through a given point has a generic point away from all other components. -/
theorem component [QuasiSober X] {L : Set X} (hl : IsClosed L)
    (hf : (irreducibleComponents L).Finite) {x : X} (hx : x ∈ L) :
    ∃ z ∈ L, z ⤳ x ∧ ∃ U : Set X, IsOpen U ∧ z ∈ U ∧ L ∩ U ⊆ closure {z} := by
  have : QuasiSober L := hl.isClosedEmbedding_subtypeVal.quasiSober
  let a : L := ⟨x, hx⟩
  let C := irreducibleComponent a
  have hC : C ∈ irreducibleComponents L := irreducibleComponent_mem_irreducibleComponents a
  obtain ⟨z, hz⟩ := QuasiSober.sober hC.1 (isClosed_of_mem_irreducibleComponents C hC)
  let W := (⋃₀ (irreducibleComponents L \ {C}))ᶜ
  have hw : IsOpen W := (hf.sdiff.isClosed_sUnion fun D hd ↦
    isClosed_of_mem_irreducibleComponents D hd.1).isOpen_compl
  have he : closure W = C := closure_sUnion_irreducibleComponents_sdiff_singleton hf C hC
  have hs : W ⊆ C := he ▸ subset_closure
  obtain ⟨w, h⟩ : W.Nonempty := by
    by_contra! hem
    exact hC.1.1.ne_empty (by rw [← he, hem, closure_empty])
  obtain ⟨U, hu, hU⟩ := isOpen_induced_iff.mp hw
  have hzu : z ∈ (Subtype.val : L → X) ⁻¹' U :=
    hU.symm ▸ (hz.specializes (hs h)).mem_open hw h
  refine ⟨z.val, z.property, (hz.specializes mem_irreducibleComponent).map continuous_subtypeVal,
    U, hu, hzu, ?_⟩
  rintro y ⟨hy, hyU⟩
  have hyw : (⟨y, hy⟩ : L) ∈ W := hU ▸ (show (⟨y, hy⟩ : L) ∈
    (Subtype.val : L → X) ⁻¹' U from hyU)
  exact specializes_iff_mem_closure.mp ((hz.specializes (hs hyw)).map continuous_subtypeVal)

variable [LocallyCompactSpace X] [WellFilteredSpace X]

/-- Finite decomposition of each limit set suffices in place of coherence. -/
theorem of_components (h : GenericGDelta X)
    (hf : ∀ p : Ultrafilter X, (irreducibleComponents {x | (p : Filter X) ≤ 𝓝 x}).Finite) :
    CapturesLimits X := by
  intro x p hp
  have : QuasiSober X := quasiSober_of_wellFiltered_of_locallyCompact
  let L := {y | (p : Filter X) ≤ 𝓝 y}
  have hl : IsClosed L := by
    simpa only [Ultrafilter.clusterPt_iff, L] using
      (isClosed_setOfPred_clusterPt (f := p.toFilter))
  obtain ⟨z, hz, hzx, W, hw, hzw, hs⟩ := component hl (hf p) hp
  obtain ⟨V, ho, hv⟩ := h z
  obtain ⟨K, ha, hk, hi⟩ := decrease z (V := fun i ↦ W ∩ V i)
    (fun i ↦ ⟨hw.inter (ho i).1, hzw, (ho i).2⟩)
  refine ⟨K, ha, fun n ↦ ⟨(hk n).1, hz (hk n).2.2⟩, fun U hu hx ↦ ?_⟩
  have hsub : ⋂₀ range K ⊆ U ∪ Lᶜ := by
    intro y hy
    have hy' := mem_iInter.mp (hi hy)
    exact or_iff_not_imp_right.mpr fun h' ↦
      (hv y (hs ⟨not_not.mp h', (hy' 0).1⟩) fun i ↦ (hy' i).2).mem_open hu (hzx.mem_open hu hx)
  obtain ⟨_, ⟨n, rfl⟩, hn⟩ := WellFilteredSpace.exists_subset_of_sInter_subset (range K)
    (range_nonempty _) ha.directed_ge.directedOn_range
    (by rintro _ ⟨i, rfl⟩; exact ⟨(hk i).1, (hk i).2.1⟩) _
    (hu.union hl.isOpen_compl) hsub
  exact ⟨n, fun _ hy hp' ↦ (hn hy).resolve_right fun hn' ↦ hn' hp'⟩

/-- Hereditary paracompactness makes the limit sets Noetherian. -/
theorem selection_paracompact [HereditarilyParacompactSpace X]
    (hg : R0Space X ∨ TDSpace X ∨ CountableDimensionalSpace X ∨ HasCountableDispersionSet X) :
    Space .three X ∧ FrechetUrysohnSpace X := by
  have h : GenericGDelta X := by
    rcases hg with _ | _ | _ | _
    · exact fun z ↦ ⟨fun _ ↦ univ, fun _ ↦ ⟨isOpen_univ, mem_univ _⟩,
        fun y hy _ ↦ (specializes_iff_mem_closure.mpr hy).symm⟩
    · exact GenericGDelta.of_td
    · exact GenericGDelta.of_dimension
    exact GenericGDelta.of_dispersion
  refine (of_components h fun p ↦ ?_).selection (.inr (.inl inferInstance))
  have := WeakLimits.noetherian_limits p.toFilter
  exact NoetherianSpace.finite_irreducibleComponents

end TopologyByExample.Alpha.CapturesLimits
