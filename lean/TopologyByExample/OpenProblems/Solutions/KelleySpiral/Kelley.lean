/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.KelleySpiral.Basic
public import TopologyByExample.OpenProblems.Solutions.KelleySpiral.Hyper
public import TopologyByExample.OpenProblems.Solutions.KelleySpiral.KelleyR
public import TopologyByExample.OpenProblems.Solutions.KelleySpiral.LocConn

/-!
# The doubled spiral continuum has the property of Kelley

This is part (1) of Theorem 2.2 of E. Castañeda-Alvarado and I. Vidal-Escobar, *Property of being
semi-Kelley for the cartesian products and hyperspaces*, Comment. Math. Univ. Carolin. 58 (2017)
359–369 (for the first copy alone, part (1.1) of Theorem 1 of J. J. Charatonik and
W. J. Charatonik, *Property of Kelley for the Cartesian products and hyperspaces*, Proc. Amer.
Math. Soc. 136 (2008) 341–346). The metric form of Kelley's condition holds at points of the
limit circle `R` (`metricKelleyAt_of_sc_eq_zero`) and at points off it with `s ≤ 2`
(`metricKelleyAt_of_sc_ne_zero`); the remaining points are carried there by the isometric
involution `τ`, and `hasPropertyOfKelley_of_metricKelleyAt` turns the metric form into the
Vietoris-neighbourhood form used by `HasPropertyOfKelley`. Not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Metric
open TopologyByExample.OpenProblems.Solutions.WijsmanBaire
open TopologyByExample.OpenProblems

namespace TopologyByExample.OpenProblems.Solutions.KelleySpiral

/-- Kelley's condition (metric form) is carried back along an isometric bijection. -/
theorem metricKelleyAt_of_isometryEquiv {α : Type*} [MetricSpace α] (e : α ≃ᵢ α) {x : α}
    {K : Set α} (h : MetricKelleyAt (e x) (e '' K)) : MetricKelleyAt x K := by
  intro ε hε
  obtain ⟨δ, hδ, hL⟩ := h ε hε
  refine ⟨δ, hδ, fun y hy => ?_⟩
  obtain ⟨L, hLc, hLconn, hyL, hLK⟩ := hL (e y) (by rwa [e.dist_eq])
  refine ⟨e.symm '' L, (e.symm.toHomeomorph.isClosed_image).2 hLc,
    hLconn.image _ e.symm.continuous.continuousOn, ⟨e y, hyL, by simp⟩, ?_, ?_⟩
  · rintro _ ⟨l, hl, rfl⟩
    obtain ⟨_, ⟨k, hk, rfl⟩, hd⟩ := mem_thickening_iff.1 (hLK.1 hl)
    exact mem_thickening_iff.2 ⟨k, hk, by rw [← e.dist_eq]; simpa using hd⟩
  · intro k hk
    obtain ⟨l, hl, hd⟩ := mem_thickening_iff.1 (hLK.2 ⟨k, hk, rfl⟩)
    exact mem_thickening_iff.2 ⟨e.symm l, ⟨l, hl, rfl⟩, by
      rw [← e.dist_eq]; simpa using hd⟩

/-- Kelley's condition (metric form) at points with `s ≤ 2`. -/
theorem metricKelleyAt_of_sc_le_two {K : Set X} (hKc : IsClosed K) (hK : IsConnected K)
    {x : X} (hx : x ∈ K) (h2 : sc x ≤ 2) : MetricKelleyAt x K := by
  by_cases h0 : sc x = 0
  · exact metricKelleyAt_of_sc_eq_zero hKc hK hx h0
  · exact metricKelleyAt_of_sc_ne_zero hKc hK hx h0 h2

/-- Kelley's condition (metric form) at every point of every subcontinuum of `X`. -/
theorem metricKelleyAt_X {K : Set X} (hKc : IsClosed K) (hK : IsConnected K) {x : X}
    (hx : x ∈ K) : MetricKelleyAt x K := by
  by_cases h2 : sc x ≤ 2
  · exact metricKelleyAt_of_sc_le_two hKc hK hx h2
  · apply metricKelleyAt_of_isometryEquiv tauX
    refine metricKelleyAt_of_sc_le_two ((tauX.toHomeomorph.isClosed_image).2 hKc)
      (hK.image _ tauX.continuous.continuousOn) ⟨x, hx, rfl⟩ ?_
    rw [sc_tauX]
    linarith

/-- **The doubled spiral continuum has the property of Kelley.** -/
theorem hasPropertyOfKelley_X : HasPropertyOfKelley X :=
  hasPropertyOfKelley_of_metricKelleyAt isMetricContinuum_X.1
    fun _ _ hKc hK hx => metricKelleyAt_X hKc hK hx

end TopologyByExample.OpenProblems.Solutions.KelleySpiral
