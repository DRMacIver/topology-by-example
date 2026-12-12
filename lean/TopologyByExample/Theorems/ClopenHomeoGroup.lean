/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Order.CountableDenseLinearOrder
public import Mathlib.Topology.Instances.Irrational
public import TopologyByExample.Spaces.ClosureComplementOriginal
public import TopologyByExample.Theorems.HomeomorphismGroupExamples2
public import TopologyByExample.Theorems.PolishSpacesOrderDim
public import TopologyByExample.Theorems.PolishSpacesZeroDimChar
public import TopologyByExample.Theorems.TriageBatch9Theorems

/-!
# Compact-open homeomorphism groups of clopen subspaces

A clopen subspace and its complement decompose the ambient space as a topological sum.
In the fourteen-set example an interval between irrational cuts gives a clopen copy of
the rationals, while in its complement two rational cuts give a clopen copy of Baire
space. Hence both homeomorphism groups fail to be topological groups in the compact-open
topology.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.HomeoGroups

/-- The compact-open group property passes to every clopen subspace. -/
theorem compactOpenHomeoGroup_of_isClopen {X : Type*} [TopologicalSpace X]
    [CompactOpenHomeoGroup X] {s : Set X} (hs : IsClopen s) : CompactOpenHomeoGroup s := by
  classical
  let e : s ⊕ ↥(sᶜ) ≃ₜ X := (Equiv.Set.sumCompl s).toHomeomorphOfContinuousOpen
    (continuous_sum_dom.mpr ⟨continuous_subtypeVal, continuous_subtypeVal⟩)
    (isOpenMap_sum.mpr ⟨hs.isOpen.isOpenMap_subtypeVal, hs.compl.isOpen.isOpenMap_subtypeVal⟩)
  have : CompactOpenHomeoGroup (s ⊕ ↥(sᶜ)) :=
    (Homeomorph.compactOpenHomeoGroup_iff e).mpr inferInstance
  exact sum_compactOpenHomeoGroup_reflects_left (Y := ↥(sᶜ))

open Set Topology ClosureComplementSubsets

