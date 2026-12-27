/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DenseSetAssignments
import TopologyByExample.Theorems.TorontoStudyT1
import Mathlib.Tactic.TypeStar

/-!
# Compact traces and filtered families in submaximal spaces

The closed singletons at nonisolated points allow the Ginsburg–Sands
dichotomy to be used without imposing any separation hypothesis. Every
compact set meets the nonisolated part in a finite set. This implies the
well-filtered property, even without assuming saturation in the argument.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology Filter

namespace TopologyByExample.SubmaximalSpace

variable {X : Type*} [TopologicalSpace X]

private theorem infinite_closed_discrete (h : SubmaximalSpace X) {A : Set X}
    (ha : A.Infinite) (hi : ∀ x ∈ A, ¬ IsOpen ({x} : Set X)) :
    ∃ D ⊆ A, D.Infinite ∧ IsClosed D ∧ IsDiscrete D := by
  have : Infinite A := ha.to_subtype
  have : T1Space A := by
    refine ⟨fun x ↦ ?_⟩
    have hc := (h.tHalf x.val).resolve_left (hi _ x.property)
    rw [← preimage_image_eq {x} Subtype.val_injective, image_singleton]
    exact hc.preimage continuous_subtypeVal
  obtain ⟨B, hb, hd⟩ := TorontoStudy.discrete_or_cofinite A
  have : Infinite B := hb.to_subtype
  rcases hd with hd | hc
  · let D : Set X := Subtype.val '' B
    have hsub : D ⊆ A := by
      rintro _ ⟨x, _, rfl⟩
      exact x.property
    have hdis : IsDiscrete D :=
      (isDiscrete_iff_discreteTopology.mpr hd).image IsInducing.subtypeVal
    have : TDSpace X := h.tHalf.td
    exact ⟨D, hsub, hb.image Subtype.val_injective.injOn,
      h.nodec.closed_of_discrete hdis fun x hx ↦ hi x (hsub hx), hdis⟩
  have hs : SubmaximalSpace A := h.of_isEmbedding .subtypeVal
  have hs' : SubmaximalSpace B := hs.of_isEmbedding .subtypeVal
  have hr := ResolvableSpace.of_cofinite (X := B) (not_finite_iff_infinite.mpr inferInstance)
  exact (hr.not_submaximal hs').elim

/-- A compact set in a submaximal space contains only finitely many points
that are nonisolated in the ambient space. -/
theorem finite_nonisolated (h : SubmaximalSpace X) {K : Set X} (hk : IsCompact K)
    {A : Set X} (ha : A ⊆ K) (hi : ∀ x ∈ A, ¬ IsOpen ({x} : Set X)) : A.Finite := by
  by_contra hn
  obtain ⟨D, hd, hinf, hc, hdis⟩ := h.infinite_closed_discrete hn hi
  exact hinf ((hk.of_isClosed_subset hc (hd.trans ha)).finite hdis)

/-- Every crowded submaximal space is anticompact. -/
theorem anticompact (h : SubmaximalSpace X) (hi : ¬ HasIsolatedPoint X) :
    AnticompactSpace X :=
  ⟨fun _ hk ↦ h.finite_nonisolated hk Subset.rfl fun x _ ho ↦ hi ⟨x, ho⟩⟩

omit [TopologicalSpace X] in
private theorem avoid {𝒦 : Set (Set X)} (hn : 𝒦.Nonempty) (hd : DirectedOn (· ⊇ ·) 𝒦)
    {U : Set X} (hu : ⋂₀ 𝒦 ⊆ U) {F : Set X} (hf : F.Finite) (hs : F ⊆ Uᶜ) :
    ∃ K ∈ 𝒦, Disjoint F K := by
  induction F, hf using Set.Finite.induction_on with
  | empty =>
    obtain ⟨K, hk⟩ := hn
    exact ⟨K, hk, empty_disjoint _⟩
  | @insert x F _ _ ih =>
    have hx : ∃ L ∈ 𝒦, x ∉ L := by
      by_contra! hh
      exact hs (mem_insert x F) (hu (mem_sInter.mpr hh))
    obtain ⟨L, hl, hxl⟩ := hx
    obtain ⟨K, hk, hfk⟩ := ih ((subset_insert x F).trans hs)
    obtain ⟨M, hm, hml, hmk⟩ := hd L hl K hk
    refine ⟨M, hm, disjoint_left.mpr ?_⟩
    rintro y (rfl | hy) hym
    · exact hxl (hml hym)
    exact disjoint_left.mp hfk hy (hmk hym)

/-- The well-filtered property holds for all submaximal spaces. -/
theorem wellFiltered (h : SubmaximalSpace X) : WellFilteredSpace X := by
  refine ⟨fun 𝒦 hn hd hk U ho hu ↦ ?_⟩
  obtain ⟨K, hK⟩ := hn
  let F := {x ∈ K \ U | ¬ IsOpen ({x} : Set X)}
  have hf : F.Finite := h.finite_nonisolated (hk K hK).1 (fun _ hx ↦ hx.1.1) fun _ hx ↦ hx.2
  obtain ⟨L, hL, hdis⟩ := avoid ⟨K, hK⟩ hd hu hf fun _ hx ↦ hx.1.2
  obtain ⟨M, hM, hmk, hml⟩ := hd K hK L hL
  have hm : IsDiscrete (M \ U) := by
    refine isDiscrete_iff_forall_mem_exists_isOpen.mpr fun x hx ↦
      ⟨{x}, ?_, inter_eq_left.mpr (singleton_subset_iff.mpr hx)⟩
    by_contra hno
    exact disjoint_left.mp hdis ⟨⟨hmk hx.1, hx.2⟩, hno⟩ (hml hx.1)
  have hfin := ((hk M hM).1.diff ho).finite hm
  obtain ⟨N, hN, hdis'⟩ := avoid ⟨K, hK⟩ hd hu hfin fun _ hx ↦ hx.2
  obtain ⟨P, hP, hpm, hpn⟩ := hd M hM N hN
  refine ⟨P, hP, fun x hx ↦ ?_⟩
  by_contra hno
  exact disjoint_left.mp hdis' ⟨hpm hx, hno⟩ (hpn hx)

private theorem closed_of_finite (h : SubmaximalSpace X) {A : Set X}
    (ha : A.Finite) (hi : ∀ x ∈ A, ¬ IsOpen ({x} : Set X)) : IsClosed A := by
  simpa using ha.isClosed_biUnion (f := fun x ↦ ({x} : Set X))
    (fun x hx ↦ (h.tHalf x).resolve_left (hi x hx))

private theorem denseIsolated_of_closed
    (hc : ∀ A : Set X, (∀ x ∈ A, ¬ IsOpen ({x} : Set X)) → IsClosed A) :
    DenseIsolatedPoints X := by
  refine DenseIsolatedPoints.iff.mpr fun U ho hn ↦ ?_
  by_contra! hi
  obtain ⟨x, hx⟩ := hn
  have hcl := hc (U \ {x}) fun y hy ↦ hi y hy.1
  have he : U \ (U \ {x}) = {x} := by
    rw [sdiff_sdiff_right_self, inter_eq_right.mpr (singleton_subset_iff.mpr hx)]
  exact hi x hx (he ▸ ho.sdiff hcl)

/-- Compactly coherent submaximal spaces have dense isolated points. -/
theorem denseIsolated_of_k1 [CompactlyCoherentSpace X] (h : SubmaximalSpace X) :
    DenseIsolatedPoints X := by
  refine denseIsolated_of_closed fun A hi ↦ (CompactlyCoherentSpace.isClosed_iff A).mpr
    fun K hk ↦ ?_
  have hka : ∀ x ∈ K ∩ A, ¬ IsOpen ({x} : Set X) := fun x hx ↦ hi x hx.2
  have hc := h.closed_of_finite (h.finite_nonisolated hk inter_subset_left hka) hka
  have he : Subtype.val ⁻¹' (K ∩ A) = ((Subtype.val : K → X) ⁻¹' A) := Set.ext fun z ↦
    ⟨fun hz ↦ hz.2, fun hz ↦ ⟨z.property, hz⟩⟩
  rw [← he]
  exact hc.preimage continuous_subtypeVal

/-- Limit point compact submaximal spaces have dense isolated points. -/
theorem denseIsolated_of_limitPointCompact (h : SubmaximalSpace X)
    (hl : ∀ D : Set X, D.Infinite → ∃ x, AccPt x (𝓟 D)) : DenseIsolatedPoints X := by
  refine denseIsolated_of_closed fun A hi ↦ h.closed_of_finite ?_ hi
  by_contra hn
  obtain ⟨D, _, hinf, hc, hd⟩ := h.infinite_closed_discrete hn hi
  obtain ⟨x, hx⟩ := hl D hinf
  exact isClosed_and_isDiscrete_iff_forall_not_accPt.mp ⟨hc, hd⟩ x hx

end TopologyByExample.SubmaximalSpace
