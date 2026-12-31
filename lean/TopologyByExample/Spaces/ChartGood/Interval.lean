/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.GoodManifoldPart01

/-!
# Stretching a band of the long strip

Inside a gap between two successive ordinal cuts choose two points.
Map the interval between them onto the interval from the first point
to the next ordinal cut.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.ChartGood

open GoodManifold

/-- A closed band strictly between two consecutive ordinal cuts. -/
structure Band where
  /-- The ordinal before the band. -/
  i : Index
  /-- Left end of the band. -/
  left : LongRay
  /-- Right end of the band. -/
  right : LongRay
  /-- The band lies beyond the first cut. -/
  before : cut i < left
  /-- The band has positive length. -/
  ordered : left < right
  /-- The next cut lies beyond the band. -/
  after : right < cut (next i)

namespace Band

/-- Such a band may be chosen beyond any prescribed point. -/
theorem beyond (s : OpenLongRay) : ∃ B : Band, s.val < B.left := by
  let i := next (indexEquiv.symm (ofLex s.val).1)
  have h : s.val < cut i := by
    simpa only [i, cut, next, OrderIso.apply_symm_apply, LongRay.ofOmegaOne] using
      LongRay.lt_toLex_succ s.val
  obtain ⟨x, hx, hy⟩ := exists_between (strictMono_cut (lt_next i))
  obtain ⟨y, hxy, hy'⟩ := exists_between hy
  exact ⟨⟨i, x, y, hx, hxy, hy'⟩, h.trans hx⟩

variable (B : Band)

/-- The next positive ordinal. -/
def stop : PositiveIndex := ⟨next B.i, (zero_le B.i).trans_lt (lt_next B.i)⟩

/-- No attached point projects into the band. -/
theorem no_cut (a : PositiveIndex) : cut a.val ∉ Icc B.left B.right := by
  intro h
  have hi := (lt_next_iff a.val B.i).mp
    (strictMono_cut.lt_iff_lt.mp (h.2.trans_lt B.after))
  exact B.before.not_ge (h.1.trans (strictMono_cut.monotone hi))

/-- The chosen order isomorphism of the two bands. -/
def iso : Icc B.left B.right ≃o Icc B.left (cut B.stop.val) :=
  Classical.choice (nonempty_orderIso_longRay_Icc B.ordered (B.ordered.trans B.after))

/-- Clamp a longitude to the starting band. -/
def clip (x : LongRay) : Icc B.left B.right :=
  ⟨max B.left (min x B.right), le_max_left _ _, max_le B.ordered.le (min_le_right _ _)⟩

/-- Interpolate to the next ordinal cut. -/
def travel (x : LongRay) : OpenLongRay :=
  ⟨(B.iso (B.clip x)).val, (bot_le.trans_lt B.before).trans_le (B.iso (B.clip x)).property.1⟩

/-- Interpolation is continuous. -/
theorem continuous_travel : Continuous B.travel := by
  have hc : Continuous B.clip :=
    (continuous_const.max (continuous_id.min continuous_const)).subtype_mk _
  exact (continuous_subtypeVal.comp (B.iso.continuous.comp hc)).subtype_mk _

/-- The interpolated point stays in the bounded interval. -/
theorem travel_mem (x : LongRay) :
    (B.travel x).val ∈ Icc B.left (cut B.stop.val) := (B.iso (B.clip x)).property

/-- The left endpoint stays fixed. -/
theorem travel_left : (B.travel B.left).val = B.left := by
  have he : B.clip B.left = ⟨B.left, le_rfl, B.ordered.le⟩ :=
    Subtype.ext (by simp [clip, min_eq_left B.ordered.le])
  change (B.iso (B.clip B.left)).val = B.left
  rw [he]
  exact intervalIso_left B.ordered.le (B.ordered.trans B.after).le B.iso

/-- The right endpoint now projects to the next cut. -/
theorem travel_right : B.travel B.right = positiveCut B.stop := by
  have he : B.clip B.right = ⟨B.right, B.ordered.le, le_rfl⟩ :=
    Subtype.ext (by simp [clip, max_eq_right B.ordered.le])
  apply Subtype.ext
  change (B.iso (B.clip B.right)).val = cut B.stop.val
  rw [he]
  exact intervalIso_right B.ordered.le (B.ordered.trans B.after).le B.iso

end Band

end TopologyByExample.ChartGood
