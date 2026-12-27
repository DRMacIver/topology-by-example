/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Examples.TaggedRowsEncoding
public import TopologyByExample.Spaces.TaggedRowsDense

/-!
# Dense decisions on old columns

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open TopologyByExample.Forcing.TransitiveModel

namespace TopologyByExample.Forcing.TaggedRows

open _root_.TopologyByExample.Forcing.ThinBranch

open Cardinal CohenSymmetry RankedP TopologyByExample.TaggedRows.Matrix

variable {T : Template} {P : ZFSet.{0}} (v : Coding (Condition T) P)

theorem dense_below (q : Condition T) (F : ZFSet.{0} → Prop)
    (h : ∀ p ≤ q, ∃ r ≤ p, F (v.enc r)) :
    ∃ Q ∈ (Set.univ : Set ZFSet.{0}), Dense P (order v) Q ∧
      ∀ p ∈ Q, Compatible P (order v) (v.enc q) p → F p := by
  refine dense_in v _ fun p ↦ ?_
  by_cases hc : Compatible P (order v) (v.enc q) (v.enc p)
  · obtain ⟨s, hs, hsq, hsp⟩ := hc
    obtain ⟨s, rfl⟩ := v.onto _ hs
    obtain ⟨r, hr, hh⟩ := h s ((mem_order v _ _).mp hsq)
    exact ⟨r, hr.trans ((mem_order v _ _).mp hsp), fun _ ↦ hh⟩
  exact ⟨p, le_rfl, fun h' ↦ (hc h').elim⟩

variable {D I : ZFSet.{0}} (d : Coding Label D) (e : Coding Height I)
  (he : ∀ i j, e.enc i ∈ e.enc j ↔ i < j)
include he

theorem unbounded :
    Unbounded Set.univ I D P (order v) (entries v d e Condition.bits) := by
  refine ⟨persists v d e _ fun _ _ h ↦ Condition.monotone_bits h, ?_, ?_⟩
  · intro x hx y hy
    obtain ⟨x, rfl⟩ := d.onto _ hx
    obtain ⟨i, rfl⟩ := e.onto _ hy
    refine dense_in v _ fun p ↦ ?_
    obtain ⟨q, hq, j, hj, hb⟩ := p.positive x i
    exact ⟨q, hq, _, e.mem j, (he _ _).mpr hj, (entry _ _ _ _ _ _ _).mpr hb⟩
  intro x hx y hy hne
  obtain ⟨x, rfl⟩ := d.onto _ hx
  obtain ⟨y, rfl⟩ := d.onto _ hy
  obtain ⟨a, ha⟩ := T.separate x y (fun h ↦ hne (congrArg _ h))
  refine ⟨_, e.mem a, fun p hp i hi h h' ↦ ?_⟩
  obtain ⟨p, rfl⟩ := v.onto _ hp
  obtain ⟨i, rfl⟩ := e.onto _ hi
  rw [entry] at h h'
  exact (he _ _).mpr (lt_of_not_ge fun hi ↦ ha i hi (p.good h).2.2 (p.good h').2.2)

theorem copies (q : Condition T) :
    Copies Set.univ I D P (order v) (entries v d e Condition.bits)
      (v.enc q) (d.image q.rows) (e.image q.cols) := by
  intro x hx
  obtain ⟨x, rfl⟩ := d.onto _ hx
  refine dense_below v q _ fun p hp ↦ ?_
  obtain ⟨r, hr, i, -, h⟩ := p.positive x (height_bound Set.countable_empty).choose
  have hl := hr.trans hp
  have hx := (r.good h).1
  obtain ⟨y, hy, a, ha⟩ := hl.approx x hx
  refine ⟨r, hr, _, d.mem_image.mpr hy, _, e.mem a, fun s hs hsr i hi ↦ ?_⟩
  obtain ⟨s, rfl⟩ := v.onto _ hs
  obtain ⟨i, rfl⟩ := e.onto _ (e.image_sub _ hi)
  have hs := (mem_order v _ _).mp hsr
  have hi := e.mem_image.mp hi
  rw [entry, entry, he, hs.keep _ hx _ (hl.cols hi), (hs.trans hl).keep _ hy _ hi]
  exact ha i hi

end TopologyByExample.Forcing.TaggedRows
