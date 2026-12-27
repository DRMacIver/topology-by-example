/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.DirectionalIntervalPolygon

/-!
# Five-piece polygons with prescribed approaches

First choose opposite departures at a repeated level. Choose the second
coordinate separately, allowing either label even at an endpoint.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace
open scoped unitInterval

namespace TopologyByExample.DirectionalInterval

open Point

variable {B : Block} {p q : Point}

/-- Choose two first-coordinate levels on opposite sides of the shared
projection, and keep the last piece out of the initial sector. -/
theorem choose_opposite (hp : p ∈ B.carrier) (hq : q ∈ B.carrier)
    (he : coord p = coord q) (hn : p ≠ q) (hd : p ≠ ordinary (coord p)) :
    ∃ b d, b ∈ accessible B p ∧ d ∈ accessible B q ∧ Opposite (coord p) b d ∧
      ∀ (z : Point) (i : I), coord z = Path.segment (coord q) d i →
        (i = 0 → z = q) → z ∉ sector p := by
  have lb : B.a < coord p := by
    rcases mem_right_sector B.lt (B.sub hp) with h | h
    · rw [he]
      exact (mem_right_sector B.lt (B.sub hq)).resolve_left fun e ↦ hn (h.trans e.symm)
    exact h
  have ub : coord p < B.b := by
    rcases mem_left_sector B.lt (B.sub hp) with h | h
    · rw [he]
      exact (mem_left_sector B.lt (B.sub hq)).resolve_left fun e ↦ hn (h.trans e.symm)
    exact h
  obtain ⟨r, har, hrt⟩ := exists_between lb
  obtain ⟨s, hts, hsb⟩ := exists_between ub
  have hr : r ∈ Ioo B.a B.b := ⟨har, hrt.trans ub⟩
  have hs : s ∈ Ioo B.a B.b := ⟨lb.trans hts, hsb⟩
  have hz₀ {z : Point} (hz : z = q) : z ∉ sector p := by
    subst z
    rintro (h | h)
    · exact hn h.symm
    exact coord_notMem_approach p (he.symm ▸ (show coord q ∈ approach p from h))
  cases p with
  | ordinary _ => exact (hd rfl).elim
  | left t =>
    refine ⟨r, s, ⟨hr, hrt⟩, ⟨hs, ?_⟩, Or.inl ⟨hrt, hts⟩, ?_⟩
    · cases q <;> simp only [coord] at he <;> subst t
      · exact (hn rfl).elim
      · exact hts.ne'
      exact hts
    intro z i hz hz'
    by_cases hi : i = 0
    · exact hz₀ (hz' hi)
    have hlt : t < coord z := by
      rw [hz, ← he]
      refine lt_of_le_of_ne (segment_mem_convex (convex_Ici t) le_rfl hts.le i) ?_
      exact fun h ↦ hi (Path.segment_injective_of_ne hts.ne
        (h.symm.trans (Path.segment _ _).source.symm))
    rintro (h | h)
    · subst z
      exact lt_irrefl t hlt
    exact lt_asymm hlt h
  | right t =>
    refine ⟨s, r, ⟨hs, hts⟩, ⟨hr, ?_⟩, Or.inr ⟨hrt, hts⟩, ?_⟩
    · cases q <;> simp only [coord] at he <;> subst t
      · exact hrt
      · exact hrt.ne
      exact (hn rfl).elim
    intro z i hz hz'
    by_cases hi : i = 0
    · exact hz₀ (hz' hi)
    have hlt : coord z < t := by
      rw [hz, ← he]
      refine lt_of_le_of_ne (segment_mem_convex (convex_Iic t) le_rfl hrt.le i) ?_
      exact fun h ↦ hi (Path.segment_injective_of_ne hrt.ne'
        (h.trans (Path.segment _ _).source.symm))
    rintro (h | h)
    · subst z
      exact lt_irrefl t hlt
    exact lt_asymm hlt h

/-- Choose the second-coordinate levels so that the first turn precedes the
highest (or lowest) level, which is out of reach of the last piece. -/
theorem choose_levels (hp : p ∈ B.carrier) (hq : q ∈ B.carrier) (he : coord p = coord q) :
    ∃ a c e, a ∈ accessible B p ∧ c ∈ Ioo B.a B.b ∧ e ∈ accessible B q ∧
      Opposite a (coord p) c ∧ SameSide c e (coord p) := by
  obtain ⟨c, hc, hc'⟩ := B.accessible hp
  obtain ⟨hl, hu⟩ := coord_mem B.lt (B.sub hp)
  have hn : coord p ≠ c := fun h ↦ coord_notMem_approach p (h.symm ▸ hc')
  rcases lt_or_gt_of_ne hn with h | h
  · obtain ⟨a, ha, ha'⟩ := exists_between h
    obtain ⟨e, het, hev⟩ := (accessible_near hq isOpen_Iio (he.symm.trans_lt h)).nonempty
    refine ⟨a, c, e, ⟨⟨hl.trans_lt ha, ha'.trans hc.2⟩, ?_⟩, hc, het, Or.inl ⟨ha, ha'⟩,
      Or.inl ⟨hev, h⟩⟩
    cases p with
    | left _ => exact (lt_asymm h hc').elim
    | ordinary _ => exact ha.ne'
    | right _ => exact ha
  obtain ⟨a, ha, ha'⟩ := exists_between h
  obtain ⟨e, het, hev⟩ := (accessible_near hq isOpen_Ioi (h.trans_eq he)).nonempty
  refine ⟨a, c, e, ⟨⟨hc.1.trans ha, ha'.trans_le hu⟩, ?_⟩, hc, het, Or.inr ⟨ha, ha'⟩,
    Or.inr ⟨hev, h⟩⟩
  cases p with
  | left _ => exact ha'
  | ordinary _ => exact ha'.ne
  | right _ => exact (lt_asymm h hc').elim

end TopologyByExample.DirectionalInterval
