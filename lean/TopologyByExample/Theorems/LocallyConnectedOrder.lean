/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Order.ConditionallyCompleteLattice.Basic
public import Mathlib.Topology.Connected.LocallyConnected
public import Mathlib.Topology.Order.Compact
public import Mathlib.Topology.Order.IntermediateValue
public import Mathlib.Topology.Order.OrderClosed

/-!
# Connected and locally connected linearly ordered spaces are locally compact

We prove that every preconnected linearly ordered topological space (LOTS) is locally compact
(`locallyCompactSpace_of_preconnectedSpace_orderTopology`), and more generally that every locally
connected LOTS is locally compact (`locallyCompactSpace_of_locallyConnectedSpace_orderTopology`).

A preconnected LOTS is densely ordered and order-complete (every nonempty bounded-above subset has
a least upper bound, and dually for greatest lower bounds), so it carries a
`ConditionallyCompleteLinearOrder` compatible with its topology; hence every closed interval
`[a, b]` is compact and forms a local base of compact neighborhoods. For a locally connected LOTS,
every point has an open connected (hence order-convex) neighborhood whose subspace topology
coincides with its induced order topology.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample

private theorem denselyOrdered_of_preconnectedSpace_orderTopology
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
  have hU : IsOpen (Iic a) := hIic_eq ▸ isOpen_Iio
  have hV : IsOpen (Ici b) := hIci_eq ▸ isOpen_Ioi
  have hcov : univ ⊆ Iic a ∪ Ici b := by
    intro x _
    by_cases hxa : x ≤ a
    · exact Or.inl hxa
    · exact Or.inr (h x (lt_of_not_ge hxa))
  have hne1 : (univ ∩ Iic a).Nonempty := ⟨a, trivial, le_rfl⟩
  have hne2 : (univ ∩ Ici b).Nonempty := ⟨b, trivial, le_rfl⟩
  obtain ⟨c, _, hca, hbc⟩ :=
    PreconnectedSpace.isPreconnected_univ (Iic a) (Ici b) hU hV hcov hne1 hne2
  exact not_lt_of_ge (hbc.trans hca) hab

private theorem exists_isLUB_of_preconnectedSpace_orderTopology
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
    refine Filter.mem_of_superset (isOpen_Iio.mem_nhds (lt_of_le_of_lt hys hss')) ?_
    intro z hz
    exact ⟨s', hs'S, hz.le⟩
  have hB_open : IsOpen B := by
    rw [isOpen_iff_mem_nhds]
    intro y hy
    have hyub : y ∈ upperBounds S := fun s hs ↦ (hy s hs).le
    have hnotlub : ¬ IsLUB S y := fun h ↦ hnolub ⟨y, h⟩
    have hnotlb : ¬ y ∈ lowerBounds (upperBounds S) := fun h ↦ hnotlub ⟨hyub, h⟩
    rw [mem_lowerBounds] at hnotlb
    push Not at hnotlb
    obtain ⟨z, hzub, hzy⟩ := hnotlb
    refine Filter.mem_of_superset (isOpen_Ioi.mem_nhds hzy) ?_
    intro w hw s hs
    exact lt_of_le_of_lt (hzub hs) hw
  have hcov : univ ⊆ A ∪ B := by
    intro y _
    by_cases h : ∀ s ∈ S, s < y
    · exact Or.inr h
    · push Not at h
      exact Or.inl h
  have hneA : (univ ∩ A).Nonempty := by
    obtain ⟨s, hs⟩ := hne
    exact ⟨s, trivial, s, hs, le_rfl⟩
  have hneB : (univ ∩ B).Nonempty := by
    obtain ⟨u, hu⟩ := hbdd
    refine ⟨u, trivial, fun s hs ↦ ?_⟩
    obtain ⟨s', hs'S, hss'⟩ := hmax s hs
    exact lt_of_lt_of_le hss' (hu hs'S)
  obtain ⟨c, _, ⟨s, hsS, hcs⟩, hcB⟩ :=
    PreconnectedSpace.isPreconnected_univ A B hA_open hB_open hcov hneA hneB
  exact not_lt_of_ge hcs (hcB s hsS)

private theorem exists_isGLB_of_preconnectedSpace_orderTopology
    {X : Type*} [TopologicalSpace X] [LinearOrder X] [OrderTopology X]
    [PreconnectedSpace X] {S : Set X} (hne : S.Nonempty) (hbdd : BddBelow S) :
    ∃ s : X, IsGLB S s := by
  have : PreconnectedSpace Xᵒᵈ :=
    ⟨fun U V hU hV hcov hne1 hne2 ↦
      PreconnectedSpace.isPreconnected_univ (α := X) U V hU hV hcov hne1 hne2⟩
  have hne' : (OrderDual.ofDual ⁻¹' S).Nonempty := hne
  have hbdd' : BddAbove (OrderDual.ofDual ⁻¹' S) := hbdd
  obtain ⟨s, hs⟩ := exists_isLUB_of_preconnectedSpace_orderTopology (X := Xᵒᵈ) hne' hbdd'
  exact ⟨OrderDual.ofDual s, hs⟩

