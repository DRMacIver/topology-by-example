/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CWFixedPoints.Attachment.Alignment
public import TopologyByExample.Theorems.CWFixedPoints.Attachment.Splice

/-!
# Moving the lifted trajectories inwards

Once the paths near possible coincidence directions have lifts, multiply
their radii by a common factor depending on the direction. Use this same
factor throughout the following inward motion, where it does not affect
the terminal value because the trajectory ends at the centre.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Metric
open scoped unitInterval

namespace TopologyByExample.FixedPointIndex.DiskAttachment.Lifts.Alignment

variable {Y Z : Type} [TopologicalSpace Y] [TopologicalSpace Z] {m : ℕ} [NeZero m]
  {D : DiskAttachment m Y Z} {f : C(Y, Y)} {R : Set Y} {L : D.Lifts f R}
  {H : (ContinuousMap.id Y).HomotopyRel f {y | f y = y}} (A : L.Alignment H)

local notation "V" => Fin m → ℝ
local notation "S" => sphere (0 : V) 1

/-- The depth along the lift at homotopy time u. -/
def depth : C(I × S, I) :=
  ⟨fun p ↦ p.1 * A.amount p.2, by
    apply IsInducing.subtypeVal.continuous_iff.mpr
    exact (continuous_subtypeVal.comp continuous_fst).mul
      (continuous_subtypeVal.comp (A.amount.continuous.comp continuous_snd))⟩

theorem depth_zero (s : S) : A.depth (0, s) = 0 := zero_mul _

theorem depth_one (s : S) : A.depth (1, s) = A.amount s := one_mul _

theorem depth_off (u : I) {s : S} (h : A.amount s = 0) : A.depth (u, s) = 0 := by
  change u * A.amount s = 0
  rw [h, mul_zero]

open Classical in
/-- The first part of the trajectory, pulled along the chosen direction
wherever the lift has been arranged. -/
def pull (p : I × I × S) : Z :=
  if p.2.2 ∈ A.zone then
    D.disk ((1 - (A.depth (p.1, p.2.2) : ℝ)) • (L.arc (delay p.2.1, p.2.2)).val)
  else D.incl (A.paths (1, p.2))

theorem pull_eq {s : S} (hs : s ∈ A.zone) (u t : I) :
    A.pull (u, t, s) =
      D.disk ((1 - (A.depth (u, s) : ℝ)) • (L.arc (delay t, s)).val) :=
  ite_eq_left hs

theorem pull_off {u : I} {s : S} (h : A.depth (u, s) = 0) (t : I) :
    A.pull (u, t, s) = D.incl (A.paths (1, t, s)) := by
  by_cases hs : s ∈ A.zone
  · rw [A.pull_eq hs, h, show ((0 : I) : ℝ) = 0 from rfl,
      sub_zero, one_smul, D.seam, A.aligned s hs]
  exact ite_eq_right hs

theorem continuous_pull : Continuous A.pull := by
  let U : Set (I × I × S) := {p | p.2.2 ∈ A.zone}
  let W : Set (I × I × S) := {p | A.depth (p.1, p.2.2) = 0}
  have hu : IsClosed U := A.closed_zone.preimage (continuous_snd.comp continuous_snd)
  have hw : IsClosed W := isClosed_eq (by fun_prop) continuous_const
  have hcov : U ∪ W = univ := by
    refine eq_univ_of_forall fun p ↦ ?_
    by_cases h : A.amount p.2.2 = 0
    · exact Or.inr (A.depth_off p.1 h)
    exact Or.inl (A.support _ h)
  rw [← continuousOn_univ, ← hcov]
  refine ContinuousOn.union_of_isClosed ?_ ?_ hu hw
  · let q : C(I × I × S, I × S) := ⟨fun p ↦ (delay p.2.1, p.2.2), by fun_prop⟩
    have hc : ContinuousOn (fun p ↦ (L.arc (q p)).val) U := by
      intro p hp
      exact (continuous_subtypeVal.continuousAt.comp
        ((L.arc_continuousAt (p := q p) (A.chord_ne _ hp _)).comp
          q.continuous.continuousAt)).continuousWithinAt
    have hr : Continuous fun p : I × I × S ↦ 1 - (A.depth (p.1, p.2.2) : ℝ) := by fun_prop
    exact (D.disk.continuous.comp_continuousOn (hr.continuousOn.smul hc)).congr
      fun p hp ↦ A.pull_eq hp p.1 p.2.1
  exact (show Continuous (fun p : I × I × S ↦ D.incl (A.paths (1, p.2))) from
    by fun_prop).continuousOn.congr fun p hp ↦ A.pull_off hp p.2.1

