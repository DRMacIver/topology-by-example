/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Octagon.Page

/-!
# Prisms covering the page

Each of the three bands of each annulus determines a prism. The
coordinates are height above the spine, parameter in the band, and
angular position. The outer bands start at the core and travel along
the spoke toward the graph.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology
open scoped unitInterval ContinuousMap

namespace TopologyByExample.CWOctagon.Page

open Bridge Thirds Spine

theorem bands_cases (k : Fin 3) : k = 0 ∨ k = 1 ∨ k = 2 := by revert k; decide

/-- The annulus coordinate as a function of the band parameter. -/
def band (k : Fin 3) : C(I, I) :=
  if k = 0 then lower.comp unitInterval.symmHomeomorph.toContinuousMap
  else if k = 1 then central else upper.comp unitInterval.symmHomeomorph.toContinuousMap

@[simp] theorem band_low (u : I) : band 0 u = lower (σ u) := rfl
@[simp] theorem band_mid (u : I) : band 1 u = central u := rfl
@[simp] theorem band_high (u : I) : band 2 u = upper (σ u) := rfl

theorem band_onto (t : I) : ∃ k u, band k u = t := by
  rcases cases_time t with ⟨u, rfl⟩ | ⟨u, rfl⟩ | ⟨u, rfl⟩
  · exact ⟨0, σ u, by rw [band_low, unitInterval.symm_symm]⟩
  · exact ⟨1, u, rfl⟩
  exact ⟨2, σ u, by rw [band_high, unitInterval.symm_symm]⟩

variable (b : Bool) (i : Fin 3)

/-- A prism on one of the three annular bands. -/
def prism (k : Fin 3) (h u : I) (x : Turn) : Page b :=
  line (.id Surface) (attaching b) (σ h) (line attach attach (band k u) ⟨i, x⟩)

theorem prism_cont (k : Fin 3) :
    Continuous fun a : I × I × Turn ↦ prism b i k a.1 a.2.1 a.2.2 :=
  (tube (.id Surface) (attaching b)).continuous.comp
    ((unitInterval.symmHomeomorph.continuous.comp continuous_fst).prodMk
      ((tube attach attach).continuous.comp (((band k).continuous.comp continuous_snd.fst).prodMk
        (continuous_sigmaMk.comp continuous_snd.snd))))

theorem prism_onto (z : Page b) : ∃ i k h u x, prism b i k h u x = z := by
  have : ∃ h y, line (.id Surface) (attaching b) (σ h) y = z := by
    cases z with
    | left x => exact ⟨1, x, by rw [unitInterval.symm_one, line_zero]; rfl⟩
    | right y =>
      obtain ⟨x, rfl⟩ := attaching_surjective b y
      exact ⟨0, x, by rw [unitInterval.symm_zero, line_one]⟩
    | mid t x => exact ⟨σ t.val, x, by rw [unitInterval.symm_symm, line_mid]⟩
  obtain ⟨h, y, rfl⟩ := this
  obtain ⟨i, t, x, rfl⟩ := Surface.line_surjective y
  obtain ⟨k, u, rfl⟩ := band_onto t
  exact ⟨i, k, h, u, x, rfl⟩

theorem height_prism (k : Fin 3) (h u : I) (x : Turn) :
    σ (height (prism b i k h u x)) = h := by
  rw [prism, height_line, unitInterval.symm_symm]

theorem projection_low (h u : I) (x : Turn) :
    projection b (prism b i 0 h u x) = spoke (mult b) i (σ u, x) := by
  rw [prism, projection_line, band_low, attaching, boundary_lower]

theorem projection_high (h u : I) (x : Turn) :
    projection b (prism b i 2 h u x) = spoke (mult b) i (σ u, x) := by
  rw [prism, projection_line, band_high, attaching, boundary_upper]

theorem projection_mid (h u : I) (x : Turn) :
    projection b (prism b i 1 h u x) =
      core (mult b) i (wind (mult b i) x + turnPath (twist i) u) := by
  rw [prism, projection_line, band_mid, attaching, boundary_central]

theorem prism_base (k : Fin 3) (u : I) (x : Turn) :
    prism b i k 0 u x = right (projection b (prism b i k 0 u x)) := by
  rw [prism, projection_line, unitInterval.symm_zero, line_one]

/-- Distance from the core measured along a spoke. -/
def distance (k : Fin 3) (u : I) : I := if k = 1 then 0 else u

/-- Angular position at the core corresponding to a prism coordinate. -/
def along (k : Fin 3) (u : I) (x : Turn) : Turn :=
  if k = 1 then wind (mult b i) x + turnPath (twist i) u else wind (mult b i) x

theorem distance_prism (k : Fin 3) (h u : I) (x : Turn) :
    σ (height (projection b (prism b i k h u x))) = distance k u := by
  rcases bands_cases k with rfl | rfl | rfl
  · rw [projection_low, spoke_apply, height_line, unitInterval.symm_symm]; rfl
  · rw [projection_mid, core_apply, height_right, unitInterval.symm_one]; rfl
  rw [projection_high, spoke_apply, height_line, unitInterval.symm_symm]
  rfl

theorem along_cont (k : Fin 3) :
    Continuous fun a : I × I × Turn ↦ along b i k a.2.1 a.2.2 := by
  unfold along
  by_cases hk : k = 1
  · simp only [hk, ↓reduceIte]
    fun_prop
  simp only [ite_eq_right hk]
  fun_prop

/-- Read the limiting angle on the spoke or core. Its value on the central
graph is immaterial. -/
def coreAngle : Core b → Cuffs
  | left _ => ⟨0, 0⟩
  | right a => a
  | mid _ a => powers (mult b) a

theorem coreAngle_spoke (u : I) (x : Turn) (hu : u < 1) :
    coreAngle b (spoke (mult b) i (σ u, x)) = ⟨i, wind (mult b i) x⟩ := by
  have h : σ u ≠ 0 := (show 0 < σ u by
    rw [unitInterval.lt_symm_comm, unitInterval.symm_zero]; exact hu).ne'
  rw [spoke_apply, line, dite_eq_right h]
  split <;> rfl

theorem along_prism (k : Fin 3) (h u : I) (x : Turn) (hu : distance k u < 1) :
    coreAngle b (projection b (prism b i k h u x)) = ⟨i, along b i k u x⟩ := by
  rcases bands_cases k with rfl | rfl | rfl
  · rw [projection_low]; exact coreAngle_spoke _ _ _ _ hu
  · rw [projection_mid]; rfl
  rw [projection_high]
  exact coreAngle_spoke _ _ _ _ hu

theorem prism_axis (k : Fin 3) (h u : I) (x : Turn) {j : Fin 3} {y : Turn}
    (he : prism b i k h u x = axis b j y) :
    h = 0 ∧ distance k u = 0 ∧ i = j ∧ along b i k u x = y := by
  have hh : h = 0 := by rw [← height_prism b i k h u x, he, axis, height_right,
    unitInterval.symm_one]
  have hd : distance k u = 0 := by
    rw [← distance_prism b i k h u x, he]
    exact unitInterval.symm_one
  have h' := along_prism b i k h u x (hd.symm ▸ zero_lt_one)
  rw [he] at h'
  have hc : (⟨i, along b i k u x⟩ : Cuffs) = ⟨j, y⟩ := h'.symm
  exact ⟨hh, hd, congrArg Sigma.fst hc, congrArg (fun a : Cuffs ↦ a.2) hc⟩

end TopologyByExample.CWOctagon.Page
