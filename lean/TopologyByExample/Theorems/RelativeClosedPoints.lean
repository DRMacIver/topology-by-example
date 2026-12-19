/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ClosedPointShrinking
public import TopologyByExample.Theorems.CoreCompactClosedPoints
public import TopologyByExample.Theorems.CountablyParacompactRelative
public import TopologyByExample.Theorems.ParacompactRelative
import all TopologyByExample.ForbiddenTriples.Games

/-!
# Relatively compact sets and closed discrete sets

Suppose that the space is collectionwise Hausdorff and every point specialises to
a closed point. Given a closed discrete set, every point has a neighbourhood whose
closure meets that set at most once. Thus a relatively compact set has limit point
compact closure. Several covering conditions turn these closures into compact sets.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology Filter TopologicalSpace

namespace TopologyByExample.CollectionwiseHausdorffSpace

variable {X : Type*} [TopologicalSpace X] [CollectionwiseHausdorffSpace X]

/-- Enlarge a closed discrete set by a closed specialisation, then expand it by
pairwise disjoint open sets. -/
theorem exists_open_meets_finitely
    (pts : ∀ x : X, ∃ p ∈ closure ({x} : Set X), IsClosed ({p} : Set X))
    {D : Set X} (hc : IsClosed D) (hd : IsDiscrete D) (x : X) :
    ∃ U : Set X, IsOpen U ∧ x ∈ U ∧ (D ∩ closure U).Finite := by
  obtain ⟨p, hxp, hp⟩ := pts x
  let E := D ∪ {p}
  have hdE : IsDiscrete E := hd.union subsingleton_singleton.isDiscrete hc hp
  obtain ⟨U, ho, hm, hdis⟩ := expand E (hc.union hp) hdE
  let i : E := ⟨p, Or.inr rfl⟩
  refine ⟨U i, ho i, (specializes_iff_mem_closure.mpr hxp).mem_open (ho i) (hm i),
    (finite_singleton p).subset ?_⟩
  rintro y ⟨hy, hyu⟩
  let j : E := ⟨y, Or.inl hy⟩
  by_contra hn
  have hji : j ≠ i := fun he ↦ hn (congrArg Subtype.val he)
  exact disjoint_left.mp ((hdis hji).closure_right (ho j)) (hm j) hyu

/-- The closure of a relatively compact set contains no infinite closed discrete subset. -/
theorem finite_closedDiscrete_of_wayBelow
    (pts : ∀ x : X, ∃ p ∈ closure ({x} : Set X), IsClosed ({p} : Set X))
    {S D : Set X} (hs : WayBelowOpen S univ) (hD : D ⊆ closure S)
    (hc : IsClosed D) (hd : IsDiscrete D) : D.Finite := by
  let 𝒰 := {U : Set X | IsOpen U ∧ (D ∩ closure U).Finite}
  have hcov : univ ⊆ ⋃₀ 𝒰 := by
    intro x _
    obtain ⟨U, hu, hxu, hf⟩ := exists_open_meets_finitely pts hc hd x
    exact mem_sUnion.mpr ⟨U, ⟨hu, hf⟩, hxu⟩
  obtain ⟨F, hF, hf, hsub⟩ := hs.2 𝒰 (fun _ h ↦ h.1) hcov
  refine (hf.biUnion (t := fun U ↦ D ∩ closure U) fun _ h ↦ (hF h).2).subset ?_
  intro d hd
  have hx := closure_mono hsub (hD hd)
  rw [hf.closure_sUnion] at hx
  obtain ⟨U, hu, hx⟩ := mem_iUnion₂.mp hx
  exact mem_iUnion₂.mpr ⟨U, hu, hd, hx⟩

