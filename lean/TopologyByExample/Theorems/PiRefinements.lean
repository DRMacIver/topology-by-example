/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.SetTheory.Cardinal.Order
public import TopologyByExample.Theorems.CountablyMetacompactProducts
public import TopologyByExample.Theorems.Door
public import TopologyByExample.Theorems.FullNormality
public import TopologyByExample.Theorems.GenericPoints
public import TopologyByExample.Theorems.Refinements
public import TopologyByExample.Theorems.WeaklyLindelof

/-!
# Countability and pointwise properties of refinements

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Topology TopologicalSpace Set Filter

namespace TopologyByExample.Refinements

variable {X : Type*} [TopologicalSpace X]

/-- Keep the stars of each closed set at the first finitely many levels. -/
theorem countablyMetacompact_of_submeta [h : SubmetacompactSpace X] :
    CountablyMetacompactSpace X := by
  apply countablyMetacompactSpace_of_open_envelopes
  intro F hc ha he
  have cov : ⋃₀ range (fun n ↦ (F n)ᶜ) = univ := by
    rw [sUnion_range, ← compl_iInter, he, compl_empty]
  obtain ⟨V, hv, hf⟩ := h.refineCover _ (forall_mem_range.mpr fun n ↦ (hc n).isOpen_compl) cov
  let G (n : ℕ) := ⋂ k ∈ Finset.Iic n, ⋃₀ {v ∈ V k | (v ∩ F n).Nonempty}
  refine ⟨G, fun n ↦ isOpen_biInter_finset fun k _ ↦ isOpen_sUnion fun _ hu ↦
    (hv k).isOpen _ hu.1, ?_, eq_empty_of_forall_notMem fun x hx ↦ ?_⟩
  · intro n x hx
    refine mem_iInter₂.mpr fun k _ ↦ ?_
    obtain ⟨v, hm, hxm⟩ := member (hv k).cover x
    exact mem_sUnion.mpr ⟨v, ⟨hm, x, hxm, hx⟩, hxm⟩
  obtain ⟨k, hk⟩ := hf x
  have ev : ∀ᶠ n in atTop, ∀ v ∈ {v ∈ V k | x ∈ v}, ¬(v ∩ F n).Nonempty := by
    refine (eventually_all_finite hk).mpr fun v hm ↦ ?_
    obtain ⟨_, ⟨i, rfl⟩, hs⟩ := (hv k).refines v hm.1
    filter_upwards [eventually_ge_atTop i] with n hn
    exact fun ⟨_, hy, hz⟩ ↦ hs hy (ha hn hz)
  obtain ⟨n, hn, hkn⟩ := (ev.and (eventually_ge_atTop k)).exists
  obtain ⟨v, ⟨hm, hne⟩, hy⟩ := mem_sUnion.mp
    (mem_iInter₂.mp (mem_iInter.mp hx n) k (Finset.mem_Iic.mpr hkn))
  exact hn v ⟨hm, hy⟩ hne

private theorem lindelof_of_refinements
    (h : ∀ U : Set (Set X), (∀ u ∈ U, IsOpen u) → ⋃₀ U = univ →
      ∃ V, OpenRefinement U V ∧ {v ∈ V | v.Nonempty}.Countable) : LindelofSpace X := by
  refine ⟨isLindelof_of_countable_subcover fun U ho hc ↦ ?_⟩
  obtain ⟨V, hv, hn⟩ := h (range U) (forall_mem_range.mpr ho)
    (by rw [sUnion_range]; exact univ_subset_iff.mp hc)
  let W := {v ∈ V | v.Nonempty}
  have := hn.to_subtype
  have hs (v : W) : ∃ i, v.val ⊆ U i := by
    obtain ⟨_, ⟨i, rfl⟩, hi⟩ := hv.refines v.val v.property.1
    exact ⟨i, hi⟩
  choose f hf using hs
  refine ⟨range f, countable_range _, fun x _ ↦ ?_⟩
  obtain ⟨v, hm, hx⟩ := member hv.cover x
  let w : W := ⟨v, hm, x, hx⟩
  exact mem_iUnion₂.mpr ⟨_, mem_range_self w, hf w hx⟩

/-- Each member of a point-countable open refinement meets the dense set if nonempty. -/
theorem lindelof_of_meta_separable [h : MetaLindelofSpace X] [SeparableSpace X] :
    LindelofSpace X := by
  apply lindelof_of_refinements
  intro U ho hc
  obtain ⟨V, hv, hp⟩ := h.refineCover U ho hc
  obtain ⟨D, hd, hD⟩ := exists_countable_dense X
  refine ⟨V 0, hv 0, (hd.biUnion fun x _ ↦ hp x).mono fun v hm ↦ ?_⟩
  obtain ⟨x, hx, hxD⟩ := hD.inter_open_nonempty v ((hv 0).isOpen v hm.1) hm.2
  exact mem_iUnion₂.mpr ⟨x, hxD, hm.1, hx⟩

