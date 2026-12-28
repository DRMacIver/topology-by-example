/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import MLC.TrH
public import TopologyByExample.Theorems.ComplexDynamics.TuningBoundary
public import TopologyByExample.Theorems.ComplexDynamics.AttractorComponents
import TopologyByExample.Spaces.MandelbrotSet
import TopologyByExample.Theorems.SmallFrontiers
import MLC.TnOD
import Mathlib.LinearAlgebra.Complex.FiniteDimensional

/-!
# Repelling cycles and boundary parameters

Yoccoz puzzle pieces meet the boundedness locus at just finitely
many points of their frontiers. In the nonrenormalisable case their
shrinking rules out an interior parameter. Finite tuning preserves
the boundary, by the behaviour of centres. Shrinking handles the
infinite case directly.

The resulting absence of parameters with all cycles repelling and
infinite critical orbit from the interior is enough for the density
argument, because repeated critical values occur only on a countable
set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology Function Metric MLC MLC.Fib

namespace TopologyByExample.Tuning

variable {hT : Tun.DHT}

/-- A critical return lifts under a tuning with the return time
multiplied by the period of the letter. -/
theorem periodic_of_periodic (i : (Tn.TT hT).P) {x : M} {p : ℕ} (hp : 0 < p)
    (h : IsPeriodicPt (quadraticMap x) p 0) :
    IsPeriodicPt (quadraticMap ((Tn.TT hT).τ i x)) ((Tn.TT hT).period i * p) 0 := by
  have hx : (x : ℂ) ≠ 1 / 4 := by
    intro e
    exact real_endpoints_mem_frontier_mandelbrotSet.2.2
      (e ▸ mem_interior_mandelbrotSet_of_periodic hp h)
  obtain ⟨U, V, N, ψ, β, D⟩ := (Tn.sys hT).letter i (y := x) (Or.inl hx)
  have A := D.dat
  have hn : 0 < (Tn.TT hT).period i := lt_of_lt_of_le (by decide : 0 < 2)
    ((Tn.TT hT).two_le_period i)
  have hz := Tn.dat_zero hn A
  obtain ⟨hm, he⟩ := Tn.dat_iter A A.zero p
  change (f x)^[p] 0 = 0 at h
  rw [hz, h] at he
  exact A.inj (A.sub hm) (A.sub A.zero) (he.trans hz.symm)

/-- The concrete tuning maps take centres to centres. -/
theorem mapsTo_centres (hT : Tun.DHT) (i : (Tn.TT hT).P) :
    MapsTo ((Tn.TT hT).τ i) (Subtype.val ⁻¹' quadraticCentres)
      (Subtype.val ⁻¹' quadraticCentres) := by
  rintro x ⟨p, hp, hh⟩
  exact ⟨_, Nat.mul_pos (lt_of_lt_of_le (by decide : 0 < 2) ((Tn.TT hT).two_le_period i)) hp,
    periodic_of_periodic i hp hh⟩

/-- Nonrenormalisable parameters in the repelling locus are on the
frontier, by the sizes and finite frontiers of parameter puzzle pieces. -/
theorem mem_frontier_of_nonrenormalisable {c : ℂ} (hc : c ∈ Mrep)
    (hren : ∀ p, ¬ Renorm c p) : c ∈ frontier mandelbrotSet := by
  refine mem_frontier_of_countable_inter_frontier
    (by rw [Complex.rank_real_complex]; exact Cardinal.one_lt_two)
    ((ne_univ_iff_exists_notMem _).mpr ⟨3, MandelbrotExterior.three_mem⟩) hc.1 ?_
  intro V hv
  obtain ⟨r, hr, hrv⟩ := Metric.mem_nhds_iff.mp hv
  obtain ⟨Θ, W, α, _, _, h⟩ := Yoc.traps hc hren
  obtain ⟨n, hn, _, _, ho, hm, hf⟩ := h r hr
  exact ⟨_, ho.mem_nhds hm, hn.trans hrv, hf.countable⟩

/-- Shrinking for every word puts the whole repelling locus with
infinite critical orbit on the frontier. -/
theorem repelling_subset_frontier (hS : Near.Schottky) (O : Bd.Out₀ (Tn.TT hT))
    (hd : ∀ l, Tendsto (fun n ↦ diam (levels (Tn.TT hT) l n)) atTop (𝓝 0)) :
    Mrep ⊆ frontier mandelbrotSet := by
  intro c hc
  let x : M := ⟨c, hc.1⟩
  by_cases hi : (Tn.TT hT).InfRen x
  · exact mem_frontier_of_infRen hS (mapsTo_centres hT) hd hi
  obtain ⟨w, y, he, hy, hr⟩ := Tr.untune_rep hT O.ren x hc hi
  change (x : ℂ) ∈ frontier mandelbrotSet
  rw [← he]
  exact comp_mem_frontier hS (mapsTo_centres hT) w (x := y)
    (mem_frontier_of_nonrenormalisable hy hr)

/-- If the nested copies shrink then every interior component is
hyperbolic. No dynamical assertion about the countable set of
preperiodic parameters is needed in this step. -/
theorem interior_eq_of_shrinking (hS : Near.Schottky) (hQ : Quad.Charts)
    (hn : ∀ c : ℂ, ¬ AllRep c → InHyp c) (O : Bd.Out₀ (Tn.TT hT))
    (hd : ∀ l, Tendsto (fun n ↦ diam (levels (Tn.TT hT) l n)) atTop (𝓝 0)) :
    interior mandelbrotSet = quadraticAttractors := by
  apply interior_eq_quadraticAttractors_of_approx hQ
  intro c hc hi
  have hr : ¬ AllRep c := fun h ↦ (repelling_subset_frontier hS O hd
    (show c ∈ Mrep from ⟨interior_subset hc, h, infinite_range_of_injective hi⟩)).2 hc
  obtain ⟨a, _, ha⟩ := hn c hr
  exact closure_mono (connectedComponentIn_subset Att a) ha

end TopologyByExample.Tuning
