/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Algebra.Module.Cardinality
public import Mathlib.Topology.Constructions.SumProd
public import Mathlib.Topology.Instances.Real.Lemmas
public import Mathlib.Topology.Order.Compact
public import Mathlib.Topology.Order.IntermediateValue
public import Mathlib.Topology.Order.IsLUB
public import TopologyByExample.Spaces.PolishLineGap

/-!
# A real line with gaps and a compact summand

Suppose that each point of a dense subset of the line has a nontrivial interval
immediately to its left in the subset. In any compatible linear order no such point
can be adjacent to a compact summand, since the interval would have to absorb nearby
points from the right as well.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology

namespace TopologyByExample.PolishLineGap

variable {s : Set ℝ}

private theorem larger_point (hd : Dense s) {x : s} {U : Set s} (hu : IsOpen U) (hx : x ∈ U) :
    ∃ y ∈ U, x.val < y.val := by
  obtain ⟨V, hv, hvu⟩ := isOpen_induced_iff.mp hu
  rw [← hvu] at hx ⊢
  obtain ⟨l, r, ⟨hl, hr⟩, hsub⟩ :=
    mem_nhds_iff_exists_Ioo_subset.mp (hv.mem_nhds (show x.val ∈ V from hx))
  obtain ⟨y, hy, hxy, hyr⟩ := hd.exists_between hr
  exact ⟨⟨y, hy⟩, hsub ⟨hl.trans hxy, hyr⟩, hxy⟩

