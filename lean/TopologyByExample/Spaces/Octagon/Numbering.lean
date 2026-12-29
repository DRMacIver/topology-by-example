/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Octagon.Chart
public import TopologyByExample.Spaces.Octagon.Angles

/-!
# Polar coordinates for a finite cycle

A numbering by consecutive integers puts each sector in an equal arc of
the unit circle. Closing just the initial end of each arc yields a unique
label and parameter for every direction.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Metric Topology
open scoped unitInterval ContinuousMap

namespace TopologyByExample.CWOctagon

/-- A parametrization of unit directions by angles measured in turns. -/
def directions : Turn ≃ₜ Circle := AddCircle.homeomorphCircle one_ne_zero

theorem Chart.turn (x : Turn) : Chart 1 x :=
  (LocalModels.At.pull directions.isOpenEmbedding (LocalModels.circle.out (directions x))).change
    (Homeomorph.funUnique (Fin 1) ℝ).symm

/-- Numbering the sectors of a disk in cyclic order. -/
structure Numbering (L : Type) where
  /-- Number of sectors. -/
  count : ℕ
  /-- The disk has at least one sector. -/
  pos : 0 < count
  /-- Index of a sector. -/
  index : L ≃ Fin count
  /-- Next sector. -/
  next : L → L
  /-- Each step advances one sector, with wrap at the end. -/
  step : ∀ i, (index (next i)).val = (index i).val + 1 ∨
    (index (next i)).val = 0 ∧ (index i).val + 1 = count

namespace Numbering

variable {L : Type} (N : Numbering L)

/-- Angular position within a sector. -/
def coord (i : L) (s : I) : ℝ := ((N.index i).val + s.val) / N.count

theorem count_pos : 0 < (N.count : ℝ) := by exact_mod_cast N.pos

theorem coord_mem (i : L) {s : I} (hs : s < 1) : N.coord i s ∈ Ico 0 1 := by
  have hl : (0 : ℝ) ≤ s.val := s.property.1
  have hu : s.val < 1 := hs
  have hn : ((N.index i).val : ℝ) + 1 ≤ N.count := by
    exact_mod_cast (N.index i).isLt
  exact ⟨div_nonneg (by positivity) N.count_pos.le, (div_lt_one N.count_pos).mpr (by linarith)⟩

theorem coord_step (i : L) :
    wrap (N.coord i 1) = wrap (N.coord (N.next i) 0) := by
  rcases N.step i with h | ⟨h₁, h₂⟩
  · simp [coord, h]
  have hn : ((N.index i).val : ℝ) + 1 = N.count := by exact_mod_cast h₂
  simp [coord, h₁, hn, N.count_pos.ne']

theorem coord_inj {i j : L} {s t : I} (hs : s < 1) (ht : t < 1)
    (he : wrap (N.coord i s) = wrap (N.coord j t)) : i = j ∧ s = t := by
  have hc := wrap_inj (N.coord_mem i hs) (N.coord_mem j ht) he
  have heq := (div_left_inj₀ N.count_pos.ne').mp hc
  have hs' : s.val < 1 := hs
  have ht' : t.val < 1 := ht
  have hle (i j : L) (h : ((N.index i).val : ℝ) < (N.index j).val + 1) :
      (N.index i).val ≤ (N.index j).val := Nat.le_of_lt_succ (by exact_mod_cast h)
  have hij : i = j := N.index.injective (Fin.ext (le_antisymm
    (hle i j (by linarith [s.property.1])) (hle j i (by linarith [t.property.1]))))
  subst j
  exact ⟨rfl, Subtype.ext (add_left_cancel heq)⟩

theorem coord_surj (x : Turn) : ∃ i s, wrap (N.coord i s) = x := by
  obtain ⟨a, ⟨ha, ha'⟩, rfl⟩ := wrap_surj x
  let b : ℝ := a * N.count
  have hb : 0 ≤ b := mul_nonneg ha N.count_pos.le
  have hb' : b < N.count := mul_lt_of_lt_one_left N.count_pos ha'
  let k : Fin N.count := ⟨⌊b⌋₊, (Nat.floor_lt hb).mpr hb'⟩
  let s : I := ⟨b - ⌊b⌋₊, sub_nonneg.mpr (Nat.floor_le hb),
    sub_le_iff_le_add'.mpr (Nat.lt_floor_add_one b).le⟩
  refine ⟨N.index.symm k, s, congrArg wrap ?_⟩
  rw [coord, Equiv.apply_symm_apply]
  change (↑⌊b⌋₊ + (b - ↑⌊b⌋₊)) / N.count = a
  rw [add_sub_cancel, div_eq_iff N.count_pos.ne']

/-- Plane coordinates in the closed unit disk. -/
def polar (i : L) (r s : I) : ℂ := r.val • (directions (wrap (N.coord i s)) : ℂ)

theorem norm_polar (i : L) (r s : I) : ‖N.polar i r s‖ = r.val := by
  simp only [polar, norm_smul, Real.norm_eq_abs, abs_of_nonneg r.property.1,
    Circle.norm_coe, mul_one]

theorem polar_step (i : L) (r : I) : N.polar i r 1 = N.polar (N.next i) r 0 := by
  rw [polar, polar, N.coord_step]

theorem polar_zero (i : L) (s : I) : N.polar i 0 s = 0 := by simp [polar]

theorem polar_inj {i j : L} {r s u t : I} (hs : s < 1) (ht : t < 1)
    (he : N.polar i r s = N.polar j u t) :
    r = u ∧ (r ≠ 0 → i = j ∧ s = t) := by
  have hr : r = u := Subtype.ext (by rw [← N.norm_polar i r s, he, N.norm_polar])
  subst u
  refine ⟨rfl, fun hn ↦ ?_⟩
  have hne : r.val ≠ 0 := fun h ↦ hn (Subtype.ext h)
  exact N.coord_inj hs ht (directions.injective (Subtype.ext (smul_right_injective ℂ hne he)))

theorem polar_surj {z : ℂ} (hz : ‖z‖ < 1) : ∃ i r s, N.polar i r s = z := by
  by_cases h : z = 0
  · exact ⟨N.index.symm ⟨0, N.pos⟩, 0, 0, (N.polar_zero _ _).trans h.symm⟩
  have hn : ‖z‖ ≠ 0 := norm_ne_zero_iff.mpr h
  let r : I := ⟨‖z‖, norm_nonneg _, hz.le⟩
  let c : Circle := ⟨‖z‖⁻¹ • z, mem_sphere_zero_iff_norm.mpr (by
    rw [norm_smul, Real.norm_eq_abs, abs_of_nonneg (by positivity), inv_mul_cancel₀ hn])⟩
  obtain ⟨i, s, hs⟩ := N.coord_surj (directions.symm c)
  refine ⟨i, r, s, ?_⟩
  rw [polar, hs, directions.apply_symm_apply]
  exact smul_inv_smul₀ hn z

end Numbering

end TopologyByExample.CWOctagon
