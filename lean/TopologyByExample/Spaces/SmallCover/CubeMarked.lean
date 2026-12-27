/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SmallCover.CubeCells

/-!
# Marked disks in cubical quotients

A maximum clique of positive size gives a top cell. All coordinates at
a corner have absolute value one, even after passing to another orbit
representative. The corner therefore lands at a vertex.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Metric Topology

namespace TopologyByExample.CubeManifold

open CWConnectedSum

variable {V : Type} [DecidableEq V] [Finite V] {adj : V → V → Prop}
  {G : Subgroup (V → ℤˣ)} (hf : Free adj G)

omit [Finite V] in
private theorem at_corner (c : Cell adj) (u : V) :
    |(c.map (fun _ ↦ 1)).val u| = 1 := by
  have h : (fun _ : Fin c.val.1.card ↦ (1 : ℝ)) ∈ closedBall 0 1 :=
    mem_closedBall_zero_iff.mpr ((pi_norm_le_iff_of_nonneg zero_le_one).mpr fun i ↦ by simp)
  rw [c.map_val h, Cell.fun]
  split_ifs
  · exact abs_one
  · exact unit_abs _

include hf in
theorem corner_vertex (i : Quotient (cellSetoid (adj := adj) G)) :
    (decomposition hf).dim
      ((decomposition hf).label ((decomposition hf).param i fun _ ↦ 1)) = 0 := by
  obtain ⟨j, w, hw, he⟩ := (decomposition hf).onto ((decomposition hf).param i fun _ ↦ 1)
  rw [← he, (decomposition hf).interior j w hw]
  change j.out.val.1.card = 0
  obtain ⟨g, _, hg⟩ := eq_orbit (x := i.out.map fun _ ↦ 1) (y := j.out.map w) (G := G) he.symm
  refine Finset.card_eq_zero.mpr (Finset.eq_empty_iff_forall_notMem.mpr fun u hu ↦ ?_)
  apply (j.out.free_iff hw u).mpr hu
  rw [← hg, abs_smul, at_corner]

/-- Mark the orbit of a cube on a largest clique of positive size. -/
def marked {d : ℕ} (hd : 0 < d) (s : Finset V) (hs : s.card = d)
    (hc : ∀ u ∈ s, ∀ v ∈ s, u ≠ v → adj u v)
    (hm : ∀ t : Finset V, (∀ u ∈ t, ∀ v ∈ t, u ≠ v → adj u v) → t.card ≤ d) :
    Marked (Base adj G) d := by
  let c : Cell adj := ⟨(s, 1), hc⟩
  let i : Quotient (cellSetoid (adj := adj) G) := Quotient.mk _ c
  have he : i.out.val.1 = s := (Quotient.mk_out (s := cellSetoid G) c).1
  have ht : (decomposition hf).dim i = d := (congrArg Finset.card he).trans hs
  have : NeZero ((decomposition hf).dim i) := ⟨ht.trans_gt hd |>.ne'⟩
  exact ⟨_, inferInstance, decomposition hf, i, ht, fun j ↦ hm _ j.out.property,
    ⟨fun _ ↦ 1, by simp, corner_vertex hf i⟩⟩

end TopologyByExample.CubeManifold
