/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Theorems.HasClosedPoint
public import TopologyByExample.Theorems.Refinements
public import TopologyByExample.Theorems.CompactnessVariants

/-!
# Covering a space from its closed points

A refinement finite at a point covers that point's entire closure by the same finite
family. Thus a submetacompact space has compact point closures. In a T₀ space this
provides a closed point below every point, so one can test open covers on closed
points alone. The arguments also work with a small exceptional set.

Written with OpenAI Codex (GPT-6) under the direction of Evgenii Pavlov.
-/

open Set Topology Filter

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- A refinement finite at `x` covers the closure of `{x}` by those same finitely many members. -/
public theorem isCompact_closure_singleton_of_submetacompact [h : SubmetacompactSpace X]
    (x : X) : IsCompact (closure ({x} : Set X)) := by
  classical
  apply isCompact_of_finite_subcover
  intro ι U ho hc
  let K := closure ({x} : Set X)
  have hx : x ∈ K := subset_closure (mem_singleton x)
  have : Nonempty ι := by
    obtain ⟨i, _⟩ := mem_iUnion.mp (hc hx)
    exact ⟨i⟩
  let W : ι → Set X := fun i => U i ∪ Kᶜ
  have hw : ⋃₀ range W = univ := by
    rw [sUnion_range]
    refine eq_univ_of_forall fun y => ?_
    by_cases hy : y ∈ K
    · obtain ⟨i, hi⟩ := mem_iUnion.mp (hc hy)
      exact mem_iUnion.mpr ⟨i, Or.inl hi⟩
    · exact mem_iUnion.mpr ⟨Classical.arbitrary ι, Or.inr hy⟩
  obtain ⟨V, hv, hf⟩ := h.refineCover (range W)
    (forall_mem_range.mpr fun i => (ho i).union isClosed_closure.isOpen_compl) hw
  obtain ⟨n, hn⟩ := hf x
  have hp : ∀ v ∈ V n, ∃ i, v ⊆ W i := by
    intro v hV
    obtain ⟨_, ⟨i, rfl⟩, hi⟩ := (hv n).refines v hV
    exact ⟨i, hi⟩
  choose! f hfr using hp
  refine ⟨hn.toFinset.image f, fun y hy => ?_⟩
  obtain ⟨v, hvn, hyv⟩ := Refinements.member (hv n).cover y
  have hxv := (specializes_iff_mem_closure.mpr hy).mem_open ((hv n).isOpen v hvn) hyv
  exact mem_iUnion₂.mpr ⟨f v, Finset.mem_image_of_mem f (hn.mem_toFinset.mpr ⟨hvn, hxv⟩),
    (hfr v hvn hyv).resolve_right (fun hny => hny hy)⟩

/-- In a T₀ space, a compact point closure contains an ambient closed point. -/
public theorem closedPoint_of_compact_closure_singleton [T0Space X] (x : X)
    (h : IsCompact (closure ({x} : Set X))) :
    ∃ y ∈ closure ({x} : Set X), IsClosed ({y} : Set X) := by
  let K := closure ({x} : Set X)
  have : CompactSpace K := isCompact_iff_compactSpace.mp h
  have : Nonempty K := ⟨⟨x, subset_closure (mem_singleton x)⟩⟩
  obtain ⟨y, hy⟩ := (hasClosedPoint_of_compactSpace_t0Space (X := K)).exists_isClosed
  refine ⟨y, y.property, ?_⟩
  have hK : IsClosed K := isClosed_closure
  simpa only [image_singleton] using hK.isClosedMap_subtypeVal _ hy

/-- Every nonempty T₀ submetacompact space has a closed point. -/
public theorem hasClosedPoint_of_t0_submetacompact [T0Space X] [SubmetacompactSpace X]
    (hne : ¬ IsEmpty X) : HasClosedPoint X := by
  obtain ⟨x⟩ := not_isEmpty_iff.mp hne
  obtain ⟨y, _, hy⟩ := closedPoint_of_compact_closure_singleton x
    (isCompact_closure_singleton_of_submetacompact x)
  exact ⟨y, hy⟩

