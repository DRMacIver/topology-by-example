/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Approachability.RangeSupport

/-!
# A full-height collapse fixes the designated cut

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Approachability

open Set

open Record Expr CantorColouring

variable {L : Type} [LinearOrder L] [WellFoundedLT L] {f : Table L} {m a g d : L}

variable {S : Set L} {t : Record L} {π : L → L}

theorem Compression.fix_keys (h : Compression π S (Iio g))
    (hm : Iic m ⊆ S) {x} (hx : x ∈ keys m) : shrink π x = x := by
  obtain ⟨i, hi, rfl⟩ := hx
  have hk := Iio_subset_Iic_self.trans hm
  rw [shrink_mark, h.fixed (hk hi) ((Iio_subset_Iio (le_of_lt hi)).trans hk)]

omit [WellFoundedLT L] in
theorem Compression.level_lt (h : Compression π S (Iio g)) (ha : a ∈ S)
    (ht : t ∈ support S) (hl : (π a : WithBot L) < (shrink π t).level) :
    (a : WithBot L) < t.level := by
  induction t using cases_record with
  | hb => rw [shrink_base] at hl; exact (not_lt_bot hl).elim
  | hm b k l hb =>
    obtain ⟨hi, hj⟩ := make_mem_support.mp ht
    rw [h.shrink_make hi hb hj] at hl
    exact WithBot.coe_lt_coe.mpr ((h.strict.lt_iff_lt ha hi).mp (WithBot.coe_lt_coe.mp hl))

/-- If the cut moved down, the smaller ordinal would already have a
numbering. Its preimage would enumerate the selected part of the cut,
hence by elementarity the whole cut. -/
theorem Compression.fix_cut (h : Compression π S (Iio g)) (hf : Complete f)
    (he : EarlierElementary f S) (hm : Iic m ⊆ S) (ha : a ∈ S) (hl : m < a)
    (hg : a ≤ g) {I : Index f m} (hc : I.ClosedAt a) : π a = a := by
  by_contra hn
  have ht := lt_of_le_of_ne (h.le ha) hn
  have hma : m < π a :=
    (h.fixed (hm le_rfl) (Iio_subset_Iic_self.trans hm)).symm.trans_lt
      (h.strict (hm le_rfl) ha hl)
  have hi := I.spec _ hma
  obtain ⟨t, hts, hte⟩ := h.records.surj ((hc _ ht).trans_le (mark_strict.monotone hg))
  have hh := h.condensation hf he
  have hu : (a : WithBot L) < t.level :=
    h.level_lt ha hts (by rw [hte]; exact hi.level)
  have ho (x) (hx : x ∈ keys m) (y) (hy : y ∈ support S) :
      (f t).answer [x, y] ↔ shrink π y = mark (I.decode (π a) x) := by
    have hx' := keys_support (Iio_subset_Iic_self.trans hm) hx
    have e := hh.rel 1 [t, x, y] (by change Inside (support S) _; simp [hts, hx', hy])
    change (f t).answer [x, y] ↔
      (f (shrink π t)).answer [shrink π x, shrink π y] at e
    rw [hte, h.fix_keys hm hx, hi.answers x hx] at e
    exact e
  apply hn
  apply h.fixed ha
  apply he.initial hf hm ha hl hts hu
  · intro i hs hil
    obtain ⟨x, hx, hx'⟩ := hi.onto (h.strict hs ha hil)
    exact ⟨x, hx, (ho x hx (mark i) (mark_mem_support.mpr hs)).mpr (by rw [shrink_mark, hx'])⟩
  · intro x hx
    obtain ⟨i, ⟨hs, hil⟩, hi'⟩ := (h.below ha).surj (hi.maps hx)
    refine ⟨i, hs, hil, fun y hy hxy ↦ h.records.inj hy (mark_mem_support.mpr hs) ?_⟩
    rw [(ho x hx y hy).mp hxy, shrink_mark, hi']

end TopologyByExample.Approachability
