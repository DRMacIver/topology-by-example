/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.InjectiveGroup.Move

/-!
# The cost of changing the control

Only coordinates seen by the given cylinder can affect it. The mean
distance between two moved events is bounded by the sum of the control
distances on that prefix.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Filter Set Topology

namespace TopologyByExample.InjectiveGroup

noncomputable section

variable {B : Base}

theorem move_change (b c : ℕ → Event B) (e : Event B.extend) :
    dist (move b e) (move c e) ≤ ∑ i ∈ Finset.range e.finite.choose, dist (b i) (c i) := by
  let n := e.finite.choose
  let d (i : ℕ) (u : B.extend.X) : ℝ := if (b i).bit u = (c i).bit u then 0 else 1
  have he (i : ℕ) : dist (b i) (c i) = B.extend.mean (d i) := Event.dist_eq _ _
  have hl (i u) : 0 ≤ d i u := by unfold d; split <;> simp
  have h (u : B.extend.X) (v : Stream) :
      (if (move b e).bit (u, v) = (move c e).bit (u, v) then (0 : ℝ) else 1) ≤
        ∑ i ∈ Finset.range n, d i u := by
    split
    · exact Finset.sum_nonneg fun i _ ↦ hl i u
    · rename_i hne
      have ha : ∃ i < n, (b i).bit u ≠ (c i).bit u := by
        by_contra! heq
        apply hne
        rw [bit_move, bit_move]
        apply e.finite.choose_spec u
        intro i hi
        exact congrArg (fun z ↦ changeBit z (v i)) (heq i hi)
      obtain ⟨i, hi, hd⟩ := ha
      exact (show 1 ≤ d i u from (ite_eq_right hd).symm.le).trans
        (Finset.single_le_sum (f := fun i ↦ d i u) (fun i _ ↦ hl i u) (Finset.mem_range.mpr hi))
  simp_rw [he]
  rw [← B.extend.mean.sum, Event.dist_eq, Base.total, Mean.prod_eval]
  refine B.extend.mean.mono (a := 0) (b := ∑ _i ∈ Finset.range n, (1 : ℝ)) ?_ ?_ ?_
  · intro u
    exact (avg.bounds _ 0 1 fun _ ↦ by split <;> simp).1
  · exact fun u ↦ Finset.sum_le_sum fun i _ ↦ show d i u ≤ 1 from by unfold d; split <;> simp
  · intro u
    exact (avg.bounds _ 0 (∑ i ∈ Finset.range n, d i u)
      fun v ↦ ⟨by split <;> simp, h u v⟩).2

end
end TopologyByExample.InjectiveGroup
