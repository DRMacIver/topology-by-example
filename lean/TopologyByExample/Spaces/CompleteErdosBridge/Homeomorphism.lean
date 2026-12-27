/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CompleteErdosBridge.Mass

/-!
# Complete Erdős space on a thinned reciprocal alphabet

We use the existing coding of disjoint sets of coordinate positions by independent
finite rows. After grouping the rows one obtains a homeomorphism to the subspace
on the remaining alphabet, with explicit two-sided control on norms.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.CompleteErdosBridge

open OpenProblems.Solutions.ErdosCoding OpenProblems.Solutions.ErdosLevels

/-- The independent rows of a reciprocal-coordinate point. -/
def rows (x : CompleteErdos) : Levels := encode (level x)

theorem decode_rows (x : CompleteErdos) : decode (rows x) = level x :=
  decode_encode _ (level_disjoint x)

theorem rows_injective : Injective rows := by
  intro x y h
  exact level_injective (by rw [← decode_rows, h, decode_rows])

theorem rows_card (x : CompleteErdos) (k : ℕ) : (rows x k).card = (level x k).card :=
  card_encode _ (level_disjoint x) k

theorem rows_hasSum (x : CompleteErdos) : HasSum (energy (rows x)) (‖x.val‖ ^ 2) := by
  rw [← energy_decode, decode_rows, norm_sq_eq]
  exact (summable_energy x).hasSum

theorem rows_stable (x : CompleteErdos) (k : ℕ) : ∀ᶠ y in 𝓝 x, rows y k = rows x k :=
  (eventually_encode_decode (eventually_level x) k).1

/-- Return to actual coordinate positions by decoding the independent rows. -/
def point (s : Levels) (hs : Summable (energy s)) : CompleteErdos :=
  realize (decode s) (decode_disjoint s) (by rwa [energy_decode])

@[simp] theorem rows_point (s : Levels) (hs : Summable (energy s)) : rows (point s hs) = s := by
  rw [rows, point, level_realize, encode_decode]

/-- Stabilization of the independent rows and convergence of the total energy
give convergence in the norm topology. -/
theorem tendsto_of_rows {ι : Type*} {l : Filter ι} {f : ι → CompleteErdos} {x : CompleteErdos}
    (hs : ∀ k, ∀ᶠ i in l, rows (f i) k = rows x k)
    (hn : Tendsto (fun i ↦ ‖(f i).val‖ ^ 2) l (𝓝 (‖x.val‖ ^ 2))) :
    Tendsto f l (𝓝 x) := by
  have he (k : ℕ) : ∀ᶠ i in l, level (f i) k = level x k := by
    simpa only [decode_rows] using (eventually_encode_decode hs k).2
  apply tendsto_subtype_rng.mpr
  apply CompleteErdos.tendsto_of_coordinates_and_norm _ _ (coord_of_levels he)
  simpa only [Real.sqrt_sq (norm_nonneg _)] using hn.sqrt

namespace Rounding

variable (r : Rounding)

