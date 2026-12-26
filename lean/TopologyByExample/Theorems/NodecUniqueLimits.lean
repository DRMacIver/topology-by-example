/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SubmaximalFiltered
import all TopologyByExample.Theorems.SubmaximalFiltered
public import TopologyByExample.Theorems.UniqueSequentialLimits
import TopologyByExample.Theorems.TorontoStudyT1
import Mathlib.Tactic.TypeStar

/-!
# Nodec spaces with unique sequential limits

The Ginsburg–Sands dichotomy makes unique sequential limits enough to find
infinite discrete subsets. In a nodec space this gives finiteness of compact
traces on the nonisolated part.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology Filter

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X] [UniqueSequentialLimitsSpace X]

/-- Every infinite set in a space with unique sequential limits contains an
infinite discrete subspace. -/
theorem UniqueSequentialLimitsSpace.infinite_discrete {A : Set X} (ha : A.Infinite) :
    ∃ D ⊆ A, D.Infinite ∧ IsDiscrete D := by
  have : T1Space X := t1Space_of_uniqueSequentialLimitsSpace
  have : Infinite A := ha.to_subtype
  obtain ⟨B, hb, hd | hc⟩ := TorontoStudy.discrete_or_cofinite A
  · refine ⟨Subtype.val '' B, ?_, hb.image Subtype.val_injective.injOn,
      (isDiscrete_iff_discreteTopology.mpr hd).image IsInducing.subtypeVal⟩
    rintro _ ⟨x, _, rfl⟩
    exact x.property
  have : Infinite B := hb.to_subtype
  let e := Infinite.natEmbedding B
  let f : B → X := Subtype.val ∘ Subtype.val
  have hfi : Function.Injective f := Subtype.val_injective.comp Subtype.val_injective
  have hfc : Continuous f := continuous_subtypeVal.comp continuous_subtypeVal
  have ht (b : B) : Tendsto (f ∘ e) atTop (𝓝 (f b)) := by
    apply (hfc.tendsto b).comp
    refine tendsto_nhds.mpr fun U ho hu ↦ ?_
    exact (e.injective.tendsto_cofinite.mono_left atTop_le_cofinite)
      (mem_cofinite.mpr ((HasCofiniteTopology.out U).mp ho ⟨b, hu⟩))
  obtain ⟨b, c, hne⟩ := exists_pair_ne B
  exact (hne (hfi (UniqueSequentialLimitsSpace.eq_of_tendsto (ht b) (ht c)))).elim

namespace NodecSpace

private theorem infinite_closed_discrete_of_unique (h : NodecSpace X) {A : Set X}
    (ha : A.Infinite) (hi : ∀ x ∈ A, ¬ IsOpen ({x} : Set X)) :
    ∃ D ⊆ A, D.Infinite ∧ IsClosed D ∧ IsDiscrete D := by
  have : T1Space X := t1Space_of_uniqueSequentialLimitsSpace
  have : TDSpace X := THalfSpace.of_t1.td
  obtain ⟨D, hs, hinf, hd⟩ := UniqueSequentialLimitsSpace.infinite_discrete ha
  exact ⟨D, hs, hinf, h.closed_of_discrete hd fun x hx ↦ hi x (hs hx), hd⟩

/-- A compact set contains only finitely many points nonisolated in the ambient space. -/
theorem finite_nonisolated_of_unique (h : NodecSpace X) {K : Set X} (hk : IsCompact K)
    {A : Set X} (ha : A ⊆ K) (hi : ∀ x ∈ A, ¬ IsOpen ({x} : Set X)) : A.Finite := by
  by_contra hn
  obtain ⟨D, hd, hinf, hc, hdis⟩ := h.infinite_closed_discrete_of_unique hn hi
  exact hinf ((hk.of_isClosed_subset hc (hd.trans ha)).finite hdis)

/-- The crowded case gives anticompactness. -/
theorem anticompact_of_unique (h : NodecSpace X) (hi : ¬ HasIsolatedPoint X) :
    AnticompactSpace X :=
  ⟨fun _ hk ↦ h.finite_nonisolated_of_unique hk Subset.rfl fun x _ ho ↦ hi ⟨x, ho⟩⟩