/-- Countable compactness follows by choosing closed points outside successive
finite subfamilies of a countable cover. -/
theorem isCountablyCompact_closure_of_wayBelow
    (pts : ∀ x : X, ∃ p ∈ closure ({x} : Set X), IsClosed ({p} : Set X))
    {S : Set X} (hs : WayBelowOpen S univ) : IsCountablyCompact (closure S) := by
  classical
  refine isCountablyCompact_iff_countable_open_cover.mpr fun U ho hc ↦ ?_
  by_contra hn
  have hex (n : ℕ) : ∃ y ∈ closure S, IsClosed ({y} : Set X) ∧ ∀ i < n, y ∉ U i := by
    have hns : ¬ closure S ⊆ ⋃ i ∈ Finset.range n, U i := fun h ↦ hn ⟨_, h⟩
    obtain ⟨x, hx, hu⟩ := not_subset.mp hns
    obtain ⟨p, hxp, hp⟩ := pts x
    have he := specializes_iff_mem_closure.mpr hxp
    exact ⟨p, he.mem_closed isClosed_closure hx, hp, fun i hi h ↦ hu
      (mem_iUnion₂.mpr ⟨i, Finset.mem_range.mpr hi, he.mem_open (ho i) h⟩)⟩
  choose y hy hclosed hmiss using hex
  have hcd : IsClosed (range y) ∧ IsDiscrete (range y) := by
    apply isClosed_and_isDiscrete_iff_forall_not_accPt.mpr
    intro x hx
    have hxs := closure_minimal (range_subset_iff.mpr hy) isClosed_closure hx.clusterPt.mem_closure
    obtain ⟨k, hk⟩ := mem_iUnion.mp (hc hxs)
    let B := ⋃ n ∈ Finset.range (k + 1), ({y n} : Set X) \ {x}
    have hb : IsClosed B := by
      refine isClosed_biUnion_finset fun n _ ↦ ?_
      by_cases he : y n = x
      · simp [he]
      rw [sdiff_eq_left.mpr (disjoint_singleton.mpr he)]
      exact hclosed n
    have hxb : x ∉ B := by simp [B]
    obtain ⟨_, ⟨⟨hyU, hyB⟩, n, rfl⟩, hne⟩ := accPt_iff_nhds.mp hx _
      (((ho k).sdiff hb).mem_nhds ⟨hk, hxb⟩)
    have hnk : n ≤ k := le_of_not_gt fun hkn ↦ hmiss n k hkn hyU
    exact hyB (mem_iUnion₂.mpr ⟨n, Finset.mem_range.mpr (Nat.lt_succ_of_le hnk), rfl, hne⟩)
  have hf := finite_closedDiscrete_of_wayBelow pts hs (range_subset_iff.mpr hy) hcd.1 hcd.2
  obtain ⟨t, ht⟩ := hf.isCompact.elim_finite_subcover U ho ((range_subset_iff.mpr hy).trans hc)
  obtain ⟨i, hi, hyi⟩ := mem_iUnion₂.mp (ht (mem_range_self (t.sup id + 1)))
  exact hmiss _ i (Nat.lt_succ_of_le (Finset.le_sup (f := id) hi)) hyi

/-- The closed point and covering criteria used to get compact closures. -/
structure ClosureCriteria (X : Type*) [TopologicalSpace X] : Prop where
  /-- Each point has a closed specialisation. -/
  pts : ∀ x : X, ∃ p ∈ closure ({x} : Set X), IsClosed ({p} : Set X)
  /-- Countable compactness suffices on closed sets. -/
  compact : ∀ {s : Set X}, IsClosed s → IsCountablyCompact s → IsCompact s

namespace ClosureCriteria

section

omit [CollectionwiseHausdorffSpace X]

/-- Point closures in a submetacompact space are compact. -/
theorem submeta [T0Space X] [SubmetacompactSpace X] : ClosureCriteria X :=
  ⟨fun x ↦ closedPoint_of_compact_closure_singleton x
    (isCompact_closure_singleton_of_submetacompact x), compact_of_submeta⟩

/-- Point closures in a countably metacompact meta-Lindelöf space are compact. -/
theorem metaLindelof [T0Space X] [CountablyMetacompactSpace X] [MetaLindelofSpace X] :
    ClosureCriteria X :=
  ⟨fun x ↦ closedPoint_of_compact_closure_singleton x
    (isCompact_closure_singleton_of_meta_countablyMetacompact x), compact_of_meta⟩

/-- A D-space supplies both conditions by taking closed discrete kernels. -/
theorem dSpace (hd : VanDouwenDSpace X) : ClosureCriteria X := by
  refine ⟨fun x ↦ ?_, hd.compact_of_countablyCompact⟩
  obtain ⟨p, hp, hxp⟩ := ForbiddenTriples.closed_specialization X hd x
  exact ⟨p, hxp, hp⟩

