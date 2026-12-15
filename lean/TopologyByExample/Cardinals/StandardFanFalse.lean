/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.StandardFanOrder
public import TopologyByExample.Cardinals.Basic
public import TopologyByExample.Spaces.OrdinalFan
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Column thresholds at the false apex

A neighbourhood contains a tail in every column of this colour. At a
limit rank, its thresholds must be bounded by the coherent function
on a final segment. Coherence extends this bound to the whole initial
segment with only finitely many exceptions. Conversely such thresholds
give an open neighbourhood by taking the indicated tails and the apex.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Cardinal Topology Order

namespace TopologyByExample.Cardinals.Standard.OrdinalFanOrder

open VaughanSpace OrdinalFan OmegaOne

/-- An apex and the column tails specified by a threshold. -/
def tails (g : Poset) : Set OrdinalFan :=
  {x | match x with
    | apex c => c = false
    | grid a n => ∃ h, g.val ⟨a, h⟩ ≤ n}

theorem tails_subset {g h : Poset} : tails h ⊆ tails g ↔ g ≤ h := by
  constructor
  · intro hs j
    obtain ⟨_, he⟩ := hs (show grid j.val (h.val j) ∈ tails h from ⟨j.property, le_rfl⟩)
    exact he
  · rintro hle (⟨a, n⟩ | ⟨c⟩) hx
    · obtain ⟨h, hn⟩ := hx
      exact ⟨h, (hle ⟨a, h⟩).trans hn⟩
    exact hx

theorem isOpen_tails (g : Poset) : IsOpen (tails g) := by
  apply isOpen_coinduced.mpr
  refine isOpen_iff_mem_nhds.mpr ?_
  rintro (⟨a, i⟩ | ⟨a, ha⟩ | ⟨μ, hμ, c⟩) hx
  · obtain ⟨h, _⟩ := (show grid a i ∈ tails g from hx)
    refine (hasBasis_nhds _).mem_of_superset (isIndex_bot _ 0) ?_
    rw [basic_pt_of_not_isSuccLimit h.1]
    exact singleton_subset_iff.mpr hx
  · have h : tipColour a = false := hx
    let j : Column := ⟨a, ha, h⟩
    refine (hasBasis_nhds _).mem_of_superset (isIndex_bot _ (g.val j)) ?_
    rintro _ (rfl | ⟨n, rfl, hn⟩)
    · exact hx
    · exact ⟨j.property, hn⟩
  · change c = false at hx
    subst c
    obtain ⟨b, hb, hm⟩ := exists_lt_forall_le_of_finite hμ.bot_lt
      ((g.property μ).image Subtype.val) (by rintro _ ⟨j, hj, rfl⟩; exact hj.1)
    refine (hasBasis_nhds _).mem_of_superset (show IsIndex _ (b, 0) from Or.inr hb) ?_
    rintro (⟨a, n⟩ | ⟨a, ha⟩ | ⟨a, ha, c⟩) ⟨hl, hu, hc, _⟩
    · obtain ⟨ha, he, hn⟩ := colour_pt_eq_false_iff.mp hc
      let j : Column := ⟨a, ha, he⟩
      have hlt : a < μ := lt_of_le_of_ne hu (fun h ↦ ha (h.symm ▸ hμ))
      refine ⟨j.property, le_trans ?_ hn⟩
      exact not_lt.mp fun h ↦ hl.not_ge (hm a (mem_image_of_mem _
        (show j ∈ exceptions g.val μ from ⟨hlt, h⟩)))
    · exact hc
    · exact hc

private theorem finite_below (g : Column → ℕ) {b μ : OmegaOne} (h : b < μ)
    (hf : (exceptions g b).Finite) :
    {j : Column | j.val < b ∧ coherentSeq μ j.val < g j}.Finite := by
  refine (hf.union (smallChanges h)).subset fun j hj ↦ ?_
  by_cases he : coherentSeq μ j.val = coherentSeq b j.val
  · exact Or.inl ⟨hj.1, he ▸ hj.2⟩
  exact Or.inr ⟨hj.1, he⟩

