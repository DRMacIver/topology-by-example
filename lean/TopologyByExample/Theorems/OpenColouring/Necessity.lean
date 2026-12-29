/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompletelyNormalTightness
public import TopologyByExample.Theorems.OpenColouring.SigmaCentred
import TopologyByExample.Theorems.TinyBundle004

/-!
# Complete normality of a tower space implies the NSV chain condition

Given uncountably many conditions, thin their finite sets of club gaps to a Δ-system.
Only countably many triples are possible in the root, so we may fix the first coordinates
there. Now all first-coordinate ordinal intervals together are disjoint from all second-
coordinate intervals together. The two unions are relatively open in the remainder.

Complete normality supplies disjoint open neighbourhoods. On either side a condition
contributes only finitely many integers outside its neighbourhood, by compactness of the
basic sets. Any two conditions with the same two finite exceptions are compatible.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Cardinal Order

namespace TopologyByExample.NSVTowers

open OrdinalCombinatorics GammaNSpace

variable {A : OmegaOne → Set ℕ} {C : Set OmegaOne}

private noncomputable def intervals (s : Finset (nsvTriples C)) : Set OmegaOne :=
  ⋃ t ∈ s, Ioc t.val.1 t.val.2.1

/-- Label each triple with the first club point above its right endpoint.
The label is constant on triples whose intervals meet. -/
private theorem exists_label (hC : IsClub C) :
    ∃ g : nsvTriples C → OmegaOne, (∀ t, t.val.2.1 ≤ g t) ∧
      ∀ t u, ∀ a ∈ Ioc t.val.1 t.val.2.1, a ∈ Ioc u.val.1 u.val.2.1 → g t = g u := by
  let D (t : nsvTriples C) := C ∩ Ici t.val.2.1
  have hD (t) : (D t).Nonempty := hC.isCofinal t.val.2.1
  let g (t) := wellFounded_lt.min (D t) (hD t)
  have hg (t) : g t ∈ D t := wellFounded_lt.min_mem _ _
  have le (t u : nsvTriples C) (a) (ht : a ∈ Ioc t.val.1 t.val.2.1)
      (hu : a ∈ Ioc u.val.1 u.val.2.1) : g t ≤ g u := by
    have htu : t.val.1 < g u := (ht.1.trans_le hu.2).trans_le (hg u).2
    have h : g u ∈ D t :=
      ⟨(hg u).1, (lt_of_not_ge fun h ↦ t.property.2 _ (hg u).1 ⟨htu, h⟩).le⟩
    exact not_lt.mp (wellFounded_lt.not_lt_min _ h)
  exact ⟨g, fun t ↦ (hg t).2, fun t u a ht hu ↦ le_antisymm (le t u a ht hu) (le u t a hu ht)⟩

