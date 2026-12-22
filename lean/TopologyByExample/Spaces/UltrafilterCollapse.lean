/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FilterExtension
public import TopologyByExample.Theorems.ClosedRetracts
public import Mathlib.Order.Filter.Ultrafilter.Basic
import Mathlib.Data.Set.Card.Arithmetic

/-!
# Two sequences with an ultrafilter point

The space consists of two sequences of isolated points and two further points. The first sequence
converges to `q` and the second to `p`. The neighbourhoods of `p` also contain, from the first
sequence, a member of a fixed free ultrafilter. The space is compact, coherent and semiregular, and
collapsing `p` and its sequence to `q` is a retraction onto a set that is not closed.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.UltrafilterCollapse

/-- The traces of the neighbourhoods of the two limit points on the two sequences. The index `false`
is the limit `q` of the first sequence, and `true` is the point `p`. -/
noncomputable def traces : Bool → Filter (ℕ ⊕ ℕ)
  | false => map Sum.inl cofinite
  | true => map Sum.inl (hyperfilter ℕ : Filter ℕ) ⊔ map Sum.inr cofinite

/-- Two sequences and two limit points. -/
abbrev Space := FilterExtension traces

open FilterExtension

theorem mem_false {G : Set (ℕ ⊕ ℕ)} : G ∈ traces false ↔ Sum.inl ⁻¹' G ∈ cofinite := Iff.rfl

theorem mem_true {G : Set (ℕ ⊕ ℕ)} : G ∈ traces true ↔
    Sum.inl ⁻¹' G ∈ (hyperfilter ℕ : Filter ℕ) ∧ Sum.inr ⁻¹' G ∈ cofinite := Iff.rfl

theorem traces_le (j : Bool) : traces j ≤ cofinite := by
  have h₁ : map (Sum.inl : ℕ → ℕ ⊕ ℕ) cofinite ≤ cofinite :=
    Sum.inl_injective.tendsto_cofinite
  have h₂ : map (Sum.inr : ℕ → ℕ ⊕ ℕ) cofinite ≤ cofinite :=
    Sum.inr_injective.tendsto_cofinite
  cases j with
  | false => exact h₁
  | true => exact sup_le ((map_mono hyperfilter_le_cofinite).trans h₁) h₂

instance (j : Bool) : (traces j).NeBot := by
  cases j <;> (unfold traces; infer_instance)

instance t1Space : T1Space Space := FilterExtension.t1Space traces_le

/-- Every infinite set has an infinite part outside some member of the ultrafilter. -/
theorem exists_infinite_sdiff {E : Set ℕ} (hE : E.Infinite) :
    ∃ G ∈ (hyperfilter ℕ : Filter ℕ), (E \ G).Infinite := by
  obtain ⟨A, B, rfl, hd, hc⟩ := Set.Infinite.exists_union_disjoint_cardinal_eq_of_infinite hE
  have hi : A.Infinite ∧ B.Infinite := by
    have h : A.Finite ↔ B.Finite := by
      rw [← Cardinal.lt_aleph0_iff_set_finite, hc, Cardinal.lt_aleph0_iff_set_finite]
    rcases infinite_union.mp hE with hA | hB
    · exact ⟨hA, fun hB ↦ hA (h.mpr hB)⟩
    · exact ⟨fun hA ↦ hB (h.mp hA), hB⟩
  rcases (hyperfilter ℕ).mem_or_compl_mem A with hA | hA
  · exact ⟨A, hA, hi.2.mono fun x hx ↦ ⟨.inr hx, disjoint_right.mp hd hx⟩⟩
  · exact ⟨Aᶜ, hA, hi.1.mono fun x hx ↦ ⟨.inl hx, not_not_intro hx⟩⟩