theorem pull_initial (u : I) (s : S) :
    A.pull (u, 0, s) = D.disk ((1 - (A.depth (u, s) : ℝ)) • s.val) := by
  by_cases hs : s ∈ A.zone
  · rw [A.pull_eq hs, delay_zero, L.arc_zero]
  have h := A.depth_off u (show A.amount s = 0 by
    by_contra h; exact hs (A.support s h))
  rw [A.pull_off h, A.left, h, show ((0 : I) : ℝ) = 0 from rfl, sub_zero, one_smul, D.seam]

/-- The remaining part of the movement, with the same depth correction. -/
def advance (p : I × I × S) : Z :=
  L.enter ((1 - (A.depth (p.1, p.2.2) : ℝ)) * (1 - (p.2.1 : ℝ) *
    (L.depth (D.wall p.2.2) : ℝ))) (D.wall p.2.2)

variable [T2Space Y]

theorem advance_off {u : I} {s : S} (h : A.depth (u, s) = 0) (t : I) :
    A.advance (u, t, s) = L.push (t, D.wall s) := by
  unfold advance
  simp only [h, show ((0 : I) : ℝ) = 0 from rfl, sub_zero, one_mul]
  rfl

theorem continuous_advance : Continuous A.advance := by
  unfold advance
  refine L.continuous_enter (by fun_prop) (by fun_prop) ?_
  intro p hp
  have h : A.amount p.2.2 = 0 := by
    by_contra h
    exact one_ne_zero ((A.deep _ (A.support _ h)).symm.trans hp)
  rw [A.depth_off _ h, hp, show ((0 : I) : ℝ) = 0 from rfl, mul_zero,
    sub_zero, one_mul]

theorem transition (u : I) (s : S) : A.pull (u, 1, s) = A.advance (u, 0, s) := by
  by_cases h : A.amount s = 0
  · rw [A.pull_off (A.depth_off _ h), A.advance_off (A.depth_off _ h), A.right, L.push_zero]
  have hs := A.support s h
  have hd := (A.deep _ hs).trans_ne one_ne_zero
  rw [A.pull_eq hs, delay_one, L.arc_one]
  simp only [advance, show ((0 : I) : ℝ) = 0 from rfl, zero_mul, sub_zero, mul_one, L.enter_eq _ hd]

theorem advance_terminal (u : I) (s : S) :
    A.advance (u, 1, s) = L.push (1, D.wall s) := by
  by_cases h : A.amount s = 0
  · exact A.advance_off (A.depth_off _ h) _
  have hs := A.support s h
  rw [L.push_one]
  simp only [advance, A.deep _ hs, show ((1 : I) : ℝ) = 1 from rfl,
    one_mul, sub_self, mul_zero]

/-- The full collar trajectory as the corrected depth varies. -/
def inward : C(I × I × S, Z) :=
  ⟨_, continuous_splice_family A.continuous_pull A.continuous_advance A.transition⟩

theorem inward_start (u : I) (s : S) :
    A.inward (u, 0, s) = D.disk ((1 - (A.depth (u, s) : ℝ)) • s.val) :=
  (splice_zero (fun p ↦ A.pull (u, p)) (fun p ↦ A.advance (u, p)) s).trans
    (A.pull_initial u s)

theorem inward_end (u : I) (s : S) : A.inward (u, 1, s) = L.push (1, D.wall s) :=
  (splice_one (fun p ↦ A.pull (u, p)) (fun p ↦ A.advance (u, p)) s).trans
    (A.advance_terminal u s)

end TopologyByExample.FixedPointIndex.DiskAttachment.Lifts.Alignment
