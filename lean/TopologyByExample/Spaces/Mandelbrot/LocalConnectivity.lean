/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ComplexDynamics.TuningSymmetry
public import TopologyByExample.Spaces.Mandelbrot.Connected
public import TopologyByExample.Theorems.ComplexDynamics.QuadraticMultipliers
public import Mathlib.Topology.Connected.LocallyConnected
import TopologyByExample.Theorems.ComplexDynamics.RenormalisationBoundary
import TopologyByExample.Theorems.ComplexDynamics.TuningReduction
import TopologyByExample.Theorems.ComplexDynamics.RealCentres
import MLC.Main
import Mathlib.Data.Nat.Prime.Defs

/-!
# Shrinking and local connectivity for the Mandelbrot set

This assembly follows the cases of Theorem F 1.1 in the audit at
`elliotglazer/mlc-audit`, release `audit-v1.0.0`. We use the estimates
and rigidity results formalised by Kaarel Kurik. In the bounded satellite
case the input is his wave argument. The countable exceptional set in
the finite case is removed by a theorem about continua.

The application of the estimates here uses the strict record case and
uniform continuity for an arbitrary fixed prefix. It yields an explicit
limit of diameters for every infinite tuning word. The separate assembly
in `MLC.Main` uses weak records to obtain a single cutoff.

The extraction of the inputs follows `MLC.LyTop2` and `MLC.BdE` by
Kaarel Kurik, released under the Apache 2.0 licence.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology Metric MLC

namespace TopologyByExample

/-- The tuning maps for the maximal proper copies of the Mandelbrot set. -/
noncomputable def mandelbrotTuning : TuningData := Tn.TT Tn.dht

private theorem tuning_geometry :
    Bd.Out₀ mandelbrotTuning ∧ (∃ rot, Crossing.RotFacts mandelbrotTuning rot) ∧
      mandelbrotTuning.Quarter := by
  have hg := Lg.graphs Ly.mating Ly.uniqLine
  exact Bd.out₁_and_rot_of Tn.dht (Ly.lyu417B_graphs hg)
    fun F ↦ Ly.transverseB hg F.renorm F.fin F.period

private theorem copy_estimates : Bd.Out₀ mandelbrotTuning :=
  tuning_geometry.1

/-- The cusp is outside each maximal proper copy. -/
theorem quarter_notMem_mandelbrot_copy (i : mandelbrotTuning.P) (x : M) :
    (mandelbrotTuning.τ i x : ℂ) ≠ 1 / 4 :=
  tuning_geometry.2.2.quarter_notMem i x

/-- The nested copies specified by any infinite word in the prime tunings
have diameters tending to zero. -/
theorem tendsto_diam_mandelbrot_copies (l : ℕ → mandelbrotTuning.P) :
    Tendsto (fun n ↦ diam (Tuning.levels mandelbrotTuning l n)) atTop (𝓝 0) := by
  have O := copy_estimates
  obtain ⟨rot, θ, C, p₀, hθ, hθ', hr⟩ := O.record
  have hs : SizeClaims mandelbrotTuning rot :=
    ⟨O.primitive, θ, C, p₀, hθ, hθ', fun v hv n hn hp hm ↦
      hr v hv n hn hp fun k hk ↦ (hm k hk).le⟩
  refine Tuning.tendsto_diam_of_estimates O.tuning hs ?_ l
  rintro v hv ⟨b, hb⟩ c d hc hd
  have S := Tn.sys Tn.dht
  exact Bus.dlfib_of_wave waveBd b c d
    (Wr.satFrom_zero S Tn.dht O.ren hc hv)
    (mandelbrotTuning.feigType_of_bounded (O.level_mem c v hc) hb fun _ hm ↦ hm.1.le)
    ((Wr.sameCopies_iff S Tn.dht O.ren hc).mpr hd)

/-- A tuning word determines a unique parameter. -/
theorem existsUnique_mandelbrot_itinerary (l : ℕ → mandelbrotTuning.P) :
    ∃! c, mandelbrotTuning.Itin c l := by
  obtain ⟨c, hc⟩ := Tuning.exists_itinerary mandelbrotTuning l
  exact ⟨c, hc, fun d hd ↦ (Tuning.tendsto_diam_iff _ l).mp
    (tendsto_diam_mandelbrot_copies l) c d hc hd⟩

