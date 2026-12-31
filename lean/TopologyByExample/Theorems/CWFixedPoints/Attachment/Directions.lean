/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CWFixedPoints.Attachment.Activation

/-!
# Short paths between nearby directions

Interpolate linearly from a direction on the attaching sphere to the
chosen lift of its image under the old map. Near the possible coincidence
directions the interpolation never vanishes. Its normalization gives a
continuous family of paths. Compactness of the time interval provides a
single neighbourhood on which both the new paths and the old trajectories
lie in the domain of the contraction.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Metric
open scoped unitInterval

namespace TopologyByExample.FixedPointIndex.DiskAttachment.Lifts

variable {Y Z : Type} [TopologicalSpace Y] [TopologicalSpace Z] {m : ℕ} [NeZero m]
  {D : DiskAttachment m Y Z} {f : C(Y, Y)} {R : Set Y} (L : D.Lifts f R)

local notation "V" => Fin m → ℝ
local notation "S" => sphere (0 : V) 1

/-- Interpolate to the selected lift in vector coordinates. -/
def chord : C(I × S, V) :=
  ⟨fun p ↦ p.2.val + (p.1 : ℝ) • ((L.lift (D.wall p.2)).val - p.2.val), by fun_prop⟩

/-- Normalize this interpolation to obtain directions on the sphere. -/
def arc (p : I × S) : S := direction (L.chord p)

theorem arc_zero (s : S) : L.arc (0, s) = s := by
  change direction (s.val + (0 : ℝ) • _) = s
  rw [zero_smul, add_zero, direction_unit]

theorem arc_one (s : S) : L.arc (1, s) = L.lift (D.wall s) := by
  change direction (s.val + (1 : ℝ) • ((L.lift (D.wall s)).val - s.val)) = _
  rw [one_smul, add_sub_cancel, direction_unit]

theorem arc_continuousAt {p : I × S} (hp : L.chord p ≠ 0) : ContinuousAt L.arc p :=
  (continuousAt_direction hp).comp L.chord.continuous.continuousAt

omit [NeZero m] in
theorem chord_ray {s : S} (hs : s ∈ L.rays) (t : I) : L.chord (t, s) = s.val := by
  change s.val + (t : ℝ) • ((L.lift (D.wall s)).val - s.val) = s.val
  rw [hs.2, sub_self, smul_zero, add_zero]

/-- Conditions under which both the original boundary path and the new
lifted path stay in the contracting neighbourhood. -/
def suitable (A : C(I × S, Y)) (s : S) : Prop :=
  L.depth (D.wall s) = 1 ∧ ∀ t,
    L.chord (t, s) ≠ 0 ∧ L.depth (A (t, s)) ≠ 0 ∧ L.depth (D.wall (L.arc (t, s))) ≠ 0

theorem suitable_near (A : C(I × S, Y))
    (ha : ∀ t s, s ∈ L.rays → A (t, s) = D.wall s)
    {s : S} (hs : s ∈ L.rays) :
    ∀ᶠ z in 𝓝 s, L.suitable A z := by
  let P (z : S) (t : I) := L.chord (t, z) ≠ 0 ∧ L.depth (A (t, z)) ≠ 0 ∧
    L.depth (D.wall (L.arc (t, z))) ≠ 0
  have hp (t : I) (_ : t ∈ univ) : ∀ᶠ z : S × I in 𝓝 (s, t), P z.1 z.2 := by
    have hc : L.chord (t, s) ≠ 0 := by
      rw [L.chord_ray hs]
      exact norm_ne_zero_iff.mp ((mem_sphere_zero_iff_norm.mp s.property).trans_ne one_ne_zero)
    have hA : L.depth (A (t, s)) ≠ 0 := by
      rw [ha _ _ hs, hs.1]
      exact one_ne_zero
    have hB : L.depth (D.wall (L.arc (t, s))) ≠ 0 := by
      rw [arc, L.chord_ray hs, direction_unit, hs.1]
      exact one_ne_zero
    have h₁ : ContinuousAt (L.chord ∘ Prod.swap) (s, t) :=
      (L.chord.continuous.comp continuous_swap).continuousAt
    have h₂ : ContinuousAt (L.depth ∘ A ∘ Prod.swap) (s, t) :=
      (L.depth.continuous.comp (A.continuous.comp continuous_swap)).continuousAt
    have h₃ : ContinuousAt (L.depth ∘ D.wall ∘ L.arc ∘ Prod.swap) (s, t) :=
      L.depth.continuous.continuousAt.comp (D.wall.continuous.continuousAt.comp
        ((L.arc_continuousAt hc).comp_of_eq continuous_swap.continuousAt rfl))
    exact (h₁.eventually (eventually_ne_nhds hc)).and
      ((h₂.eventually (eventually_ne_nhds hA)).and (h₃.eventually (eventually_ne_nhds hB)))
  filter_upwards [D.wall.continuous.continuousAt.eventually (L.full_ray hs),
    isCompact_univ.eventually_forall_of_forall_eventually (P := P) hp] with z hz hz'
  exact ⟨hz, fun t ↦ hz' t (mem_univ _)⟩

end TopologyByExample.FixedPointIndex.DiskAttachment.Lifts
