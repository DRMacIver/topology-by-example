/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.Triangle.Basic
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Extending a square

When adding labels we may ignore them in the row index on every old bit. On the
new bits we can distinguish membership in a given column.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Triangle

open ZFSet TransitiveModel

open CoverRows (left right left_pair right_pair left_mem right_mem EqOn line line_mem mem_line
  prm K km pieces pieces_mem pieces_bound mem_pieces)

variable {M : Set ZFSet.{u}} [TransitiveModel M]

variable {p q r s A B j i : ZFSet.{u}}

/-- The empty square. -/
def top : ZFSet.{u} := pair ∅ ∅

theorem top_mem : top ∈ pool M :=
  pack (km M) (empty_mem M) (empty_subset _) isCountableIn_empty (empty_mem M)
    ⟨empty_subset _, fun _ _ _ h ↦ (notMem_empty _ h).elim⟩

theorem ex_top (p : ZFSet.{u}) : Extends M p top := by
  have h (s t : ZFSet.{u}) : EqOn (bits ∅) s t := by
    intro b hb
    obtain ⟨j, hj, _⟩ := mem_prod.mp hb
    exact (notMem_empty _ hj).elim
  simp only [Extends, top, lab_pair]
  exact ⟨empty_subset _, fun _ _ ↦ h _ _, fun _ _ ↦
    ⟨_, empty_mem_finSubsetsIn (empty_mem M), h _ _⟩⟩

/-- Countable triangular squares with the row projection order. -/
def poset (M : Set ZFSet.{u}) [TransitiveModel M] : ForcingPoset M where
  P := pool M
  le := ZFSet.pairSep (Extends M) (pool M) (pool M)
  one := top
  P_mem := pool_mem M
  le_mem := pairSep_mem extends_def (pool_mem M) (pool_mem M)
  one_mem := obj top_mem
  one_mem_P := top_mem
  le_subset z hz := by
    obtain ⟨a, ha, b, hb, rfl, -⟩ := mem_pairSep.mp hz
    exact pair_mem_prod.mpr ⟨ha, hb⟩
  le_refl p hp := pair_mem_pairSep.mpr ⟨hp, hp, Extends.refl _⟩
  le_trans p q r h h' := by
    obtain ⟨hp, hq, e⟩ := pair_mem_pairSep.mp h
    obtain ⟨_, hr, e'⟩ := pair_mem_pairSep.mp h'
    exact pair_mem_pairSep.mpr ⟨hp, hr, e.trans e' (lm hr) (lm hq)⟩
  le_one p hp := pair_mem_pairSep.mpr ⟨hp, top_mem, ex_top p⟩

theorem le_iff : (poset M).Le p q ↔ p ∈ pool M ∧ q ∈ pool M ∧ Extends M p q :=
  pair_mem_pairSep

theorem inc (h : (poset M).Le p q) : labels q ⊆ labels p := (le_iff.mp h).2.2.1

theorem inc_fin (h : (poset M).Le p q) :
    finSubsetsIn M (labels q) ⊆ finSubsetsIn M (labels p) :=
  fin_mono (lm h.mem_right) (lm h.mem_left) (inc h)

theorem good (hp : p ∈ pool M) (hs : s ∈ finSubsetsIn M (labels p))
    (hj : j ∈ labels p) (hi : i ∈ labels p) :
    (pair j i ∈ row p s → j ∉ s ∧ i ∈ aleph1In M) ∧ ∀ t ∈ finSubsetsIn M (labels p), Agree j s t →
      (pair j i ∈ row p s ↔ pair j i ∈ row p t) :=
  (valid hp).2 _ hs _ hj _ hi