/-- If compact sets detect closedness, the space is submaximal. -/
theorem submaximal_of_k1_unique [CompactlyCoherentSpace X] (h : NodecSpace X) :
    SubmaximalSpace X := by
  have : T1Space X := t1Space_of_uniqueSequentialLimitsSpace
  intro A ha
  refine isClosed_compl_iff.mp ((CompactlyCoherentSpace.isClosed_iff _).mpr fun K hk ↦ ?_)
  have hf : (K ∩ Aᶜ).Finite :=
    h.finite_nonisolated_of_unique hk inter_subset_left fun _ hx ho ↦
      hx.2 (ha.mem_of_isOpen_singleton ho)
  have he : Subtype.val ⁻¹' (K ∩ Aᶜ) = ((Subtype.val : K → X) ⁻¹' Aᶜ) := Set.ext fun z ↦
    ⟨fun hz ↦ hz.2, fun hz ↦ ⟨z.property, hz⟩⟩
  rw [← he]
  exact hf.isClosed.preimage continuous_subtypeVal

/-- Limit point compactness excludes infinite sets of nonisolated points. -/
theorem submaximal_of_limitPointCompact_unique (h : NodecSpace X)
    (hl : ∀ D : Set X, D.Infinite → ∃ x, AccPt x (𝓟 D)) : SubmaximalSpace X := by
  have : T1Space X := t1Space_of_uniqueSequentialLimitsSpace
  intro A ha
  refine isClosed_compl_iff.mp (Set.Finite.isClosed ?_)
  by_contra hn
  obtain ⟨D, _, hinf, hc, hd⟩ := h.infinite_closed_discrete_of_unique hn fun _ hx ho ↦
    hx (ha.mem_of_isOpen_singleton ho)
  obtain ⟨x, hx⟩ := hl D hinf
  exact isClosed_and_isDiscrete_iff_forall_not_accPt.mp ⟨hc, hd⟩ x hx

/-- In a nodec space with unique sequential limits every path is constant. -/
theorem totallyPathDisconnected_of_unique (h : NodecSpace X) :
    TotallyPathDisconnectedSpace X := by
  have : T1Space X := t1Space_of_uniqueSequentialLimitsSpace
  constructor
  rintro x y ⟨p⟩
  have hp := isPreconnected_range p.continuous
  by_cases hi : ∃ z ∈ range p, IsOpen ({z} : Set X)
  · obtain ⟨z, hz, ho⟩ := hi
    have hs := hp.subset_isClopen (show IsClopen {z} from ⟨isClosed_singleton, ho⟩)
      ⟨z, hz, rfl⟩
    exact (mem_singleton_iff.mp (hs ⟨0, p.source⟩)).trans
      (mem_singleton_iff.mp (hs ⟨1, p.target⟩)).symm
  push Not at hi
  have hf := h.finite_nonisolated_of_unique (isCompact_range p.continuous) Subset.rfl hi
  exact hp.isDiscrete_iff_subsingleton.mp hf.isDiscrete ⟨0, p.source⟩ ⟨1, p.target⟩

/-- Compact sets with finite nonisolated traces suffice for well-filteredness. -/
theorem wellFiltered_of_unique (h : NodecSpace X) : WellFilteredSpace X := by
  refine ⟨fun 𝒦 hn hd hk U ho hu ↦ ?_⟩
  obtain ⟨K, hK⟩ := hn
  let F := {x ∈ K \ U | ¬ IsOpen ({x} : Set X)}
  have hf : F.Finite :=
    h.finite_nonisolated_of_unique (hk K hK).1 (fun _ hx ↦ hx.1.1) fun _ hx ↦ hx.2
  obtain ⟨L, hL, hdis⟩ := SubmaximalSpace.avoid ⟨K, hK⟩ hd hu hf fun _ hx ↦ hx.1.2
  obtain ⟨M, hM, hmk, hml⟩ := hd K hK L hL
  have hm : IsDiscrete (M \ U) := by
    refine isDiscrete_iff_forall_mem_exists_isOpen.mpr fun x hx ↦
      ⟨{x}, ?_, inter_eq_left.mpr (singleton_subset_iff.mpr hx)⟩
    by_contra hno
    exact disjoint_left.mp hdis ⟨⟨hmk hx.1, hx.2⟩, hno⟩ (hml hx.1)
  have hfin := ((hk M hM).1.diff ho).finite hm
  obtain ⟨N, hN, hdis'⟩ := SubmaximalSpace.avoid ⟨K, hK⟩ hd hu hfin fun _ hx ↦ hx.2
  obtain ⟨P, hP, hpm, hpn⟩ := hd M hM N hN
  refine ⟨P, hP, fun x hx ↦ ?_⟩
  by_contra hno
  exact disjoint_left.mp hdis' ⟨hpm hx, hno⟩ (hpn hx)

end NodecSpace

end TopologyByExample
