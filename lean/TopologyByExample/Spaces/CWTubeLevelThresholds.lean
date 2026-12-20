/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWTubeLevelLayers

/-!
# Recovering a weighted chain from its threshold sets

Give each positive threshold the gap from its predecessor, starting at zero.
Thresholds producing the same vertex contribute their combined weight. The
prefix sums recover all prescribed coordinate values.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

namespace TopologyByExample.CWTube.Layers

open McCord

private theorem gaps (S : Finset ℝ) (hp : ∀ t ∈ S, 0 < t) :
    ∃ d : ℝ → ℝ, (∀ t ∈ S, 0 ≤ d t) ∧
      ∀ t ∈ S, (∑ u ∈ S, if u ≤ t then d u else 0) = t := by
  induction S using Finset.induction_on_max with
  | empty => exact ⟨fun _ ↦ 0, by simp⟩
  | insert a s h ih =>
    have hn : a ∉ s := fun ha ↦ (h a ha).false
    obtain ⟨d, hd, hd'⟩ := ih fun t ht ↦ hp t (Finset.mem_insert_of_mem ht)
    have hsum : (∑ t ∈ s, d t) ≤ a := by
      rcases s.eq_empty_or_nonempty with rfl | hs
      · simpa using (hp a (by simp)).le
      · have hm := Finset.max'_mem s hs
        refine le_trans (le_of_eq ?_) (h _ hm).le
        rw [← hd' _ hm]
        exact Finset.sum_congr rfl fun t ht ↦ (ite_eq_left (Finset.le_max' s t ht)).symm
    let g : ℝ → ℝ := fun t ↦ if t = a then a - ∑ u ∈ s, d u else d t
    have old (t : ℝ) (ht : t ∈ s) : g t = d t := ite_eq_right (h t ht).ne
    refine ⟨g, ?_, ?_⟩
    · intro t ht
      rcases Finset.mem_insert.mp ht with rfl | ht
      · simpa only [g, ite_eq_left rfl] using sub_nonneg.mpr hsum
      · rw [old t ht]
        exact hd t ht
    · intro t ht
      rw [Finset.sum_insert hn]
      rcases Finset.mem_insert.mp ht with rfl | ht
      · rw [ite_eq_left le_rfl, show g t = t - ∑ u ∈ s, d u from ite_eq_left rfl]
        have he : (∑ u ∈ s, if u ≤ t then g u else 0) = ∑ u ∈ s, d u :=
          Finset.sum_congr rfl fun u hu ↦ (ite_eq_left (h u hu).le).trans (old u hu)
        rw [he, sub_add_cancel]
      · rw [ite_eq_right (h t ht).not_ge, zero_add]
        exact (Finset.sum_congr rfl fun u hu ↦ by rw [old u hu]).trans (hd' t ht)

variable {P C : Type} [PartialOrder P] [Fintype P] [Finite C] (has : P → C → Prop)

/-- A nonnegative assignment below one whose nonempty layers are allowed sets
comes from a weighted chain. The threshold one is included in the hypothesis. -/
theorem realize (href : ∀ p q, p ≤ q ↔ ∀ i, has p i → has q i)
    (x : C → ℝ) (hb : ∀ i, 0 ≤ x i ∧ x i ≤ 1)
    (hc : ∀ t : ℝ, 0 < t → t ≤ 1 → ∃ p, ∀ i, has p i ↔ t ≤ x i) :
    ∃ w : Realization P, mass has w = x := by
  classical
  let : Fintype C := Fintype.ofFinite _
  let S := insert 1 ((Finset.univ.image x).filter (0 < ·))
  have bound (t : ℝ) (ht : t ∈ S) : 0 < t ∧ t ≤ 1 := by
    rcases Finset.mem_insert.mp ht with rfl | ht
    · exact ⟨zero_lt_one, le_rfl⟩
    obtain ⟨ht, hp⟩ := Finset.mem_filter.mp ht
    obtain ⟨i, -, rfl⟩ := Finset.mem_image.mp ht
    exact ⟨hp, (hb i).2⟩
  have cuts (t : ℝ) : ∃ p, t ∈ S → ∀ i, has p i ↔ t ≤ x i := by
    by_cases ht : t ∈ S
    · obtain ⟨p, hp⟩ := hc t (bound _ ht).1 (bound _ ht).2
      exact ⟨p, fun _ ↦ hp⟩
    · obtain ⟨p, -⟩ := hc 1 zero_lt_one le_rfl
      exact ⟨p, fun h ↦ (ht h).elim⟩
  choose q hq using cuts
  obtain ⟨d, hd, hd'⟩ := gaps S (fun t ht ↦ (bound t ht).1)
  let a : P → ℝ := fun p ↦ ∑ t ∈ S, if q t = p then d t else 0
  have ha (p : P) : 0 ≤ a p :=
    Finset.sum_nonneg fun t ht ↦ ite_nonneg (hd t ht) le_rfl
  have hsum : ∑ p, a p = 1 := by
    unfold a
    rw [Finset.sum_comm]
    refine Eq.trans (Finset.sum_congr rfl fun t ht ↦ ?_) (hd' 1 (Finset.mem_insert_self ..))
    simp only [ite_eq_left (bound _ ht).2, Finset.sum_ite_eq, Finset.mem_univ,
      ↓reduceIte]
  have supp (p : P) (h : 0 < a p) : ∃ t ∈ S, q t = p := by
    by_contra! hn
    exact h.ne' (Finset.sum_eq_zero fun t ht ↦ ite_eq_right (hn t ht))
  have anti (t u : ℝ) (ht : t ∈ S) (hu : u ∈ S) (h : t ≤ u) : q u ≤ q t :=
    (href _ _).mpr fun i hi ↦ (hq t ht i).mpr (h.trans ((hq u hu i).mp hi))
  have chain : ∀ ⦃p r⦄, 0 < a p → 0 < a r → p ≤ r ∨ r ≤ p := by
    intro p r hp hr
    obtain ⟨t, ht, rfl⟩ := supp p hp
    obtain ⟨u, hu, rfl⟩ := supp r hr
    exact (le_total u t).imp (anti u t hu ht) (anti t u ht hu)
  refine ⟨⟨a, ha, hsum, chain⟩, ?_⟩
  funext i
  have he : (∑ t ∈ S, if t ≤ x i then d t else 0) = x i := by
    rcases (hb i).1.eq_or_lt with hi | hi
    · rw [← hi]
      exact Finset.sum_eq_zero fun t ht ↦ ite_eq_right (bound _ ht).1.not_ge
    · exact hd' _ (Finset.mem_insert_of_mem (Finset.mem_filter.mpr
        ⟨Finset.mem_image_of_mem x (Finset.mem_univ i), hi⟩))
  change (∑ p, if has p i then a p else 0) = x i
  calc
    _ = ∑ p, ∑ t ∈ S, if has p i then (if q t = p then d t else 0) else 0 := by
      refine Finset.sum_congr rfl fun p _ ↦ ?_
      by_cases hp : has p i <;> simp [a, hp]
    _ = ∑ t ∈ S, if t ≤ x i then d t else 0 := by
      rw [Finset.sum_comm]
      refine Finset.sum_congr rfl fun t ht ↦ ?_
      rw [Finset.sum_eq_single (q t), hq t ht i, ite_eq_left rfl]
      · intro p _ hp
        simp [Ne.symm hp]
      · simp
    _ = x i := he

end TopologyByExample.CWTube.Layers
