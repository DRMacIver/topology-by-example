/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LuzinResolution.Segments
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FunProp
import Mathlib.Tactic.FinCases

/-!
# Prism slabs are three-dimensional cubes

Interpolate each coordinate between its two bounds. The slope
coordinate is well defined because the height stays positive.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LuzinResolution

open scoped unitInterval

variable {E : Set ℝ} {r : ℝ}

/-- A slab bounded away from the axis for positive r. -/
def slab (E : Set ℝ) (r : ℝ) : Set (Space E) := {p | r ≤ v p}

instance : CompactSpace (slab E r) :=
  isCompact_iff_compactSpace.mp (isClosed_le continuous_const continuous_v).isCompact

private theorem cover_interval {a b c : ℝ} (h : c ∈ Icc a b) :
    ∃ s : I, mix s a b = c := by
  have hf : Continuous fun s ↦ mix s a b := by unfold mix; fun_prop
  have h' : c ∈ Icc (mix 0 a b) (mix 1 a b) := by simpa using h
  exact intermediate_value_univ (0 : I) 1 hf h'

private theorem strict_mix {a b : ℝ} (h : a < b) : StrictMono (fun s ↦ mix s a b) := by
  intro s r hs
  change (s : ℝ) < r at hs
  unfold mix
  linarith [mul_pos (sub_pos.mpr h) (sub_pos.mpr hs)]

/-- A positive-height slab is a cube. Use position, slope and height
as its three coordinates. -/
theorem slab_cube (E : Set ℝ) {r : ℝ} (hr : r ∈ Ioo (0 : ℝ) 1) :
    Nonempty ((Fin 3 → I) ≃ₜ slab E r) := by
  let U (s : I) := mix s (-1) 1
  let V (s : I) := mix s r 1
  have hv : StrictMono V := strict_mix hr.2
  have hu : StrictMono U := strict_mix (by norm_num)
  have hs (s) : r ≤ V s :=
    (mix_zero _ _).symm.trans_le (hv.monotone (show (0 : I) ≤ s from s.property.1))
  have hp (s) : 0 < V s := hr.1.trans_le (hs s)
  let P (x : Fin 3 → I) := (U (x 0), V (x 2) * U (x 1), V (x 2))
  have hg (x) : Good (P x) := by
    have h (s : I) : |U s| ≤ 1 := mix_unit s (by simp) (by simp)
    refine ⟨h _, ?_,
      (hv.monotone (show x 2 ≤ (1 : I) from (x 2).property.2)).trans_eq (mix_one _ _)⟩
    change |V (x 2) * U (x 1)| ≤ V (x 2)
    rw [abs_mul, abs_of_pos (hp _)]
    exact mul_le_of_le_one_right (hp _).le (h _)
  let G (x) := up E (P x) (hg x)
  let F (x) : slab E r := ⟨G x, hs (x 2)⟩
  have hc : Continuous F := by
    refine Continuous.subtype_mk (continuous_positive (f := G) ?_ (fun x ↦ hp (x 2))) _
    change Continuous P
    unfold P V U mix
    fun_prop
  have hi : Injective F := by
    intro x y he
    have he' : P x = P y := congrArg (fun q ↦ base q.val) he
    have h0 : x 0 = y 0 := hu.injective (congrArg Prod.fst he')
    have h2 : x 2 = y 2 := hv.injective (congrArg (fun p ↦ p.2.2) he')
    have hm : V (x 2) * U (x 1) = V (y 2) * U (y 1) := congrArg (fun p ↦ p.2.1) he'
    rw [h2] at hm
    have h1 := hu.injective (mul_left_cancel₀ (hp _).ne' hm)
    funext i
    fin_cases i
    · exact h0
    · exact h1
    exact h2
  have hf : Surjective F := by
    intro p
    have hv' : 0 < v p.val := hr.1.trans_le p.property
    have hw : |u p.val / v p.val| ≤ 1 := by
      rw [abs_div, abs_of_pos hv', div_le_one hv']
      exact abs_u _
    obtain ⟨a, ha⟩ := cover_interval (show t p.val ∈ Icc (-1) 1 from abs_le.mp (abs_t _))
    obtain ⟨b, hb⟩ := cover_interval (show u p.val / v p.val ∈ Icc (-1) 1 from abs_le.mp hw)
    obtain ⟨c, hc'⟩ := cover_interval (show v p.val ∈ Icc r 1 from ⟨p.property, le_v _⟩)
    refine ⟨![a, b, c], Subtype.ext (Eq.symm (eq_of_base hv' ?_))⟩
    change (t p.val, u p.val, v p.val) = (U a, V c * U b, V c)
    unfold U V
    rw [ha, hb, hc', mul_div_cancel₀ _ hv'.ne']
  exact ⟨hc.homeoOfEquivCompactToT2 (f := Equiv.ofBijective F ⟨hi, hf⟩)⟩

end TopologyByExample.LuzinResolution