end

variable (h : ClosureCriteria X)
include h

/-- Relatively compact sets have compact closure. -/
theorem compactClosure {S : Set X} (hs : WayBelowOpen S univ) : IsCompact (closure S) :=
  h.compact isClosed_closure (isCountablyCompact_closure_of_wayBelow h.pts hs)

/-- Compact sets in particular have compact closure. -/
theorem compactClosure_of_compact {S : Set X} (hs : IsCompact S) : IsCompact (closure S) := by
  refine h.compactClosure ⟨subset_univ _, fun U ho hc ↦ ?_⟩
  obtain ⟨F, hf, hfin, hcov⟩ := hs.elim_finite_subcover_image ho
    (by simpa only [sUnion_eq_biUnion] using (subset_univ S).trans hc)
  exact ⟨F, hf, hfin, by simpa only [sUnion_eq_biUnion] using hcov⟩

/-- Take closures of sets way below the whole space. -/
theorem of_core [CoreCompactSpace X] : LocallyRelativelyCompactSpace X := by
  constructor
  intro x
  obtain ⟨U, hu, hx, hw⟩ := CoreCompactSpace.exists_wayBelowOpen univ isOpen_univ x (mem_univ x)
  exact ⟨U, hu, hx, h.compactClosure hw⟩

/-- Take interiors of compact neighbourhoods. -/
theorem of_weak [WeaklyLocallyCompactSpace X] : LocallyRelativelyCompactSpace X := by
  constructor
  intro x
  obtain ⟨K, hk, hx⟩ := exists_compact_mem_nhds x
  exact ⟨interior K, isOpen_interior, mem_interior_iff_mem_nhds.mpr hx,
    (h.compactClosure_of_compact hk).of_isClosed_subset isClosed_closure
      (closure_mono interior_subset)⟩

/-- Close up the countably many relatively compact sets. -/
theorem of_sigma [hS : CoverGames.SigmaRelative X] : SigmaCompactSpace X := by
  obtain ⟨s, hs, hp⟩ := hS.out
  refine ⟨⟨fun n ↦ closure (s n), fun n ↦
    h.compactClosure (wayBelowOpen_univ_of_relative (hp n)), ?_⟩⟩
  exact eq_univ_of_forall fun x ↦ (iUnion_mono fun _ ↦ subset_closure) (hs.ge (mem_univ x))

omit h

/-- Submetacompact case for core-compact spaces. -/
theorem submeta_core [T0Space X] [SubmetacompactSpace X] [CoreCompactSpace X] :
    LocallyRelativelyCompactSpace X := submeta.of_core

/-- Submetacompact case for spaces with compact neighbourhoods. -/
theorem submeta_weak [T0Space X] [SubmetacompactSpace X] [WeaklyLocallyCompactSpace X] :
    LocallyRelativelyCompactSpace X := submeta.of_weak

/-- Meta-Lindelöf case for core-compact spaces. -/
theorem meta_core [T0Space X] [CountablyMetacompactSpace X] [MetaLindelofSpace X]
    [CoreCompactSpace X] : LocallyRelativelyCompactSpace X := metaLindelof.of_core

/-- Meta-Lindelöf case for spaces with compact neighbourhoods. -/
theorem meta_weak [T0Space X] [CountablyMetacompactSpace X] [MetaLindelofSpace X]
    [WeaklyLocallyCompactSpace X] : LocallyRelativelyCompactSpace X := metaLindelof.of_weak

/-- D-space case for core-compact spaces. -/
theorem dSpace_core [CoreCompactSpace X] (hd : VanDouwenDSpace X) :
    LocallyRelativelyCompactSpace X := (dSpace hd).of_core

/-- D-space case for spaces with compact neighbourhoods. -/
theorem dSpace_weak [WeaklyLocallyCompactSpace X] (hd : VanDouwenDSpace X) :
    LocallyRelativelyCompactSpace X := (dSpace hd).of_weak

/-- Close a countable relatively compact cover of a D-space. -/
theorem dSpace_sigma [CoverGames.SigmaRelative X] (hd : VanDouwenDSpace X) :
    SigmaCompactSpace X := (dSpace hd).of_sigma

end ClosureCriteria

end TopologyByExample.CollectionwiseHausdorffSpace