/-- The subspace using only the retained levels. -/
abbrev Retained := {x : CompleteErdos // ∀ b, rows x b ≠ ∅ → b ∈ range r.index}

theorem group_summable (x : CompleteErdos) :
    Summable (energy (r.groupRows (rows x))) :=
  ((r.hasSum_group_iff _ _).mpr ((r.summable_mass_iff _).mpr (rows_hasSum x).summable).hasSum)
    |>.summable

theorem split_summable (y : r.Retained) :
    Summable (energy (r.splitRows (rows y.val))) := by
  apply (r.summable_mass_iff _).mp
  refine ((r.hasSum_group_iff _ (‖y.val.val‖ ^ 2)).mp ?_).summable
  rw [r.group_split _ y.property]
  exact rows_hasSum _

/-- Regroup the rows of a point and return to actual coordinates. -/
def forward (x : CompleteErdos) : r.Retained :=
  ⟨point _ (r.group_summable x), by rw [rows_point]; exact r.group_supported _⟩

/-- Recover the original rows from the retained levels. -/
def inverse (y : r.Retained) : CompleteErdos := point _ (r.split_summable y)

theorem rows_forward (x : CompleteErdos) :
    rows (r.forward x).val = r.groupRows (rows x) := rows_point _ (r.group_summable x)

theorem rows_inverse (y : r.Retained) :
    rows (r.inverse y) = r.splitRows (rows y.val) := rows_point _ (r.split_summable y)

@[simp] theorem inverse_forward (x : CompleteErdos) : r.inverse (r.forward x) = x := by
  apply rows_injective
  rw [rows_inverse, rows_forward, split_group]

@[simp] theorem forward_inverse (y : r.Retained) : r.forward (r.inverse y) = y := by
  apply Subtype.ext
  apply rows_injective
  rw [rows_forward, rows_inverse, r.group_split _ y.property]

/-- The energy at the new weights is the squared norm of the image. -/
theorem mass_hasSum (x : CompleteErdos) :
    HasSum (r.mass (rows x)) (‖(r.forward x).val.val‖ ^ 2) := by
  rw [← hasSum_group_iff, ← rows_forward]
  exact rows_hasSum _

theorem continuous_forward : Continuous r.forward := by
  apply continuous_iff_continuousAt.mpr
  intro x
  apply tendsto_subtype_rng.mpr
  apply tendsto_of_rows
  · intro k
    simp only [rows_forward]
    exact r.eventually_group (rows_stable x) k
  · refine tendsto_of_stable_rows rows_hasSum r.mass_hasSum
      (fun y k ↦ (energy_nonneg _ k).trans (r.energy_le_mass _ k))
      ((r.factor : ℝ) ^ 2) (fun y ↦ r.mass_le _) ?_ ?_
    · intro k
      filter_upwards [rows_stable x k] with y hy
      simp only [energy, mass, hy, and_self]
    · exact (continuous_subtypeVal.tendsto x).norm.pow 2

theorem continuous_inverse : Continuous r.inverse := by
  apply continuous_iff_continuousAt.mpr
  intro y
  have hs (k : ℕ) : ∀ᶠ z in 𝓝 y, rows (r.inverse z) k = rows (r.inverse y) k := by
    simp only [rows_inverse]
    exact r.eventually_split
      (fun j ↦ (continuous_subtypeVal.tendsto y).eventually (rows_stable _ j)) k
  apply tendsto_of_rows hs
  have hm (z : r.Retained) : HasSum (r.mass (rows (r.inverse z))) (‖z.val.val‖ ^ 2) := by
    simpa only [forward_inverse] using r.mass_hasSum (r.inverse z)
  refine tendsto_of_stable_rows hm (fun z ↦ rows_hasSum (r.inverse z))
    (fun z ↦ energy_nonneg _) 1 (fun z k ↦ ?_) ?_ ?_
  · rw [one_mul]
    exact r.energy_le_mass _ _
  · intro k
    filter_upwards [hs k] with z hz
    simp only [mass, energy, hz, and_self]
  · exact ((continuous_subtypeVal.comp continuous_subtypeVal).tendsto y).norm.pow 2

/-- Complete Erdős space is homeomorphic to the subspace on a thinned alphabet
when each positive weight can be rounded up within a fixed factor. -/
def homeomorph : CompleteErdos ≃ₜ r.Retained where
  toFun := r.forward
  invFun := r.inverse
  left_inv := r.inverse_forward
  right_inv := r.forward_inverse
  continuous_toFun := r.continuous_forward
  continuous_invFun := r.continuous_inverse

/-- Two-sided norm control for the thinning homeomorphism. -/
theorem norm_bounds (x : CompleteErdos) :
    ‖x.val‖ ≤ ‖(r.homeomorph x).val.val‖ ∧
      ‖(r.homeomorph x).val.val‖ ≤ r.factor * ‖x.val‖ := by
  change ‖x.val‖ ≤ ‖(r.forward x).val.val‖ ∧ ‖(r.forward x).val.val‖ ≤ _
  constructor
  · have h := hasSum_le (r.energy_le_mass (rows x)) (rows_hasSum x) (r.mass_hasSum x)
    nlinarith [norm_nonneg x.val, norm_nonneg (r.forward x).val.val]
  · have h := hasSum_le (r.mass_le (rows x)) (r.mass_hasSum x)
      ((rows_hasSum x).mul_left ((r.factor : ℝ) ^ 2))
    rw [← mul_pow] at h
    exact le_of_sq_le_sq h (by positivity)

end Rounding

end TopologyByExample.CompleteErdosBridge
