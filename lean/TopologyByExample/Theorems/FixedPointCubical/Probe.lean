/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCubical.Signs

/-!
# Finding any direction in a small chart

Within every neighbourhood one can test all twenty-seven possible
patterns by changing the coordinates independently.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FixedPointIndex.Cubical

open Metric Set Filter
open scoped Topology

variable {X : Type*} [MetricSpace X] {π : X → Pt} {x y z : X}
  {a b c : Pt} {r t : ℝ} {S T : Set X}

/-- Move the specified coordinates by a common amount. -/
def probe (a : Pt) (d : Dir) (r : ℝ) : Pt := fun i ↦
  match d i with
  | none => a i
  | some true => a i + r
  | some false => a i - r

theorem probe_bound (a : Pt) (d : Dir) (hr : 0 < r) : dist (probe a d r) a ≤ r := by
  rw [dist_pi_le_iff hr.le]
  intro i
  rw [Real.dist_eq, abs_le]
  unfold probe
  split <;> constructor <;> linarith

theorem probe_dir (a : Pt) (d : Dir) (hr : 0 < r) : dir a (probe a d r) = d := by
  funext i
  simp only [dir, probe]
  cases d i with
  | none => exact side_zero.mpr rfl
  | some t =>
    cases t
    · exact side_neg.mpr (sub_lt_self _ hr)
    exact side_pos.mpr (lt_add_of_pos_right _ hr)

theorem probe_exists (a : Pt) (d : Dir) (hr : 0 < r) :
    ∃ b ∈ ball a r, dir a b = d :=
  ⟨_, (probe_bound a d (half_pos hr)).trans_lt (half_lt_self hr),
    probe_dir _ _ (half_pos hr)⟩

theorem Sheet.test (h : Sheet π) {P : X → Prop} (hp : ∀ᶠ y in 𝓝 x, P y) (d : Dir) :
    ∃ y, P y ∧ dir (π x) (π y) = d := by
  have hh := h.openMap.image_mem_nhds hp
  obtain ⟨r, hr, hs⟩ := Metric.mem_nhds_iff.mp hh
  obtain ⟨b, hb, h'⟩ := probe_exists (π x) d hr
  obtain ⟨y, hy, rfl⟩ := hs hb
  exact ⟨y, hy, h'⟩

end TopologyByExample.FixedPointIndex.Cubical
