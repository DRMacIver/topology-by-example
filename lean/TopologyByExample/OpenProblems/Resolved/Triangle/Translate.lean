/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.Triangle.Cut
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Transporting rows across a cut

When a condition below the cut extends the restriction of a larger square,
choose representatives on the common square. A row using a new label below the cut
can have the cut itself added to its representative, locking one column to zero.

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

variable {p q r s t d j f : ZFSet.{u}}

/-- A square p, its restriction r, and a local extension q of r. -/
structure Span (M : Set ZFSet.{u}) [TransitiveModel M] (d p q r : ZFSet.{u}) : Prop where
  hd : d ∈ K M
  hw : aleph1In M ⊆ d
  pr : (poset M).Le p r
  qr : (poset M).Le q r
  eq : labels r = labels p ∩ d
  low : labels q ⊆ d

theorem Span.root (h : Span M d p q r) {a} (ha : a ∈ labels p) (he : a ∈ d) :
    a ∈ labels r := h.eq.symm ▸ mem_inter.mpr ⟨ha, he⟩

theorem Span.lowr (h : Span M d p q r) : labels r ⊆ d := (inc h.qr).trans h.low

/-- What the representative of each local row must satisfy. -/
def Represents (d p q r s t : ZFSet.{u}) : Prop :=
  EqOn (bits (labels r)) (row p t) (row q s) ∧
  (s ⊆ labels r → t = s) ∧
  (¬ s ⊆ labels r → d ∈ labels p → d ∈ t)

theorem Span.rep (h : Span M d p q r) (hs : s ∈ finSubsetsIn M (labels q)) :
    ∃ t ∈ finSubsetsIn M (labels p), Represents d p q r s t := by
  have hr := h.pr.mem_right
  have hp := h.pr.mem_left
  have hq := h.qr.mem_left
  have ep := (le_iff.mp h.pr).2.2
  have eq := (le_iff.mp h.qr).2.2
  by_cases he : s ⊆ labels r
  · have ht := mem_finSubsetsIn_of_finite (lm hr) (finite_of_mem_finSubsetsIn (lm hq) hs) he
    exact ⟨_, inc_fin h.pr ht, (ep.2.1 _ ht).trans (eq.2.1 _ ht).symm,
      fun _ ↦ rfl, fun hn ↦ (hn he).elim⟩
  obtain ⟨t, ht, hv⟩ := eq.2.2 _ hs
  have ha := (ep.2.1 _ ht).trans hv.symm
  have ht' := inc_fin h.pr ht
  by_cases hd : d ∈ labels p
  case neg => exact ⟨_, ht', ha, fun hn ↦ (he hn).elim, fun _ hn ↦ (hd hn).elim⟩
  have hu := insert_mem_finSubsetsIn (lm hp) hd ht'
  refine ⟨_, hu, CoverRows.EqOn.trans ?_ ha, fun hn ↦ (he hn).elim, fun _ _ ↦ mem_insert _ _⟩
  intro b hb
  obtain ⟨j, hj, i, hi, rfl⟩ := mem_prod.mp hb
  refine (good hp hu (inc h.pr hj) (inc h.pr hi)).2 _ ht' ?_
  intro a hac
  have had : a ∈ d := by
    rcases mem_insert_iff.mp hac with rfl | e
    · exact h.lowr hj
    exact ((prm M).ord.mem h.hd).subset_of_mem (h.lowr hj) e
  rw [mem_insert_iff, or_iff_right (show a ≠ d from fun e ↦ mem_irrefl _ (e ▸ had))]

/-- A simultaneous choice of representatives. -/
def MapOK (M : Set ZFSet.{u}) [TransitiveModel M] (d p q r f : ZFSet.{u}) : Prop :=
  f ∈ M ∧ ∀ s ∈ finSubsetsIn M (labels q),
    apply f s ∈ finSubsetsIn M (labels p) ∧ Represents d p q r s (apply f s)

theorem Span.select (h : Span M d p q r) : ∃ f, MapOK M d p q r f := by
  have hd := trans (km M) h.hd
  have hp := obj h.pr.mem_left
  have hq := obj h.qr.mem_left
  have hr := obj h.qr.mem_right
  obtain ⟨f, hf, hff, he⟩ := exists_selector_of_definable
    (finSubsetsIn_mem (lm h.qr.mem_left)) (finSubsetsIn_mem (lm h.pr.mem_left))
    (P := Represents d p q r)
    (by unfold Represents EqOn bits labels row line left right; zfdef)
    fun _ hs ↦ h.rep hs
  exact ⟨_, hf, fun _ hs ↦ ⟨apply_mem_codomain hff hs, he _ hs⟩⟩

/-- Send the part below d to its representative and retain the part from d on. -/
def send (d q f s : ZFSet.{u}) := apply f (s ∩ labels q) ∪ (s \ d)

theorem Span.send_mem (h : Span M d p q r) (hf : MapOK M d p q r f)
    (hs : s ∈ finSubsetsIn M (labels p ∪ labels q)) :
    send d q f s ∈ finSubsetsIn M (labels p) := by
  have hp := lm h.pr.mem_left
  have hq := lm h.qr.mem_left
  have hu := union_mem hp hq
  refine union_mem_finSubsetsIn hp (hf.2 _ (fin_cut hu hq hs)).1
    (mem_finSubsetsIn_of_finite hp ((finite_of_mem_finSubsetsIn hu hs).subset
      (fun _ e ↦ (mem_sdiff.mp e).1)) ?_)
  intro a ha
  have e := mem_sdiff.mp ha
  exact (mem_union.mp (subset_of_mem_finSubsetsIn hu hs e.1)).resolve_right
    fun h' ↦ e.2 (h.low h')

theorem Span.send_old (h : Span M d p q r) (hf : MapOK M d p q r f)
    (hs : s ∈ finSubsetsIn M (labels p)) : send d q f s = s := by
  have ht := subset_of_mem_finSubsetsIn (lm h.pr.mem_left) hs
  have ho : s ∩ labels q ⊆ labels r := fun _ he ↦
    h.root (ht (mem_inter.mp he).1) (h.low (mem_inter.mp he).2)
  rw [send, (hf.2 _ (fin_cut (lm h.pr.mem_left) (lm h.qr.mem_left) hs)).2.2.1 ho]
  ext a
  rw [mem_union, mem_inter, mem_sdiff]
  refine ⟨fun he ↦ he.elim And.left And.left, fun ha ↦ ?_⟩
  by_cases he : a ∈ d
  · exact .inl ⟨ha, inc h.qr (h.root (ht ha) he)⟩
  exact .inr ⟨ha, he⟩

theorem Span.send_agree (h : Span M d p q r) (hj : j ∈ labels p) (hn : j ∉ d)
    (e : Agree j s t) : Agree j (send d q f s) (send d q f t) := by
  have hd := (((prm M).ord.mem (sub h.pr.mem_left hj)).mem_or_subset
    ((prm M).ord.mem h.hd)).resolve_left hn
  have he : s ∩ labels q = t ∩ labels q := by
    ext a
    rw [mem_inter, mem_inter]
    exact and_congr_left fun ha ↦ e _ (mem_insert_iff.mpr (.inr (hd (h.low ha))))
  intro a ha
  rw [send, send, he, mem_union, mem_union, mem_sdiff, mem_sdiff, e _ ha]

end TopologyByExample.Forcing.Triangle