private theorem isCompact_Icc_of_preconnected
    {X : Type*} [TopologicalSpace X] [LinearOrder X] [OrderTopology X]
    [PreconnectedSpace X] [Nonempty X] (a b : X) : IsCompact (Icc a b) := by
  classical
  let x₀ : X := Classical.arbitrary X
  let c : ConditionallyCompleteLinearOrder X := {
    (inferInstance : LinearOrder X), (inferInstance : Lattice X) with
    sSup S := if h : S.Nonempty ∧ BddAbove S then
      (exists_isLUB_of_preconnectedSpace_orderTopology h.1 h.2).choose else x₀
    sInf S := if h : S.Nonempty ∧ BddBelow S then
      (exists_isGLB_of_preconnectedSpace_orderTopology h.1 h.2).choose else x₀
    isLUB_csSup S hne hbdd := by
      have h : S.Nonempty ∧ BddAbove S := ⟨hne, hbdd⟩
      simp only [h]
      exact (exists_isLUB_of_preconnectedSpace_orderTopology h.1 h.2).choose_spec
    isGLB_csInf S hne hbdd := by
      have h : S.Nonempty ∧ BddBelow S := ⟨hne, hbdd⟩
      simp only [h]
      exact (exists_isGLB_of_preconnectedSpace_orderTopology h.1 h.2).choose_spec
    csSup_of_not_bddAbove S h := by
      have h' : ¬ (S.Nonempty ∧ BddAbove S) := fun h1 ↦ h h1.2
      simp [h']
    csInf_of_not_bddBelow S h := by
      have h' : ¬ (S.Nonempty ∧ BddBelow S) := fun h1 ↦ h h1.2
      simp [h']
  }
  exact @isCompact_Icc X _ c.toPreorder
    (@ConditionallyCompleteLinearOrder.toCompactIccSpace X c _ _) a b

/-- Every preconnected linearly ordered topological space is locally compact. -/
theorem locallyCompactSpace_of_preconnectedSpace_orderTopology
    {X : Type*} [TopologicalSpace X] [LinearOrder X] [OrderTopology X]
    [PreconnectedSpace X] : LocallyCompactSpace X := by
  by_cases hneX : Nonempty X
  · have : DenselyOrdered X := denselyOrdered_of_preconnectedSpace_orderTopology
    have hcomp : ∀ a b : X, IsCompact (Icc a b) := isCompact_Icc_of_preconnected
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
  · refine ⟨fun x _ _ ↦ (hneX ⟨x⟩).elim⟩

private theorem orderTopology_subtype_of_isOpen_ordConnected
    {X : Type*} [τ : TopologicalSpace X] [LinearOrder X] [OrderTopology X]
    {V : Set X} (hVopen : IsOpen V) (hVconv : V.OrdConnected) :
    OrderTopology V := by
  constructor
  apply le_antisymm
  · change _ ≤ TopologicalSpace.generateFrom _
    rw [TopologicalSpace.le_generateFrom_iff_subset_isOpen]
    rintro s ⟨a, rfl | rfl⟩
    · exact isOpen_Ioi.preimage continuous_subtypeVal
    · exact isOpen_Iio.preimage continuous_subtypeVal
  · intro S hS
    let tOrd : TopologicalSpace V :=
      TopologicalSpace.generateFrom {s | ∃ a : V, s = Ioi a ∨ s = Iio a}
    change @IsOpen V tOrd S
    have hV_val_open : IsOpen (Subtype.val '' S) :=
      hVopen.isOpenMap_subtypeVal S hS
    rw [@isOpen_iff_mem_nhds V tOrd]
    intro v hvS
    have hmem : Subtype.val '' S ∈ 𝓝 v.val :=
      hV_val_open.mem_nhds ⟨v, hvS, rfl⟩
    have hleft : ∃ L : Set V, @IsOpen V tOrd L ∧ v ∈ L ∧ ∀ w ∈ L, w ≤ v → w ∈ S := by
      by_cases hlt : (Iio v.val).Nonempty
      · obtain ⟨l, hlv, hIoc⟩ := exists_Ioc_subset_of_mem_nhds hmem hlt
        by_cases hlV : l ∈ V
        · refine ⟨Ioi ⟨l, hlV⟩, TopologicalSpace.isOpen_generateFrom_of_mem ⟨⟨l, hlV⟩, Or.inl rfl⟩,
            hlv, fun w hw hwv ↦ ?_⟩
          obtain ⟨u, huS, huw⟩ := hIoc ⟨hw, hwv⟩
          exact Subtype.ext huw ▸ huS
        · refine ⟨univ, @isOpen_univ V tOrd, trivial, fun w _ hwv ↦ ?_⟩
          have hlw : l < w.val := by
            by_contra hwl
            have hwl' : w.val ≤ l := not_lt.mp hwl
            exact hlV (hVconv.out w.property v.property ⟨hwl', hlv.le⟩)
          obtain ⟨u, huS, huw⟩ := hIoc ⟨hlw, hwv⟩
          exact Subtype.ext huw ▸ huS
      · refine ⟨univ, @isOpen_univ V tOrd, trivial, fun w _ hwv ↦ ?_⟩
        have hweq : w = v := Subtype.ext (le_antisymm hwv (not_lt.mp fun h ↦ hlt ⟨w.val, h⟩))
        exact hweq ▸ hvS
    have hright : ∃ R : Set V, @IsOpen V tOrd R ∧ v ∈ R ∧ ∀ w ∈ R, v ≤ w → w ∈ S := by
      by_cases hgt : (Ioi v.val).Nonempty
      · obtain ⟨u, hvu, hIco⟩ := exists_Ico_subset_of_mem_nhds hmem hgt
        by_cases huV : u ∈ V
        · refine ⟨Iio ⟨u, huV⟩, TopologicalSpace.isOpen_generateFrom_of_mem ⟨⟨u, huV⟩, Or.inr rfl⟩,
            hvu, fun w hw hvw ↦ ?_⟩
          obtain ⟨z, hzS, hzw⟩ := hIco ⟨hvw, hw⟩
          exact Subtype.ext hzw ▸ hzS
        · refine ⟨univ, @isOpen_univ V tOrd, trivial, fun w _ hvw ↦ ?_⟩
          have hwu : w.val < u := by
            by_contra huw
            have huw' : u ≤ w.val := not_lt.mp huw
            exact huV (hVconv.out v.property w.property ⟨hvu.le, huw'⟩)
          obtain ⟨z, hzS, hzw⟩ := hIco ⟨hvw, hwu⟩
          exact Subtype.ext hzw ▸ hzS
      · refine ⟨univ, @isOpen_univ V tOrd, trivial, fun w _ hvw ↦ ?_⟩
        have hweq : w = v := Subtype.ext (le_antisymm (not_lt.mp fun h ↦ hgt ⟨w.val, h⟩) hvw)
        exact hweq ▸ hvS
    obtain ⟨L, hLo, hvL, hLS⟩ := hleft
    obtain ⟨R, hRo, hvR, hRS⟩ := hright
    refine Filter.mem_of_superset ((@IsOpen.inter V tOrd L R hLo hRo).mem_nhds ⟨hvL, hvR⟩) ?_
    intro w ⟨hwL, hwR⟩
    rcases le_total w v with hwv | hvw
    · exact hLS w hwL hwv
    · exact hRS w hwR hvw

/-- Every locally connected linearly ordered topological space is locally compact. -/
theorem locallyCompactSpace_of_locallyConnectedSpace_orderTopology
    {X : Type*} [TopologicalSpace X] [LinearOrder X] [OrderTopology X]
    [LocallyConnectedSpace X] : LocallyCompactSpace X := by
  refine ⟨fun x s hs ↦ ?_⟩
  obtain ⟨V, ⟨hVopen, hxV, hVconn⟩, hVs⟩ :=
    (LocallyConnectedSpace.open_connected_basis x).mem_iff.mp hs
  have hVord : OrderTopology V :=
    orderTopology_subtype_of_isOpen_ordConnected hVopen hVconn.isPreconnected.ordConnected
  have hVpre : PreconnectedSpace V :=
    Subtype.preconnectedSpace hVconn.isPreconnected
  have hVlc : LocallyCompactSpace V :=
    locallyCompactSpace_of_preconnectedSpace_orderTopology (X := V)
  obtain ⟨K, hKnhds, _, hKcomp⟩ :=
    hVlc.local_compact_nhds ⟨x, hxV⟩ univ univ_mem
  refine ⟨Subtype.val '' K, ?_, ?_, hKcomp.image continuous_subtypeVal⟩
  · rw [mem_nhds_iff] at hKnhds ⊢
    obtain ⟨W, hWK, hWopen, hxW⟩ := hKnhds
    exact ⟨Subtype.val '' W, image_mono hWK, hVopen.isOpenMap_subtypeVal W hWopen,
      ⟨⟨x, hxV⟩, hxW, rfl⟩⟩
  · rintro _ ⟨w, _, rfl⟩
    exact hVs w.property

end TopologyByExample
