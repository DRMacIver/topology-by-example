/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LuzinResolution.Motion
public import TopologyByExample.Theorems.LuzinResolution.Segments
import Mathlib.Tactic.FunProp

/-!
# The centre of the top faces

The push followed by linear contraction reaches a common centre,
stationary throughout both stages.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LuzinResolution

namespace Products

open scoped unitInterval

variable {ι : Type*} {E : ι → Set ℝ}

/-- The common centre of the top faces. -/
noncomputable def anchor (E : ι → Set ℝ) : Family E :=
  fun i ↦ up (E i) (0, 0, 1) (by simp [Good])

theorem scale_le {x : ℝ} (hx : |x| ≤ 1) (s : I) : |(1 - s) * x| ≤ 1 := by
  rw [abs_mul, abs_of_nonneg (sub_nonneg.mpr s.property.2)]
  exact (mul_le_of_le_one_right (sub_nonneg.mpr s.property.2) hx).trans
    (sub_le_self _ s.property.1)

/-- Project to the top faces and contract those faces to their centres. -/
noncomputable def topScale (s : I) (p : Family E) : Family E :=
  fun i ↦ up (E i) ((1 - s) * t (p i), (1 - s) * u (p i), 1)
    ⟨scale_le (abs_t _) s, scale_le ((abs_u _).trans (le_v _)) s, le_rfl⟩

/-- The top faces retract linearly. -/
theorem continuous_topScale : Continuous (fun a : I × Family E ↦ topScale a.1 a.2) := by
  refine continuous_pi fun i ↦ continuous_positive ?_ (fun _ ↦ zero_lt_one)
  change Continuous fun a : I × Family E ↦
    ((1 - a.1) * t (a.2 i), (1 - a.1) * u (a.2 i), (1 : ℝ))
  fun_prop

/-- The push always fixes the centre. -/
theorem push_anchor {S : ∀ i, Set (E i)} (A : ∀ i, Correction (S i)) (s : I) :
    push A s (anchor E) = anchor E := by
  refine funext fun i ↦ (A i).fixed s _ ?_
  change (s : ℝ) ^ 2 ≤ 1
  rw [sq]
  exact (mul_le_of_le_one_right s.property.1 s.property.2).trans s.property.2

/-- At the final time the push takes values on the top faces. -/
theorem scale_start {S : ∀ i, Set (E i)} (A : ∀ i, Correction (S i)) (p : Family E) :
    topScale 0 (push A 1 p) = push A 1 p := by
  refine funext fun i ↦ eq_of_base (show 0 < v (topScale 0 (push A 1 p) i) from zero_lt_one) ?_
  have h : 1 = v (push A 1 p i) :=
    le_antisymm (by simpa [push] using (A i).raised 1 (p i)) (le_v _)
  set q := push A 1 p
  change ((1 - ((0 : I) : ℝ)) * t (q i), (1 - ((0 : I) : ℝ)) * u (q i), (1 : ℝ)) =
    (t (q i), u (q i), v (q i))
  exact Prod.ext (by simp) (Prod.ext (by simp) h)

/-- The linear contraction ends at the centre. -/
theorem scale_end (p : Family E) : topScale 1 p = anchor E := by
  refine funext fun i ↦ eq_of_base (show 0 < v (topScale 1 p i) from zero_lt_one) ?_
  change ((1 - ((1 : I) : ℝ)) * t (p i), (1 - ((1 : I) : ℝ)) * u (p i), (1 : ℝ)) =
    (0, 0, 1)
  simp

/-- The centre is stationary throughout the linear contraction. -/
theorem scale_anchor (s : I) (E : ι → Set ℝ) : topScale s (anchor E) = anchor E := by
  refine funext fun i ↦ eq_of_base (show 0 < v (topScale s (anchor E) i) from zero_lt_one) ?_
  change ((1 - (s : ℝ)) * 0, (1 - (s : ℝ)) * 0, (1 : ℝ)) = (0, 0, 1)
  simp

end Products

end TopologyByExample.LuzinResolution
