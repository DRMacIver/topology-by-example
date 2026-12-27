/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import TopologyByExample.Theorems.Banach.Selection.Cover.Patch
public import Mathlib.Topology.Semicontinuity.Hemicontinuity
import Mathlib.Analysis.SpecificLimits.Basic

/-!
# A lower hemicontinuous field for a sequence of open covers

At a point, allow precisely the arrays in the target supported
on labels containing that point. Each fibre is relatively closed
and convex. The finite set of large entries of an array suffices
to test lower hemicontinuity.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Metric Topology
open TopologyByExample.BanachCK

namespace TopologyByExample.Banach.CoverSelection

variable {ι X : Type*} [TopologicalSpace ι] {U : ℕ → ι → Set X}

/-- The field of arrays supported on the labels at each point. -/
def field (U : ℕ → ι → Set X) (x : X) : Set (Target ι) :=
  {z | ∀ p : ℕ × ι, x ∉ U p.1 p.2 → z.val p = 0}

/-- The support constraint is relatively closed. -/
theorem isClosed_field (U : ℕ → ι → Set X) (x : X) : IsClosed (field U x) := by
  simp only [field, ofPred_forall]
  exact isClosed_iInter fun p ↦ isClosed_iInter fun _ ↦
    isClosed_eq ((continuous_entry p).comp continuous_subtypeVal) continuous_const

/-- Each support constraint cuts out a convex part of the target. -/
theorem convex_field (U : ℕ → ι → Set X) (x : X) :
    Convex ℝ (Subtype.val '' field U x : Set (Grid ι)) := by
  rintro _ ⟨z, hz, rfl⟩ _ ⟨w, hw, rfl⟩ a b ha hb hab
  refine ⟨⟨_, convex_target z.property w.property ha hb hab⟩, ?_, rfl⟩
  intro p hp
  change a * z.val p + b * w.val p = 0
  rw [hz p hp, hw p hp, mul_zero, mul_zero, add_zero]

variable [DiscreteTopology ι]

/-- A choice of one available label per row gives a member of the fibre. -/
theorem field_nonempty (hc : ∀ n x, ∃ i, x ∈ U n i) (x : X) : (field U x).Nonempty := by
  classical
  choose i hi using fun n ↦ hc n x
  refine ⟨⟨_, spike_mem i⟩, ?_⟩
  rintro ⟨n, j⟩ hj
  have hne : j ≠ i n := fun h ↦ hj (h.symm ▸ hi n)
  exact (spike_apply i n j).trans (ite_eq_right hne)

variable [TopologicalSpace X]

/-- Arbitrary open covers give a lower hemicontinuous field. -/
theorem lowerHemicontinuous_field (ho : ∀ n i, IsOpen (U n i)) (hc : ∀ n x, ∃ i, x ∈ U n i) :
    LowerHemicontinuous (field U) := by
  classical
  rw [lowerHemicontinuous_iff_isOpen_inter_nonempty]
  intro W hW
  apply isOpen_iff_mem_nhds.mpr
  rintro x ⟨z, hz, hzw⟩
  obtain ⟨ε, hε, he⟩ := Metric.isOpen_iff.mp hW z hzw
  let J := {p | ε / 2 ≤ ‖z.val p‖}
  have hj : J.Finite := C0.finite_norm_ge z.val (half_pos hε)
  have hm (p : ℕ × ι) (hp : p ∈ J) : x ∈ U p.1 p.2 := by
    by_contra hn
    have hle : ε / 2 ≤ ‖z.val p‖ := hp
    rw [hz p hn, norm_zero] at hle
    exact (half_pos hε).not_ge hle
  have hnear : ∀ᶠ x' in 𝓝 x, ∀ p ∈ J, x' ∈ U p.1 p.2 :=
    hj.eventually_all.mpr fun p hp ↦ (ho _ _).eventually_mem (hm p hp)
  obtain ⟨N, hN⟩ := eventually_atTop.mp
    (tendsto_one_div_add_atTop_nhds_zero_nat.eventually_lt_const (half_pos hε))
  filter_upwards [hnear] with x' hx'
  choose i hi using fun n ↦ hc n x'
  let A := {p : ℕ × ι | x' ∈ U p.1 p.2}
  let u : Target ι := ⟨_, patch_spike_mem z.property.1 A N i⟩
  refine ⟨u, ?_, he (mem_ball.mpr ?_)⟩
  · rintro ⟨n, j⟩ hj
    change patch z.val (spike i) A N (n, j) = 0
    have hnot : (n, j) ∉ A := hj
    have hne : j ≠ i n := fun h ↦ hj (h.symm ▸ hi n)
    simp [patch_apply, hnot, spike_apply, hne]
  · exact (dist_patch_le z.property.1 (spike_mem i).1 (half_pos hε).le (A := A)
      (fun p hp ↦ hx' p hp) (N := N) (fun n hn ↦ (hN n hn).le)).trans_lt (half_lt_self hε)

end TopologyByExample.Banach.CoverSelection
