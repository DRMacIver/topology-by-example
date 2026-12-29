/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.Triangle.Translate
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Amalgamating at a cut

Read columns below the cut from the local square and all remaining columns from
the transported row. The second bit index is below the cut whenever a bit is one.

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

variable {p q r s t d j i f : ZFSet.{u}}

/-- The amalgam of a square and a local extension. -/
def join (M : Set ZFSet.{u}) [TransitiveModel M] (d p q f : ZFSet.{u}) :=
  ZFSet.pairSep (fun s b ↦ (left b ∈ d ∧ b ∈ row q (s ∩ labels q)) ∨
    (left b ∉ d ∧ b ∈ row p (send d q f s)))
    (finSubsetsIn M (labels p ∪ labels q)) (bits (labels p ∪ labels q))

theorem Span.join_mem (h : Span M d p q r) (hf : MapOK M d p q r f) :
    join M d p q f ∈ M := by
  have hd := trans (km M) h.hd
  have hp := obj h.pr.mem_left
  have hq := obj h.qr.mem_left
  have he := hf.1
  have hu := union_mem (lm h.pr.mem_left) (lm h.qr.mem_left)
  have hs : Definable2 M fun t s : ZFSet.{u} ↦ t = s \ d := by
    have e : Definable2 M fun t s : ZFSet.{u} ↦ t = ZFSet.sep (fun x ↦ x ∉ d) s := by zfdef
    exact e.of_iff fun ρ _ ↦ by
      dsimp only
      rw [show ZFSet.sep (fun x ↦ x ∉ d) (ρ 1) = ρ 1 \ d from
        ZFSet.ext fun _ ↦ mem_sep.trans mem_sdiff.symm]
  exact pairSep_mem (by
    unfold send labels row line left right
    zfdef
    exact .app1 hs (fun _ h ↦ sdiff_mem h hd) (.var 0))
    (finSubsetsIn_mem hu) (bits_mem hu)

theorem join_low (hs : s ∈ finSubsetsIn M (labels p ∪ labels q)) (hj : j ∈ labels p ∪ labels q)
    (hi : i ∈ labels p ∪ labels q) (hd : j ∈ d) :
    pair j i ∈ line (join M d p q f) s ↔ pair j i ∈ row q (s ∩ labels q) := by
  have hb : pair j i ∈ bits (labels p ∪ labels q) := pair_mem_prod.mpr ⟨hj, hi⟩
  simp only [join, mem_line, pair_mem_pairSep, hs, hb, left_pair, hd, true_and, not_true,
    false_and, or_false]

theorem join_high (hs : s ∈ finSubsetsIn M (labels p ∪ labels q)) (hj : j ∈ labels p ∪ labels q)
    (hi : i ∈ labels p ∪ labels q) (hd : j ∉ d) :
    pair j i ∈ line (join M d p q f) s ↔ pair j i ∈ row p (send d q f s) := by
  have hb : pair j i ∈ bits (labels p ∪ labels q) := pair_mem_prod.mpr ⟨hj, hi⟩
  simp only [join, mem_line, pair_mem_pairSep, hs, hb, left_pair, hd, true_and, not_false_eq_true,
    false_and, false_or]

theorem row_bits (hp : p ∈ pool M) (he : pair j i ∈ row p s) :
    j ∈ labels p ∧ i ∈ labels p :=
  pair_mem_prod.mp (pair_mem_prod.mp (mat_sub hp (mem_line.mp he))).2