private theorem no_last_before {Y : Type*} [TopologicalSpace Y] [LinearOrder Y]
    [OrderTopology Y] (hd : Dense s) (hl : ∀ x ∈ s, ∃ a, a < x ∧ Icc a x ⊆ s)
    {f : s → Y} (hf : Continuous f) (hi : Function.Injective f)
    {p : Y} (hp : p ∉ range f) {x : s} (hx : f x < p)
    (hmax : f x ∈ upperBounds (range f ∩ Iic p)) : False := by
  obtain ⟨a, ha, hs⟩ := hl x x.property
  let u : s := ⟨a, hs (left_mem_Icc.mpr ha.le)⟩
  let T : Set s := Subtype.val ⁻¹' Icc a x.val
  have hu : u ∈ T := left_mem_Icc.mpr ha.le
  have ht : x ∈ T := right_mem_Icc.mpr ha.le
  have hc : IsPreconnected T := by
    unfold T
    rw [← IsInducing.subtypeVal.isPreconnected_image,
      image_preimage_eq_of_subset (by rw [Subtype.range_val]; exact hs)]
    exact isPreconnected_Icc
  have hc' := hc.image f hf.continuousOn
  have h1 := mem_image_of_mem f hu
  have h2 := mem_image_of_mem f ht
  have hle : f u ≤ p := by
    refine le_of_not_gt fun h ↦ hp ?_
    exact image_subset_range _ _ (hc'.Icc_subset h2 h1 ⟨hx.le, h.le⟩)
  have hlt : f u < f x := lt_of_le_of_ne (hmax ⟨mem_range_self u, hle⟩)
    (fun h ↦ ha.ne (congrArg Subtype.val (hi h)))
  obtain ⟨y, hy, hxy⟩ := larger_point hd (isOpen_Ioo.preimage hf)
    (show x ∈ f ⁻¹' Ioo (f u) p from ⟨hlt, hx⟩)
  obtain ⟨z, hz, hzy⟩ := hc'.Icc_subset h1 h2
    (show f y ∈ Icc (f u) (f x) from ⟨hy.1.le, hmax ⟨mem_range_self y, hy.2.le⟩⟩)
  exact hxy.not_ge ((hi hzy) ▸ (show z.val ≤ x.val from hz.2))

private theorem no_complement_above {Y : Type*} [TopologicalSpace Y] [LinearOrder Y]
    [OrderTopology Y] (hd : Dense s) (hl : ∀ x ∈ s, ∃ a, a < x ∧ Icc a x ⊆ s)
    {f : s → Y} (hf : Continuous f) (hi : Function.Injective f)
    (hc : IsClosed (range f)) (hk : IsCompact (range f)ᶜ)
    {x y : Y} (hx : x ∈ range f) (hy : y ∉ range f) (hxy : x ≤ y) : False := by
  obtain ⟨p, hp⟩ := (hk.inter_right isClosed_Ici).exists_isLeast ⟨y, hy, hxy⟩
  have hn : p ∉ range f := hp.1.1
  have hx' : x ∈ range f ∩ Iic p := ⟨hx, hp.1.2⟩
  have hlub : IsLUB (range f ∩ Iic p) p := by
    refine ⟨fun _ h ↦ h.2, ?_⟩
    intro b hb
    by_contra! h
    have hmem : b ∈ range f := by
      by_contra hnot
      exact h.not_ge (hp.2 ⟨hnot, hb hx'⟩)
    obtain ⟨z, rfl⟩ := hmem
    exact no_last_before hd hl hf hi hn h hb
  exact hn (hlub.mem_of_isClosed ⟨x, hx'⟩ (hc.inter isClosed_Iic)).1

private theorem compact_complement_empty {Y : Type*} [TopologicalSpace Y] [LinearOrder Y]
    [OrderTopology Y] (hd : Dense s) (hl : ∀ x ∈ s, ∃ a, a < x ∧ Icc a x ⊆ s)
    {f : s → Y} (hf : Continuous f) (hi : Function.Injective f)
    (hc : IsClosed (range f)) (hk : IsCompact (range f)ᶜ) {y : Y} (hy : y ∉ range f) :
    False := by
  obtain ⟨x, hx⟩ := hd.nonempty
  have hx' := mem_range_self (f := f) (⟨x, hx⟩ : s)
  rcases le_total (f ⟨x, hx⟩) y with h | h
  · exact no_complement_above hd hl hf hi hc hk hx' hy h
  · exact no_complement_above (Y := Yᵒᵈ) hd hl hf hi hc hk hx' hy h

/-- Adding a nonempty compact summand to a dense subspace of the real line
containing a nontrivial left interval at each point prevents linear orderability. -/
theorem denseSumCompact_not_linearlyOrderable {K : Type*} [TopologicalSpace K]
    [Nonempty K] [CompactSpace K] (hd : Dense s) (hl : ∀ x ∈ s, ∃ a, a < x ∧ Icc a x ⊆ s) :
    ¬∃ o : LinearOrder (s ⊕ K), @OrderTopology (s ⊕ K) _ o.toPreorder := by
  rintro ⟨o, ho⟩
  obtain ⟨k⟩ := ‹Nonempty K›
  refine @compact_complement_empty s (s ⊕ K) _ o ho hd hl Sum.inl continuous_inl
    Sum.inl_injective isClosed_range_inl ?_ (Sum.inr k) ?_
  · rw [compl_range_inl]
    exact isCompact_range continuous_inr
  · rintro ⟨x, h⟩
    exact Sum.inl_ne_inr h

/-- The line with positive reciprocal integers removed ceases to be linearly
orderable on adding any nonempty compact summand. -/
theorem sumCompact_not_linearlyOrderable {K : Type*} [TopologicalSpace K] [Nonempty K]
    [CompactSpace K] :
    ¬∃ o : LinearOrder (Space ⊕ K), @OrderTopology (Space ⊕ K) _ o.toPreorder := by
  refine denseSumCompact_not_linearlyOrderable ((countable_range puncture).dense_compl ℝ) ?_
  intro x hx
  by_cases h : x = 0
  · subst x
    refine ⟨-1, neg_one_lt_zero, ?_⟩
    rintro y hy ⟨n, rfl⟩
    exact (puncture_pos n).not_ge hy.2
  obtain ⟨l, r, ⟨hl, hr⟩, hsub⟩ := mem_nhds_iff_exists_Ioo_subset.mp
    (mem_interior_iff_mem_nhds.mp (mem_interior hx h))
  obtain ⟨a, hla, hax⟩ := exists_between hl
  exact ⟨a, hax, fun _ hy ↦ hsub ⟨hla.trans_le hy.1, hy.2.trans_lt hr⟩⟩

end TopologyByExample.PolishLineGap
