/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.InitialRowsCuts

/-!
# An injective interval inside any prescribed cone

The word of comparisons is locally constant at each position it
reaches. Distinct parameters either have different stopping positions
or are distinguished by a strict comparison.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.InitialRows

namespace Comparisons

variable {L : Type} [LinearOrder L] [WellFoundedLT L] (C : Comparisons L) (u : L → Bool)

/-- The bits of all comparisons, retaining the given row at other positions. -/
noncomputable def word (t : unitInterval) : L → Bool :=
  extend C.e (fun n ↦ decide (t < C.r n)) u

/-- Stop immediately before the first equality test. -/
noncomputable def code (t : unitInterval) : Point (univ : Set (L → Bool)) :=
  truncate (C.stop t) ⟨C.word u t, trivial⟩

omit [WellFoundedLT L] in
theorem at_test (t : unitInterval) (n : ℕ) :
    C.word u t (C.e n) = decide (t < C.r n) :=
  C.mono.injective.extend_apply _ _ _

theorem code_bit {t : unitInterval} {i : L} (hi : i < C.stop t) :
    (C.code u t).bit i = C.word u t i :=
  ite_eq_left hi

private theorem stable {i : L} {t : unitInterval} (hi : i < C.stop t) :
    ∀ᶠ s in 𝓝 t, C.word u s i = C.word u t i := by
  by_cases h : ∃ n, C.e n = i
  · obtain ⟨n, rfl⟩ := h
    rcases lt_or_gt_of_ne (C.unequal hi) with ht | ht
    · filter_upwards [Iio_mem_nhds ht] with s hs
      simp [at_test, ht, show s < C.r n from hs]
    filter_upwards [Ioi_mem_nhds ht] with s hs
    simp [at_test, ht.not_gt, (show C.r n < s from hs).not_gt]
  exact Eventually.of_forall fun s ↦
    (extend_apply' _ _ i h).trans (extend_apply' _ _ i h).symm

theorem continuous : Continuous (C.code u) := by
  refine continuous_def.mpr fun U ho ↦ isOpen_iff_mem_nhds.mpr fun t ht ↦ ?_
  obtain ⟨F, hF, hf⟩ := window_mem (ho.mem_nhds (show C.code u t ∈ U from ht))
  have he (i : F) : ∀ᶠ s in 𝓝 t, i.val < C.stop s ∧
      C.word u s i.val = C.word u t i.val :=
    (C.stop_eventually (hF i i.property)).and (C.stable u (hF i i.property))
  filter_upwards [eventually_all.mpr he] with s hs
  refine hf fun i hi ↦ ?_
  obtain ⟨ha, hb⟩ := hs ⟨i, hi⟩
  exact ⟨ha, (C.code_bit u ha).trans (hb.trans (C.code_bit u (hF i hi)).symm)⟩

private theorem distinguish {s t : unitInterval} (h : s < t) : C.code u s ≠ C.code u t := by
  intro he
  have hst : C.stop s = C.stop t := congrArg Point.ht he
  have hn (n : ℕ) : C.e n < C.stop s := by
    rcases C.stops_here s with hs | ⟨i, hi, hsi⟩
    · exact hs n
    rcases C.stops_here t with ht | ⟨j, hj, htj⟩
    · exact (ht n).trans_eq hst.symm
    have hij := C.mono.injective ((hi.trans hst).trans hj.symm)
    exact (h.ne (hsi.trans ((congrArg C.r hij).trans htj.symm))).elim
  obtain ⟨_, ⟨h₁, h₂⟩, n, rfl⟩ := C.dense.inter_open_nonempty _ isOpen_Ioo
    (Set.nonempty_Ioo.mpr h)
  have hb : C.word u s (C.e n) = C.word u t (C.e n) := by
    rw [← C.code_bit u (hn n), ← C.code_bit u ((hn n).trans_eq hst), he]
  simp [at_test, h₁, h₂.not_gt] at hb

theorem injective : Injective (C.code u) := by
  intro s t he
  exact le_antisymm (le_of_not_gt fun h ↦ C.distinguish u h he.symm)
    (le_of_not_gt fun h ↦ C.distinguish u h he)

end Comparisons

end TopologyByExample.InitialRows
