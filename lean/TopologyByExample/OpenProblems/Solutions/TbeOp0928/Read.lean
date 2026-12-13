/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0928.Radius
public import TopologyByExample.OpenProblems.Solutions.TbeOp0928.Code
public import TopologyByExample.OpenProblems.Solutions.TbeOp0928.Direction

/-!
# Reading the direction on the positive-radius part

A graph interval with endpoints s and t belongs to block k at
offset v when s+t = 3+2(k+v). Intervals with an earlier centre
are assigned to the initial point. We clear denominators so the
relation extends over the limiting triod, where only the normalized
deficits determine the angular coordinate.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function TopologicalSpace Topology Metric Filter
namespace TopologyByExample.OpenProblems.Solutions.TbeOp0928

open scoped Fin.CommRing
open Knaster54.Winding hiding L

/-- Direction of a parameter. -/
def way (d : Code) := dir d.1 (mix d)

theorem way_c : Continuous way := dir_c.comp (continuous_fst.prodMk mix_c)

theorem way_eq (d e : Code) : way d = way e ↔ Coincide d e := by
  rw [way, way, dir_eq_iff]
  constructor
  · rintro (⟨hd, he, hw⟩ | ⟨k, l, hd, he, h⟩)
    · rw [mix_lim hd, mix_lim he] at hw
      exact Or.inl ⟨hd, he, hw⟩
    · exact Or.inr ⟨k, l, d.2.1, d.2.2, e.2.1, e.2.2, Prod.ext hd rfl, Prod.ext he rfl, h⟩
  · rintro (⟨hd, he, hw⟩ | ⟨k, l, t, u, s, v, rfl, rfl, h⟩)
    · exact Or.inl ⟨hd, he, by rw [mix_lim hd, mix_lim he]; exact hw⟩
    · exact Or.inr ⟨k, l, rfl, rfl, h⟩

/-- The two bounds prevent spurious extra solutions at vanishing heights. -/
def Regular (a : P) (d : Code) : Prop :=
  lo a.val ≤ R d.1 ∧ R d.1 ≤ 6 * lo a.val ∧ vec a = bary d ∧
    R d.1 * (lo a.val + hi a.val) =
      lo a.val * hi a.val * (2 + R d.1 * (3 + 2 * d.2.1))

/-- Clip the initial interval of centres to the start of the winding ray. -/
def Early (a : P) (d : Code) : Prop :=
  d = code 0 0 0 ∧ 1 ≤ 4 * lo a.val ∧ lo a.val + hi a.val ≤ 5 * lo a.val * hi a.val

/-- All valid descriptions of a direction. -/
def Reads (a : P) (d : Code) : Prop := Regular a d ∨ Early a d

theorem reads_closed : IsClosed {p : P × Code | Reads p.1 p.2} := by
  have cl : Continuous (fun p : P × Code => lo p.1.val) :=
    lo_c.comp (continuous_subtypeVal.comp continuous_fst)
  have ch : Continuous (fun p : P × Code => hi p.1.val) :=
    hi_c.comp (continuous_subtypeVal.comp continuous_fst)
  have cr : Continuous (fun p : P × Code => R p.2.1) := R_c.comp continuous_snd.fst
  have ct : Continuous (fun p : P × Code => (p.2.2.1 : ℝ)) :=
    continuous_subtypeVal.comp continuous_snd.snd.fst
  exact ((isClosed_le cl cr).inter ((isClosed_le cr (continuous_const.mul cl)).inter
    ((isClosed_eq (vec_c.comp continuous_fst) (bary_c.comp continuous_snd)).inter
      (isClosed_eq (cr.mul (cl.add ch)) ((cl.mul ch).mul
        (continuous_const.add (cr.mul (continuous_const.add (continuous_const.mul ct))))))))).union
    ((isClosed_eq continuous_snd continuous_const).inter
      ((isClosed_le continuous_const (continuous_const.mul cl)).inter
        (isClosed_le (cl.add ch) ((continuous_const.mul cl).mul ch))))

private theorem regular_eq {a : P} {s t : ℝ} (h : Segment a.val s t)
    (k : ℕ) (v : unitInterval) :
    z k * (lo a.val + hi a.val) = lo a.val * hi a.val * (2 + z k * (3 + 2 * v)) ↔
      s + t = 3 + 2 * ((k : ℝ) + v) := by
  rw [h.first, h.last]
  have hs := h.start
  have ht := hs.trans h.order
  unfold z
  field_simp
  constructor <;> intro he <;> linarith

theorem regular_iff {a : P} {s t : ℝ} (h : Segment a.val s t)
    (k : ℕ) (v u : unitInterval) :
    Regular a (code k v u) ↔ s + t = 3 + 2 * ((k : ℝ) + v) ∧ vec a = weights k u := by
  constructor
  · rintro ⟨_, _, hw, he⟩
    exact ⟨(regular_eq h k v).mp he, hw⟩
  · rintro ⟨he, hw⟩
    refine ⟨?_, ?_, hw, (regular_eq h k v).mpr he⟩
    · rw [h.last]
      exact z_anti.antitoneOn (by exact Nat.cast_nonneg k) (h.start.trans h.order)
        (by linarith [v.property.1, h.order])
    · change z k ≤ 6 * lo a.val
      rw [h.last]
      have hs := h.start
      have ht := hs.trans h.order
      unfold z
      field_simp
      linarith [v.property.2]