theorem semiregularSpace : SemiregularSpace Space := by
  refine FilterExtension.semiregularSpace traces_le (fun _ ↦ inferInstance) fun j G hG ↦ ?_
  cases j with
  | false =>
    refine ⟨G ∩ range Sum.inl, inter_mem hG (mem_false.mpr (by simp)), inter_subset_left, ?_⟩
    rintro (_ | _) hi h
    · exact hi rfl
    · have := (mem_true.mp h).2
      simp at this
  | true =>
    obtain ⟨H, hH, hi⟩ := exists_infinite_sdiff (infinite_univ (α := ℕ))
    refine ⟨G ∩ (Sum.inl '' Hᶜ)ᶜ, inter_mem hG (mem_true.mpr ⟨?_, ?_⟩), inter_subset_left, ?_⟩
    · simpa [preimage_image_eq _ Sum.inl_injective] using hH
    · simp
    · rintro (_ | _) hi' h
      · refine hi (Set.Finite.subset (mem_cofinite.mp (mem_false.mp h)) fun x hx hx' ↦ ?_)
        exact hx'.2 ⟨x, hx.2, rfl⟩
      · exact hi' rfl

theorem isolatedLayer : IsolatedLayer (range (base : ℕ ⊕ ℕ → Space)) := by
  refine FilterExtension.isolatedLayer fun E hE ↦ ?_
  by_cases h : (Sum.inl ⁻¹' E).Infinite
  · obtain ⟨H, hH, hi⟩ := exists_infinite_sdiff h
    refine ⟨Sum.inl '' (Sum.inl ⁻¹' E \ H), image_subset_iff.mpr sdiff_subset,
      hi.image Sum.inl_injective.injOn, false, fun G hG ↦ ?_, ?_⟩
    · refine (Set.Finite.image Sum.inl (mem_cofinite.mp (mem_false.mp hG))).subset ?_
      rintro _ ⟨⟨n, _, rfl⟩, hn⟩
      exact ⟨n, hn, rfl⟩
    · rintro (_ | _) hj
      · exact (hj rfl).elim
      · refine mem_true.mpr ⟨mem_of_superset hH fun n hn ↦ ?_, by simp⟩
        rintro ⟨m, hm, he⟩
        exact hm.2 (Sum.inl_injective he ▸ hn)
  · have hr : (Sum.inr ⁻¹' E).Infinite := fun hr ↦ hE <| by
      refine (((not_infinite.mp h).image Sum.inl).union (hr.image Sum.inr)).subset ?_
      rintro (n | n) hn
      · exact .inl ⟨n, hn, rfl⟩
      · exact .inr ⟨n, hn, rfl⟩
    refine ⟨Sum.inr '' (Sum.inr ⁻¹' E), image_preimage_subset _ _,
      hr.image Sum.inr_injective.injOn, true, fun G hG ↦ ?_, ?_⟩
    · refine (Set.Finite.image Sum.inr (mem_cofinite.mp (mem_true.mp hG).2)).subset ?_
      rintro _ ⟨⟨n, _, rfl⟩, hn⟩
      exact ⟨n, hn, rfl⟩
    · rintro (_ | _) hj
      · exact mem_false.mpr (by simp)
      · exact (hj rfl).elim

instance compactSpace : CompactSpace Space := isolatedLayer.compactSpace

theorem coherentSpace : CoherentSpace Space := isolatedLayer.coherentSpace

/-- The first sequence is in no compact set whose only limit point is `p`. -/
theorem no_limit (E : Set (ℕ ⊕ ℕ)) (h : E ⊆ range Sum.inl) (hE : E.Infinite) :
    ∃ G ∈ traces true, (E \ G).Infinite := by
  obtain ⟨S, rfl⟩ := subset_range_iff_exists_image_eq.mp h
  obtain ⟨H, hH, hi⟩ := exists_infinite_sdiff hE.of_image
  refine ⟨(Sum.inl '' (S \ H))ᶜ, mem_true.mpr ⟨mem_of_superset hH fun n hn ↦ ?_, by simp⟩,
    (hi.image Sum.inl_injective.injOn).mono fun x hx ↦
      ⟨image_mono sdiff_subset hx, not_not_intro hx⟩⟩
  rintro ⟨m, hm, he⟩
  exact hm.2 (Sum.inl_injective he ▸ hn)

theorem compl_range_notMem : (range Sum.inl : Set (ℕ ⊕ ℕ))ᶜ ∉ traces true := fun h ↦ by
  have := (mem_true.mp h).1
  simp at this

theorem not_locallyCompactSpace : ¬LocallyCompactSpace Space :=
  FilterExtension.not_locallyCompactSpace (traces_le true) compl_range_notMem no_limit

theorem not_compactlyGeneratedSpace : ¬CompactlyGeneratedSpace Space :=
  FilterExtension.not_compactlyGeneratedSpace compl_range_notMem no_limit

theorem not_kcSpace : ¬KCSpace Space :=
  FilterExtension.not_kcSpace compl_range_notMem no_limit isolatedLayer

/-- Keep the first sequence and send all other points to its limit. -/
noncomputable def collapse : Space → Space
  | .inl (.inl n) => base (.inl n)
  | _ => pt false

theorem continuous_collapse : Continuous collapse := by
  refine continuous_def.mpr fun U hU ↦ isOpen_iff.mpr fun j hj ↦ ?_
  have h : Sum.inl ⁻¹' (base ⁻¹' U) ∈ cofinite := mem_false.mp (isOpen_iff.mp hU false hj)
  have h' : Sum.inr ⁻¹' (base ⁻¹' (collapse ⁻¹' U)) = (univ : Set ℕ) :=
    eq_univ_of_forall fun _ ↦ hj
  cases j with
  | false => exact mem_false.mpr h
  | true => exact mem_true.mpr ⟨hyperfilter_le_cofinite h, h' ▸ univ_mem⟩

theorem not_closedRetracts : ¬ClosedRetracts Space := by
  intro h
  have hc := h.out (range collapse) collapse continuous_collapse mem_range_self <| by
    rintro _ ⟨(n | n) | j, rfl⟩ <;> rfl
  have ht : pt true ∉ range collapse := by
    rintro ⟨(n | n) | j, h⟩
    · exact base_ne_pt _ _ h
    · exact Bool.false_ne_true (pt_injective h)
    · exact Bool.false_ne_true (pt_injective h)
  obtain ⟨n, hn⟩ := Filter.nonempty_of_mem (mem_true.mp (isClosed_iff.mp hc true ht)).1
  exact hn ⟨base (.inl n), rfl⟩

end TopologyByExample.UltrafilterCollapse