/-- Cover by witnesses to local countability and select a countable family with dense union. -/
theorem lindelof_of_para_weak [h : ParaLindelofSpace X] [WeaklyLindelofSpace X] :
    LindelofSpace X := by
  apply lindelof_of_refinements
  intro U ho hc
  obtain ⟨V, hv, hp⟩ := h.refineCover U ho hc
  choose W hw hcount using hp
  obtain ⟨D, hd, hD⟩ := WeaklyLindelofSpace.elim (fun x ↦ interior (W x))
    (fun _ ↦ isOpen_interior) (fun x ↦ ⟨x, mem_interior_iff_mem_nhds.mpr (hw x)⟩)
  refine ⟨V 0, hv 0, (hd.biUnion fun x _ ↦ hcount x).mono fun v hm ↦ ?_⟩
  obtain ⟨y, hy, hyD⟩ := hD.inter_open_nonempty v ((hv 0).isOpen v hm.1) hm.2
  obtain ⟨x, hx, hyx⟩ := mem_iUnion₂.mp hyD
  exact mem_iUnion₂.mpr ⟨x, hx, hm.1, y, hy, interior_subset hyx⟩

/-- Give each point a stage and remove its closure from all but one member. -/
theorem subpara_of_countable_r0 [Countable X] [R0Space X] : SubparacompactSpace X := by
  constructor
  intro U ho hc
  rcases isEmpty_or_nonempty X with he | hn
  · exact ⟨fun _ ↦ U, fun _ ↦ ⟨ho, hc, fun v hv ↦ ⟨v, hv, subset_rfl⟩⟩,
      fun x ↦ isEmptyElim x⟩
  obtain ⟨f, hf⟩ := exists_surjective_nat X
  choose u hu hx using member hc
  let V (x : X) := insert (u x) ((fun v ↦ v \ closure {x}) '' U)
  refine ⟨fun n ↦ V (f n), fun n ↦ ⟨?_, ?_, ?_⟩, ?_⟩
  · rintro _ (rfl | ⟨v, hv, rfl⟩)
    · exact ho _ (hu _)
    · exact (ho _ hv).sdiff isClosed_closure
  · refine eq_univ_of_forall fun y ↦ mem_sUnion.mpr ?_
    by_cases hy : y ∈ closure {f n}
    · exact ⟨_, Or.inl rfl, (specializes_iff_mem_closure.mpr hy).symm.mem_open
        (ho _ (hu _)) (hx _)⟩
    · exact ⟨_, Or.inr ⟨_, hu y, rfl⟩, hx y, hy⟩
  · rintro _ (rfl | ⟨v, hv, rfl⟩)
    · exact ⟨_, hu _, subset_rfl⟩
    · exact ⟨v, hv, sdiff_subset⟩
  · intro x
    obtain ⟨n, rfl⟩ := hf x
    have eq {v : Set X} (hm : v ∈ V (f n)) (hy : f n ∈ v) : v = u (f n) := by
      rcases hm with e | ⟨w, -, rfl⟩
      · exact e
      · exact (hy.2 (subset_closure rfl)).elim
    exact ⟨n, fun _ ha _ hb ↦ (eq ha.1 ha.2).trans (eq hb.1 hb.2).symm⟩

/-- The stage of order one at a point covers its entire closure with a single member. -/
private theorem closure_in_member [h : SubparacompactSpace X] {U : Set (Set X)}
    (ho : ∀ u ∈ U, IsOpen u) (hc : ⋃₀ U = univ) (x : X) :
    ∃ u ∈ U, ∀ y, x ⤳ y → y ∈ u := by
  obtain ⟨V, hv, hp⟩ := h.refineCover U ho hc
  obtain ⟨n, hn⟩ := hp x
  obtain ⟨v, hm, hx⟩ := member (hv n).cover x
  obtain ⟨u, hu, hs⟩ := (hv n).refines v hm
  refine ⟨u, hu, fun y hy ↦ hs ?_⟩
  obtain ⟨w, hw, hyw⟩ := member (hv n).cover y
  have he : w = v := hn ⟨hw, hy.mem_open ((hv n).isOpen _ hw) hyw⟩ ⟨hm, hx⟩
  exact he ▸ hyw

