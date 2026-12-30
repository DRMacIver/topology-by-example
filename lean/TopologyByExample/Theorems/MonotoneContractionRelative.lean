/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MonotoneContractionMetric

/-!
# Countable bases near points with countably compact neighbourhoods

Work on the closure of a sufficiently small open set. The closure still
satisfies the countable chain condition, and the contraction restricts
to it as a map into the original ambient space.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.MonotoneContraction

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- A ccc closed neighbourhood inside a prescribed neighbourhood, on which
the map is nullhomotopic in its target. -/
theorem closed_chart [hy : LocallyCCCSpace Y] [RegularSpace Y]
    (hs : LocalHomotopy.SemiContractible X) {e : Y → X} (he : Continuous e)
    {p : Y} {K : Set Y} (hk : K ∈ 𝓝 p) :
    ∃ A ∈ 𝓝 p, IsClosed A ∧ A ⊆ K ∧ HasCountableChainCondition A ∧
      (⟨e ∘ Subtype.val, he.comp continuous_subtypeVal⟩ : C(A, X)).Nullhomotopic := by
  obtain ⟨V, hv, hc⟩ := hy.out p
  obtain ⟨U, ho, hu, huv, hh⟩ := neighbourhood he hs (inter_mem hv hk)
  obtain ⟨B, hb, hbc, hbu⟩ := exists_mem_nhds_isClosed_subset (ho.mem_nhds hu)
  let W := interior B
  have hw : IsOpen W := isOpen_interior
  have hwu : closure W ⊆ U := (closure_minimal interior_subset hbc).trans hbu
  have hwv : W ⊆ V := interior_subset.trans (hbu.trans (huv.trans inter_subset_left))
  have hcw := ccc_of_isOpenEmbedding
    (IsOpenEmbedding.inclusion hwv (hw.preimage continuous_subtypeVal)) hc
  have hn : W ∈ 𝓝 p := interior_mem_nhds.mpr hb
  refine ⟨closure W, mem_of_superset hn subset_closure, isClosed_closure,
    hwu.trans (huv.trans inter_subset_right), ?_,
    hh.comp_left (⟨Set.inclusion hwu, continuous_inclusion _⟩ : C(closure W, U))⟩
  intro S hS hd
  have hde := (denseRange_inclusion_iff (subset_closure (s := W))).mpr Subset.rfl
  refine (countable_setOf_preimage_nonempty_of_ccc (continuous_inclusion subset_closure)
    hcw (fun s hs ↦ (hS s hs).1) hd).mono fun s h ↦ ?_
  exact ⟨h, hde.exists_mem_open (hS s h).1 (hS s h).2⟩

variable [MonotonicallyNormalSpace X]

/-- Under semilocal contractibility a locally ccc monotonically normal
space is locally separable. -/
theorem locallySeparable [hl : LocallyCCCSpace X] (hs : LocalHomotopy.SemiContractible X) :
    LocallySeparableSpace X := by
  have := t4 X
  obtain ⟨m⟩ := operator_exists X
  constructor
  intro p
  obtain ⟨V, hv, hc⟩ := hl.out p
  obtain ⟨U, ho, hu, huv, hh⟩ := neighbourhood continuous_id hs hv
  have hcu := ccc_of_isOpenEmbedding
    (IsOpenEmbedding.inclusion huv (ho.preimage continuous_subtypeVal)) hc
  have hsep : IsSeparable U := by
    simpa only [ContinuousMap.coe_mk, Function.id_comp, Subtype.range_coe] using
      separable_range m hh hcu
  obtain ⟨D, hd, huD⟩ := hsep
  refine ⟨U, ho.mem_nhds hu, ⟨(Subtype.val : U → X) ⁻¹' D,
    hd.preimage Subtype.val_injective, fun x ↦ closure_subtype.mpr ?_⟩⟩
  rw [Subtype.image_preimage_coe, inter_comm]
  exact mem_closure_inter (huD x.property) (ho.mem_nhds x.property)

/-- On a regular locally ccc domain with countably compact neighbourhoods,
a continuous injection into the ambient space gives compact second
countable neighbourhoods. -/
theorem compact_neighbourhood [LocallyCCCSpace Y] [RegularSpace Y]
    (hs : LocalHomotopy.SemiContractible X) {e : Y → X} (he : Continuous e)
    (hi : Function.Injective e) (hl : ∀ p : Y, ∃ K ∈ 𝓝 p, IsCountablyCompact K) (p : Y) :
    ∃ A ∈ 𝓝 p, IsCompact A ∧ SecondCountableTopology A := by
  obtain ⟨K, hn, hk⟩ := hl p
  obtain ⟨A, ha, hcl, hsub, hc, hh⟩ := closed_chart hs he hn
  have := isCountablyCompact_iff_countablyCompactSpace.mp (hk.of_isClosed_subset hcl hsub)
  obtain ⟨h, ht, -⟩ := compact_domain (hi.comp Subtype.val_injective) hh hc
  exact ⟨A, ha, isCompact_iff_compactSpace.mpr h, ht⟩

/-- On a countably compact domain regularity is automatic from the
existence of the injection. -/
theorem localMetric_of_injection [CountablyCompactSpace Y] [LocallyCCCSpace Y]
    (hs : LocalHomotopy.SemiContractible X) {e : Y → X} (he : Continuous e)
    (hi : Function.Injective e) : LocallySecondCountableSpace Y ∧ WeaklyLocallyCompactSpace Y := by
  have := t4 X
  have := stronglyKC hs
  have := (closedEmbedding he hi).isInducing.regularSpace
  choose A hn hc ht using compact_neighbourhood hs he hi
    (fun _ ↦ ⟨univ, univ_mem, CountablyCompactSpace.isCountablyCompact_univ⟩)
  exact ⟨⟨fun p ↦ ⟨_, hn p, ht p⟩⟩, ⟨fun p ↦ ⟨_, hc p, hn p⟩⟩⟩

/-- The countably compact locally ccc case. -/
theorem locallySecond [CountablyCompactSpace X] [LocallyCCCSpace X]
    (hs : LocalHomotopy.SemiContractible X) : LocallySecondCountableSpace X :=
  (localMetric_of_injection hs continuous_id Function.injective_id).1

/-- Local compactness also follows in this case. -/
theorem weaklyLocallyCompact [CountablyCompactSpace X] [LocallyCCCSpace X]
    (hs : LocalHomotopy.SemiContractible X) : WeaklyLocallyCompactSpace X :=
  (localMetric_of_injection hs continuous_id Function.injective_id).2

/-- A compact neighbourhood at every point also suffices. -/
theorem locallySecond_of_local [WeaklyLocallyCompactSpace X] [LocallyCCCSpace X]
    (hs : LocalHomotopy.SemiContractible X) : LocallySecondCountableSpace X := by
  have := t4 X
  constructor
  intro p
  obtain ⟨A, hn, -, ht⟩ := compact_neighbourhood hs continuous_id Function.injective_id
    (fun x ↦ by
      obtain ⟨K, hk, h⟩ := exists_compact_mem_nhds x
      exact ⟨K, h, hk.isCountablyCompact⟩) p
  exact ⟨A, hn, ht⟩

end TopologyByExample.MonotoneContraction
