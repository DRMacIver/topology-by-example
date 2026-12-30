/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HalfLineBridges.Segments
import Mathlib.Tactic.NormNum

/-!
# Concatenating routes

A concatenation is simple if its pieces meet at their common endpoint only.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.HalfLineBridges

namespace Route

variable {Y : Type*}

/-- Two routes can be joined if they meet only at their common endpoint. -/
structure Joins (f g : Route Y) : Prop where
  /-- The endpoints agree. -/
  eq : f.last = g.first
  /-- No other intersections. -/
  common : ∀ y ∈ f.track, y ∈ g.track → y = f.last

variable {f g : Route Y} (H : f.Joins g)

theorem Joins.back (H : f.Joins g) : g.back.Joins f.back where
  eq := by rw [back_last, back_first, H.eq]
  common := by
    simpa only [back_last, back_track, ← H.eq] using
      (show ∀ y ∈ g.track, y ∈ f.track → y = f.last from fun y u v ↦ H.common y v u)

theorem Joins.parameter (H : f.Joins g) {u v : ℝ}
    (hu : u ∈ Icc (0 : ℝ) 1) (hv : v ∈ Icc (0 : ℝ) 1)
    (he : f.run u = g.run v) : u = 1 ∧ v = 0 := by
  have hh := H.common _ ⟨_, hu, rfl⟩ ⟨_, hv, he.symm⟩
  exact ⟨f.inj hu (right_mem_Icc.mpr zero_le_one) hh,
    g.inj hv (left_mem_Icc.mpr zero_le_one) (he.symm.trans (hh.trans H.eq))⟩

theorem Joins.segment_inj (H : f.Joins g) {r : ℝ → Y} {a b c : ℝ} {h : a < b} {k : b < c}
    (hr : Segment r h f) (hs : Segment r k g) {u v : ℝ} (hu : u ∈ Icc a b)
    (hv : v ∈ Icc b c) (he : r u = r v) : u = v := by
  have hh := H.common _ (hr.mem hu) (he.symm ▸ hs.mem hv)
  exact (hr.inj hu (right_mem_Icc.mpr h.le) (hh.trans hr.last.symm)).trans
    (hs.inj (left_mem_Icc.mpr k.le) hv (hs.first.trans (H.eq.symm.trans (hh.symm.trans he))))

theorem left_pos : (0 : ℝ) < 1 / 2 := by norm_num
theorem right_pos : (1 : ℝ) / 2 < 1 := by norm_num

/-- Piecewise parametrization with a switch at the midpoint. -/
def concat (f g : Route Y) (t : ℝ) : Y :=
  if t ≤ 1 / 2 then f.run ((stretch left_pos).symm t)
  else g.run ((stretch right_pos).symm t)

theorem concat_left (f g : Route Y) : Segment (concat f g) left_pos f := by
  intro t ht
  have h : stretch left_pos t ≤ 1 / 2 :=
    ((stretch left_pos).monotone ht.2).trans_eq (stretch_end left_pos)
  rw [concat, ite_eq_left h, OrderIso.symm_apply_apply]

theorem concat_right (H : f.Joins g) : Segment (concat f g) right_pos g := by
  intro t ht
  rcases ht.1.eq_or_lt with he | he
  · subst t
    rw [stretch_start, (concat_left f g).last, H.eq]
    rfl
  have h : 1 / 2 < stretch right_pos t :=
    (stretch_start right_pos).symm.trans_lt ((stretch right_pos).strictMono he)
  rw [concat, ite_eq_right h.not_ge, OrderIso.symm_apply_apply]

/-- Affine rescaling of two halves. -/
def cat (H : f.Joins g) : Route Y where
  run := concat f g
  inj := by
    intro s hs t ht he
    have L := concat_left f g
    have R := concat_right H
    rcases le_total s (1 / 2) with h | h <;> rcases le_total t (1 / 2) with k | k
    · exact L.inj ⟨hs.1, h⟩ ⟨ht.1, k⟩ he
    · exact H.segment_inj L R ⟨hs.1, h⟩ ⟨k, ht.2⟩ he
    · exact (H.segment_inj L R ⟨ht.1, k⟩ ⟨h, hs.2⟩ he.symm).symm
    · exact R.inj ⟨h, hs.2⟩ ⟨k, ht.2⟩ he

@[simp] theorem cat_first : (cat H).first = f.first := (concat_left f g).first
@[simp] theorem cat_last : (cat H).last = g.last := (concat_right H).last

theorem cat_middle : (cat H).run (1 / 2) = f.last := (concat_left f g).last

@[simp] theorem cat_fromFirst : (cat H).fromFirst = f.fromFirst := (concat_left f g).fromFirst
@[simp] theorem cat_toLast : (cat H).toLast = g.toLast := (concat_right H).toLast

@[simp] theorem cat_track : (cat H).track = f.track ∪ g.track := by
  rw [← (concat_left f g).image, ← (concat_right H).image, ← image_union,
    Icc_union_Icc_eq_Icc left_pos.le right_pos.le]
  rfl

theorem cat_filter : map (cat H).run (𝓝 (1 / 2)) = f.toLast ⊔ g.fromFirst :=
  (concat_left f g).join (concat_right H)

theorem cat_follows {G : Y → Filter Y} (hf : f.Follows G) (hg : g.Follows G)
    (h : f.toLast ⊔ g.fromFirst = G f.last) : (cat H).Follows G := by
  intro t ht
  rcases lt_trichotomy t (1 / 2) with h' | rfl | h'
  · exact (concat_left f g).follows hf ⟨ht.1, h'⟩
  · rw [cat_filter, cat_middle, h]
  · exact (concat_right H).follows hg ⟨h', ht.2⟩

end Route

end TopologyByExample.HalfLineBridges
