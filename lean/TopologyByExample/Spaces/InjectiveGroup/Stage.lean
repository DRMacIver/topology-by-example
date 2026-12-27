/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.InjectiveGroup.Selection
public import TopologyByExample.Spaces.InjectiveGroup.Probability
public import TopologyByExample.Spaces.InjectiveGroup.Event

/-!
# Adaptive rounding

The last successful horizontal test determines which vertical seed to use.
If the fractionality vanishes, the entire known prefix is retained.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Filter Set Topology

namespace TopologyByExample.InjectiveGroup

noncomputable section
namespace Cylinder

variable {B : Base}

/-- The chosen prefix length at each horizontal point. -/
def stage (f : Cylinder B) (u : B.X) : ℕ :=
  if f.amount = 0 then f.length else B.pick f.prob u f.length

theorem stage_le (f : Cylinder B) (u : B.X) : f.stage u ≤ f.length := by
  rw [stage]
  split
  · exact le_rfl
  · exact B.pick_le _ _ _

theorem stage_eq (f : Cylinder B) (u : B.X) (hf : f.amount ≠ 0)
    {m : ℕ} (hm : f.length ≤ m) : f.stage u = B.pick f.prob u m := by
  rw [stage, ite_eq_right hf]
  exact (B.pick_stable f.prob u (fun _ h ↦ f.prob_zero h) hm).symm

/-- The rounded event. -/
def rounded (f : Cylinder B) : Event B :=
  Event.ofTest (fun x ↦ decide (binary (f.stage x.1) (f.row x.1) x.2 = 1)) (f.length + 1)
    (fun u ↦ ((binary_prefix (f.stage u) (f.row u)).mono
      (Nat.succ_le_succ (f.stage_le u))).map fun t ↦ decide (t = 1))

theorem row_rounded (f : Cylinder B) (u : B.X) :
    f.rounded.indicator.row u = binary (f.stage u) (f.row u) := by
  funext v
  change (if decide (binary (f.stage u) (f.row u) v = 1) then (1 : ℝ) else 0) = _
  rcases binary_zero_or_one (f.stage u) (f.row u) v with h | h <;> simp [h]

/-- Residual mean square error on the selected vertical slices. -/
def remainder (f : Cylinder B) := B.mean fun u ↦ error (f.row u) (f.stage u)

theorem dist_rounded (f : Cylinder B) :
    dist f f.rounded.indicator ≤ 3 * f.amount + 4 * f.remainder := by
  rw [dist_rows, amount, Base.total, Mean.prod_eval, remainder, ← B.mean.scale, ← B.mean.scale,
    ← B.mean.add]
  refine B.mean.mono (a := 0) (b := 7) ?_ ?_ ?_
  · exact fun u ↦ (avg.bounds _ 0 1 fun v ↦ ⟨abs_nonneg _,
      abs_le_one (f.row_mem u v) (f.rounded.indicator.row_mem u v)⟩).1
  · intro u
    have hd := avg.bounds (fun v ↦ defect (f.val (u, v))) 0 1 fun _ ↦ defect_mem (f.mem _)
    linarith only [hd.2, (error_mem (f.row_mem u) (f.stage u)).2]
  · intro u
    rw [row_rounded]
    exact binary_error (f.row_mem u) (f.row_prefix u) (f.stage u)

end Cylinder
end
end TopologyByExample.InjectiveGroup