private theorem thin_intervals (hA : IsIncreasingOmega1Tower A) (hC : IsClub C)
    {S : Set (nsvPoset A C)} (hS : ℵ₁ ≤ #S) :
    ∃ T ⊆ S, ℵ₁ ≤ #T ∧ ∀ p ∈ T, ∀ q ∈ T, Disjoint (intervals p.val.1) (intervals q.val.2) := by
  classical
  obtain ⟨g, hg, hmeet⟩ := exists_label hC
  let F (p : nsvPoset A C) := (p.val.1 ∪ p.val.2).image g
  obtain ⟨T, hTS, hT, R, -, hd⟩ :=
    Morita.exists_deltaSystem isRegular_aleph_one aleph0_lt_aleph_one hS F
  let b := R.sup id
  let D := {t : nsvTriples C | t.val.2.1 ≤ b}
  have hD : D.Countable := by
    have hc := OmegaOne.countable_Iic b
    have hi : Function.Injective (fun t : nsvTriples C ↦ t.val) := Subtype.val_injective
    refine ((hc.prod (hc.prod (countable_univ (α := ℕ)))).preimage hi).mono ?_
    exact fun t ht ↦ ⟨t.property.1.le.trans ht, ht, mem_univ _⟩
  let : Countable D := hD.to_subtype
  let trace (p : nsvPoset A C) : Finset D := p.val.1.subtype (· ∈ D)
  obtain ⟨v, hv⟩ := Morita.exists_fiber_card_le isRegular_aleph_one hT trace
    (mk_le_aleph0.trans_lt aleph0_lt_aleph_one)
  refine ⟨_, inter_subset_left.trans hTS, hv, ?_⟩
  intro p hp q hq
  refine disjoint_left.mpr fun a ha hb ↦ ?_
  obtain ⟨t, ht, hat⟩ := mem_iUnion₂.mp ha
  obtain ⟨u, hu, hau⟩ := mem_iUnion₂.mp hb
  have htq : t ∈ q.val.1 := by
    by_cases he : p = q
    · exact he ▸ ht
    have hgt : g t ∈ R := by
      have htp : g t ∈ F p := Finset.mem_image.mpr ⟨t, Finset.mem_union_left _ ht, rfl⟩
      have huq : g t ∈ F q := Finset.mem_image.mpr
        ⟨u, Finset.mem_union_right _ hu, (hmeet t u a hat hau).symm⟩
      by_contra hno
      exact Finset.disjoint_left.mp (hd hp.1 hq.1 he) (Finset.mem_sdiff.mpr ⟨htp, hno⟩)
        (Finset.mem_sdiff.mpr ⟨huq, hno⟩)
    have htd : t ∈ D := (hg t).trans (Finset.le_sup (f := id) hgt)
    have htr : trace p = trace q := (show trace p = v from hp.2).trans
      (show trace q = v from hq.2).symm
    have hm : (⟨t, htd⟩ : D) ∈ trace p := Finset.mem_subtype.mpr ht
    rw [htr] at hm
    exact Finset.mem_subtype.mp hm
  have hdis := disjoint_basic_of_disjoint_nsvBasicSet hA (q.property t htq u hu)
  apply disjoint_left.mp hdis (show idx a ∈ _ from
    idx_mem_basic.mpr ⟨WithBot.coe_lt_coe.mpr hat.1, hat.2⟩)
  exact idx_mem_basic.mpr ⟨WithBot.coe_lt_coe.mpr hau.1, hau.2⟩

/-- On either side the union of the ordinal intervals is open in the remainder. -/
private theorem avoids_closure (hA : IsIncreasingOmega1Tower A)
    {T : Set (nsvPoset A C)} (f : nsvPoset A C → Finset (nsvTriples C)) {V : Set OmegaOne}
    (hd : Disjoint (⋃ p ∈ T, intervals (f p)) V) :
    Disjoint (idx '' (⋃ p ∈ T, intervals (f p)) : Set (GammaN A)) (closure (idx '' V)) := by
  refine disjoint_left.mpr ?_
  rintro _ ⟨a, ha, rfl⟩ hx
  obtain ⟨p, hp, hat⟩ := mem_iUnion₂.mp ha
  obtain ⟨t, ht, hta⟩ := mem_iUnion₂.mp hat
  have hb : idx a ∈ basic A t.val.1 t.val.2.1 ∅ :=
    idx_mem_basic.mpr ⟨WithBot.coe_lt_coe.mpr hta.1, hta.2⟩
  obtain ⟨_, hb', b, hbV, rfl⟩ := mem_closure_iff_nhds.mp hx _
    ((isOpen_basic hA _ _ _).mem_nhds hb)
  rw [idx_mem_basic, WithBot.coe_lt_coe] at hb'
  exact disjoint_left.mp hd (mem_iUnion₂.mpr ⟨p, hp, mem_iUnion₂.mpr ⟨t, ht, hb'⟩⟩) hbV

/-- An open neighbourhood of the intervals captures all but finitely many integers. -/
private theorem finite_exceptions (hA : IsIncreasingOmega1Tower A)
    {U : Set (GammaN A)} (hU : IsOpen U) (s : Finset (nsvTriples C))
    (hs : idx '' intervals s ⊆ U) : (nsvUnion A s \ nat ⁻¹' U).Finite := by
  let E (t : nsvTriples C) := {n : ℕ | nat n ∈
    basic A t.val.1 t.val.2.1 (Finset.range t.val.2.2) \ U}
  have he : ∀ t ∈ s, (E t).Finite := by
    intro t ht
    apply finite_nat_diff_open hA _ _ _ hU
    rintro (n | a) ⟨hx, hxU⟩
    · exact ⟨n, rfl⟩
    have hx := idx_mem_basic.mp (show idx a ∈ _ from hx)
    exact (hxU (hs ⟨a, mem_iUnion₂.mpr ⟨t, ht, WithBot.coe_lt_coe.mp hx.1, hx.2⟩, rfl⟩)).elim
  refine (s.finite_toSet.biUnion (t := E) he).subset ?_
  rintro n ⟨hn, hnU⟩
  obtain ⟨t, ht, ⟨h, h'⟩, hk⟩ := mem_iUnion₂.mp hn
  exact mem_iUnion₂.mpr ⟨t, ht, nat_mem_basic.mpr ⟨h, h', hk⟩, hnU⟩

/-- If the tower space is completely normal, every club gives a ccc NSV poset. -/
theorem ccc_of_completelyNormal (hA : IsIncreasingOmega1Tower A)
    [CompletelyNormalSpace (GammaN A)] (hC : IsClub C) : SetTheory.CCC (nsvPoset A C) := by
  classical
  intro S hanti
  by_contra hS
  obtain ⟨T, hTS, hT, hd⟩ := thin_intervals hA hC
    (aleph_one_le_iff.mpr (lt_of_not_ge (mt le_aleph0_iff_set_countable.mp hS)))
  have h : Disjoint (⋃ p ∈ T, intervals p.val.1) (⋃ q ∈ T, intervals q.val.2) := by
    simp only [disjoint_iUnion_left]
    intro p hp
    simp only [disjoint_iUnion_right]
    exact hd p hp
  obtain ⟨U, V, ho, ho', hu, hv, huv⟩ := separatedNhds_iff_disjoint.mpr
    (CompletelyNormalSpace.completely_normal (avoids_closure hA (fun q ↦ q.val.2) h.symm).symm
      (avoids_closure hA (fun p ↦ p.val.1) h))
  have ex₀ (p : T) := finite_exceptions hA ho p.val.val.1
    ((image_mono (subset_biUnion_of_mem p.property)).trans hu)
  have ex₁ (p : T) := finite_exceptions hA ho' p.val.val.2
    ((image_mono (subset_biUnion_of_mem p.property)).trans hv)
  let code (p : T) := ((ex₀ p).toFinset, (ex₁ p).toFinset)
  have cross (p q : T) (he : code p = code q) :
      Disjoint (nsvUnion A p.val.val.1) (nsvUnion A q.val.val.2) := by
    refine disjoint_left.mpr fun n hp hq ↦ ?_
    by_cases hn : nat n ∈ U
    · have hm : n ∈ (code q).2 :=
        (ex₁ q).mem_toFinset.mpr ⟨hq, disjoint_left.mp huv hn⟩
      rw [← he] at hm
      exact disjoint_left.mp (disjoint_nsvUnion_iff.mpr p.val.property) hp
        ((ex₁ p).mem_toFinset.mp hm).1
    · have hm : n ∈ (code p).1 := (ex₀ p).mem_toFinset.mpr ⟨hp, hn⟩
      rw [he] at hm
      exact disjoint_left.mp (disjoint_nsvUnion_iff.mpr q.val.property)
        ((ex₀ q).mem_toFinset.mp hm).1 hq
  have hi : Function.Injective code := by
    intro p q he
    exact Subtype.ext (by_contra fun hn ↦ hanti _ (hTS p.property) _ (hTS q.property) hn
      (compatible_nsvPoset_iff.mpr ⟨cross p q he, cross q p he.symm⟩))
  exact aleph0_lt_aleph_one.not_ge (hT.trans ((mk_le_of_injective hi).trans mk_le_aleph0))

/-- In the absence of an NSV tower, every separable completely normal compact
Hausdorff space is countably tight. -/
theorem tightness_of_no_tower (h : ¬ExistsNSVTower) : SeparableCompletelyNormalTightness := by
  by_contra hn
  obtain ⟨A, hA, hc⟩ := not_separableCompletelyNormalTightness_iff.mp hn
  exact h ⟨A, hA, fun _ hC ↦ ccc_of_completelyNormal hA hC⟩

/-- Under Martin's axiom for `ℵ₁` dense sets, the absence of an NSV tower
characterises countable tightness of separable completely normal compacta. -/
theorem tightness_iff_of_maAlephOne (ma : SetTheory.MartinsAxiomKappa ℵ₁) :
    SeparableCompletelyNormalTightness ↔ ¬ExistsNSVTower := by
  refine ⟨fun h ⟨A, hA, hc⟩ ↦ ?_, tightness_of_no_tower⟩
  exact not_separableCompletelyNormalTightness_iff.mpr
    ⟨A, hA, completelyNormalSpace_gammaN_of_maAlephOne_ccc ma hA hc⟩ h

end TopologyByExample.NSVTowers