/-- If every point specialises to a closed point or a point of a fixed finite set,
limit point compactness implies countable compactness. -/
public theorem countablyCompact_of_limitPointCompact_closedPoints
    {E : Set X} (he : E.Finite)
    (hc : ∀ x : X, ∃ y ∈ closure ({x} : Set X), IsClosed ({y} : Set X) ∨ y ∈ E)
    (hl : ∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s)) : CountablyCompactSpace X := by
  classical
  refine ⟨isCountablyCompact_iff_countable_open_cover.mpr fun U ho hu => ?_⟩
  obtain ⟨t, ht⟩ := he.isCompact.elim_finite_subcover U ho ((subset_univ E).trans hu)
  by_contra h
  have hex (n : ℕ) : ∃ y : X, IsClosed ({y} : Set X) ∧ ∀ i < n, y ∉ U i := by
    have hn : ¬univ ⊆ ⋃ i ∈ t ∪ Finset.range n, U i := fun hsub => h ⟨_, hsub⟩
    obtain ⟨x, _, hx⟩ := not_subset.mp hn
    obtain ⟨y, hy, hye⟩ := hc x
    have hmiss (i) (hi : i ∈ t ∪ Finset.range n) (hyi : y ∈ U i) : False :=
      hx (mem_iUnion₂.mpr ⟨i, hi, (specializes_iff_mem_closure.mpr hy).mem_open (ho i) hyi⟩)
    refine ⟨y, hye.resolve_right ?_, fun i hi => hmiss i (Finset.mem_union_right _ ?_)⟩
    · intro hyE
      obtain ⟨i, hi, hyi⟩ := mem_iUnion₂.mp (ht hyE)
      exact hmiss i (Finset.mem_union_left _ hi) hyi
    · exact Finset.mem_range.mpr hi
  choose y hy hmiss using hex
  have hinf : (range y).Infinite := by
    intro hfin
    obtain ⟨s, hs⟩ := hfin.isCompact.elim_finite_subcover U ho ((subset_univ _).trans hu)
    obtain ⟨i, hi, hyi⟩ := mem_iUnion₂.mp (hs (mem_range_self (s.sup id + 1)))
    exact hmiss _ i (Nat.lt_succ_of_le (Finset.le_sup (f := id) hi)) hyi
  obtain ⟨x, hx⟩ := hl _ hinf
  obtain ⟨k, hk⟩ := mem_iUnion.mp (hu (mem_univ x))
  let B := ⋃ n ∈ Finset.range (k + 1), ({y n} : Set X) \ {x}
  have hb : IsClosed B := by
    refine isClosed_biUnion_finset fun n _ => ?_
    by_cases heq : y n = x
    · simp [heq]
    · rw [sdiff_eq_left.mpr (disjoint_singleton.mpr heq)]
      exact hy n
  have hxb : x ∉ B := by simp [B]
  obtain ⟨_, ⟨⟨hyU, hyB⟩, n, rfl⟩, hne⟩ := accPt_iff_nhds.mp hx _
    (((ho k).sdiff hb).mem_nhds ⟨hk, hxb⟩)
  have hnk : n ≤ k := le_of_not_gt fun hkn => hmiss n k hkn hyU
  exact hyB (mem_iUnion₂.mpr ⟨n, Finset.mem_range.mpr (Nat.lt_succ_of_le hnk), rfl, hne⟩)

/-- A limit point compact T₀ submetacompact space is compact. -/
public theorem compact_of_limitPointCompact_t0_submetacompact [T0Space X] [SubmetacompactSpace X]
    (hl : ∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s)) : CompactSpace X := by
  have : CountablyCompactSpace X :=
    countablyCompact_of_limitPointCompact_closedPoints finite_empty (fun x => by
      obtain ⟨y, hxy, hy⟩ := closedPoint_of_compact_closure_singleton x
        (isCompact_closure_singleton_of_submetacompact x)
      exact ⟨y, hxy, Or.inl hy⟩) hl
  exact compactSpace_of_submeta