/-- There is a reflection-invariant prime tuning of each prime period. -/
theorem exists_real_mandelbrot_letter_of_prime {p : ℕ} (hp : Nat.Prime p) :
    ∃ i : mandelbrotTuning.P, mandelbrotTuning.period i = p ∧
      Function.Commute (mandelbrotTuning.τ i) Crossing.conjM := by
  obtain ⟨c, hc, h, _⟩ := exists_real_quadratic_centre (p - 2)
  rw [Nat.sub_add_cancel hp.two_le] at h
  have hc₀ : (c : ℂ) ≠ 0 := by
    rw [Complex.ofReal_ne_zero]
    linarith [hc.2]
  have hp₀ : (f c)^[p] 0 = 0 := by
    rw [← h]
    exact Function.isPeriodicPt_minimalPeriod _ _
  have S := Tn.sys Tn.dht
  obtain ⟨i, x, hi⟩ := S.cover Tn.dht c p hp.pos hp₀ hc₀
  have hd := (S.return_in_letter i x hp.pos (by rw [hi]; exact hp₀)).1
  refine ⟨i, (Nat.dvd_prime hp).mp hd |>.resolve_left
    (Nat.ne_of_gt ((Tn.TT Tn.dht).two_le_period i)), ?_⟩
  obtain ⟨rot, hrot⟩ := tuning_geometry.2.1
  obtain ⟨κ, hκ⟩ := hrot.conj
  apply Tuning.commute_of_real_point (x := x) (κ := κ) fun j ↦ (hκ j).2.2.2
  apply Subtype.ext
  change starRingEnd ℂ (mandelbrotTuning.τ i x : ℂ) = (mandelbrotTuning.τ i x : ℂ)
  have he : (mandelbrotTuning.τ i x : ℂ) = (c : ℂ) := hi
  rw [he]
  exact Complex.conj_ofReal c

/-- Every prime occurs as a tuning period. -/
theorem exists_mandelbrot_letter_of_prime {p : ℕ} (hp : Nat.Prime p) :
    ∃ i : mandelbrotTuning.P, mandelbrotTuning.period i = p := by
  obtain ⟨i, hi, -⟩ := exists_real_mandelbrot_letter_of_prime hp
  exact ⟨i, hi⟩

/-- The bounded-critical-orbit locus is locally connected. In the infinite
case shrinking gives a trivial fibre. The finite case uses the puzzle
theorems away from a countable set of parameters. -/
theorem locallyConnectedSpace_mandelbrotSet : LocallyConnectedSpace MandelbrotSet := by
  have O := copy_estimates
  obtain ⟨E, hE, hY⟩ := Bd.yoc_countable O.ren Yoc.core (Tr.ren Tn.dht O)
  refine locallyConnected_of_forall (Bd.lcAt_of_countable Btt.conn_M hE fun c hcE ↦ ?_)
  by_cases hc : mandelbrotTuning.InfRen c
  · obtain ⟨l, hl⟩ := hc.exists_itin mandelbrotTuning
    exact O.fiber c l hl fun d hd ↦ (existsUnique_mandelbrot_itinerary l).unique hd hl
  · exact hY c hcE hc

/-- Local connectivity stated solely with the boundedness of the critical
orbit and the usual topology on the complex plane. -/
theorem mandelbrot_locallyConnected :
    LocallyConnectedSpace {c : ℂ | Bornology.IsBounded
      (range fun n : ℕ ↦ (fun z : ℂ ↦ z ^ 2 + c)^[n] 0)} :=
  locallyConnectedSpace_mandelbrotSet

/-- Every prime tuning carries a centre to a centre. -/
theorem mapsTo_centres_mandelbrotTuning (i : mandelbrotTuning.P) :
    MapsTo (mandelbrotTuning.τ i) (Subtype.val ⁻¹' quadraticCentres)
      (Subtype.val ⁻¹' quadraticCentres) :=
  Tuning.mapsTo_centres Tn.dht i

/-- The interior of the Mandelbrot set consists exactly of the
parameters with an attracting periodic orbit. -/
theorem interior_mandelbrotSet_eq_quadraticAttractors :
    interior mandelbrotSet = quadraticAttractors :=
  Tuning.interior_eq_of_shrinking (hT := Tn.dht) Fbr.base.schottky Fbr.base.charts
    (fun c ↦ (ParamFacts.clo Fbr.base.sat
      (MilS.rootBoundary Fbr.base.flower Fbr.base.charts) c).mp)
    copy_estimates tendsto_diam_mandelbrot_copies

end TopologyByExample