theorem expand (hp : p ∈ pool M) (ha : A ∈ M) (hc : IsCountableIn M A) (hs : A ⊆ K M)
    (he : labels p ⊆ A) :
    ∃ q, (poset M).Le q p ∧ labels q = A ∧ ∀ s ∈ finSubsetsIn M A,
      ∀ j ∈ A, ∀ i ∈ A, i ∈ aleph1In M →
        i ∉ labels p → j ∉ s → pair j i ∈ row q s := by
  let m := ZFSet.pairSep (fun s b ↦
    (b ∈ bits (labels p) ∧ b ∈ row p (s ∩ labels p)) ∨
    (b ∉ bits (labels p) ∧ left b ∉ s ∧ right b ∈ aleph1In M)) (finSubsetsIn M A) (bits A)
  have hp' := obj hp
  have hw := aleph1In_mem (M := M)
  have hm : m ∈ M :=
    pairSep_mem (by unfold bits row line labels left right; zfdef)
      (finSubsetsIn_mem ha) (bits_mem ha)
  have key {s b} (ht : s ∈ finSubsetsIn M A) (hb : b ∈ bits A) :
      b ∈ line m s ↔ (b ∈ bits (labels p) ∧ b ∈ row p (s ∩ labels p)) ∨
        (b ∉ bits (labels p) ∧ left b ∉ s ∧ right b ∈ aleph1In M) := by
    simp only [m, mem_line, pair_mem_pairSep, ht, hb, true_and]
  have old {s} (ht : s ∈ finSubsetsIn M A) :
      EqOn (bits (labels p)) (line m s) (row p (s ∩ labels p)) := by
    intro b hb
    simp only [key ht (bits_mono he hb), hb, true_and, not_true, false_and, or_false]
  have hv : Good M A m := by
    refine ⟨?_, fun s ht j hj i hi ↦ ?_⟩
    · intro z hz
      obtain ⟨x, hx, b, hb, rfl, _⟩ := mem_pairSep.mp hz
      exact pair_mem_prod.mpr ⟨hx, hb⟩
    have hb : pair j i ∈ bits A := pair_mem_prod.mpr ⟨hj, hi⟩
    by_cases h : pair j i ∈ bits (labels p)
    · obtain ⟨hj', hi'⟩ := pair_mem_prod.mp h
      have hh := good hp (fin_cut ha (lm hp) ht) hj' hi'
      rw [old ht _ h]
      refine ⟨fun hv ↦ ⟨fun hjs ↦ (hh.1 hv).1 (mem_inter.mpr ⟨hjs, hj'⟩), (hh.1 hv).2⟩,
        fun t hu e ↦ ?_⟩
      rw [old hu _ h]
      exact hh.2 _ (fin_cut ha (lm hp) hu) (e.cut _)
    rw [key ht hb, left_pair, right_pair]
    refine ⟨fun hv ↦ (hv.resolve_left fun v ↦ h v.1).2, fun t hu e ↦ ?_⟩
    simp only [key hu hb, left_pair, right_pair, e.at_self, h, false_and, false_or]
  refine ⟨pair A m, le_iff.mpr ⟨pack (km M) ha hs hc hm hv, hp, ?_⟩, lab_pair _ _, ?_⟩
  · simp only [Extends, lab_pair, row_pair]
    refine ⟨he, fun s ht ↦ ?_, fun _ ht ↦ ⟨_, fin_cut ha (lm hp) ht, old ht⟩⟩
    have hh := old (fin_mono (lm hp) ha he ht)
    rwa [cut_self (subset_of_mem_finSubsetsIn (lm hp) ht)] at hh
  intro s ht j hj i hi hw' hn hj'
  rw [row_pair, key ht (pair_mem_prod.mpr ⟨hj, hi⟩)]
  exact .inr ⟨fun h ↦ hn (pair_mem_prod.mp h).2, by rwa [left_pair], by rwa [right_pair]⟩

theorem include_set (hp : p ∈ pool M) (ha : A ∈ M) (hc : IsCountableIn M A) (hs : A ⊆ K M) :
    ∃ q, (poset M).Le q p ∧ A ⊆ labels q := by
  obtain ⟨q, he, hq, _⟩ := expand hp (union_mem (lm hp) ha)
    (isCountableIn_union (lm hp) ha (small hp) hc)
    (fun _ h ↦ (mem_union.mp h).elim (sub hp ·) (hs ·))
    (fun _ h ↦ mem_union.mpr (.inl h))
  exact ⟨q, he, hq.symm ▸ (fun _ h ↦ mem_union.mpr (.inr h))⟩

end TopologyByExample.Forcing.Triangle