/-- A generic point would force a cover member equal to the whole space. -/
theorem not_subpara_of_generic_no_focal [h : HasGenericPoint X] (hn : ¬HasFocalPoint X) :
    ¬SubparacompactSpace X := by
  intro hs
  obtain ⟨p, hp⟩ := h.out
  have hcov : ⋃₀ range (fun x : X ↦ (closure {x})ᶜ) = univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    by_contra hx
    exact hn ⟨x, fun y ↦ specializes_iff_mem_closure.mpr (by_contra fun hy ↦
      hx (mem_sUnion.mpr ⟨_, mem_range_self y, hy⟩))⟩
  obtain ⟨_, ⟨x, rfl⟩, hx⟩ := closure_in_member
    (forall_mem_range.mpr fun _ ↦ isClosed_closure.isOpen_compl) hcov p
  exact hx x (hp x) (subset_closure rfl)

/-- Common specialization is transitive when each point closure has a focal point. -/
theorem ultraconnected_of_alexandrov_subpara [AlexandrovDiscrete X] [PreconnectedSpace X]
    [SubparacompactSpace X] : UltraconnectedSpace X := by
  have key (x : X) : ∃ z, ∀ y : X, x ⤳ y → y ⤳ z := by
    have cov : ⋃₀ range (fun a : X ↦ nhdsKer {a}) = univ :=
      eq_univ_of_forall fun a ↦ mem_sUnion.mpr ⟨_, mem_range_self a, subset_nhdsKer rfl⟩
    obtain ⟨_, ⟨z, rfl⟩, hz⟩ := closure_in_member
      (forall_mem_range.mpr fun _ ↦ isOpen_nhdsKer) cov x
    exact ⟨z, fun y hy ↦ mem_nhdsKer_singleton.mp (hz y hy)⟩
  refine ultraconnectedSpace_iff_exists_specializes.mpr fun a b ↦ ?_
  let S := {x : X | ∃ p, a ⤳ p ∧ x ⤳ p}
  have ho : IsOpen S := by
    apply isOpen_iff_forall_specializes.mpr
    rintro x y hxy ⟨p, hp, hy⟩
    exact ⟨p, hp, hxy.trans hy⟩
  have hc : IsClosed S := by
    rw [← isOpen_compl_iff]
    apply isOpen_iff_forall_specializes.mpr
    rintro x y hxy hy ⟨p, hp, hx⟩
    obtain ⟨z, hz⟩ := key x
    exact hy ⟨z, hp.trans (hz p hx), hz y hxy⟩
  have he := IsClopen.eq_univ ⟨hc, ho⟩ ⟨a, a, specializes_refl _, specializes_refl _⟩
  exact show b ∈ S from he.symm ▸ mem_univ b

/-- Countably many pairs of cofinite neighbourhoods have a common point on an
uncountable set, preventing a subparacompact refinement. -/
theorem countable_of_cofinite_subpara [HasCofiniteTopology X] [h : SubparacompactSpace X] :
    Countable X := by
  by_contra hn
  have : Uncountable X := not_countable_iff.mp hn
  have := HasCofiniteTopology.t1 (X := X)
  obtain ⟨p, q, hpq⟩ := exists_pair_ne X
  apply not_subpara_of_common_point hpq _ h
  intro A B ha hb
  have cofinite {x : X} {U : Set X} (hu : U ∈ 𝓝 x) : Uᶜ.Finite :=
    ((HasCofiniteTopology.out _).mp isOpen_interior
      ⟨x, mem_interior_iff_mem_nhds.mpr hu⟩).subset (compl_subset_compl.mpr interior_subset)
  have hc : (⋃ n, ((A n)ᶜ ∪ (B n)ᶜ)).Countable :=
    countable_iUnion fun n ↦ ((cofinite (ha n)).union (cofinite (hb n))).countable
  obtain ⟨x, -, hx⟩ := not_subset.mp (fun h ↦ not_countable_univ (hc.mono h))
  exact ⟨x, fun n ↦ ⟨by_contra fun h ↦ hx (mem_iUnion.mpr ⟨n, Or.inl h⟩),
    by_contra fun h ↦ hx (mem_iUnion.mpr ⟨n, Or.inr h⟩)⟩⟩

