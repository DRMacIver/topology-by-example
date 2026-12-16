/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SeparableLevelsSpace

/-!
# Connected tails of the space of partial binary rows

Opposite sides of a separation give incompatible finite assignments. At the largest
conflicting level a boundary point agrees with both assignments on higher levels.
Its neighbourhood on its own side has no conflicts at this or any higher level with
the opposite assignment, giving a strict descent.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set TopologicalSpace

namespace TopologyByExample.SeparableLevels

/-- All the points from one level onwards. -/
def tail (l : Level) := {x : Point | l ≤ level x}

private theorem largest_conflict {l : Level} {U V : Set Point}
    (hd : ¬ (tail l ∩ (U ∩ V)).Nonempty)
    {F G : Set Coord} {p q : Coord → Bool} (hf : F.Finite) (hg : G.Finite)
    (hu : box F p ⊆ U) (hv : box G q ⊆ V) {x y : Point}
    (hx : x ∈ tail l) (hx' : x ∈ box F p) (hy : y ∈ tail l) (hy' : y ∈ box G q) :
    ∃ k : Level, l ≤ k ∧ (∃ i ∈ F ∩ G, p i ≠ q i ∧ k = i.1) ∧
      ∀ i ∈ F ∩ G, p i ≠ q i → i.1 ≤ k := by
  classical
  let H := {i ∈ F ∩ G | p i ≠ q i}
  have hh : H.Nonempty := by
    by_contra hn
    let r : Coord → Bool := fun i ↦ if i ∈ F then p i else q i
    have hr (i) (hi : i ∈ G) : r i = q i := by
      by_cases h : i ∈ F
      · exact (ite_eq_left h).trans (of_not_not fun he ↦ hn ⟨i, ⟨h, hi⟩, he⟩)
      exact ite_eq_right h
    have hz : ∀ i ∈ F ∪ G, i.1 < l → r i = false := by
      intro i hi he
      rcases hi with h | h
      · exact (ite_eq_left h).trans ((hx' i h).2.symm.trans (bit_below (he.trans_le hx)))
      exact (hr i h).trans ((hy' i h).2.symm.trans (bit_below (he.trans_le hy)))
    obtain ⟨n, hn⟩ := base_fill l (hf.union hg) hz
    exact hd ⟨base l n, le_refl l, hu (fun i hi ↦
      ⟨(hn i (.inl hi)).1, (hn i (.inl hi)).2.trans (ite_eq_left hi)⟩), hv (fun i hi ↦
      ⟨(hn i (.inr hi)).1, (hn i (.inr hi)).2.trans (hr i hi)⟩)⟩
  obtain ⟨i, ⟨hi, he⟩, hmax⟩ := Set.exists_max_image H Prod.fst
    (hf.subset fun _ h ↦ h.1.1) hh
  refine ⟨i.1, ?_, ⟨i, hi, he, rfl⟩, fun j hj hne ↦ hmax j ⟨hj, hne⟩⟩
  by_contra! hh
  exact he (((hx' i hi.1).2.symm.trans (bit_below (hh.trans_le hx))).trans
    ((hy' i hi.2).2.symm.trans (bit_below (hh.trans_le hy))).symm)

private theorem no_separation {l : Level} {U V : Set Point} (ho : IsOpen U) (ho' : IsOpen V)
    (hc : tail l ⊆ U ∪ V) (hd : ¬ (tail l ∩ (U ∩ V)).Nonempty)
    (k : Level) (hl : l ≤ k) {F G : Set Coord} {p q : Coord → Bool} (hf : F.Finite)
    (hg : G.Finite) (hu : box F p ⊆ U) (hv : box G q ⊆ V) {x y : Point}
    (hx : x ∈ tail l) (hx' : x ∈ box F p) (hy : y ∈ tail l) (hy' : y ∈ box G q)
    (hb : ∀ i ∈ F ∩ G, p i ≠ q i → i.1 ≤ k) : False := by
  classical
  induction k using WellFoundedLT.induction generalizing F G p q x y with
  | ind k ih =>
    let r : Coord → Bool := fun i ↦ if i ∈ F then p i else q i
    obtain ⟨z, he, hz⟩ := edge_fill k ((hf.union hg).sep fun i ↦ k < i.1) r
      (fun _ h ↦ h.2)
    have hzt : z ∈ tail l := hl.trans_eq he.1.symm
    rcases hc hzt with h | h
    · obtain ⟨D, hD, d, hzd, hdU⟩ := box_inside ho h
      obtain ⟨b, hbl, ⟨i, ⟨hi, hi'⟩, hne, rfl⟩, hmax⟩ :=
        largest_conflict hd hD hg hdU hv hzt hzd hy hy'
      refine ih i.1 ?_ hbl hD hg hdU hv hzt hzd hy hy' hmax
      rcases lt_trichotomy i.1 k with hlt | heq | hgt
      · exact hlt
      · exact ((hzd i hi).1 (heq.symm ▸ he)).elim
      apply (hne _).elim
      refine (hzd i hi).2.symm.trans ((hz i ⟨.inr hi', hgt⟩).2.trans ?_)
      by_cases hif : i ∈ F
      · exact (ite_eq_left hif).trans (of_not_not fun hh ↦ hgt.not_ge (hb i ⟨hif, hi'⟩ hh))
      exact ite_eq_right hif
    · obtain ⟨D, hD, d, hzd, hdV⟩ := box_inside ho' h
      obtain ⟨b, hbl, ⟨i, ⟨hi, hi'⟩, hne, rfl⟩, hmax⟩ :=
        largest_conflict hd hf hD hu hdV hx hx' hzt hzd
      refine ih i.1 ?_ hbl hf hD hu hdV hx hx' hzt hzd hmax
      rcases lt_trichotomy i.1 k with hlt | heq | hgt
      · exact hlt
      · exact ((hzd i hi').1 (heq.symm ▸ he)).elim
      exact (hne (((hzd i hi').2.symm.trans
        ((hz i ⟨.inl hi, hgt⟩).2.trans (ite_eq_left hi))).symm)).elim

/-- Every tail is connected, as witnessed by a descent on the largest conflict. -/
theorem tail_preconnected (l : Level) : IsPreconnected (tail l) := by
  rintro U V ho ho' hc ⟨x, hx, hu⟩ ⟨y, hy, hv⟩
  by_contra hd
  obtain ⟨F, hf, p, hx', hU⟩ := box_inside ho hu
  obtain ⟨G, hg, q, hy', hV⟩ := box_inside ho' hv
  obtain ⟨k, hl, -, hb⟩ := largest_conflict hd hf hg hU hV hx hx' hy hy'
  exact no_separation ho ho' hc hd k hl hf hg hU hV hx hx' hy hy' hb

/-- The first ordinary level is a countable dense subset. -/
theorem separableSpace : SeparableSpace Point := by
  refine ⟨range (base ⊥), countable_range _, dense_iff_inter_open.mpr ?_⟩
  rintro U hU ⟨x, hx⟩
  obtain ⟨F, hf, p, -, hsub⟩ := box_inside hU hx
  obtain ⟨n, hn⟩ := base_fill ⊥ (p := p) hf (fun _ _ h ↦ (not_lt_bot h).elim)
  exact ⟨_, hsub hn, mem_range_self n⟩

/-- Deleting countably many points cannot destroy every connected tail. -/
theorem no_dispersion : ¬HasCountableDispersionSet Point := by
  rintro ⟨D, hc, hd⟩
  obtain ⟨a, ha⟩ := OmegaOne.bddAbove_of_countable
    (hc.image fun x ↦ (ofLex (level x)).1)
  obtain ⟨b, hb⟩ := exists_gt a
  have hsub : tail (stage b 0) ⊆ Dᶜ := by
    intro x hx hD
    exact hb.not_ge (((Prod.Lex.le_iff'.mp hx).1).trans (ha (mem_image_of_mem _ hD)))
  have he := hd _ hsub (tail_preconnected _)
    (show base (stage b 0) 0 ∈ tail _ from le_refl (stage b 0))
    (show base (stage b 0) 1 ∈ tail _ from le_refl (stage b 0))
  exact zero_ne_one (congrArg (fun x ↦ x.key.2) he)

end TopologyByExample.SeparableLevels
