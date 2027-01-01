/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ScottCantorAntichains
import TopologyByExample.Theorems.ScottClosedSubspace
import TopologyByExample.Spaces.CantorSetPerfect

/-!
# Locating uncountable compact antichains

Inside an open set intersected with a closed set, one can test for
uncountable compact antichains using just closed subspaces and the
specialisation order. The obstruction to countability is a closed
subspace meeting the open set in which no nonempty relatively open
set has a greatest point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.FirstCountableScott

variable {X : Type*} [TopologicalSpace X]

/-- No point of A is greatest in a relative neighbourhood. -/
@[expose] def NoGreatestNeighbourhood (A : Set X) : Prop :=
  ∀ x ∈ A, ∀ V : Set X, IsOpen V → x ∈ V → ∃ y ∈ A ∩ V, ¬ SpecLE y x

/-- Otherwise the neighbourhood would trace out an irreducible
nonempty open subset of Cantor space. -/
theorem noGreatestNeighbourhood_closure {f : (ℕ → Bool) → X} (hf : IsEmbedding f) :
    NoGreatestNeighbourhood (closure (range f)) := by
  intro x hx V hv hxV
  by_contra! h
  obtain ⟨_, ha, a, rfl⟩ := mem_closure_iff.mp hx _ hv hxV
  have hi : IsPreirreducible (f ⁻¹' V) := by
    intro U W hu hw
    obtain ⟨B, hb, rfl⟩ := hf.isInducing.isOpen_iff.mp hu
    obtain ⟨D, hd, rfl⟩ := hf.isInducing.isOpen_iff.mp hw
    rintro ⟨b, hbV, hbB⟩ ⟨d, hdV, hdD⟩
    have up (t) (ht : f t ∈ V) : SpecLE (f t) x :=
      h _ ⟨subset_closure (mem_range_self t), ht⟩
    obtain ⟨_, he, t, rfl⟩ := mem_closure_iff.mp hx _ (hv.inter (hb.inter hd))
      ⟨hxV, specLE_iff_forall_isOpen.mp (up b hbV) B hb hbB,
        specLE_iff_forall_isOpen.mp (up d hdV) D hd hdD⟩
    exact ⟨t, he⟩
  obtain ⟨b, ⟨-, hb⟩, hne⟩ := preperfect_iff_nhds.mp
    (hv.preimage hf.continuous).preperfect a ha _ univ_mem
  exact hne (hi.subsingleton hb ha)

/-- In a sober closed subspace an irreducible open set has a
greatest point, the generic point of its closure. -/
private theorem split_of_noGreatestNeighbourhood [SoberSpace X] {A : Set X}
    (ha : IsClosed A) (h : NoGreatestNeighbourhood A) :
    ∀ U : Set A, IsOpen U → ¬ IsIrreducible U := by
  intro U hu hir
  obtain ⟨V, hv, rfl⟩ := IsInducing.subtypeVal.isOpen_iff.mp hu
  obtain ⟨x, hx⟩ := QuasiSober.sober
    (hir.image Subtype.val continuous_subtypeVal.continuousOn).closure isClosed_closure
  have hxA : x ∈ A := closure_minimal
    (image_subset_iff.mpr fun y _ ↦ y.property) ha hx.mem
  obtain ⟨a, haV⟩ := hir.nonempty
  have hxV := (hx.specializes (subset_closure (mem_image_of_mem Subtype.val haV))).mem_open hv haV
  obtain ⟨y, ⟨hy, hyV⟩, hn⟩ := h x hxA V hv hxV
  exact hn (specLE_iff_specializes.mpr (hx.specializes
    (subset_closure ⟨⟨y, hy⟩, hyV, rfl⟩)))

variable [FirstCountableTopology X] [LocallyCompactSpace X] [ScottTopologySpace X] [DSpace X]

/-- The closed set can be a principal ideal. Thus the criterion
applies below any prescribed term of a sequence. -/
theorem uncountable_antichain_iff {F O : Set X} (hc : IsClosed F) (ho : IsOpen O) :
    (∃ K : Set X, IsCompact K ∧ K ⊆ O ∩ F ∧ IsAntichain SpecLE K ∧ ¬ K.Countable) ↔
      ∃ A : Set X, IsClosed A ∧ A ⊆ F ∧ (A ∩ O).Nonempty ∧ NoGreatestNeighbourhood A := by
  constructor
  · rintro ⟨K, hk, hs, ha, hn⟩
    obtain ⟨-, -, f, hf, -, -, -, sub⟩ :=
      cantor_in_antichain_closure hk ha hn ho (hs.trans inter_subset_left)
    have hF := closure_minimal (hs.trans inter_subset_right) hc
    let c : ℕ → Bool := fun _ ↦ false
    exact ⟨_, isClosed_closure, closure_minimal (sub.trans (inter_subset_right.trans hF)) hc,
      ⟨f c, subset_closure (mem_range_self c), (sub (mem_range_self c)).1⟩,
      noGreatestNeighbourhood_closure hf⟩
  · rintro ⟨A, ha, hs, ⟨a, haA, haO⟩, hn⟩
    have : SoberSpace X := soberSpace
    have : DSpace A := ScottClosed.dSpace ha
    have : ScottTopologySpace A := ScottClosed.scottTopologySpace ha
    have : LocallyCompactSpace A := ha.locallyCompactSpace
    obtain ⟨-, -, f, hf, -, sub⟩ := cantor_in_dense_opens (G := fun _ ↦ univ)
      (split_of_noGreatestNeighbourhood ha hn) (fun _ ↦ isOpen_univ) (fun _ ↦ dense_univ)
      (ho.preimage continuous_subtypeVal) ⟨⟨a, haA⟩, haO⟩
    let g := Subtype.val ∘ f
    have hg : IsEmbedding g := IsEmbedding.subtypeVal.comp hf
    refine ⟨_, isCompact_range hg.continuous, range_subset_iff.mpr
      (fun c ↦ ⟨(sub (mem_range_self c)).1, hs (f c).property⟩), antichain_of_embedding hg, ?_⟩
    intro h
    have he : #(range g) = 𝔠 := by
      simpa only [mk_arrow, lift_id, mk_bool, mk_nat, two_power_aleph0,
        lift_continuum, lift_uzero] using mk_range_eq_of_injective hg.injective
    exact aleph0_lt_continuum.not_ge (he ▸ le_aleph0_iff_set_countable.mpr h)

end TopologyByExample.FirstCountableScott
