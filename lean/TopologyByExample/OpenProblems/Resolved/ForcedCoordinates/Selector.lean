/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.ForcedCoordinates.Group
import Mathlib.Tactic

/-!
# Selecting an arbitrary index by locally constant observations

If the sum is nonzero, use the least position with nonzero coefficient.
Otherwise use the first position. To verify the selected index, just
check the observation at that index.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter TopologicalSpace Topology

namespace TopologyByExample.OpenProblems.Resolved.ForcedCoordinates

theorem nonempty (v : V) (h : total v ≠ 0) : {i | v i ≠ 0}.Nonempty := by
  by_contra he
  apply h
  have hv : v = 0 := Finsupp.ext fun i ↦ by
    have : v i = 0 := by_contradiction fun hn ↦ he ⟨i, hn⟩
    exact this
  rw [hv, map_zero]

/-- The index used to decide which permutation to test. -/
def pick (v : V) : OmegaOne :=
  if h : total v ≠ 0 then wellFounded_lt.min _ (nonempty v h) else ⊥

theorem pick_spec {v : V} (h : total v ≠ 0) :
    v (pick v) ≠ 0 ∧ ∀ j, j < pick v → v j = 0 := by
  rw [pick, dite_eq_left h]
  exact ⟨wellFounded_lt.min_mem _ (nonempty v h), fun j hj ↦
    by_contradiction fun hn ↦ wellFounded_lt.not_lt_min {i | v i ≠ 0} hn hj⟩

theorem pick_local {v w : V} (h : readAt (pick v) w = readAt (pick v) v) :
    pick w = pick v := by
  have ht : total w = total v := congrArg Prod.fst h
  by_cases hv : total v ≠ 0
  · have hw := pick_spec (v := w) (ht ▸ hv)
    have h' (i) (hi : i ≤ pick v) : w i = v i :=
      congrArg (fun z : D (pick v) ↦ z.2 ⟨i, mem_Iic.mpr hi⟩) h
    rcases lt_trichotomy (pick w) (pick v) with hl | he | hl
    · exact (hw.1 ((h' _ hl.le).trans ((pick_spec hv).2 _ hl))).elim
    · exact he
    exact ((pick_spec hv).1 ((h' _ le_rfl).symm.trans (hw.2 _ hl))).elim
  simp [pick, ht, not_ne_iff.mp hv]

theorem pick_single (i : OmegaOne) : pick (Finsupp.single i 1) = i := by
  have h : total (Finsupp.single i 1) ≠ 0 := by
    rw [show total (Finsupp.single i 1) = 1 from Finsupp.liftAddHom_apply_single _ _ _]
    exact one_ne_zero
  exact by_contradiction fun hn ↦ (pick_spec h).1 (Finsupp.single_eq_of_ne hn)

end TopologyByExample.OpenProblems.Resolved.ForcedCoordinates
