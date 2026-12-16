/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Order.ConditionallyCompleteLattice.Basic
public import Mathlib.Topology.Homotopy.Contractible
public import Mathlib.Topology.Metrizable.Urysohn
public import Mathlib.Topology.Order.Compact
public import Mathlib.Topology.Order.IntermediateValue
public import Mathlib.Topology.Order.OrderClosed
public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.Category

/-!
# Path-connected and contractible linearly ordered spaces

We prove two structural theorems for linearly ordered topological spaces (LOTS):

1. Every path-connected or locally arc-connected LOTS is first-countable
   (`firstCountableTopology_of_pathPreconnected_orderTopology` and
   `firstCountableTopology_of_locallyInjectivelyPathConnected_orderTopology`).
2. Every contractible LOTS has countable cofinality and coinitiality, and is therefore
   σ-compact, locally compact, separable, second-countable, metrizable, and completely metrizable
   (`sigmaCompactSpace_of_contractibleSpace_orderTopology`,
   `locallyCompactSpace_of_contractibleSpace_orderTopology`,
   `secondCountableTopology_of_contractibleSpace_orderTopology`,
   `isCompletelyMetrizableSpace_of_contractibleSpace_orderTopology`).

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace
open scoped unitInterval

namespace TopologyByExample

private theorem denselyOrdered_of_preconnected
    {X : Type*} [TopologicalSpace X] [LinearOrder X] [OrderTopology X]
    [PreconnectedSpace X] : DenselyOrdered X := by
  refine ⟨fun a b hab ↦ ?_⟩
  by_contra h
  push Not at h
  have hIic_eq : Iic a = Iio b := by
    ext x
    simp only [mem_Iic, mem_Iio]
    exact ⟨fun hx ↦ lt_of_le_of_lt hx hab, fun hx ↦ not_lt.mp fun hax ↦ not_le_of_gt hx (h x hax)⟩
  have hIci_eq : Ici b = Ioi a := by
    ext x
    simp only [mem_Ici, mem_Ioi]
    exact ⟨fun hx ↦ lt_of_lt_of_le hab hx, fun hx ↦ h x hx⟩
  have hcov : univ ⊆ Iic a ∪ Ici b := fun x _ ↦
    if hxa : x ≤ a then Or.inl hxa else Or.inr (h x (lt_of_not_ge hxa))
  obtain ⟨c, _, hca, hbc⟩ := PreconnectedSpace.isPreconnected_univ
    (Iic a) (Ici b) (hIic_eq ▸ isOpen_Iio) (hIci_eq ▸ isOpen_Ioi)
    hcov ⟨a, trivial, le_rfl⟩ ⟨b, trivial, le_rfl⟩
  exact not_lt_of_ge (hbc.trans hca) hab

