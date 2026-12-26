/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch57To70
public import TopologyByExample.OpenProblems.PearlTopologyProceedings2
import Mathlib.Topology.Compactness.LocallyCompact
import Mathlib.Topology.Separation.GDelta

/-!
# Quotient maps with compact `G_δ` fibres onto compact spaces

A quotient map from a locally compact space onto a compact Hausdorff space is hereditarily quotient
if each fibre is a compact `G_δ`-set. Otherwise a fibre over some `y` has a compact neighbourhood
`N` such that `y` is in the closure of the complement of `f '' N`. As the fibre is a `G_δ`-set,
there is a `G_δ`-set `Z` of `Y` that meets `f '' N` only in `y`. A set disjoint from `f '' N` is
closed as soon as its union with `{y}` is closed. So `y` is an isolated point of `Z`, hence has
a countable base of neighbourhoods. A sequence outside `f '' N` that converges to `y` is then
closed, a contradiction.

This answers a question of R. C. Olson (Problem H6 of *Rudin's Lecture Notes* in *Problems from
Topology Proceedings*).

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.CompactFibreQuotient

open PearlTopologyProceedings2

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y] {f : X → Y}

/-- A set that misses the image of a neighbourhood of the fibre over `y` is closed if adding `y`
makes it closed. -/
private theorem isClosed_of_insert (hf : IsQuotientMap f) {y : Y} {N : Set X}
    (hN : f ⁻¹' {y} ⊆ interior N) {P : Set Y} (hP : Disjoint P (f '' N))
    (hc : IsClosed (insert y P)) : IsClosed P := by
  refine hf.isClosed_preimage.mp (isOpen_compl_iff.mp (isOpen_iff_mem_nhds.mpr fun x hx ↦ ?_))
  by_cases hxy : f x = y
  · refine mem_of_superset (isOpen_interior.mem_nhds (hN hxy)) fun z hz hzP ↦ ?_
    exact disjoint_left.mp hP hzP (mem_image_of_mem f (interior_subset hz))
  · refine mem_of_superset ((hc.isOpen_compl.preimage hf.continuous).mem_nhds ?_)
      fun z hz hzP ↦ hz (.inr hzP)
    rintro (h | h)
    exacts [hxy h, hx h]

/-- The image of a neighbourhood of a compact `G_δ`-fibre is a neighbourhood of the point. -/
theorem image_mem_nhds [LocallyCompactSpace X] [CompactSpace Y] [T2Space Y]
    (hf : IsQuotientMap f) {y : Y} (hK : IsCompact (f ⁻¹' {y})) (hG : IsGδ (f ⁻¹' {y}))
    {U : Set X} (hU : IsOpen U) (hyU : f ⁻¹' {y} ⊆ U) : f '' U ∈ 𝓝 y := by
  obtain ⟨N, hNc, hN, hNU⟩ := exists_compact_between hK hU hyU
  refine mem_of_superset ?_ (image_mono hNU)
  by_contra hnot
  obtain ⟨O, hO, hFO⟩ := isGδ_iff_eq_iInter_nat.mp hG
  -- closed neighbourhoods whose intersection meets the image of `N` in one point
  have hex (k : ℕ) : ∃ C ∈ 𝓝 y, IsClosed C ∧ Disjoint C (f '' (N \ O k)) := by
    have hc : IsClosed (f '' (N \ O k)) := ((hNc.diff (hO k)).image hf.continuous).isClosed
    have hy : (f '' (N \ O k))ᶜ ∈ 𝓝 y := by
      refine hc.isOpen_compl.mem_nhds ?_
      rintro ⟨x, hx, hxy⟩
      have hxF : x ∈ ⋂ n, O n := hFO ▸ hxy
      exact hx.2 (mem_iInter.mp hxF k)
    obtain ⟨C, hC, hCc, hCs⟩ := exists_mem_nhds_isClosed_subset hy
    exact ⟨C, hC, hCc, disjoint_left.mpr fun z hz h ↦ hCs hz h⟩
  choose C hC hCc hCd using hex
  have hZ : ∀ z ∈ ⋂ k, C k, z ≠ y → z ∉ f '' N := by
    rintro _ hz hne ⟨x, hx, rfl⟩
    have hxF : x ∉ ⋂ n, O n := hFO ▸ hne
    obtain ⟨k, hk⟩ := not_forall.mp fun h ↦ hxF (mem_iInter.mpr h)
    exact disjoint_left.mp (hCd k) (mem_iInter.mp hz k) (mem_image_of_mem f ⟨hx, hk⟩)
  have hyZ : y ∈ ⋂ k, C k := mem_iInter.mpr fun k ↦ mem_of_mem_nhds (hC k)
  have hPc : IsClosed ((⋂ k, C k) \ {y}) := by
    refine isClosed_of_insert hf hN (disjoint_left.mpr fun z hz ↦ hZ z hz.1 hz.2) ?_
    rw [insert_sdiff_singleton, insert_eq_of_mem hyZ]
    exact isClosed_iInter hCc
  -- so the point has a countable base of neighbourhoods
  obtain ⟨E, hE, hEc, hEs⟩ := exists_mem_nhds_isClosed_subset
    (hPc.isOpen_compl.mem_nhds fun h : y ∈ (⋂ k, C k) \ {y} ↦ h.2 rfl)
  let D (n : ℕ) : Set Y := E ∩ ⋂ k ∈ Iic n, C k
  have hDn (n : ℕ) : D n ∈ 𝓝 y :=
    inter_mem hE ((biInter_mem (finite_Iic n)).mpr fun k _ ↦ hC k)
  have hDc (n : ℕ) : IsClosed (D n) := hEc.inter (isClosed_biInter fun k _ ↦ hCc k)
  have hDa : Antitone D := fun m n h ↦
    inter_subset_inter_right _ (biInter_subset_biInter_left (Iic_subset_Iic.mpr h))
  have hDi : ⋂ n, D n ⊆ {y} := by
    intro z hz
    by_contra hne
    have h := mem_iInter.mp hz
    exact hEs (h 0).1 ⟨mem_iInter.mpr fun k ↦ mem_iInter₂.mp (h k).2 k (mem_Iic.mpr le_rfl), hne⟩
  have hv (n : ℕ) : ∃ v ∈ D n, v ∉ f '' N := by
    by_contra! hall
    exact hnot (mem_of_superset (hDn n) hall)
  choose v hvD hvN using hv
  have hlim : Tendsto v atTop (𝓝 y) := by
    refine tendsto_def.mpr fun V hV ↦ ?_
    obtain ⟨n, hn⟩ := exists_subset_nhds_of_isCompact' (hDa.directed_ge)
      (fun n ↦ (hDc n).isCompact) hDc (U := V)
      (mem_nhdsSet_iff_forall.mpr fun z hz ↦ (mem_singleton_iff.mp (hDi hz)) ▸ hV)
    exact mem_atTop_sets.mpr ⟨n, fun m hm ↦ hn (hDa hm (hvD m))⟩
  have hclosed : IsClosed (range v) := isClosed_of_insert hf hN
    (disjoint_left.mpr (by rintro _ ⟨n, rfl⟩; exact hvN n)) hlim.isCompact_insert_range.isClosed
  obtain ⟨n, hn⟩ := hclosed.mem_of_tendsto hlim (.of_forall mem_range_self)
  obtain ⟨x, hx⟩ := hf.surjective y
  exact hvN n (hn ▸ ⟨x, interior_subset (hN hx), hx⟩)

/-- A quotient map from a locally compact Hausdorff space onto a compact Hausdorff space is
hereditarily quotient if its fibres are compact `G_δ`-sets. -/
theorem isHereditarilyQuotientMap [LocallyCompactSpace X] [CompactSpace Y] [T2Space Y]
    (hf : IsQuotientMap f) (hK : ∀ y, IsCompact (f ⁻¹' {y})) (hG : ∀ y, IsGδ (f ⁻¹' {y})) :
    IsHereditarilyQuotientMap f := by
  refine ⟨hf.continuous, hf.surjective, fun S ↦
    (isQuotientMap_iff _).mpr ⟨.of_isOpen_preimage_iff_isOpen fun T ↦ ⟨?_, ?_⟩, ?_⟩⟩
  · intro hT
    obtain ⟨V, hV, hVT⟩ := isOpen_induced_iff.mp hT
    refine isOpen_iff_mem_nhds.mpr fun y hy ↦ ?_
    have key (x : X) (hx : f x ∈ S) : x ∈ V ↔ (⟨f x, hx⟩ : S) ∈ T :=
      Set.ext_iff.mp hVT ⟨x, hx⟩
    have hsub : f ⁻¹' {y.val} ⊆ V := by
      intro x hx
      have hxy : f x = y.val := hx
      have hxS : f x ∈ S := hxy ▸ y.property
      refine (key x hxS).mpr ?_
      rwa [show (⟨f x, hxS⟩ : S) = y from Subtype.ext hxy]
    refine mem_of_superset (continuous_subtypeVal.continuousAt.preimage_mem_nhds
      (image_mem_nhds hf (hK y) (hG y) hV hsub)) ?_
    rintro z ⟨x, hx, hxz⟩
    have hxS : f x ∈ S := hxz ▸ z.property
    rw [← show (⟨f x, hxS⟩ : S) = z from Subtype.ext hxz]
    exact (key x hxS).mp hx
  · exact fun hT ↦ hT.preimage (Continuous.subtype_mk (hf.continuous.comp continuous_subtypeVal) _)
  · rintro ⟨y, hy⟩
    obtain ⟨x, rfl⟩ := hf.surjective y
    exact ⟨⟨x, hy⟩, rfl⟩

public section

/-- TBE-OP-4549: a finite-to-one quotient map from a locally compact first-countable Hausdorff
space onto a compact Hausdorff space is hereditarily quotient. -/
theorem op4549 : ¬ RudinH6OlsonFiniteToOneQuotientLocallyCompactNotHereditarilyQuotient := by
  rintro ⟨X, Y, _, _, f, _, _, _, _, _, hf, hfin, hnot⟩
  exact hnot (isHereditarilyQuotientMap hf (fun y ↦ (hfin y).isCompact) fun y ↦ (hfin y).isGδ)

end

end TopologyByExample.OpenProblems.Resolved.CompactFibreQuotient
