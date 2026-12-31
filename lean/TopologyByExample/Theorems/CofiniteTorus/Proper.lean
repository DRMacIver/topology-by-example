/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ProperParacompact

/-!
# Paracompactness and open projections along closed identifications

Suppose a compact family of continuous self-maps can take any point to any
other point in the same fibre of a proper surjection. Enlarge a locally finite
refinement upstairs along the family, then send it downstairs, keeping only
those points whose entire fibre lies in each enlargement.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.CofiniteTorus

universe u v w

variable {X : Type u} {Y : Type v} {R : Type w}
  [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace R] {q : X → Y}

/-- A proper map pulls paracompactness back without separation assumptions. -/
theorem paracompact_preimage [ParacompactSpace Y] (hq : IsProperMap q) :
    ParacompactSpace X := by
  classical
  constructor
  intro ι U ho hc
  let V (s : Finset ι) := (q '' (⋃ i ∈ s, U i)ᶜ)ᶜ
  have vo (s) : IsOpen (V s) :=
    (hq.isClosedMap _ (isOpen_biUnion fun i _ ↦ ho i).isClosed_compl).isOpen_compl
  have vc : ⋃ s, V s = univ := by
    refine eq_univ_of_forall fun y ↦ ?_
    obtain ⟨s, hs⟩ := (hq.isCompact_preimage (isCompact_singleton (x := y))).elim_finite_subcover
      U ho ((subset_univ _).trans hc.symm.subset)
    refine mem_iUnion.mpr ⟨s, ?_⟩
    rintro ⟨x, hx, he⟩
    exact hx (hs he)
  obtain ⟨W, wo, wc, wf, ws⟩ := precise_refinement V vo vc
  refine ⟨(Σ s : Finset ι, ↥s), fun i ↦ q ⁻¹' W i.1 ∩ U i.2,
    fun i ↦ ((wo i.1).preimage hq.continuous).inter (ho i.2), ?_, ?_,
    fun i ↦ ⟨i.2, inter_subset_right⟩⟩
  · refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨s, hs⟩ := mem_iUnion.mp (wc.symm.subset (mem_univ (q x)))
    have hx : x ∈ ⋃ i ∈ s, U i :=
      by_contra fun hn ↦ ws s hs (mem_image_of_mem q hn)
    obtain ⟨i, hi, hu⟩ := mem_iUnion₂.mp hx
    exact mem_iUnion.mpr ⟨⟨s, i, hi⟩, hs, hu⟩
  · intro x
    obtain ⟨A, ha, hf⟩ := wf (q x)
    refine ⟨q ⁻¹' A, (hq.continuous.tendsto x) ha,
      (hf.biUnion fun s _ ↦ finite_range (@Sigma.mk _ (fun t : Finset ι ↦ ↥t) s)).subset ?_⟩
    rintro ⟨s, i⟩ ⟨z, ⟨hz, -⟩, ha⟩
    exact mem_iUnion₂.mpr ⟨s, ⟨q z, hz, ha⟩, i, rfl⟩

/-- Suppose the fibre relation of a proper surjection is contained in the image of
a pair of continuous maps whose first member is open and proper. Then paracompactness
is equivalent on the two sides. The relation need not be closed. -/
theorem paracompact_iff_of_span {a b : R → X}
    (hq : IsProperMap q) (hs : Surjective q) (ha : IsProperMap a) (ho : IsOpenMap a)
    (hb : Continuous b) (hr : ∀ x z, q x = q z → ∃ r, a r = x ∧ b r = z) :
    ParacompactSpace X ↔ ParacompactSpace Y := by
  refine ⟨fun h ↦ ?_, fun _ ↦ paracompact_preimage hq⟩
  constructor
  intro ι U hu hc
  obtain ⟨W, wo, wc, wf, ws⟩ := precise_refinement (fun i ↦ q ⁻¹' U i)
    (fun i ↦ (hu i).preimage hq.continuous) (by rw [← preimage_iUnion, hc, preimage_univ])
  let P (i : ι) := a '' (b ⁻¹' W i)
  have po (i) : IsOpen (P i) := ho _ ((wo i).preimage hb)
  have pf : LocallyFinite P := locallyFinite_image_of_proper ha (wf.preimage_continuous hb)
  refine ⟨ι, fun i ↦ U i ∩ (q '' (P i)ᶜ)ᶜ,
    fun i ↦ (hu i).inter (hq.isClosedMap _ (po i).isClosed_compl).isOpen_compl, ?_,
    (locallyFinite_image_of_proper hq pf).subset ?_, fun i ↦ ⟨i, inter_subset_left⟩⟩
  · refine eq_univ_of_forall fun y ↦ ?_
    obtain ⟨z, rfl⟩ := hs y
    obtain ⟨i, hi⟩ := mem_iUnion.mp (wc.symm.subset (mem_univ z))
    refine mem_iUnion.mpr ⟨i, ws i hi, ?_⟩
    rintro ⟨x, hx, he⟩
    obtain ⟨r, rfl, rfl⟩ := hr x z he
    exact hx ⟨r, hi, rfl⟩
  · rintro i y ⟨-, hy⟩
    obtain ⟨x, rfl⟩ := hs y
    exact mem_image_of_mem q (by_contra fun hn ↦ hy (mem_image_of_mem q hn))

/-- A compact family of continuous self-maps can witness the span condition.
The maps need not preserve the fibres. -/
theorem paracompact_iff_of_family {H : Type w} [TopologicalSpace H] [CompactSpace H]
    (hq : IsProperMap q) (hs : Surjective q) {f : H × X → X} (hf : Continuous f)
    (ht : ∀ x z, q x = q z → ∃ h, f (h, x) = z) :
    ParacompactSpace X ↔ ParacompactSpace Y := by
  apply paracompact_iff_of_span hq hs isProperMap_snd_of_compactSpace isOpenMap_snd hf
  intro x z hxz
  obtain ⟨h, hh⟩ := ht x z hxz
  exact ⟨(h, x), rfl, hh⟩

end TopologyByExample.CofiniteTorus