private theorem exists_isLUB_of_preconnected
    {X : Type*} [TopologicalSpace X] [LinearOrder X] [OrderTopology X]
    [PreconnectedSpace X] {S : Set X} (hne : S.Nonempty) (hbdd : BddAbove S) :
    ∃ s : X, IsLUB S s := by
  by_cases hmax : ∃ m ∈ S, ∀ s ∈ S, s ≤ m
  · obtain ⟨m, hmS, hm⟩ := hmax
    exact ⟨m, hm, fun y hy ↦ hy hmS⟩
  push Not at hmax
  by_contra hnolub
  let A : Set X := {y | ∃ s ∈ S, y ≤ s}
  let B : Set X := {y | ∀ s ∈ S, s < y}
  have hA_open : IsOpen A := by
    rw [isOpen_iff_mem_nhds]
    intro y ⟨s, hsS, hys⟩
    obtain ⟨s', hs'S, hss'⟩ := hmax s hsS
    exact Filter.mem_of_superset (isOpen_Iio.mem_nhds (lt_of_le_of_lt hys hss'))
      fun z hz ↦ ⟨s', hs'S, hz.le⟩
  have hB_open : IsOpen B := by
    rw [isOpen_iff_mem_nhds]
    intro y hy
    have hyub : y ∈ upperBounds S := fun s hs ↦ (hy s hs).le
    have hnotlb : ¬ y ∈ lowerBounds (upperBounds S) := fun h ↦ hnolub ⟨y, hyub, h⟩
    rw [mem_lowerBounds] at hnotlb
    push Not at hnotlb
    obtain ⟨z, hzub, hzy⟩ := hnotlb
    exact Filter.mem_of_superset (isOpen_Ioi.mem_nhds hzy)
      fun w hw s hs ↦ lt_of_le_of_lt (hzub hs) hw
  have hcov : univ ⊆ A ∪ B := fun y _ ↦ by
    by_cases h : ∀ s ∈ S, s < y
    · exact Or.inr h
    · push Not at h; exact Or.inl h
  have hneA : (univ ∩ A).Nonempty := let ⟨s, hs⟩ := hne; ⟨s, trivial, s, hs, le_rfl⟩
  have hneB : (univ ∩ B).Nonempty := by
    obtain ⟨u, hu⟩ := hbdd
    refine ⟨u, trivial, fun s hs ↦ ?_⟩
    obtain ⟨s', hs'S, hss'⟩ := hmax s hs
    exact lt_of_lt_of_le hss' (hu hs'S)
  obtain ⟨c, _, ⟨s, hsS, hcs⟩, hcB⟩ :=
    PreconnectedSpace.isPreconnected_univ A B hA_open hB_open hcov hneA hneB
  exact not_lt_of_ge hcs (hcB s hsS)

private theorem exists_isGLB_of_preconnected
    {X : Type*} [TopologicalSpace X] [LinearOrder X] [OrderTopology X]
    [PreconnectedSpace X] {S : Set X} (hne : S.Nonempty) (hbdd : BddBelow S) :
    ∃ s : X, IsGLB S s := by
  have : PreconnectedSpace Xᵒᵈ :=
    ⟨fun U V hU hV hcov hne1 hne2 ↦
      PreconnectedSpace.isPreconnected_univ (α := X) U V hU hV hcov hne1 hne2⟩
  obtain ⟨s, hs⟩ := exists_isLUB_of_preconnected (X := Xᵒᵈ) hne hbdd
  exact ⟨OrderDual.ofDual s, hs⟩

private theorem isCompact_Icc_of_preconnected'
    {X : Type*} [TopologicalSpace X] [LinearOrder X] [OrderTopology X]
    [PreconnectedSpace X] [Nonempty X] (a b : X) : IsCompact (Icc a b) := by
  classical
  let x₀ : X := Classical.arbitrary X
  let c : ConditionallyCompleteLinearOrder X := {
    (inferInstance : LinearOrder X), (inferInstance : Lattice X) with
    sSup S := if h : S.Nonempty ∧ BddAbove S then
      (exists_isLUB_of_preconnected h.1 h.2).choose else x₀
    sInf S := if h : S.Nonempty ∧ BddBelow S then
      (exists_isGLB_of_preconnected h.1 h.2).choose else x₀
    isLUB_csSup S hne hbdd := by
      have h : S.Nonempty ∧ BddAbove S := ⟨hne, hbdd⟩
      simp only [h]
      exact (exists_isLUB_of_preconnected h.1 h.2).choose_spec
    isGLB_csInf S hne hbdd := by
      have h : S.Nonempty ∧ BddBelow S := ⟨hne, hbdd⟩
      simp only [h]
      exact (exists_isGLB_of_preconnected h.1 h.2).choose_spec
    csSup_of_not_bddAbove S h := by
      have h' : ¬ (S.Nonempty ∧ BddAbove S) := fun h1 ↦ h h1.2
      simp [h']
    csInf_of_not_bddBelow S h := by
      have h' : ¬ (S.Nonempty ∧ BddBelow S) := fun h1 ↦ h h1.2
      simp [h']
  }
  exact @isCompact_Icc X _ c.toPreorder
    (@ConditionallyCompleteLinearOrder.toCompactIccSpace X c _ _) a b

private theorem exists_countable_cofinal_Iio_of_path
    {X : Type*} [TopologicalSpace X] [LinearOrder X] [OrderTopology X]
    {a x : X} (hax : a < x) (γ : Path a x) :
    ∃ D : Set X, D.Countable ∧ D ⊆ Iio x ∧ ∀ l < x, ∃ d ∈ D, l ≤ d := by
  have hQdense : Dense {t : I | ∃ q : ℚ, (t : ℝ) = q} := by
    intro t
    rw [mem_closure_iff_nhds]
    intro U hU
    rw [Metric.mem_nhds_iff] at hU
    obtain ⟨ε, hε, hball⟩ := hU
    by_cases ht1 : (t : ℝ) < 1
    · obtain ⟨q, hq1, hq2⟩ := exists_rat_btwn (lt_min (lt_add_of_pos_right (t : ℝ) hε) ht1)
      have hqI : (q : ℝ) ∈ I :=
        ⟨le_trans t.property.1 hq1.le, (lt_of_lt_of_le hq2 (min_le_right _ _)).le⟩
      refine ⟨⟨q, hqI⟩, hball ?_, q, rfl⟩
      rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq, abs_of_pos (sub_pos.mpr hq1)]
      exact sub_lt_iff_lt_add'.mpr (lt_of_lt_of_le hq2 (min_le_left _ _))
    · have ht1' : (t : ℝ) = 1 := le_antisymm t.property.2 (not_lt.mp ht1)
      obtain ⟨q, hq1, hq2⟩ := exists_rat_btwn (max_lt (sub_lt_self (1 : ℝ) hε) zero_lt_one)
      have hqI : (q : ℝ) ∈ I := ⟨(lt_of_le_of_lt (le_max_right _ _) hq1).le, hq2.le⟩
      refine ⟨⟨q, hqI⟩, hball ?_, q, rfl⟩
      rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq, ht1',
        abs_of_neg (sub_neg.mpr hq2), neg_sub]
      linarith [lt_of_le_of_lt (le_max_left _ _) hq1]
  let Q : Set I := {t : I | ∃ q : ℚ, (t : ℝ) = q}
  have hQcount : Q.Countable := by
    have h1 : (Subtype.val ⁻¹' range (fun q : ℚ ↦ (q : ℝ)) : Set I).Countable :=
      (Set.countable_range (fun q : ℚ ↦ (q : ℝ))).preimage Subtype.val_injective
    refine h1.mono ?_
    rintro t ⟨q, hq⟩
    exact ⟨q, hq.symm⟩
  let D : Set X := (γ '' Q) ∩ Iio x
  refine ⟨D, (hQcount.image γ).mono inter_subset_left, inter_subset_right, fun l hlx ↦ ?_⟩
  let l' : X := max a l
  have hl'x : l' < x := max_lt hax hlx
  have hrange_conn : IsPreconnected (range γ) :=
    image_univ ▸ isPreconnected_univ.image γ γ.continuous.continuousOn
  have hIcc_sub : Icc a x ⊆ range γ :=
    hrange_conn.Icc_subset ⟨0, γ.source⟩ ⟨1, γ.target⟩
  have hU_open : IsOpen (γ ⁻¹' Ioo l' x) := isOpen_Ioo.preimage γ.continuous
  by_cases hbetween : ∃ m : X, l' < m ∧ m < x
  · obtain ⟨m, hl'm, hmx⟩ := hbetween
    have hm_mem : m ∈ range γ := hIcc_sub ⟨le_trans (le_max_left a l) hl'm.le, hmx.le⟩
    obtain ⟨t, ht⟩ := hm_mem
    have hU_ne : (γ ⁻¹' Ioo l' x).Nonempty := ⟨t, by rw [mem_preimage, ht]; exact ⟨hl'm, hmx⟩⟩
    obtain ⟨q, hqU, hqQ⟩ := hQdense.inter_open_nonempty _ hU_open hU_ne
    exact ⟨γ q, ⟨⟨q, hqQ, rfl⟩, hqU.2⟩, (lt_of_le_of_lt (le_max_right a l) hqU.1).le⟩
  · push Not at hbetween
    have hclopen1 : IsOpen (Iic l') := by
      have : Iic l' = Iio x := by
        ext y; simp only [mem_Iic, mem_Iio]
        exact ⟨fun hy ↦ lt_of_le_of_lt hy hl'x,
          fun hy ↦ not_lt.mp fun hly ↦ not_le_of_gt hy (hbetween y hly)⟩
      exact this ▸ isOpen_Iio
    have hclopen2 : IsOpen (Ici x) := by
      have : Ici x = Ioi l' := by
        ext y; simp only [mem_Ici, mem_Ioi]
        exact ⟨fun hy ↦ lt_of_lt_of_le hl'x hy, fun hy ↦ hbetween y hy⟩
      exact this ▸ isOpen_Ioi
    have hcov : range γ ⊆ Iic l' ∪ Ici x := fun y _ ↦
      if hy : y ≤ l' then Or.inl hy else Or.inr (hbetween y (lt_of_not_ge hy))
    obtain ⟨c, _, hcl', hcx⟩ := hrange_conn (Iic l') (Ici x) hclopen1 hclopen2 hcov
      ⟨a, ⟨0, γ.source⟩, le_max_left a l⟩ ⟨x, ⟨1, γ.target⟩, le_rfl⟩
    exact (not_lt_of_ge (hcx.trans hcl') hl'x).elim

private theorem isCountablyGenerated_nhds_of_cofinal_coinitial
    {X : Type*} [TopologicalSpace X] [LinearOrder X] [OrderTopology X] (x : X)
    (hL : (∃ a : X, a < x) → ∃ D : Set X, D.Countable ∧ D ⊆ Iio x ∧ ∀ l < x, ∃ d ∈ D, l ≤ d)
    (hR : (∃ b : X, x < b) → ∃ E : Set X, E.Countable ∧ E ⊆ Ioi x ∧ ∀ u > x, ∃ e ∈ E, e ≤ u) :
    (𝓝 x).IsCountablyGenerated := by
  by_cases hlt : ∃ a : X, a < x <;> by_cases hgt : ∃ b : X, x < b
  · obtain ⟨D, hDc, hDsub, hDcof⟩ := hL hlt
    obtain ⟨E, hEc, hEsub, hEcoi⟩ := hR hgt
    have hbasis : (𝓝 x).HasBasis (fun p : X × X ↦ p.1 ∈ D ∧ p.2 ∈ E) (fun p ↦ Ioo p.1 p.2) := by
      refine ⟨fun s ↦ ⟨fun hs ↦ ?_, fun ⟨⟨d, e⟩, ⟨hdD, heE⟩, hsub⟩ ↦
        Filter.mem_of_superset (isOpen_Ioo.mem_nhds ⟨hDsub hdD, hEsub heE⟩) hsub⟩⟩
      obtain ⟨l, hlx, hIoc⟩ := exists_Ioc_subset_of_mem_nhds hs hlt
      obtain ⟨u, hxu, hIco⟩ := exists_Ico_subset_of_mem_nhds hs hgt
      obtain ⟨d, hdD, hld⟩ := hDcof l hlx
      obtain ⟨e, heE, heu⟩ := hEcoi u hxu
      refine ⟨(d, e), ⟨hdD, heE⟩, fun y ⟨hdy, hye⟩ ↦ ?_⟩
      rcases le_total y x with hyx | hxy
      · exact hIoc ⟨lt_of_le_of_lt hld hdy, hyx⟩
      · exact hIco ⟨hxy, lt_of_lt_of_le hye heu⟩
    exact HasCountableBasis.isCountablyGenerated ⟨hbasis, hDc.prod hEc⟩
  · obtain ⟨D, hDc, hDsub, hDcof⟩ := hL hlt
    have hmax : ∀ y : X, y ≤ x := fun y ↦ not_lt.mp fun hy ↦ hgt ⟨y, hy⟩
    have hbasis : (𝓝 x).HasBasis (fun d : X ↦ d ∈ D) (fun d ↦ Ioi d) := by
      refine ⟨fun s ↦ ⟨fun hs ↦ ?_, fun ⟨d, hdD, hsub⟩ ↦
        Filter.mem_of_superset (isOpen_Ioi.mem_nhds (hDsub hdD)) hsub⟩⟩
      obtain ⟨l, hlx, hIoc⟩ := exists_Ioc_subset_of_mem_nhds hs hlt
      obtain ⟨d, hdD, hld⟩ := hDcof l hlx
      exact ⟨d, hdD, fun y hdy ↦ hIoc ⟨lt_of_le_of_lt hld hdy, hmax y⟩⟩
    exact HasCountableBasis.isCountablyGenerated ⟨hbasis, hDc⟩
  · obtain ⟨E, hEc, hEsub, hEcoi⟩ := hR hgt
    have hmin : ∀ y : X, x ≤ y := fun y ↦ not_lt.mp fun hy ↦ hlt ⟨y, hy⟩
    have hbasis : (𝓝 x).HasBasis (fun e : X ↦ e ∈ E) (fun e ↦ Iio e) := by
      refine ⟨fun s ↦ ⟨fun hs ↦ ?_, fun ⟨e, heE, hsub⟩ ↦
        Filter.mem_of_superset (isOpen_Iio.mem_nhds (hEsub heE)) hsub⟩⟩
      obtain ⟨u, hxu, hIco⟩ := exists_Ico_subset_of_mem_nhds hs hgt
      obtain ⟨e, heE, heu⟩ := hEcoi u hxu
      exact ⟨e, heE, fun y hye ↦ hIco ⟨hmin y, lt_of_lt_of_le hye heu⟩⟩
    exact HasCountableBasis.isCountablyGenerated ⟨hbasis, hEc⟩
  · have hsub : ∀ y : X, y = x := fun y ↦
      le_antisymm (not_lt.mp fun hy ↦ hgt ⟨y, hy⟩) (not_lt.mp fun hy ↦ hlt ⟨y, hy⟩)
    have hnhds : 𝓝 x = ⊤ := by
      rw [eq_top_iff]
      intro s hs
      have : s = univ := eq_univ_iff_forall.mpr fun y ↦ hsub y ▸ mem_of_mem_nhds hs
      rw [this]; exact univ_mem
    rw [hnhds]
    infer_instance

/-- Every path-preconnected linearly ordered topological space is first-countable. -/
theorem firstCountableTopology_of_pathPreconnected_orderTopology
    {X : Type*} [TopologicalSpace X] [LinearOrder X] [OrderTopology X]
    [PathPreconnectedSpace X] : FirstCountableTopology X := by
  refine ⟨fun x ↦ isCountablyGenerated_nhds_of_cofinal_coinitial x ?_ ?_⟩
  · rintro ⟨a, hax⟩
    obtain ⟨γ⟩ := PathPreconnectedSpace.joined a x
    exact exists_countable_cofinal_Iio_of_path hax γ
  · rintro ⟨b, hxb⟩
    obtain ⟨γ⟩ := PathPreconnectedSpace.joined b x
    have h : OrderDual.toDual b < OrderDual.toDual x := hxb
    have γ' : Path (OrderDual.toDual b) (OrderDual.toDual x) := γ
    obtain ⟨D, hDc, hDsub, hDcof⟩ := exists_countable_cofinal_Iio_of_path (X := Xᵒᵈ) h γ'
    refine ⟨OrderDual.ofDual '' D, hDc.image _, fun y hy ↦ ?_, fun u hxu ↦ ?_⟩
    · rcases hy with ⟨d, hd, rfl⟩; exact hDsub hd
    · obtain ⟨d, hdD, hdu⟩ := hDcof (OrderDual.toDual u) hxu
      exact ⟨OrderDual.ofDual d, ⟨d, hdD, rfl⟩, hdu⟩

/-- Every locally injectively path connected linearly ordered topological space is first-countable.
-/
theorem firstCountableTopology_of_locallyInjectivelyPathConnected_orderTopology
    {X : Type*} [TopologicalSpace X] [LinearOrder X] [OrderTopology X]
    [LocallyInjectivelyPathConnectedSpace X] : FirstCountableTopology X := by
  refine ⟨fun x ↦ ?_⟩
  obtain ⟨V, hVopen, hxV, _, hVarc⟩ :=
    LocallyInjectivelyPathConnectedSpace.exists_open x univ isOpen_univ (mem_univ x)
  have hVpath : PathPreconnectedSpace V := inferInstance
  refine isCountablyGenerated_nhds_of_cofinal_coinitial x ?_ ?_
  · intro hlt
    by_cases hVlt : ∃ a ∈ V, a < x
    · obtain ⟨a, haV, hax⟩ := hVlt
      obtain ⟨γV⟩ := hVpath.joined ⟨a, haV⟩ ⟨x, hxV⟩
      exact exists_countable_cofinal_Iio_of_path hax (γV.map continuous_subtypeVal)
    · push Not at hVlt
      obtain ⟨l, hlx, hIoc⟩ := exists_Ioc_subset_of_mem_nhds (hVopen.mem_nhds hxV) hlt
      refine ⟨{l}, countable_singleton l, singleton_subset_iff.mpr hlx, fun y hyx ↦ ?_⟩
      by_cases hyl : y ≤ l
      · exact ⟨l, rfl, hyl⟩
      · exact (not_lt_of_ge (hVlt y (hIoc ⟨lt_of_not_ge hyl, hyx.le⟩)) hyx).elim
  · intro hgt
    by_cases hVgt : ∃ b ∈ V, x < b
    · obtain ⟨b, hbV, hxb⟩ := hVgt
      obtain ⟨γV⟩ := hVpath.joined ⟨b, hbV⟩ ⟨x, hxV⟩
      let γ : Path b x := γV.map continuous_subtypeVal
      have h : OrderDual.toDual b < OrderDual.toDual x := hxb
      have γ' : Path (OrderDual.toDual b) (OrderDual.toDual x) := γ
      obtain ⟨D, hDc, hDsub, hDcof⟩ := exists_countable_cofinal_Iio_of_path (X := Xᵒᵈ) h γ'
      refine ⟨OrderDual.ofDual '' D, hDc.image _, fun y hy ↦ ?_, fun u hxu ↦ ?_⟩
      · rcases hy with ⟨d, hd, rfl⟩; exact hDsub hd
      · obtain ⟨d, hdD, hdu⟩ := hDcof (OrderDual.toDual u) hxu
        exact ⟨OrderDual.ofDual d, ⟨d, hdD, rfl⟩, hdu⟩
    · push Not at hVgt
      obtain ⟨u, hxu, hIco⟩ := exists_Ico_subset_of_mem_nhds (hVopen.mem_nhds hxV) hgt
      refine ⟨{u}, countable_singleton u, singleton_subset_iff.mpr hxu, fun y hxy ↦ ?_⟩
      by_cases huy : u ≤ y
      · exact ⟨u, rfl, huy⟩
      · exact (not_lt_of_ge (hVgt y (hIco ⟨hxy.le, lt_of_not_ge huy⟩)) hxy).elim

private theorem exists_countable_cofinal_of_contractible_orderTopology
    {X : Type*} [TopologicalSpace X] [LinearOrder X] [OrderTopology X]
    [ContractibleSpace X] : ∃ f : ℕ → X, ∀ x : X, ∃ n : ℕ, x ≤ f n := by
  classical
  obtain ⟨e⟩ := ContractibleSpace.hequiv_unit (X := X)
  let x₀ : X := e.invFun ()
  obtain ⟨H0⟩ := e.left_inv
  let H := H0.symm
  have hH0 : ∀ x : X, H (0, x) = x := fun x ↦ by
    simp [H]
  have hH1 : ∀ x : X, H (1, x) = x₀ := fun x ↦ by
    simp [H, x₀]
  by_contra hnocof
  push Not at hnocof
  have hbdd_seq : ∀ g : ℕ → X, ∃ M : X, ∀ n : ℕ, g n ≤ M := by
    intro g
    obtain ⟨M, hM⟩ := hnocof g
    exact ⟨M, fun n ↦ (hM n).le⟩
  have hno_max : ∀ y : X, ∃ z : X, y < z := by
    intro y
    obtain ⟨z, hz⟩ := hnocof (fun _ ↦ y)
    exact ⟨z, hz 0⟩
  let T : Set ℝ := {r : ℝ | ∃ hr : r ∈ I, ∃ M : X, ∀ x : X, x₀ ≤ x → H (⟨r, hr⟩, x) ≤ M}
  have h1T : (1 : ℝ) ∈ T :=
    ⟨unitInterval.one_mem, x₀, fun x _ ↦ by
      rw [show (⟨1, unitInterval.one_mem⟩ : I) = 1 from rfl, hH1 x]⟩
  have h0nT : (0 : ℝ) ∉ T := by
    rintro ⟨_, M, hM⟩
    obtain ⟨z, hz⟩ := hno_max (max x₀ M)
    have hx₀z : x₀ ≤ z := le_trans (le_max_left x₀ M) hz.le
    have hMz : M < z := lt_of_le_of_lt (le_max_right x₀ M) hz
    have h0z : H (0, z) = z := hH0 z
    exact not_lt_of_ge (h0z ▸ hM z hx₀z) hMz
  have hT_bdd : BddBelow T := ⟨0, fun r ⟨hr, _⟩ ↦ hr.1⟩
  let t₀ : ℝ := sInf T
  have ht₀_ge : 0 ≤ t₀ := le_csInf ⟨1, h1T⟩ (fun r ⟨hr, _⟩ ↦ hr.1)
  have ht₀_le : t₀ ≤ 1 := csInf_le hT_bdd h1T
  have ht₀_I : t₀ ∈ I := ⟨ht₀_ge, ht₀_le⟩
  have ht₀_T : t₀ ∈ T := by
    have hseq : ∀ n : ℕ, ∃ r ∈ T, r < t₀ + 1 / ((n : ℝ) + 1) := by
      intro n
      have hpos : (0 : ℝ) < 1 / ((n : ℝ) + 1) := by positivity
      exact exists_lt_of_csInf_lt ⟨1, h1T⟩ (lt_add_of_pos_right t₀ hpos)
    let r : ℕ → ℝ := fun n ↦ (hseq n).choose
    have hrT : ∀ n, r n ∈ T := fun n ↦ (hseq n).choose_spec.1
    have hr_lt : ∀ n, r n < t₀ + 1 / ((n : ℝ) + 1) := fun n ↦ (hseq n).choose_spec.2
    have hr_ge : ∀ n, t₀ ≤ r n := fun n ↦ csInf_le hT_bdd (hrT n)
    let Mseq : ℕ → X := fun n ↦ (hrT n).choose_spec.choose
    have hMseq : ∀ n (x : X), x₀ ≤ x → H (⟨r n, (hrT n).choose⟩, x) ≤ Mseq n :=
      fun n x hx ↦ (hrT n).choose_spec.choose_spec x hx
    obtain ⟨M, hM⟩ := hbdd_seq Mseq
    refine ⟨ht₀_I, M, fun x hx ↦ ?_⟩
    have hr_tendsto : Tendsto (fun n ↦ (⟨r n, (hrT n).choose⟩ : I)) atTop (𝓝 ⟨t₀, ht₀_I⟩) := by
      rw [tendsto_subtype_rng]
      have h0 : Tendsto (fun n : ℕ ↦ (1 : ℝ) / ((n : ℝ) + 1)) atTop (𝓝 0) :=
        tendsto_one_div_add_atTop_nhds_zero_nat
      refine tendsto_of_tendsto_of_tendsto_of_le_of_le tendsto_const_nhds
        (by simpa using tendsto_const_nhds.add h0) hr_ge (fun n ↦ (hr_lt n).le)
    have hH_tendsto : Tendsto (fun n ↦ H (⟨r n, (hrT n).choose⟩, x)) atTop
        (𝓝 (H (⟨t₀, ht₀_I⟩, x))) :=
      (H.continuous.comp (continuous_id.prodMk continuous_const)).tendsto ⟨t₀, ht₀_I⟩
        |>.comp hr_tendsto
    exact isClosed_Iic.mem_of_tendsto hH_tendsto
      (Eventually.of_forall fun n ↦ (hMseq n x hx).trans (hM n))
  have ht₀_pos : 0 < t₀ := lt_of_le_of_ne ht₀_ge (fun h ↦ h0nT (h ▸ ht₀_T))
  obtain ⟨_, M, hM⟩ := ht₀_T
  obtain ⟨M₀, hMM₀⟩ := hno_max M
  let s : ℕ → I := fun n ↦
    ⟨t₀ - t₀ / ((n : ℝ) + 2), by
      have h2 : (1 : ℝ) ≤ (n : ℝ) + 2 := by linarith
      have hdiv_le : t₀ / ((n : ℝ) + 2) ≤ t₀ := div_le_self ht₀_ge h2
      have hdiv_pos : 0 < t₀ / ((n : ℝ) + 2) := by positivity
      exact ⟨by linarith, by linarith⟩⟩
  have hs_lt : ∀ n : ℕ, (s n : ℝ) < t₀ := fun n ↦ by
    have hdiv_pos : 0 < t₀ / ((n : ℝ) + 2) := by positivity
    change t₀ - t₀ / ((n : ℝ) + 2) < t₀
    linarith
  have hs_nT : ∀ n : ℕ, (s n : ℝ) ∉ T := fun n h ↦
    not_lt_of_ge (csInf_le hT_bdd h) (hs_lt n)
  have hstep : ∀ (n : ℕ) (y : X), x₀ ≤ y → ∃ x : X, y < x ∧ M₀ < H (s n, x) := by
    intro n y hy
    have hKcomp : IsCompact (Icc x₀ y) := isCompact_Icc_of_preconnected' x₀ y
    have himg_comp : IsCompact ((fun x ↦ H (s n, x)) '' Icc x₀ y) :=
      hKcomp.image (H.continuous.comp (continuous_const.prodMk continuous_id))
    have himg_ne : ((fun x ↦ H (s n, x)) '' Icc x₀ y).Nonempty :=
      ⟨H (s n, x₀), x₀, ⟨le_rfl, hy⟩, rfl⟩
    obtain ⟨B, _, hB⟩ := himg_comp.exists_isGreatest himg_ne
    have hnot : ¬ ∀ x : X, x₀ ≤ x → H (s n, x) ≤ max M₀ B := fun hall ↦
      hs_nT n ⟨(s n).property, max M₀ B, hall⟩
    push Not at hnot
    obtain ⟨x, hx₀x, hxgt⟩ := hnot
    refine ⟨x, ?_, lt_of_le_of_lt (le_max_left M₀ B) hxgt⟩
    by_contra hxy
    have hxy' : x ≤ y := not_lt.mp hxy
    have hleB : H (s n, x) ≤ B := hB ⟨x, ⟨hx₀x, hxy'⟩, rfl⟩
    exact not_lt_of_ge (hleB.trans (le_max_right M₀ B)) hxgt
  let seq : ℕ → {x : X // x₀ ≤ x} := fun n ↦ Nat.rec
    ⟨(hstep 0 x₀ le_rfl).choose, (hstep 0 x₀ le_rfl).choose_spec.1.le⟩
    (fun k prev ↦ ⟨(hstep (k + 1) prev.val prev.property).choose,
      prev.property.trans (hstep (k + 1) prev.val prev.property).choose_spec.1.le⟩) n
  let xseq : ℕ → X := fun n ↦ (seq n).val
  have hxseq_ge : ∀ n : ℕ, x₀ ≤ xseq n := fun n ↦ (seq n).property
  have hxseq_mono : StrictMono xseq := strictMono_nat_of_lt_succ fun n ↦
    (hstep (n + 1) (seq n).val (seq n).property).choose_spec.1
  have hxseq_H : ∀ n : ℕ, M₀ < H (s n, xseq n) := by
    intro n
    cases n with
    | zero => exact (hstep 0 x₀ le_rfl).choose_spec.2
    | succ k => exact (hstep (k + 1) (seq k).val (seq k).property).choose_spec.2
  obtain ⟨U, hU⟩ := hbdd_seq xseq
  obtain ⟨xstar, hxstar⟩ := exists_isLUB_of_preconnected (S := range xseq) ⟨xseq 0, 0, rfl⟩ ⟨U, by
    rintro _ ⟨n, rfl⟩; exact hU n⟩
  have hx_tendsto : Tendsto xseq atTop (𝓝 xstar) :=
    tendsto_atTop_isLUB hxseq_mono.monotone hxstar
  have hs_tendsto : Tendsto s atTop (𝓝 ⟨t₀, ht₀_I⟩) := by
    rw [tendsto_subtype_rng]
    have hdiv : Tendsto (fun n : ℕ ↦ t₀ / ((n : ℝ) + 2)) atTop (𝓝 0) := by
      simpa [div_eq_mul_inv, mul_zero] using
        (tendsto_const_nhds (x := t₀)).mul (tendsto_inv_atTop_zero.comp
          (tendsto_natCast_atTop_atTop.atTop_add (tendsto_const_nhds (x := (2 : ℝ)))))
    simpa using tendsto_const_nhds.sub hdiv
  have hH_tendsto : Tendsto (fun n ↦ H (s n, xseq n)) atTop (𝓝 (H (⟨t₀, ht₀_I⟩, xstar))) :=
    (H.continuous.tendsto (⟨t₀, ht₀_I⟩, xstar)).comp (hs_tendsto.prodMk_nhds hx_tendsto)
  have hgeM₀ : M₀ ≤ H (⟨t₀, ht₀_I⟩, xstar) :=
    isClosed_Ici.mem_of_tendsto hH_tendsto (Eventually.of_forall fun n ↦ (hxseq_H n).le)
  have hx₀_le_xstar : x₀ ≤ xstar := (hxseq_ge 0).trans (hxstar.1 ⟨0, rfl⟩)
  have hleM : H (⟨t₀, ht₀_I⟩, xstar) ≤ M := hM xstar hx₀_le_xstar
  exact not_lt_of_ge (hgeM₀.trans hleM) hMM₀

private theorem exists_countable_coinitial_of_contractible_orderTopology
    {X : Type*} [TopologicalSpace X] [LinearOrder X] [OrderTopology X]
    [ContractibleSpace X] : ∃ f : ℕ → X, ∀ x : X, ∃ n : ℕ, f n ≤ x := by
  have : ContractibleSpace Xᵒᵈ := by
    obtain ⟨e⟩ := ContractibleSpace.hequiv_unit (X := X)
    exact ⟨⟨e⟩⟩
  obtain ⟨f, hf⟩ := exists_countable_cofinal_of_contractible_orderTopology (X := Xᵒᵈ)
  exact ⟨fun n ↦ OrderDual.ofDual (f n), fun x ↦ hf (OrderDual.toDual x)⟩

/-- Every contractible linearly ordered topological space is σ-compact. -/
theorem sigmaCompactSpace_of_contractibleSpace_orderTopology
    {X : Type*} [TopologicalSpace X] [LinearOrder X] [OrderTopology X]
    [ContractibleSpace X] : SigmaCompactSpace X := by
  obtain ⟨a, ha⟩ := exists_countable_coinitial_of_contractible_orderTopology (X := X)
  obtain ⟨b, hb⟩ := exists_countable_cofinal_of_contractible_orderTopology (X := X)
  let a' : ℕ → X := fun n ↦ Nat.rec (a 0) (fun k prev ↦ min prev (a (k + 1))) n
  let b' : ℕ → X := fun n ↦ Nat.rec (b 0) (fun k prev ↦ max prev (b (k + 1))) n
  have ha'_le : ∀ n, a' n ≤ a n := fun n ↦ by cases n <;> simp [a']
  have hb'_ge : ∀ n, b n ≤ b' n := fun n ↦ by cases n <;> simp [b']
  have ha'_anti : Antitone a' := antitone_nat_of_succ_le fun n ↦ min_le_left _ _
  have hb'_mono : Monotone b' := monotone_nat_of_le_succ fun n ↦ le_max_left _ _
  refine ⟨fun n ↦ Icc (a' n) (b' n), fun n ↦ isCompact_Icc_of_preconnected' (a' n) (b' n), ?_⟩
  rw [eq_univ_iff_forall]
  intro x
  obtain ⟨n1, hn1⟩ := ha x
  obtain ⟨n2, hn2⟩ := hb x
  let N := max n1 n2
  refine mem_iUnion.mpr ⟨N, ?_, ?_⟩
  · exact (ha'_anti (le_max_left n1 n2)).trans ((ha'_le n1).trans hn1)
  · exact hn2.trans ((hb'_ge n2).trans (hb'_mono (le_max_right n1 n2)))

/-- Every contractible linearly ordered topological space is locally compact. -/
theorem locallyCompactSpace_of_contractibleSpace_orderTopology
    {X : Type*} [TopologicalSpace X] [LinearOrder X] [OrderTopology X]
    [ContractibleSpace X] : LocallyCompactSpace X := by
  have : DenselyOrdered X := denselyOrdered_of_preconnected
  have hcomp : ∀ a b : X, IsCompact (Icc a b) := isCompact_Icc_of_preconnected'
  refine ⟨fun x s hs ↦ ?_⟩
  by_cases hlt : ∃ a : X, a < x <;> by_cases hgt : ∃ b : X, x < b
  · obtain ⟨l, hlx, hIoc⟩ := exists_Ioc_subset_of_mem_nhds hs hlt
    obtain ⟨u, hxu, hIco⟩ := exists_Ico_subset_of_mem_nhds hs hgt
    obtain ⟨l', hll', hl'x⟩ := exists_between hlx
    obtain ⟨u', hxu', hu'u⟩ := exists_between hxu
    refine ⟨Icc l' u',
      Filter.mem_of_superset (isOpen_Ioo.mem_nhds ⟨hl'x, hxu'⟩) Ioo_subset_Icc_self,
      ?_, hcomp l' u'⟩
    intro y ⟨hly, hyu⟩
    rcases le_total y x with hyx | hxy
    · exact hIoc ⟨lt_of_lt_of_le hll' hly, hyx⟩
    · exact hIco ⟨hxy, lt_of_le_of_lt hyu hu'u⟩
  · obtain ⟨l, hlx, hIoc⟩ := exists_Ioc_subset_of_mem_nhds hs hlt
    obtain ⟨l', hll', hl'x⟩ := exists_between hlx
    have hmax : ∀ y : X, y ≤ x := fun y ↦ not_lt.mp fun hy ↦ hgt ⟨y, hy⟩
    refine ⟨Icc l' x, Filter.mem_of_superset (isOpen_Ioi.mem_nhds hl'x)
      (fun y hy ↦ ⟨hy.le, hmax y⟩), ?_, hcomp l' x⟩
    intro y ⟨hly, hyx⟩
    exact hIoc ⟨lt_of_lt_of_le hll' hly, hyx⟩
  · obtain ⟨u, hxu, hIco⟩ := exists_Ico_subset_of_mem_nhds hs hgt
    obtain ⟨u', hxu', hu'u⟩ := exists_between hxu
    have hmin : ∀ y : X, x ≤ y := fun y ↦ not_lt.mp fun hy ↦ hlt ⟨y, hy⟩
    refine ⟨Icc x u', Filter.mem_of_superset (isOpen_Iio.mem_nhds hxu')
      (fun y hy ↦ ⟨hmin y, hy.le⟩), ?_, hcomp x u'⟩
    intro y ⟨hxy, hyu⟩
    exact hIco ⟨hxy, lt_of_le_of_lt hyu hu'u⟩
  · have hsub : ∀ y : X, y = x := fun y ↦
      le_antisymm (not_lt.mp fun hy ↦ hgt ⟨y, hy⟩) (not_lt.mp fun hy ↦ hlt ⟨y, hy⟩)
    refine ⟨{x}, Filter.mem_of_superset univ_mem (fun y _ ↦ hsub y),
      singleton_subset_iff.mpr (mem_of_mem_nhds hs), isCompact_singleton⟩

/-- Every contractible linearly ordered topological space is separable. -/
theorem separableSpace_of_contractibleSpace_orderTopology
    {X : Type*} [TopologicalSpace X] [LinearOrder X] [OrderTopology X]
    [ContractibleSpace X] : SeparableSpace X := by
  obtain ⟨a, ha⟩ := exists_countable_coinitial_of_contractible_orderTopology (X := X)
  obtain ⟨b, hb⟩ := exists_countable_cofinal_of_contractible_orderTopology (X := X)
  let a' : ℕ → X := fun n ↦ Nat.rec (a 0) (fun k prev ↦ min prev (a (k + 1))) n
  let b' : ℕ → X := fun n ↦ Nat.rec (b 0) (fun k prev ↦ max prev (b (k + 1))) n
  have ha'_le : ∀ n, a' n ≤ a n := fun n ↦ by cases n <;> simp [a']
  have hb'_ge : ∀ n, b n ≤ b' n := fun n ↦ by cases n <;> simp [b']
  have ha'_anti : Antitone a' := antitone_nat_of_succ_le fun n ↦ min_le_left _ _
  have hb'_mono : Monotone b' := monotone_nat_of_le_succ fun n ↦ le_max_left _ _
  obtain ⟨Q, hQc, hQd⟩ := exists_countable_dense I
  let γ : ∀ n : ℕ, Path (a' n) (b' n) := fun n ↦
    (PathConnectedSpace.joined (a' n) (b' n)).somePath
  let f : ℕ → I → X := fun n t ↦ (γ n).toFun t
  let D : Set X := ⋃ n : ℕ, f n '' Q
  refine ⟨⟨D, countable_iUnion fun n ↦ hQc.image (f n), ?_⟩⟩
  intro x
  obtain ⟨n1, hn1⟩ := ha x
  obtain ⟨n2, hn2⟩ := hb x
  let N := max n1 n2
  have hx_mem : x ∈ Icc (a' N) (b' N) :=
    ⟨(ha'_anti (le_max_left n1 n2)).trans ((ha'_le n1).trans hn1),
      hn2.trans ((hb'_ge n2).trans (hb'_mono (le_max_right n1 n2)))⟩
  have hrange_conn : IsPreconnected (range (f N)) :=
    image_univ ▸ isPreconnected_univ.image (f N) (γ N).continuous.continuousOn
  have hx_range : x ∈ range (f N) :=
    hrange_conn.Icc_subset ⟨0, (γ N).source⟩ ⟨1, (γ N).target⟩ hx_mem
  obtain ⟨t, rfl⟩ := hx_range
  have ht_cl : t ∈ closure Q := hQd t
  have himg_cl : f N t ∈ closure (f N '' Q) :=
    image_closure_subset_closure_image (γ N).continuous ⟨t, ht_cl, rfl⟩
  exact closure_mono (subset_iUnion (fun n ↦ f n '' Q) N) himg_cl

/-- Every contractible linearly ordered topological space is second-countable. -/
theorem secondCountableTopology_of_contractibleSpace_orderTopology
    {X : Type*} [TopologicalSpace X] [LinearOrder X] [OrderTopology X]
    [ContractibleSpace X] : SecondCountableTopology X := by
  have : DenselyOrdered X := denselyOrdered_of_preconnected
  have : SeparableSpace X := separableSpace_of_contractibleSpace_orderTopology
  obtain ⟨D, hDc, hDd⟩ := exists_countable_dense X
  let B : Set (Set X) :=
    {univ} ∪ (fun p : X × X ↦ Ioo p.1 p.2) '' (D ×ˢ D) ∪
      (fun d : X ↦ Ioi d) '' D ∪ (fun d : X ↦ Iio d) '' D
  have hBc : B.Countable :=
    (((countable_singleton univ).union ((hDc.prod hDc).image _)).union (hDc.image _)).union
      (hDc.image _)
  have hBbasis : IsTopologicalBasis B := by
    refine isTopologicalBasis_of_isOpen_of_nhds ?_ ?_
    · rintro s (((rfl | ⟨⟨d1, d2⟩, _, rfl⟩) | ⟨d, _, rfl⟩) | ⟨d, _, rfl⟩)
      · exact isOpen_univ
      · exact isOpen_Ioo
      · exact isOpen_Ioi
      · exact isOpen_Iio
    · intro x U hxU hUopen
      have hU : U ∈ 𝓝 x := hUopen.mem_nhds hxU
      by_cases hlt : ∃ a : X, a < x <;> by_cases hgt : ∃ b : X, x < b
      · obtain ⟨l, hlx, hIoc⟩ := exists_Ioc_subset_of_mem_nhds hU hlt
        obtain ⟨u, hxu, hIco⟩ := exists_Ico_subset_of_mem_nhds hU hgt
        obtain ⟨m1, hlm1, hm1x⟩ := exists_between hlx
        obtain ⟨m2, hxm2, hm2u⟩ := exists_between hxu
        obtain ⟨d1, ⟨hld1, hd1x⟩, hd1D⟩ :=
          hDd.inter_open_nonempty (Ioo l x) isOpen_Ioo ⟨m1, hlm1, hm1x⟩
        obtain ⟨d2, ⟨hxd2, hd2u⟩, hd2D⟩ :=
          hDd.inter_open_nonempty (Ioo x u) isOpen_Ioo ⟨m2, hxm2, hm2u⟩
        refine ⟨Ioo d1 d2, Or.inl (Or.inl (Or.inr ⟨(d1, d2), ⟨hd1D, hd2D⟩, rfl⟩)),
          ⟨hd1x, hxd2⟩, fun y ⟨hd1y, hyd2⟩ ↦ ?_⟩
        rcases le_total y x with hyx | hxy
        · exact hIoc ⟨lt_trans hld1 hd1y, hyx⟩
        · exact hIco ⟨hxy, lt_trans hyd2 hd2u⟩
      · obtain ⟨l, hlx, hIoc⟩ := exists_Ioc_subset_of_mem_nhds hU hlt
        obtain ⟨m1, hlm1, hm1x⟩ := exists_between hlx
        obtain ⟨d1, ⟨hld1, hd1x⟩, hd1D⟩ :=
          hDd.inter_open_nonempty (Ioo l x) isOpen_Ioo ⟨m1, hlm1, hm1x⟩
        have hmax : ∀ y : X, y ≤ x := fun y ↦ not_lt.mp fun hy ↦ hgt ⟨y, hy⟩
        exact ⟨Ioi d1, Or.inl (Or.inr ⟨d1, hd1D, rfl⟩), hd1x,
          fun y hd1y ↦ hIoc ⟨lt_trans hld1 hd1y, hmax y⟩⟩
      · obtain ⟨u, hxu, hIco⟩ := exists_Ico_subset_of_mem_nhds hU hgt
        obtain ⟨m2, hxm2, hm2u⟩ := exists_between hxu
        obtain ⟨d2, ⟨hxd2, hd2u⟩, hd2D⟩ :=
          hDd.inter_open_nonempty (Ioo x u) isOpen_Ioo ⟨m2, hxm2, hm2u⟩
        have hmin : ∀ y : X, x ≤ y := fun y ↦ not_lt.mp fun hy ↦ hlt ⟨y, hy⟩
        exact ⟨Iio d2, Or.inr ⟨d2, hd2D, rfl⟩, hxd2,
          fun y hyd2 ↦ hIco ⟨hmin y, lt_trans hyd2 hd2u⟩⟩
      · have hsub : ∀ y : X, y = x := fun y ↦
          le_antisymm (not_lt.mp fun hy ↦ hgt ⟨y, hy⟩) (not_lt.mp fun hy ↦ hlt ⟨y, hy⟩)
        exact ⟨univ, Or.inl (Or.inl (Or.inl rfl)), trivial, fun y _ ↦ hsub y ▸ hxU⟩
  exact ⟨⟨B, hBc, hBbasis.eq_generateFrom⟩⟩

/-- Every contractible linearly ordered topological space is completely metrizable. -/
theorem isCompletelyMetrizableSpace_of_contractibleSpace_orderTopology
    {X : Type*} [TopologicalSpace X] [LinearOrder X] [OrderTopology X]
    [ContractibleSpace X] : TopologicalSpace.IsCompletelyMetrizableSpace X := by
  have : SecondCountableTopology X := secondCountableTopology_of_contractibleSpace_orderTopology
  have : LocallyCompactSpace X := locallyCompactSpace_of_contractibleSpace_orderTopology
  have : MetrizableSpace X := metrizableSpace_of_t3_secondCountable X
  exact isCompletelyMetrizableSpace_of_metrizableSpace_of_weaklyLocallyCompactSpace

end TopologyByExample