/-- Repeated point-star refinement gives symmetric stars whose two-step paths shrink. -/
private theorem shrinking_stars [FullyT4Space X] {U : Set (Set X)}
    (ho : ∀ u ∈ U, IsOpen u) (hc : ⋃₀ U = univ) :
    ∃ B : ℕ → X → Set X, (∀ n x, IsOpen (B n x)) ∧ (∀ n x, x ∈ B n x) ∧
      (∀ n x y, x ∈ B n y → y ∈ B n x) ∧
      (∀ n x y, x ∈ B (n + 1) y → B (n + 1) y ⊆ B n x) ∧
      ∀ x, ∃ u ∈ U, B 1 x ⊆ u := by
  let C := {V : Set (Set X) // (∀ v ∈ V, IsOpen v) ∧ ⋃₀ V = univ}
  have step (V : C) : ∃ W : C, ∀ x : X, ∃ u ∈ V.val,
      ∀ w ∈ W.val, x ∈ w → w ⊆ u := by
    obtain ⟨W, hw, he, hs⟩ := FullyT4Space.pointStar_refinement V.val V.property.1 V.property.2
    exact ⟨⟨W, hw, he⟩, hs⟩
  choose f hf using step
  let V : ℕ → C := Nat.rec ⟨U, ho, hc⟩ (fun _ v ↦ f v)
  let B (n : ℕ) (x : X) := ⋃₀ {v ∈ (V n).val | x ∈ v}
  have hs (n : ℕ) (x : X) : ∃ u ∈ (V n).val, B (n + 1) x ⊆ u := by
    obtain ⟨u, hu, hsub⟩ := hf (V n) x
    exact ⟨u, hu, sUnion_subset fun w hw ↦ hsub w hw.1 hw.2⟩
  refine ⟨B, fun n x ↦ isOpen_sUnion fun v hv ↦ (V n).property.1 v hv.1, ?_, ?_, ?_, hs 0⟩
  · intro n x
    obtain ⟨u, hu, hx⟩ := member (V n).property.2 x
    exact mem_sUnion.mpr ⟨u, ⟨hu, hx⟩, hx⟩
  · rintro n x y ⟨u, ⟨hu, hy⟩, hx⟩
    exact mem_sUnion.mpr ⟨u, ⟨hu, hx⟩, hy⟩
  · intro n x y hx
    obtain ⟨u, hu, hy⟩ := hs n y
    exact hy.trans (subset_sUnion_of_mem ⟨hu, hy hx⟩)

/-- Group small stars according to the first cover member containing the preceding star. -/
theorem subpara_of_fully_t4 [FullyT4Space X] : SubparacompactSpace X := by
  constructor
  intro U ho hc
  obtain ⟨B, hb, hr, hs, ht, hu⟩ := shrinking_stars ho hc
  obtain ⟨horder, hwf⟩ := exists_wellFoundedLT U
  let := horder
  let := horder.toPartialOrder
  let := horder.toPreorder
  let := horder.toLT
  let := horder.toLE
  let := hwf
  have hmono (n : ℕ) (x : X) : B (n + 1) x ⊆ B n x := ht n x x (hr _ _)
  have hsub (n : ℕ) (x : X) : B (n + 1) x ⊆ B 1 x := by
    induction n with
    | zero => exact subset_rfl
    | succ n ih => exact (hmono _ _).trans ih
  have labels (n : ℕ) (x : X) : ∃ i : U, B (n + 1) x ⊆ i.val ∧
      ∀ j : U, B (n + 1) x ⊆ j.val → ¬j < i := by
    obtain ⟨u, h, h'⟩ := hu x
    exact wellFounded_lt.has_min {i : U | B (n + 1) x ⊆ i.val}
      ⟨⟨u, h⟩, (hsub n x).trans h'⟩
  choose label hl hmin using labels
  let W (n : ℕ) (i : U) := ⋃ y ∈ {y | label n y = i}, B (n + 2) y
  refine ⟨fun n ↦ range (W n), fun n ↦ ⟨?_, ?_, ?_⟩, ?_⟩
  · rintro _ ⟨i, rfl⟩
    exact isOpen_biUnion fun y _ ↦ hb _ _
  · exact eq_univ_of_forall fun x ↦ mem_sUnion.mpr
      ⟨_, mem_range_self (label n x), mem_iUnion₂.mpr ⟨x, rfl, hr _ _⟩⟩
  · rintro _ ⟨i, rfl⟩
    refine ⟨_, i.property, iUnion₂_subset fun y hy ↦ ?_⟩
    change label n y = i at hy
    rw [← hy]
    exact (hmono _ _).trans (hl n y)
  · intro x
    obtain ⟨u, h, h'⟩ := hu x
    obtain ⟨i, ⟨n, hn⟩, hi⟩ := wellFounded_lt.has_min {i : U | ∃ n, B n x ⊆ i.val}
      ⟨⟨u, h⟩, 1, h'⟩
    have eq {v : Set X} (hv : v ∈ range (W n)) (hx : x ∈ v) : v = W n i := by
      obtain ⟨j, rfl⟩ := hv
      obtain ⟨y, hy, hxy⟩ := mem_iUnion₂.mp hx
      change label n y = j at hy
      have hleft := (ht (n + 1) y x (hs _ _ _ hxy)).trans (hl n y)
      have hright := (ht n x y (hmono _ _ hxy)).trans hn
      exact congrArg (W n) (hy.symm.trans (le_antisymm
        (le_of_not_gt (hmin n y i hright)) (le_of_not_gt (hi _ ⟨_, hleft⟩))))
    exact ⟨n, fun _ ha _ hb ↦ (eq ha.1 ha.2).trans (eq hb.1 hb.2).symm⟩

end TopologyByExample.Refinements