private theorem early_iff {a : P} {s t : ℝ} (h : Segment a.val s t) (d : Code) :
    Early a d ↔ d = code 0 0 0 ∧ s + t ≤ 3 := by
  unfold Early
  rw [h.first, h.last]
  have hs := h.start
  have ht := hs.trans h.order
  unfold z
  field_simp
  constructor
  · rintro ⟨e, _, hh⟩
    exact ⟨e, by linarith⟩
  · rintro ⟨e, hh⟩
    exact ⟨e, by linarith, by linarith⟩

theorem reads_exists (a : P) : ∃ d, Reads a d := by
  rcases (hi_nn a.val).eq_or_lt with h0 | h0
  · obtain ⟨i, u, hu⟩ := vec_exists a
    have hl : lo a.val = 0 := le_antisymm (h0 ▸ lo_hi a.val) (lo_nn a.val)
    refine ⟨(rim i, 0, u), Or.inl ⟨by rw [hl]; exact le_rfl, ?_, hu, ?_⟩⟩ <;> simp [hl]
  obtain ⟨s, t, h⟩ := segment_exists (lo_pos h0 (loss_pos a))
  by_cases he : s + t ≤ 3
  · exact ⟨_, Or.inr ((early_iff h _).mpr ⟨rfl, he⟩)⟩
  let c := (s + t - 3) / 2
  have hc : 0 ≤ c := by unfold c; linarith
  let k := ⌊c⌋₊
  have hl : (k : ℝ) ≤ c := Nat.floor_le hc
  have hu : c < k + 1 := Nat.lt_floor_add_one c
  let v : unitInterval := ⟨c - k, by constructor <;> linarith⟩
  have hlen := len h (loss_small a)
  have hh : (↑(k + 2 : ℕ) : ℝ) ∈ Icc s t := by
    unfold c at hl hu
    push_cast
    constructor <;> linarith
  have hw := tip_hit (n := k + 2) (h.mem hh)
  rw [Nat.cast_add, Nat.cast_ofNat] at hw
  obtain ⟨u, hu⟩ := vec_at a k hw
  refine ⟨_, Or.inl ((regular_iff h k v u).mpr ⟨?_, hu⟩)⟩
  change s + t = 3 + 2 * ((k : ℝ) + (c - k))
  unfold c
  ring

private theorem regular_early {a : P} {d e : Code} (hd : Regular a d) (he : Early a e) :
    Coincide d e := by
  have hl : 0 < lo a.val := by linarith [he.2.1]
  obtain ⟨s, t, h⟩ := segment_exists hl
  obtain ⟨rfl, he⟩ := (early_iff h e).mp he
  rcases code_cases d with h0 | ⟨k, v, u, rfl⟩
  · exact (hl.not_ge (hd.1.trans h0.le)).elim
  obtain ⟨hc, hw⟩ := (regular_iff h k v u).mp hd
  have hk : k = 0 := by exact_mod_cast (show (k : ℝ) = 0 by linarith [v.property.1])
  subst k
  rw [Nat.cast_zero] at hc hw
  have hv : v = 0 := Subtype.ext (show (v : ℝ) = 0 by linarith [v.property.1])
  subst v
  have hlen := len h (loss_small a)
  have h1 : loss a.val ((2 : L) + 2) = 0 := by
    have e : (2 : L) + 2 = ↑(1 : ℕ) := by decide
    rw [e]
    apply tip_hit
    apply h.mem
    change s ≤ ↑(1 : ℕ) ∧ ↑(1 : ℕ) ≤ t
    norm_num at hc ⊢
    constructor <;> linarith
  obtain ⟨w, ew⟩ := vec_at a 2 h1
  have h' : weights 2 w = weights (2 + 1) u := ew.symm.trans hw
  obtain ⟨_, rfl⟩ := weights_next h'
  exact Or.inr ⟨0, 0, 0, 0, 0, 0, rfl, rfl, rfl⟩

theorem reads_unique (a : P) (d e : Code) (hd : Reads a d) (he : Reads a e) :
    Coincide d e := by
  rcases hd with hd | hd <;> rcases he with he | he
  · rcases (lo_nn a.val).eq_or_lt with hl | hl
    · have nn (d : Code) : 0 ≤ R d.1 := d.1.val.1.property.1
      exact Or.inl ⟨by linarith [hd.2.1, nn d], by linarith [he.2.1, nn e],
        hd.2.2.1.symm.trans he.2.2.1⟩
    obtain ⟨s, t, h⟩ := segment_exists hl
    rcases code_cases d with h0 | ⟨k, v, u, rfl⟩
    · exact (hl.not_ge (hd.1.trans h0.le)).elim
    rcases code_cases e with h0 | ⟨l, x, y, rfl⟩
    · exact (hl.not_ge (he.1.trans h0.le)).elim
    obtain ⟨hc, hw⟩ := (regular_iff h k v u).mp hd
    obtain ⟨hc', hw'⟩ := (regular_iff h l x y).mp he
    exact coincide_finite (by linarith) (hw.symm.trans hw')
  · exact regular_early hd he
  · exact (regular_early he hd).symm
  · rw [hd.1, he.1, ← way_eq]

theorem direction_exists :
    ∃ g : P → S, Continuous g ∧ ∀ a d, Reads a d → g a = way d :=
  factor_closed Reads reads_closed reads_exists way way_c
    (fun a d e hd he => (way_eq d e).mpr (reads_unique a d e hd he))

end TopologyByExample.OpenProblems.Solutions.TbeOp0928
