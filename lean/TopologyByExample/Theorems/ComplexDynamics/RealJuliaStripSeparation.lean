/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ComplexDynamics.RealJuliaStripBase
import TopologyByExample.Theorems.ComplexDynamics.RealQuadraticBranches
import TopologyByExample.Theorems.ComplexDynamics.MandelbrotReal
import TopologyByExample.Theorems.BoundedOrbits
import Mathlib.Topology.Order.IntermediateValue

/-!
# Separating the real Julia graph by a precritical point

Follow a chosen preimage of zero from the interval parameter.
Everywhere to the left its orbit escapes. Its graph therefore
lies in a gap of the bounded real orbits, except at its one
endpoint in the strip.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Function Topology

namespace TopologyByExample.RealJuliaStrip

variable {L : ℝ} {p : realJuliaStrip L}

/-- Real hitting times and the complex notation for the iterates
agree on the strip. -/
theorem hits_zero_iff {n : ℕ} :
    (quadraticMap p.val.1)^[n] p.val.2 = 0 ↔
    (fun t : ℝ ↦ t ^ 2 + p.val.1)^[n] p.val.2 = 0 := by
  rw [iterate_quadraticMap_ofReal, Complex.ofReal_eq_zero]

/-- A bounded orbit hitting zero must lie over the endpoint. -/
theorem parameter_of_hits_zero {n : ℕ} (hz : (quadraticMap p.val.1)^[n] p.val.2 = 0) :
    p.val.1 = -2 := by
  have hm : (p.val.1 : ℂ) ∈ mandelbrotSet := by
    change (0 : ℂ) ∈ boundedOrbitSet (quadraticMap p.val.1)
    rw [← hz, iterate_mem_boundedOrbitSet_iff]
    exact p.property.2
  exact le_antisymm p.property.1.2 (ofReal_mem_mandelbrotSet_iff.mp hm).1

/-- The graph of a continuous real inverse branch meets the strip
in just its specified precritical point. -/
theorem exists_separator_of_hits_zero {n : ℕ} (hz : (quadraticMap p.val.1)^[n] p.val.2 = 0) :
    ∃ g : ℝ → ℝ, Continuous g ∧ ∀ y : realJuliaStrip L,
      y.val.2 = g y.val.1 ↔ y = p := by
  obtain ⟨g, hg, he, hv⟩ := exists_continuous_real_precritical (hits_zero_iff.mp hz)
  refine ⟨g, hg, fun y ↦ ⟨fun hy ↦ ?_, by rintro rfl; exact he.symm⟩⟩
  have hz' : (quadraticMap y.val.1)^[n] y.val.2 = 0 := hits_zero_iff.mpr (by
    rw [hy]; exact (hv _ y.property.1.2).1)
  have hb := (parameter_of_hits_zero hz').trans (parameter_of_hits_zero hz).symm
  exact Subtype.ext (Prod.ext hb (hy.trans ((congrArg g hb).trans he)))

private theorem abs_lt_two (hL : 0 < L) {n : ℕ} (hz : (quadraticMap p.val.1)^[n] p.val.2 = 0) :
    |p.val.2| < 2 := by
  have hr := hits_zero_iff.mp hz
  have hb := parameter_of_hits_zero hz
  have hh := p.property
  rw [show p.val = (-2, p.val.2) from Prod.ext hb rfl] at hh
  refine lt_of_le_of_ne (abs_le.mpr ((mem_at_neg_two hL _).mp hh)) ?_
  · intro he
    have h : p.val.2 ^ 2 = 4 := by rw [← sq_abs, he]; norm_num
    rw [hb] at hr
    cases n with
    | zero =>
      change p.val.2 = 0 at hr
      norm_num [hr] at h
    | succ n =>
      have hf : IsFixedPt (fun t : ℝ ↦ t ^ 2 + -2) 2 := by norm_num [IsFixedPt]
      rw [iterate_succ_apply, show p.val.2 ^ 2 + -2 = 2 by linarith, (hf.iterate n).eq] at hr
      norm_num at hr

/-- Every bounded real orbit in the strip that eventually hits zero
gives a cut point. -/
theorem not_isPreconnected_compl_of_hits_zero (hL : 0 < L) {n : ℕ}
    (hz : (quadraticMap p.val.1)^[n] p.val.2 = 0) :
    ¬IsPreconnected ({p}ᶜ : Set (realJuliaStrip L)) := by
  obtain ⟨g, hg, he⟩ := exists_separator_of_hits_zero hz
  let f (y : realJuliaStrip L) := y.val.2 - g y.val.1
  have hf : Continuous f :=
    continuous_subtypeVal.snd.sub (hg.comp continuous_subtypeVal.fst)
  have h₀ (y : realJuliaStrip L) : f y = 0 ↔ y = p := sub_eq_zero.trans (he y)
  let l : realJuliaStrip L := ⟨(-2, -2), (mem_at_neg_two hL _).mpr (by norm_num)⟩
  let r : realJuliaStrip L := ⟨(-2, 2), (mem_at_neg_two hL _).mpr (by norm_num)⟩
  have hgp : g (-2) = p.val.2 := by
    rw [← parameter_of_hits_zero hz]; exact ((he p).mpr rfl).symm
  have hl : f l < 0 := sub_neg.mpr (hgp.symm ▸ (abs_lt.mp (abs_lt_two hL hz)).1)
  have hr : 0 < f r := sub_pos.mpr (hgp.symm ▸ (abs_lt.mp (abs_lt_two hL hz)).2)
  intro hc
  have hl' : l ≠ p := mt (h₀ l).mpr hl.ne
  have hr' : r ≠ p := mt (h₀ r).mpr hr.ne'
  obtain ⟨y, hy, he'⟩ := hc.intermediate_value hl' hr' hf.continuousOn ⟨hl.le, hr.le⟩
  exact hy ((h₀ y).mp he')

end TopologyByExample.RealJuliaStrip
