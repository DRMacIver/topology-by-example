/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.DirectionalInterval

/-!
# Basic open segments

The inward labels take care of the endpoints. An ordinary point
has a basis of segments omitting the other two labels over its own
coordinate. Both sorts of neighbourhood contain the ordinary interior.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace
open scoped unitInterval

namespace TopologyByExample.DirectionalInterval

open Point
variable {a b t : ℝ} {p : Point}

/-- The inward labels bound all coordinates in a segment. -/
theorem coord_mem (hab : a < b) (hp : p ∈ segment a b) : coord p ∈ Icc a b := by
  rcases hp with hp | rfl | rfl
  · exact Ioo_subset_Icc_self hp
  · exact ⟨le_rfl, hab.le⟩
  exact ⟨hab.le, le_rfl⟩

/-- The left label at the right endpoint can be approached within the segment. -/
theorem mem_left_sector (hab : a < b) (hp : p ∈ segment a b) : p ∈ sector (left b) := by
  rcases hp with hp | rfl | rfl
  · exact Or.inr hp.2
  · exact Or.inr hab
  exact mem_sector _

/-- The right label at the left endpoint can be approached within the segment. -/
theorem mem_right_sector (hab : a < b) (hp : p ∈ segment a b) : p ∈ sector (right a) := by
  rcases hp with hp | rfl | rfl
  · exact Or.inr hp.1
  · exact mem_sector _
  exact Or.inr hab

/-- The inward labels make a segment open at both endpoints. -/
theorem isOpen_segment (hab : a < b) : IsOpen (segment a b) := by
  apply isOpen_iff.mpr
  rintro p (hp | rfl | rfl)
  · exact ⟨_, isOpen_Ioo.mem_nhds hp, fun _ h ↦ Or.inl h.1⟩
  · refine ⟨Iio b, gt_mem_nhds hab, ?_⟩
    rintro q ⟨hq, rfl | hs⟩
    · exact Or.inr (Or.inl rfl)
    exact Or.inl ⟨hs, hq⟩
  refine ⟨Ioi a, lt_mem_nhds hab, ?_⟩
  rintro q ⟨hq, rfl | hs⟩
  · exact Or.inr (Or.inr rfl)
  exact Or.inl ⟨hq, hs⟩

/-- An open subset of a segment containing both inward labels and the ordinary interior. -/
structure Block where
  /-- Lower endpoint. -/
  a : ℝ
  /-- Upper endpoint. -/
  b : ℝ
  /-- The endpoints are strictly ordered. -/
  lt : a < b
  /-- The underlying subset. -/
  carrier : Set Point
  /-- The subset is open. -/
  isOpen : IsOpen carrier
  /-- The segment bounds the subset. -/
  sub : carrier ⊆ segment a b
  /-- The left endpoint is present with the inward label. -/
  start : right a ∈ carrier
  /-- The right endpoint is present with the inward label. -/
  finish : left b ∈ carrier
  /-- All ordinary interior points are present. -/
  inner : ∀ t ∈ Ioo a b, ordinary t ∈ carrier

namespace Block

/-- A full segment is a block. -/
def full (a b : ℝ) (hab : a < b) : Block :=
  ⟨a, b, hab, segment a b, isOpen_segment hab, subset_rfl, Or.inr (Or.inl rfl),
    Or.inr (Or.inr rfl), fun _ h ↦ Or.inl h⟩

/-- Remove both one-sided labels at one interior coordinate. -/
def punctured (a t b : ℝ) (ha : a < t) (hb : t < b) : Block where
  a := a
  b := b
  lt := ha.trans hb
  carrier := segment a b ∩ sector (ordinary t)
  isOpen := (isOpen_segment (ha.trans hb)).inter (isOpen_sector _)
  sub := inter_subset_left
  start := ⟨Or.inr (Or.inl rfl), Or.inr ha.ne⟩
  finish := ⟨Or.inr (Or.inr rfl), Or.inr hb.ne'⟩
  inner x hx := ⟨Or.inl hx, (eq_or_ne x t).imp (congrArg ordinary) id⟩

/-- The unit segment block. -/
def unit := full 0 1 zero_lt_one

/-- Blocks refine every open neighbourhood, including those at either split endpoint. -/
theorem refine_open {U : Set Point} (ho : IsOpen U) (hp : p ∈ U) :
    ∃ B : Block, p ∈ B.carrier ∧ B.carrier ⊆ U := by
  obtain ⟨V, hv, hs⟩ := isOpen_iff.mp ho p hp
  obtain ⟨c, d, ⟨hc, hd⟩, hcd⟩ := mem_nhds_iff_exists_Ioo_subset.mp hv
  obtain ⟨a, hca, ha⟩ := exists_between hc
  obtain ⟨b, hb, hbd⟩ := exists_between hd
  rcases p with t | t | t
  · refine ⟨full a t ha, Or.inr (Or.inr rfl), ?_⟩
    intro q hq
    obtain ⟨hl, hr⟩ := coord_mem ha hq
    exact hs ⟨hcd ⟨hca.trans_le hl, hr.trans_lt hd⟩, mem_left_sector ha hq⟩
  · refine ⟨punctured a t b ha hb, ⟨Or.inl ⟨ha, hb⟩, mem_sector _⟩, ?_⟩
    intro q hq
    obtain ⟨hl, hr⟩ := coord_mem (ha.trans hb) hq.1
    exact hs ⟨hcd ⟨hca.trans_le hl, hr.trans_lt hbd⟩, hq.2⟩
  refine ⟨full t b hb, Or.inr (Or.inl rfl), ?_⟩
  intro q hq
  obtain ⟨hl, hr⟩ := coord_mem hb hq
  exact hs ⟨hcd ⟨hc.trans_le hl, hr.trans_lt hbd⟩, mem_right_sector hb hq⟩

/-- An ordinary point internal to the interval can always be chosen
on the prescribed side, with room to vary. -/
theorem accessible (B : Block) (hp : p ∈ B.carrier) :
    (Ioo B.a B.b ∩ approach p).Nonempty := by
  have h := B.sub hp
  rcases p with t | t | t
  · have ht : B.a < t := (mem_right_sector B.lt h).resolve_left (by simp)
    obtain ⟨x, hx, hxt⟩ := exists_between ht
    exact ⟨x, ⟨hx, hxt.trans_le (coord_mem B.lt h).2⟩, hxt⟩
  · have ht : B.a < t := (mem_right_sector B.lt h).resolve_left (by simp)
    obtain ⟨x, hx, hxt⟩ := exists_between ht
    exact ⟨x, ⟨hx, hxt.trans_le (coord_mem B.lt h).2⟩, hxt.ne⟩
  have ht : t < B.b := (mem_left_sector B.lt h).resolve_left (by simp)
  obtain ⟨x, htx, hx⟩ := exists_between ht
  exact ⟨x, ⟨(coord_mem B.lt h).1.trans_lt htx, hx⟩, htx⟩

end Block

end TopologyByExample.DirectionalInterval
