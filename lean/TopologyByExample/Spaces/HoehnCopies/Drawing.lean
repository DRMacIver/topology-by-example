/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.HoehnCopies.Sequence
public import TopologyByExample.Spaces.HoehnCopies.Tower
import Mathlib.Topology.CompactOpen
import Mathlib.Tactic.Linarith

/-!
# Drawing the product in the plane

Every sequence of successive approximations determines nested compact
discs. The radii go to zero uniformly. This supplies the limiting map
and its continuity even when both the thread and its address vary.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.HoehnCopies

open Hoehn

namespace Tower

variable (A : Tower)

/-- An address and a thread in the common inverse limit. -/
abbrev Domain := (ℕ → Bool) × Model A.pick

/-- A finite approximation to the drawing. -/
def center (n : ℕ) (p : A.Domain) : Plane :=
  ((A.stage n).chart (address n p.1)).draw (proj A.pick n p.2)

theorem continuous_center (n : ℕ) : Continuous (A.center n) := by
  let f : Code n → C(T, Plane) := fun i ↦
    ⟨((A.stage n).chart i).draw, ((A.stage n).chart i).draw_cont⟩
  have hf : Continuous f := continuous_of_discreteTopology
  have ha : Continuous (address n) := continuous_pi fun i ↦ continuous_apply i.val
  exact (hf.comp (ha.comp continuous_fst)).eval ((proj A.pick n).continuous.comp continuous_snd)

private theorem close (n : ℕ) (p : A.Domain) :
    dist (A.center (n + 1) p) (A.center n p) < (A.stage n).radius / 2 := by
  have h := (A.next n).close (address (n + 1) p.1) (proj A.pick (n + 1) p.2)
  rw [fold_proj] at h
  exact h

theorem common_point (p : A.Domain) :
    ∃ z : Plane, ∀ n, dist z (A.center n p) ≤ (A.stage n).radius := by
  let K := fun n ↦ Metric.closedBall (A.center n p) (A.stage n).radius
  have hn (n : ℕ) : K (n + 1) ⊆ K n := by
    intro z hz
    have h := Metric.mem_closedBall.mp hz
    exact Metric.mem_closedBall.mpr ((dist_triangle _ (A.center (n + 1) p) _).trans
      ((add_le_add (h.trans (A.next n).half) (A.close n p).le).trans (by rw [add_halves])))
  obtain ⟨z, hz⟩ := IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed K hn
    (fun n ↦ ⟨_, Metric.mem_closedBall_self (A.stage n).pos.le⟩)
    (isCompact_closedBall _ _) (fun _ ↦ Metric.isClosed_closedBall)
  exact ⟨z, fun n ↦ Metric.mem_closedBall.mp (mem_iInter.mp hz n)⟩

/-- The limiting drawing. -/
def draw (p : A.Domain) : Plane := (A.common_point p).choose

theorem bound (p : A.Domain) (n : ℕ) :
    dist (A.draw p) (A.center n p) ≤ (A.stage n).radius :=
  (A.common_point p).choose_spec n

theorem continuous_draw : Continuous A.draw := by
  refine continuous_iff_continuousAt.mpr fun p ↦ Metric.tendsto_nhds.mpr fun ε hε ↦ ?_
  obtain ⟨n, hn⟩ := mesh_small hε
  filter_upwards [Metric.tendsto_nhds.mp (A.continuous_center n).continuousAt
    (mesh n) (mesh_pos n)] with q hq
  have hp := A.bound p n
  rw [dist_comm] at hp
  exact (dist_triangle4 _ (A.center n q) (A.center n p) _).trans_lt
    (by linarith [A.bound q n, (A.stage n).small, hn n le_rfl])

end Tower

end TopologyByExample.HoehnCopies
