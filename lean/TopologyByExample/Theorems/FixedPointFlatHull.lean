/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointFlatDisjunction
import TopologyByExample.Theorems.FixedPointClippedLines
import Mathlib.Topology.MetricSpace.Thickening

/-!
# Removing exceptional coordinate fibres from an obstacle

Move the portions of the finitely many exceptional lines which
meet a compact support. Keep previously disjoint target points
away from the obstacle by making this extra motion small.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Metric Topology

namespace TopologyByExample.FixedPointIndex

variable {m l : ℕ} {X P : Type} [MetricSpace X] [TopologicalSpace P] [CompactSpace P]
local notation "V" => (Fin m → ℝ)
variable {e f : (Fin m → ℝ) → X} {L B D : Set (Fin m → ℝ)} {O : Set X}

/-- Clear the vertical hull of the target family within D. A separate
disjunction theorem for lines is needed only in the presence of
multiple points in a fibre. -/
theorem clear_vertical_hull (he : IsOpenEmbedding e) (hf : IsOpenEmbedding f)
    (hl : IsCompact L) (hL : OnFlats l L) (hd : IsCompact D) (ho : IsOpen O)
    (hs : e '' D ⊆ O) (i : Fin m) {v : P → V} (hv : Continuous v)
    (hmiss : ∀ x, e (v x) ∉ f '' L) (hb : B.Finite)
    (hbad : ∀ x y, (∀ j, j ≠ i → v x j = v y j) → x ≠ y → v x ∈ B)
    (hline : B = ∅ ∨ FlatDisjunction X m 1 l) {ε : ℝ} (hε : 0 < ε) :
    ∃ R ∈ Isotopy.supportedIn O, (∀ t x, dist (R.map t x) x < ε) ∧
      ∀ x y, (∀ j, j ≠ i → v x j = v y j) →
        ∀ w ∈ D, (∀ j, j ≠ i → w j = v x j) → w i ∈ Icc (v x i) (v y i) →
          R.map 1 (e w) ∉ f '' L := by
  obtain ⟨δ, hδ, hnear⟩ := (isCompact_range (he.continuous.comp hv)).exists_cthickening_subset_open
    (hl.image hf.continuous).isClosed.isOpen_compl (range_subset_iff.mpr hmiss)
  obtain ⟨T, ht, hT, hsub, hzero, hinc⟩ := clipped_lines i hb hd
  have hex : ∃ R ∈ Isotopy.supportedIn O, (∀ t x, dist (R.map t x) x < min ε δ) ∧
      Disjoint (R.map 1 '' (e '' T)) (f '' L) := by
    rcases hline with h | h
    · refine ⟨Isotopy.refl _, Isotopy.refl_mem_supportedIn _,
        fun t x ↦ (dist_self x).trans_lt (lt_min hε hδ), ?_⟩
      simp [hzero h]
    exact h he hf ht hl hT hL ho
      (inter_subset_left.trans ((image_mono hsub).trans hs)) (lt_min hε hδ)
  obtain ⟨R, hR, hr, hdis⟩ := hex
  refine ⟨R, hR, fun t x ↦ (lt_min_iff.mp (hr t x)).1, fun x y hxy w hw hw' hi ↦ ?_⟩
  by_cases h : x = y
  · subst y
    have heq : w = v x := by
      ext j
      by_cases hj : j = i
      · subst j
        exact le_antisymm hi.2 hi.1
      exact hw' j hj
    subst w
    exact hnear (mem_cthickening_of_dist_le _ _ _ _ (mem_range_self x)
      (lt_min_iff.mp (hr 1 (e (v x)))).2.le)
  exact Set.disjoint_left.mp hdis (mem_image_of_mem _ (mem_image_of_mem _
    (hinc _ (hbad x y hxy h) w hw hw')))

end TopologyByExample.FixedPointIndex
