/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.InitialRowsDensity
public import TopologyByExample.Spaces.InitialRowsLocal

/-!
# Comparing the number of rows with the cofinality

A family of fewer rows than the cofinality cannot give core-compactness
once the cofinality is uncountable. In the same range of exponents
no countable subset is dense.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Topology TopologicalSpace Cardinal Order

namespace TopologyByExample.InitialRows

open Cardinals

variable {L : Type} [LinearOrder L] {D : Set (L → Bool)}

/-- A cardinal below the cofinality occurs as a lower bound on a prefix length. -/
theorem long_segment {κ : Cardinal.{0}} (h : κ < Order.cof L) :
    ∃ a : L, κ ≤ #(Iio a) := by
  have hle : #κ.ord.ToType ≤ #L := by
    rw [mk_ord_toType]
    exact h.le.trans (Order.cof_le_cardinalMk L)
  obtain ⟨e⟩ := (le_def _ _).mp hle
  have hm : #(range e) = κ := by
    simpa only [lift_id, mk_ord_toType] using mk_range_eq_of_injective e.injective
  obtain ⟨a, ha⟩ := not_isCofinal_iff.mp
    (show ¬ IsCofinal (range e) from fun he ↦ h.not_ge ((Order.cof_le he).trans_eq hm))
  exact ⟨a, hm.symm.trans_le (mk_le_mk_of_subset fun i hi ↦ ha i hi)⟩

theorem some_uncountable (h : 𝔠 < Order.cof L) : ∃ a : L, ¬(Iio a).Countable := by
  obtain ⟨a, ha⟩ := long_segment h
  exact ⟨a, fun hc ↦ aleph0_lt_continuum.not_ge
    (ha.trans (le_aleph0_iff_set_countable.mpr hc))⟩

variable [Nonempty L] [NoMaxOrder L]

theorem not_separable (hd : Dense D) (hl : ℵ₀ < Order.cof L) :
    ¬ SeparableSpace (Point D) :=
  fun h ↦ hl.not_ge ((density_ge hd).trans_eq (density_eq_aleph0_iff.mpr h))

theorem rows_obstruct (hd : Dense D) (hl : ℵ₀ < Order.cof L) (hr : #D < Order.cof L) :
    ¬ CoreCompactSpace (Point D) := by
  obtain ⟨a, ha⟩ := long_segment (max_lt hl hr)
  refine not_core hd ⟨a, aleph0_le_mk_set.mp ((le_max_left _ _).trans ha), ?_⟩
  exact ((le_max_right _ _).trans ha).trans_lt (cantor _)

end TopologyByExample.InitialRows