private theorem finite_exceptions (g : Column → ℕ)
    (h : ∀ μ, IsSuccLimit μ → ∃ b < μ, ∃ n : ℕ,
      ∀ j : Column, b < j.val → j.val < μ → g j ≤ max n (coherentSeq μ j.val))
    (μ : OmegaOne) : (exceptions g μ).Finite := by
  induction μ using (wellFounded_lt : WellFounded (fun a b : OmegaOne ↦ a < b)).induction with
  | h μ ih =>
    rcases isMin_or_mem_range_succ_or_isSuccLimit μ with hm | ⟨b, rfl⟩ | hμ
    · exact finite_empty.subset fun _ hj ↦ (hm.not_lt hj.1).elim
    · have hf := finite_below g (lt_succ b) (ih b (lt_succ b))
      have ha : {j : Column | j.val = b}.Finite :=
        (finite_singleton b).preimage Subtype.val_injective.injOn
      refine (hf.union ha).subset fun j hj ↦ ?_
      rcases (le_of_lt_succ hj.1).eq_or_lt with he | hl
      · exact Or.inr he
      · exact Or.inl ⟨hl, hj.2⟩
    obtain ⟨b, hb, n, hn⟩ := h μ hμ
    have hl := hμ.succ_lt hb
    have hf := finite_below g hl (ih _ hl)
    have ha : {j : Column | j.val < μ ∧ coherentSeq μ j.val ≤ n}.Finite :=
      (finite_coherentSeq_le μ n).preimage Subtype.val_injective.injOn
    refine (hf.union ha).subset fun j hj ↦ ?_
    rcases lt_or_ge j.val (succ b) with h' | h'
    · exact Or.inl ⟨h', hj.2⟩
    have hle := hn j ((lt_succ b).trans_le h') hj.1
    have hgt := hj.2
    exact Or.inr ⟨hj.1, by omega⟩

theorem exists_tails_subset {U : Set OrdinalFan} (hu : IsOpen U) (hx : apex false ∈ U) :
    ∃ g : Poset, tails g ⊆ U := by
  have ho := hu.preimage continuous_collapse
  have hex (j : Column) : ∃ n, ∀ i ≥ n, grid j.val i ∈ U := by
    have h : tip j.val j.property.1 ∈ collapse ⁻¹' U := by
      simpa only [mem_preimage, collapse, j.property.2] using hx
    obtain ⟨k, _, hs⟩ := (hasBasis_nhds _).mem_iff.mp (ho.mem_nhds h)
    exact ⟨k.2, fun i hi ↦ hs (show pt j.val i ∈ basic (tip j.val j.property.1) k from
      Or.inr ⟨i, rfl, hi⟩)⟩
  classical
  let g (j : Column) := Nat.find (hex j)
  have hf (μ : OmegaOne) : (exceptions g μ).Finite := by
    refine finite_exceptions g ?_ μ
    intro a ha
    have h : top a ha false ∈ collapse ⁻¹' U := hx
    obtain ⟨k, hk, hs⟩ := (hasBasis_nhds _).mem_iff.mp (ho.mem_nhds h)
    refine ⟨k.1, hk.lt ha, k.2, fun j hl hu ↦ Nat.find_min' (hex j) ?_⟩
    intro i hi
    exact hs (show pt j.val i ∈ basic (top a ha false) k from
      ⟨hl, hu.le, colour_pt_eq_false_iff.mpr
        ⟨j.property.1, j.property.2, (le_max_right _ _).trans hi⟩, (le_max_left _ _).trans hi⟩)
  refine ⟨⟨g, hf⟩, ?_⟩
  rintro (⟨a, i⟩ | ⟨c⟩) hy
  · obtain ⟨h, hn⟩ := hy
    exact Nat.find_spec (hex ⟨a, h⟩) i hn
  · change c = false at hy
    exact hy.symm ▸ hx

/-- Taking a cofinal family of thresholds gives a local base and conversely. -/
theorem localCharacter_false : localCharacter OrdinalFan (apex false) = Order.cof Poset := by
  apply le_antisymm
  · obtain ⟨S, hs, he⟩ := Order.exists_cof_eq Poset
    refine (localCharacter_le_of_basis (B := tails '' S) ?_ ?_).trans
      (mk_image_le.trans_eq he)
    · rintro _ ⟨g, _, rfl⟩
      exact ⟨isOpen_tails g, rfl⟩
    intro U hu hx
    obtain ⟨g, hg⟩ := exists_tails_subset hu hx
    obtain ⟨t, ht, hgt⟩ := hs g
    exact ⟨tails t, mem_image_of_mem _ ht, (tails_subset.mpr hgt).trans hg⟩
  obtain ⟨B, ho, hr, hb⟩ := exists_nhds_basis_mk_eq_localCharacter (apex false)
  choose f hf using fun b : B ↦
    exists_tails_subset (ho _ b.property).1 (ho _ b.property).2
  refine (Order.cof_le (s := range f) ?_).trans (mk_range_le.trans_eq hb)
  intro g
  obtain ⟨b, h, hs⟩ := hr _ (isOpen_tails g) rfl
  exact ⟨_, mem_range_self (⟨b, h⟩ : B), tails_subset.mp ((hf ⟨b, h⟩).trans hs)⟩

assert_standard_axioms localCharacter_false

end TopologyByExample.Cardinals.Standard.OrdinalFanOrder
