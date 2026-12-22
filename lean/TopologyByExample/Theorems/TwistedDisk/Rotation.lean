/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TwistedDisk.Data
import TopologyByExample.Theorems.TwistedDisk.Interpolation

/-!
# Choosing a rotation at one centre

Request a witness in each set at each precision for every member of a countable dense
sequence on the circle. Continuous interpolation lets one rotation serve all requests.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set TopologicalSpace

namespace TopologyByExample.TwistedDisk

/-- One continuous rotation of the positive radii makes every direction a cluster value
along every member of a countable family accumulating at the centre. -/
public theorem exists_rotation (p : ℂ) (S : Set (Set ℂ)) (hc : S.Countable)
    (h : ∀ s ∈ S, p ∈ closure (s \ {p})) :
    ∃ u : ℝ → Circle, ContinuousOn u (Ioi 0) ∧ ∀ s ∈ S, Rich p u s := by
  rcases S.eq_empty_or_nonempty with rfl | hs
  · exact ⟨fun _ ↦ 1, continuousOn_const, fun _ hmem ↦ False.elim hmem⟩
  have : Nonempty S := hs.to_subtype
  have : Countable S := hc
  obtain ⟨task, htask⟩ := exists_surjective_nat (S × ℕ × ℕ)
  let seq := denseSeq Circle
  let tol (n : ℕ) : ℝ := 1 / ((task n).2.2 + 1 : ℝ)
  obtain ⟨u, hu, hval⟩ := interpolate_rotations p (fun n ↦ (task n).1.val)
    (fun n ↦ h _ (task n).1.property) tol (by intro n; unfold tol; positivity)
    (fun n q ↦ seq (task n).2.1 / radial p q)
  refine ⟨u, hu, ?_⟩
  intro s hs a ε hε
  obtain ⟨i, hi⟩ := Metric.denseRange_iff.mp (denseRange_denseSeq Circle) a ε hε
  obtain ⟨j, hj⟩ := exists_nat_one_div_lt hε
  obtain ⟨n, hn⟩ := htask (⟨s, hs⟩, i, j)
  obtain ⟨q, hq, hne, hdist, hdir⟩ := hval n
  simp only [tol, hn] at hq hdist hdir
  refine ⟨q, hq, hne, hdist.trans hj, ?_⟩
  rw [dir, hdir, div_mul_cancel, dist_comm]
  exact hi

end TopologyByExample.TwistedDisk
