/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Constructions.SumProd
public import Mathlib.Topology.Order.Compact
public import Mathlib.Topology.Order.IntermediateValue
public import Mathlib.Topology.Order.IsLUB
public import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# Connected homogeneous spaces with a compact summand

A nontrivial connected homogeneous subspace of a linearly ordered space has no
endpoints. If it is closed, its complement cannot be both nonempty and compact.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set

namespace TopologyByExample.PolishSpaces

private theorem no_top_of_homogeneous {X : Type*} [TopologicalSpace X] [LinearOrder X]
    [OrderTopology X] [PreconnectedSpace X] [HomogeneousSpace X] [Nontrivial X]
    {t : X} (ht : IsTop t) : False := by
  have : DenselyOrdered X := denselyOrdered_of_preconnectedSpace
  obtain ⟨a, ha⟩ := exists_ne t
  obtain ⟨b, hab, hbt⟩ := exists_between (lt_of_le_of_ne (ht a) ha)
  obtain ⟨h, hh⟩ := HomogeneousSpace.out t b
  let c := max (h.symm a) (h.symm t)
  have hlt {z : X} (hz : z ≠ b) : h.symm z < t := by
    refine lt_of_le_of_ne (ht _) fun he ↦ hz ?_
    rw [← hh, ← he, h.apply_symm_apply]
  have hc : c < t := max_lt (hlt hab.ne) (hlt hbt.ne')
  let f (x : X) := h (min x c)
  have hf : Continuous f := h.continuous.comp (continuous_id.min continuous_const)
  have hfa : f (h.symm a) = a := by
    simp only [f, c, min_eq_left (le_max_left _ _), h.apply_symm_apply]
  have hft : f (h.symm t) = t := by
    simp only [f, c, min_eq_left (le_max_right _ _), h.apply_symm_apply]
  obtain ⟨z, hz⟩ := intermediate_value_univ (h.symm a) (h.symm t) hf
    (show b ∈ Icc (f (h.symm a)) (f (h.symm t)) by rw [hfa, hft]; exact ⟨hab.le, hbt.le⟩)
  exact (lt_of_le_of_lt (min_le_right z c) hc).ne (h.injective (hz.trans hh.symm))

private theorem no_complement_above {Y : Type*} [TopologicalSpace Y] [LinearOrder Y]
    [OrderTopology Y] {s : Set Y} [Nontrivial s] [HomogeneousSpace s]
    (hs : IsPreconnected s) (hc : IsClosed s) (hk : IsCompact sᶜ)
    {x y : Y} (hx : x ∈ s) (hy : y ∉ s) (hge : x ≤ y) : False := by
  have : OrdConnected s := hs.ordConnected
  have : PreconnectedSpace s := isPreconnected_iff_preconnectedSpace.mp hs
  obtain ⟨p, hp⟩ := (hk.inter_right isClosed_Ici).exists_isLeast ⟨y, hy, hge⟩
  have hn : p ∉ s := hp.1.1
  have hlub : IsLUB s p := by
    constructor
    · intro z hz
      exact le_of_not_gt fun h ↦ hn (hs.Icc_subset hx hz ⟨hp.1.2, h.le⟩)
    · intro b hb
      refine hp.2 ⟨?_, hb hx⟩
      intro h
      exact no_top_of_homogeneous (t := (⟨b, h⟩ : s)) (fun z ↦ hb z.property)
  exact hn (hlub.mem_of_isClosed ⟨x, hx⟩ hc)

private theorem compact_complement_empty {X Y : Type*} [TopologicalSpace X]
    [PreconnectedSpace X] [HomogeneousSpace X] [Nontrivial X]
    [TopologicalSpace Y] [LinearOrder Y] [OrderTopology Y]
    {f : X → Y} (hf : Topology.IsEmbedding f) (hc : IsClosed (range f))
    (hk : IsCompact (range f)ᶜ) {y : Y} (hy : y ∉ range f) : False := by
  have hnt : Nontrivial (range f) := hf.toHomeomorph.injective.nontrivial
  have hhom := Homeomorph.homogeneousSpace_of_homeomorph hf.toHomeomorph
  have hs := isPreconnected_range hf.continuous
  obtain ⟨x, hx⟩ := range_nonempty f
  rcases le_total x y with h | h
  · exact no_complement_above hs hc hk hx hy h
  · exact @no_complement_above Yᵒᵈ _ _ _ (range f) hnt hhom hs hc hk x y hx hy h

/-- The topological sum of a connected homogeneous noncompact space and any
nonempty compact space is not linearly orderable. -/
theorem homogeneousSumCompact_not_linearlyOrderable {X K : Type*} [TopologicalSpace X]
    [TopologicalSpace K] [PreconnectedSpace X] [HomogeneousSpace X]
    [Nonempty K] [CompactSpace K] (hn : ¬CompactSpace X) :
    ¬∃ o : LinearOrder (X ⊕ K), @OrderTopology (X ⊕ K) _ o.toPreorder := by
  rintro ⟨o, ho⟩
  obtain ⟨k⟩ := ‹Nonempty K›
  rcases subsingleton_or_nontrivial X with h | h
  · exact hn inferInstance
  refine @compact_complement_empty X (X ⊕ K) _ _ _ h _ o ho Sum.inl .inl
    isClosed_range_inl ?_ (Sum.inr k) ?_
  · rw [compl_range_inl]
    exact isCompact_range continuous_inr
  · rintro ⟨x, h⟩
    exact Sum.inl_ne_inr h

end TopologyByExample.PolishSpaces