/-- Closed points in any set `S` can be covered by stars of countably many points
of `S` whenever the space has countable extent. This uses the maximal-selector
argument of `HighLeverageImplications` restricted to closed points. -/
private theorem countable_closed_star_selector
    (hl : ∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s))
    {V : Set (Set X)} (hv : ∀ v ∈ V, IsOpen v) (hcv : ⋃₀ V = univ)
    (S : Set X) (hs : ∀ x ∈ S, IsClosed ({x} : Set X)) :
    ∃ C ⊆ S, C.Countable ∧ ∀ x ∈ S, ∃ v ∈ V, x ∈ v ∧ ∃ y ∈ C, y ∈ v := by
  let P : Set (Set X) := {A | A ⊆ S ∧ ∀ v ∈ V, (v ∩ A).Subsingleton}
  have hchain : ∀ c ⊆ P, IsChain (· ⊆ ·) c → ∃ ub ∈ P, ∀ a ∈ c, a ⊆ ub := by
    intro c hc hch
    refine ⟨⋃₀ c, ⟨sUnion_subset fun a ha => (hc ha).1, fun v hv' x hx y hy => ?_⟩,
      fun a ha => subset_sUnion_of_mem ha⟩
    rcases hx with ⟨hxv, a, ha, hxa⟩
    rcases hy with ⟨hyv, b, hb, hyb⟩
    rcases hch.total ha hb with hab | hba
    · exact (hc hb).2 v hv' ⟨hxv, hab hxa⟩ ⟨hyv, hyb⟩
    · exact (hc ha).2 v hv' ⟨hxv, hxa⟩ ⟨hyv, hba hyb⟩
  obtain ⟨C, hCP, hmax⟩ := zorn_subset P hchain
  refine ⟨C, hCP.1, ?_, ?_⟩
  · by_contra h
    obtain ⟨x, hx⟩ := hl C h
    obtain ⟨v, hv', hxv⟩ := Refinements.member hcv x
    obtain ⟨y, ⟨hyv, hyC⟩, hyx⟩ := accPt_iff_nhds.mp hx v ((hv v hv').mem_nhds hxv)
    have hvo := (hv v hv').sdiff (hs y (hCP.1 hyC))
    obtain ⟨z, ⟨⟨hzv, hzy⟩, hzC⟩, _⟩ :=
      accPt_iff_nhds.mp hx _ (hvo.mem_nhds ⟨hxv, hyx.symm⟩)
    exact hzy (hCP.2 v hv' ⟨hzv, hzC⟩ ⟨hyv, hyC⟩)
  · intro x hx
    by_contra h
    have hi : insert x C ∈ P := by
      refine ⟨insert_subset hx hCP.1, fun v hv' a ha b hb => ?_⟩
      rcases ha with ⟨hav, rfl | haC⟩ <;> rcases hb with ⟨hbv, rfl | hbC⟩
      · rfl
      · exact (h ⟨v, hv', hav, b, hbC, hbv⟩).elim
      · exact (h ⟨v, hv', hbv, a, haC, hav⟩).elim
      · exact hCP.2 v hv' ⟨hav, haC⟩ ⟨hbv, hbC⟩
    obtain ⟨v, hv', hxv⟩ := Refinements.member hcv x
    exact h ⟨v, hv', hxv, x, hmax hi (subset_insert x C) (mem_insert x C), hxv⟩

/-- The closed point criterion for a space admitting refinements of point-countable
order at some stage depending on the point. -/
public theorem lindelof_of_countableStages_countableExtent_closedPoints
    (h : CoverRefinable X fun V => ∀ x, ∃ n, {v ∈ V n | x ∈ v}.Countable)
    {E : Set X} (he : E.Countable)
    (hc : ∀ x : X, ∃ y ∈ closure ({x} : Set X), IsClosed ({y} : Set X) ∨ y ∈ E)
    (hl : ∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) : LindelofSpace X := by
  refine ⟨isLindelof_of_countable_subcover fun U ho hu => ?_⟩
  choose e heU using fun x => mem_iUnion.mp (hu (mem_univ x))
  obtain ⟨V, hv, hf⟩ := h.refineCover (range U) (forall_mem_range.mpr ho)
    (by rw [sUnion_range]; exact univ_subset_iff.mp hu)
  let S (n : ℕ) := {x : X | IsClosed ({x} : Set X) ∧ {v ∈ V n | x ∈ v}.Countable}
  choose C hcS hcnt hstar using fun n => countable_closed_star_selector hl
    (hv n).isOpen (hv n).cover (S n) (fun _ hx => hx.1)
  let W := ⋃ n : ℕ, ⋃ c ∈ C n, {v ∈ V n | c ∈ v}
  have hW : W.Countable := countable_iUnion fun n =>
    (hcnt n).biUnion fun _ hcn => (hcS n hcn).2
  have : Countable W := hW.to_subtype
  have hpick : ∀ w : W, ∃ i, w.val ⊆ U i := by
    intro w
    obtain ⟨n, hn⟩ := mem_iUnion.mp w.property
    obtain ⟨_, _, hw, _⟩ := mem_iUnion₂.mp hn
    obtain ⟨_, ⟨i, rfl⟩, hi⟩ := (hv n).refines _ hw
    exact ⟨i, hi⟩
  choose f hfU using hpick
  refine ⟨range f ∪ e '' E, (countable_range _).union (he.image e), fun x _ => ?_⟩
  obtain ⟨y, hy, hyc | hyE⟩ := hc x
  · obtain ⟨n, hn⟩ := hf y
    obtain ⟨v, hvn, hyv, c, hcn, hcv⟩ := hstar n y ⟨hyc, hn⟩
    have hw : v ∈ W := mem_iUnion.mpr ⟨n, mem_iUnion₂.mpr ⟨c, hcn, hvn, hcv⟩⟩
    let w : W := ⟨v, hw⟩
    exact mem_iUnion₂.mpr ⟨f w, Or.inl (mem_range_self w),
      (specializes_iff_mem_closure.mpr hy).mem_open (ho _) (hfU w hyv)⟩
  · exact mem_iUnion₂.mpr ⟨e y, Or.inr (mem_image_of_mem e hyE),
      (specializes_iff_mem_closure.mpr hy).mem_open (ho _) (heU y)⟩

/-- A submetacompact space of countable extent is Lindelöf when every point
specialises to a closed point or to a point of a fixed countable set. -/
public theorem lindelof_of_submetacompact_countableExtent_closedPoints
    [h : SubmetacompactSpace X] {E : Set X} (he : E.Countable)
    (hc : ∀ x : X, ∃ y ∈ closure ({x} : Set X), IsClosed ({y} : Set X) ∨ y ∈ E)
    (hl : ∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) : LindelofSpace X := by
  refine lindelof_of_countableStages_countableExtent_closedPoints ?_ he hc hl
  constructor
  intro U ho hu
  obtain ⟨V, hv, hp⟩ := h.refineCover U ho hu
  refine ⟨V, hv, fun x => ?_⟩
  obtain ⟨n, hn⟩ := hp x
  exact ⟨n, hn.countable⟩

/-- A T₀ submetacompact space of countable extent is Lindelöf. -/
public theorem lindelof_of_submetacompact_countableExtent_t0
    [T0Space X] [SubmetacompactSpace X]
    (hl : ∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) : LindelofSpace X :=
  lindelof_of_submetacompact_countableExtent_closedPoints countable_empty (fun x => by
    obtain ⟨y, hxy, hy⟩ := closedPoint_of_compact_closure_singleton x
      (isCompact_closure_singleton_of_submetacompact x)
    exact ⟨y, hxy, Or.inl hy⟩) hl

/-- Every point closure in a locally relatively compact space is compact. -/
public theorem isCompact_closure_singleton_of_locallyRelativelyCompact
    [LocallyRelativelyCompactSpace X] (x : X) : IsCompact (closure ({x} : Set X)) := by
  obtain ⟨U, _, hx, hU⟩ := LocallyRelativelyCompactSpace.exists_isOpen_isCompact_closure x
  exact hU.of_isClosed_subset isClosed_closure (closure_mono (singleton_subset_iff.mpr hx))

/-- A locally relatively compact T₀ space that is limit point compact is countably compact. -/
public theorem countablyCompact_of_limitPointCompact_t0_locallyRelativelyCompact
    [T0Space X] [LocallyRelativelyCompactSpace X]
    (hl : ∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s)) : CountablyCompactSpace X :=
  countablyCompact_of_limitPointCompact_closedPoints finite_empty (fun x => by
    obtain ⟨y, hxy, hy⟩ := closedPoint_of_compact_closure_singleton x
      (isCompact_closure_singleton_of_locallyRelativelyCompact x)
    exact ⟨y, hxy, Or.inl hy⟩) hl

end TopologyByExample