/-- Cutting a real subspace at two omitted points gives a clopen subspace. -/
theorem compactOpenHomeoGroup_between {s : Set ℝ} [CompactOpenHomeoGroup s]
    {a b : ℝ} (ha : a ∉ s) (hb : b ∉ s) : CompactOpenHomeoGroup ↥(Ioo a b ∩ s) := by
  have hc : IsClopen (Subtype.val ⁻¹' Ioo a b : Set s) := by
    refine ⟨?_, isOpen_Ioo.preimage continuous_subtypeVal⟩
    have he : (Subtype.val ⁻¹' Ioo a b : Set s) = Subtype.val ⁻¹' Icc a b := by
      ext x
      exact ⟨fun h ↦ ⟨h.1.le, h.2.le⟩, fun h ↦
        ⟨lt_of_le_of_ne h.1 (fun e ↦ ha (e.symm ▸ x.property)),
          lt_of_le_of_ne h.2 (fun e ↦ hb (e ▸ x.property))⟩⟩
    rw [he]
    exact isClosed_Icc.preimage continuous_subtypeVal
  have e := IsEmbedding.subtypeVal.homeomorphImage (Subtype.val ⁻¹' Ioo a b : Set s)
  rw [image_preimage_eq_inter_range, Subtype.range_coe] at e
  exact (Homeomorph.compactOpenHomeoGroup_iff e).mp (compactOpenHomeoGroup_of_isClopen hc)

private theorem original_iff_rat {x : ℝ} (h : x ∈ Ioo (7 : ℝ) 8) :
    x ∈ original ↔ x ∈ range ((↑) : ℚ → ℝ) := by
  refine ⟨fun hx ↦ ?_, fun hr ↦ Or.inl (Or.inr ⟨hr, h.1.le, h.2⟩)⟩
  have hm : (⟨x, hx⟩ : OriginalSpace) ∈ range rationalOpenInclusion := by
    rw [range_rationalOpenInclusion]
    exact h
  obtain ⟨q, hq⟩ := hm
  exact ⟨q.val, congrArg Subtype.val hq⟩

private theorem rational_interval_homeomorph {a b : ℝ} (hab : a < b) :
    Nonempty (↥(Ioo a b ∩ range ((↑) : ℚ → ℝ)) ≃ₜ ℚ) := by
  let S := Ioo a b ∩ range ((↑) : ℚ → ℝ)
  have btwn : ∀ x y : ℝ, a ≤ x → x < y → y ≤ b → ∃ z : S, x < z.val ∧ z.val < y := by
    intro x y hx hxy hy
    obtain ⟨q, hq, hq'⟩ := exists_rat_btwn hxy
    exact ⟨⟨q, ⟨hx.trans_lt hq, hq'.trans_le hy⟩, q, rfl⟩, hq, hq'⟩
  have : Countable S := ((countable_range ((↑) : ℚ → ℝ)).mono inter_subset_right).to_subtype
  have : Nonempty S := (btwn a b le_rfl hab le_rfl).nonempty
  have : DenselyOrdered S := ⟨fun x y h ↦ btwn x y x.property.1.1.le h y.property.1.2.le⟩
  have : NoMinOrder S := ⟨fun x ↦
    let ⟨z, _, hz⟩ := btwn a x le_rfl x.property.1.1 x.property.1.2.le
    ⟨z, hz⟩⟩
  have : NoMaxOrder S := ⟨fun x ↦
    let ⟨z, hz, _⟩ := btwn x b x.property.1.1.le x.property.1.2 le_rfl
    ⟨z, hz⟩⟩
  have : OrderTopology S := by
    apply induced_orderTopology' (Subtype.val : S → ℝ) Iff.rfl
    · intro x y hy
      obtain ⟨z, hz, hzx⟩ := btwn (max a y) x (le_max_left _ _)
        (max_lt x.property.1.1 hy) x.property.1.2.le
      exact ⟨z, hzx, (le_max_right _ _).trans hz.le⟩
    · intro x y hy
      obtain ⟨z, hxz, hz⟩ := btwn x (min b y) x.property.1.1.le
        (lt_min x.property.1.2 hy) (min_le_left _ _)
      exact ⟨z, hxz, hz.le.trans (min_le_right _ _)⟩
  obtain ⟨e⟩ := Order.iso_of_countable_dense S ℚ
  exact ⟨e.toHomeomorph⟩

/-- The clopen rational interval obstructs the compact-open group property of the original set. -/
theorem original_not_compactOpenHomeoGroup : ¬CompactOpenHomeoGroup OriginalSpace := by
  intro h
  obtain ⟨a, ha, ha7, ha8⟩ := exists_irrational_btwn (show (7 : ℝ) < 8 by norm_num)
  obtain ⟨b, hb, hab, hb8⟩ := exists_irrational_btwn ha8
  have hna : a ∉ original := fun h ↦ ha ((original_iff_rat ⟨ha7, ha8⟩).mp h)
  have hnb : b ∉ original := fun h ↦ hb ((original_iff_rat ⟨ha7.trans hab, hb8⟩).mp h)
  have hc := compactOpenHomeoGroup_between hna hnb
  have he : Ioo a b ∩ original = Ioo a b ∩ range ((↑) : ℚ → ℝ) := by
    ext x
    exact and_congr_right fun hx ↦ original_iff_rat ⟨ha7.trans hx.1, hx.2.trans hb8⟩
  rw [he] at hc
  obtain ⟨e⟩ := rational_interval_homeomorph hab
  exact rat_not_compactOpenHomeoGroup ((Homeomorph.compactOpenHomeoGroup_iff e).mp hc)

private theorem irrational_interval_homeomorph {a b : ℝ} (hab : a < b) :
    Nonempty (↥(Ioo a b ∩ {x | Irrational x}) ≃ₜ (ℕ → ℕ)) := by
  let S := Ioo a b ∩ {x | Irrational x}
  have : Nonempty S := (dense_irrational.inter_open_nonempty (Ioo a b) isOpen_Ioo
    (nonempty_Ioo.mpr hab)).to_subtype
  have : PolishSpace S :=
    (isOpen_Ioo.isGδ.inter IsGδ.setOfPred_irrational).polishSpace
  have : NowhereLocallyCompactSpace S := by
    refine ⟨fun K hK ↦ Set.eq_empty_of_forall_notMem fun x hx ↦ ?_⟩
    obtain ⟨U, hU, he⟩ := isOpen_induced_iff.mp (isOpen_interior (s := K))
    let V := U ∩ Ioo a b
    have hV : IsOpen V := hU.inter isOpen_Ioo
    have hxV : x.val ∈ V := ⟨show x ∈ Subtype.val ⁻¹' U by rw [he]; exact hx, x.property.1⟩
    have hd : Dense (range ((↑) : ℚ → ℝ)) := Rat.denseRange_cast
    obtain ⟨y, hy, hyq⟩ := hd.inter_open_nonempty V hV ⟨_, hxV⟩
    have hsub : V ∩ {z | Irrational z} ⊆ (Subtype.val '' K : Set ℝ) := by
      rintro z ⟨⟨hzU, hzI⟩, hzi⟩
      refine ⟨⟨z, hzI, hzi⟩, interior_subset ?_, rfl⟩
      rw [← he]
      exact hzU
    have hyK := closure_minimal hsub (hK.image continuous_subtypeVal).isClosed
      (dense_irrational.open_subset_closure_inter hV hy)
    obtain ⟨z, _, rfl⟩ := hyK
    exact z.property.2 hyq
  have : EmbeddableInRealLine S := ⟨Subtype.val, IsEmbedding.subtypeVal⟩
  have : ZeroDimensionalSpace S :=
    PolishSpaces.embeddableInRealLine_nowhereLocallyCompact_zeroDimensional
  exact PolishSpaces.nonempty_homeomorph_baireSpace_of_nowhereLocallyCompact_zeroDimensional_polish

/-- The complement contains a clopen copy of Baire space, obstructing the group property. -/
theorem complement_not_compactOpenHomeoGroup : ¬CompactOpenHomeoGroup ComplementSpace := by
  intro h
  have h7 : (7 : ℝ) ∉ originalᶜ :=
    fun hn ↦ hn (Or.inl (Or.inr ⟨⟨7, by norm_num⟩, by norm_num, by norm_num⟩))
  have hmid : (15 / 2 : ℝ) ∉ originalᶜ :=
    fun hn ↦ hn (Or.inl (Or.inr ⟨⟨15 / 2, by norm_num⟩, by norm_num, by norm_num⟩))
  have hc := compactOpenHomeoGroup_between h7 hmid
  have he : Ioo 7 (15 / 2) ∩ originalᶜ = Ioo (7 : ℝ) (15 / 2) ∩ {x | Irrational x} := by
    ext x
    exact and_congr_right fun hx ↦ not_congr
      (original_iff_rat ⟨hx.1, hx.2.trans (by norm_num)⟩)
  rw [he] at hc
  obtain ⟨e⟩ := irrational_interval_homeomorph (show (7 : ℝ) < 15 / 2 by norm_num)
  exact baire_not_compactOpenHomeoGroup ((Homeomorph.compactOpenHomeoGroup_iff e).mp hc)

end TopologyByExample.HomeoGroups
