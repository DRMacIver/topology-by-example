/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaSelection
import all TopologyByExample.Theorems.AlphaSelection
import all TopologyByExample.Operators.AlphaTransfers
public import TopologyByExample.Theorems.Submetrizable
import TopologyByExample.Theorems.SparseTwin012
import Mathlib.Topology.MetricSpace.PiNat

/-!
# The third α-property at infinity

Only countably many points in the metrizable image matter. Compress their
closure into the Hilbert cube and apply the compact selection argument.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Topology Filter TopologicalSpace OnePoint

namespace TopologyByExample.Alpha

variable {X : Type*} [τ : TopologicalSpace X] [WeaklyLocallyCompactSpace X]

private theorem three_of_injection [T2Space X] {Y : Type*} [MetricSpace Y]
    {f : X → Y} (hf : Continuous f) (hi : Injective f) : Space .three (OnePoint X) := by
  classical
  have : FirstCountableTopology X := firstCountable_of_weaklyLocallyCompact_compression hf hi
  constructor
  intro x s hs hp
  cases x with
  | coe x =>
    exact amalgamate OnePoint.isOpenEmbedding_coe (two_three (one_two firstCountable)) x s hs hp
  | infty =>
    let D := ((↑) : X → OnePoint X) ⁻¹' (⋃ i, s i)
    have hd : D.Countable := (countable_iUnion fun i ↦ (hs i).1).preimage coe_injective
    let C := closure (f '' D)
    have : SeparableSpace C := (hd.image f).isSeparable.closure.separableSpace
    obtain ⟨e, he⟩ := Metric.PiNatEmbed.exists_embedding_to_hilbert_cube (X := C)
    let g (p : X) := if h : f p ∈ C then e ⟨f p, h⟩ else 0
    have hg : ContinuousOn g (f ⁻¹' C) := by
      rw [continuousOn_iff_continuous_domRestrict]
      have eq : (f ⁻¹' C).domRestrict g = e ∘ (fun p : ↥(f ⁻¹' C) ↦
          (⟨f p, p.property⟩ : C)) := by
        funext p
        simp only [domRestrict_apply, g, comp_apply,
          dite_eq_left (show f p.val ∈ C from p.property)]
      rw [eq]
      exact he.continuous.comp ((hf.comp continuous_subtypeVal).subtype_mk _)
    have hi' : InjOn g (f ⁻¹' C) := by
      intro p hp q hq h
      unfold g at h
      rw [dite_eq_left (show f p ∈ C from hp), dite_eq_left (show f q ∈ C from hq)] at h
      exact hi (congrArg Subtype.val (he.injective h))
    apply select_three (fun z : OnePoint X ↦ z.elim 0 g) ∞ s hs
    intro r
    have hfin : {p ∈ f ⁻¹' C | g p = r}.Finite :=
      (show {p ∈ f ⁻¹' C | g p = r}.Subsingleton from fun _ hp _ hq ↦
        hi' hp.1 hq.1 (hp.2.trans hq.2.symm)).finite
    obtain ⟨K, hk, hr, -⟩ := exists_compact_between hfin.isCompact isOpen_univ (subset_univ _)
    refine ⟨((↑) '' K)ᶜ, (isOpen_compl_image_coe.mpr ⟨hk.isClosed, hk⟩).mem_nhds
      infty_notMem_image_coe, ?_⟩
    intro A ha hsub hA W hw
    obtain ⟨L, hl, hlw⟩ := hasBasis_nhds_infty.mem_iff.mp hw
    rw [← compl_image_coe] at hlw
    let T := (L \ interior K) ∩ f ⁻¹' C
    have ht : IsCompact T := (hl.2.diff isOpen_interior).inter_right
      (isClosed_closure.preimage hf)
    have hm : r ∉ g '' T := by
      rintro ⟨p, hp, heq⟩
      exact hp.1.2 (hr ⟨hp.2, heq⟩)
    have hu := (ht.image_of_continuousOn (hg.mono inter_subset_right)).isClosed.isOpen_compl
    refine (hA _ (hu.mem_nhds hm) W hw).subset fun z hz ↦ ⟨⟨hz.1, ?_⟩, hz.2⟩
    obtain ⟨p, hp, rfl⟩ := not_not.mp (mt (@hlw z) hz.2)
    have hpc : f p ∈ C := subset_closure (mem_image_of_mem f (show p ∈ D from hsub hz.1))
    exact fun h ↦ h ⟨p, ⟨⟨hp, fun hpk ↦ ha hz.1 ⟨p, interior_subset hpk, rfl⟩⟩, hpc⟩, rfl⟩

/-- The compactification of a locally compact submetrizable space has α₃. -/
theorem three_onePoint_submetrizable [SubmetrizableSpace X] : Space .three (OnePoint X) := by
  obtain ⟨t, hle, hm⟩ := SubmetrizableSpace.exists_metrizable_le (X := X)
  exact @three_of_injection X τ _ _ X (@metrizableSpaceMetric X t hm) id
    (@continuous_id_of_le X τ t hle) injective_id

end TopologyByExample.Alpha