theorem Span.join_good (h : Span M d p q r) (hf : MapOK M d p q r f) :
    Good M (labels p ∪ labels q) (join M d p q f) := by
  have hp := h.pr.mem_left
  have hq := h.qr.mem_left
  have hu := union_mem (lm hp) (lm hq)
  refine ⟨?_, fun s hs j hj i hi ↦ ?_⟩
  · intro z hz
    obtain ⟨x, hx, b, hb, rfl, _⟩ := mem_pairSep.mp hz
    exact pair_mem_prod.mpr ⟨hx, hb⟩
  by_cases hd : j ∈ d
  · rw [join_low hs hj hi hd]
    refine ⟨fun he ↦ ?_, fun t ht e ↦ ?_⟩
    · obtain ⟨hj', hi'⟩ := row_bits hq he
      have hh := (good hq (fin_cut hu (lm hq) hs) hj' hi').1 he
      exact ⟨fun hx ↦ hh.1 (mem_inter.mpr ⟨hx, hj'⟩), hh.2⟩
    rw [join_low ht hj hi hd]
    by_cases v : j ∈ labels q ∧ i ∈ labels q
    · exact (good hq (fin_cut hu (lm hq) hs) v.1 v.2).2 _
        (fin_cut hu (lm hq) ht) (e.cut _)
    exact iff_of_false (fun x ↦ v (row_bits hq x)) (fun x ↦ v (row_bits hq x))
  rw [join_high hs hj hi hd]
  refine ⟨fun he ↦ ?_, fun t ht e ↦ ?_⟩
  · obtain ⟨hj', hi'⟩ := row_bits hp he
    have hh := (good hp (h.send_mem hf hs) hj' hi').1 he
    exact ⟨fun hx ↦ hh.1 (mem_union.mpr (.inr (mem_sdiff.mpr ⟨hx, hd⟩))), hh.2⟩
  rw [join_high ht hj hi hd]
  by_cases v : j ∈ labels p ∧ i ∈ labels p
  · exact (good hp (h.send_mem hf hs) v.1 v.2).2 _
      (h.send_mem hf ht) (h.send_agree v.1 hd e)
  exact iff_of_false (fun x ↦ v (row_bits hp x)) (fun x ↦ v (row_bits hp x))

theorem Span.left_bits (h : Span M d p q r) (hf : MapOK M d p q r f)
    (hs : s ∈ finSubsetsIn M (labels p ∪ labels q)) :
    EqOn (bits (labels p)) (line (join M d p q f) s) (row p (send d q f s)) := by
  intro b hb
  obtain ⟨j, hj, i, hi, rfl⟩ := mem_prod.mp hb
  have incl : labels p ⊆ labels p ∪ labels q := fun _ e ↦ mem_union.mpr (.inl e)
  by_cases hd : j ∈ d
  case neg => exact join_high hs (incl hj) (incl hi) hd
  rw [join_low hs (incl hj) (incl hi) hd]
  by_cases he : i ∈ d
  case neg =>
    exact iff_of_false (fun e ↦ he (h.low (row_bits h.qr.mem_left e).2))
      (fun e ↦ he (h.hw ((good h.pr.mem_left (h.send_mem hf hs) hj hi).1 e).2))
  have hu := union_mem (lm h.pr.mem_left) (lm h.qr.mem_left)
  obtain ⟨ht, hv, _⟩ := hf.2 _ (fin_cut hu (lm h.qr.mem_left) hs)
  refine (hv _ (pair_mem_prod.mpr ⟨h.root hj hd, h.root hi he⟩)).symm.trans
    ((good h.pr.mem_left ht hj hi).2 _ (h.send_mem hf hs) ?_)
  intro a ha
  have had : a ∈ d := by
    rcases mem_insert_iff.mp ha with rfl | e
    · exact hd
    exact ((prm M).ord.mem h.hd).subset_of_mem hd e
  simp only [send, mem_union, mem_sdiff, had, not_true, and_false, or_false]

theorem Span.amalgam (h : Span M d p q r) :
    ∃ u, (poset M).Le u p ∧ (poset M).Le u q ∧
      ∀ s ∈ finSubsetsIn M (labels q), ¬ s ⊆ labels r → d ∈ labels p →
        ∀ i ∈ labels p, pair d i ∉ row u s := by
  obtain ⟨f, hf⟩ := h.select
  have hp := h.pr.mem_left
  have hq := h.qr.mem_left
  have hu := union_mem (lm hp) (lm hq)
  let m := join M d p q f
  let u := pair (labels p ∪ labels q) m
  have hv : u ∈ pool M := pack (km M) hu
    (fun _ e ↦ (mem_union.mp e).elim (sub hp ·) (sub hq ·))
    (isCountableIn_union (lm hp) (lm hq) (small hp) (small hq)) (h.join_mem hf) (h.join_good hf)
  have incl : labels p ⊆ labels p ∪ labels q := fun _ e ↦ mem_union.mpr (.inl e)
  have incr : labels q ⊆ labels p ∪ labels q := fun _ e ↦ mem_union.mpr (.inr e)
  refine ⟨u, le_iff.mpr ⟨hv, hp, ?_⟩, le_iff.mpr ⟨hv, hq, ?_⟩, ?_⟩
  · simp only [Extends, u, lab_pair, row_pair]
    refine ⟨incl, fun s hs ↦ ?_, fun _ hs ↦ ⟨_, h.send_mem hf hs, h.left_bits hf hs⟩⟩
    have e := h.left_bits hf (fin_mono (lm hp) hu incl hs)
    rwa [h.send_old hf hs] at e
  · have key {s} (hs : s ∈ finSubsetsIn M (labels p ∪ labels q)) :
        EqOn (bits (labels q)) (line m s) (row q (s ∩ labels q)) := by
      intro b hb
      obtain ⟨j, hj, i, hi, rfl⟩ := mem_prod.mp hb
      exact join_low hs (incr hj) (incr hi) (h.low hj)
    simp only [Extends, u, lab_pair, row_pair]
    refine ⟨incr, fun s hs ↦ ?_, fun _ hs ↦ ⟨_, fin_cut hu (lm hq) hs, key hs⟩⟩
    have e := key (fin_mono (lm hq) hu incr hs)
    rwa [cut_self (subset_of_mem_finSubsetsIn (lm hq) hs)] at e
  intro s hs hn hd i hi he
  have ht := fin_mono (lm hq) hu incr hs
  have hh := (h.left_bits hf ht _ (pair_mem_prod.mpr ⟨hd, hi⟩)).mp
    (by simpa only [u, row_pair, m] using he)
  refine ((good hp (h.send_mem hf ht) hd hi).1 hh).1 (mem_union.mpr (.inl ?_))
  rw [cut_self (subset_of_mem_finSubsetsIn (lm hq) hs)]
  exact (hf.2 _ hs).2.2.2 hn hd

end TopologyByExample.Forcing.Triangle
