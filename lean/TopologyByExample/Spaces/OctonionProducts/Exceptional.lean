/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWGSpace
public import TopologyByExample.Spaces.CWGBundleCharts
public import TopologyByExample.Spaces.CWGMVFibreLow

/-!
# Dimension and low homology of the compact octonion automorphism group

Successive sphere bundles with bases the six-sphere and five-sphere and
final fibre the three-sphere provide charts of dimension fourteen. The
inclusions of the fibres induce isomorphisms on integral homology in
degrees one through three.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Topology Module

namespace TopologyByExample.CWGTwo

open CWGBundle

local notation "V₃" => EuclideanSpace ℝ (Fin 3)
local notation "V₅" => EuclideanSpace ℝ (Fin 5)
local notation "V₆" => EuclideanSpace ℝ (Fin 6)

/-- The two base charts and the chart of the final stabilizer. -/
abbrev LocalModel := V₆ × V₅ × V₃

/-- The compact real form of G₂ has charts of dimension fourteen. -/
@[instance_reducible]
def charts : ChartedSpace LocalModel G :=
  let _ : ChartedSpace V₃ five.H := lastSphere.symm.chartedSpace
  let _ : ChartedSpace (V₅ × V₃) six.H := five.charts (F := V₃) finrank_V5
  six.charts (F := V₅ × V₃) finrank_V6

theorem chart_dim : finrank ℝ LocalModel = 14 := by
  simp [LocalModel, finrank_prod]

/-- The last stabilizer has the same integral homology as G₂ in degrees one to three. -/
def low {n : ℕ} (hn : n + 1 < 4) : CWGMV.H G (n + 1) ≃ₗ[ℤ] CWGMV.H K (n + 1) := by
  have : PathConnectedSpace six.H := by
    have := simplyH
    exact inferInstanceAs (PathConnectedSpace H)
  have : PathConnectedSpace five.H := by
    have := euclSphere_pathConnected 2
    exact pathConnectedSpace_of_homotopyEquiv lastSphere.toHomotopyEquiv
  let e : six.Equator ≃ₜ EuclSphere 5 := sphereHomeo (six.perp_finrank finrank_V6)
  let f : five.Equator ≃ₜ EuclSphere 4 := sphereHomeo (five.perp_finrank finrank_V5)
  let u := LinearEquiv.ofBijective (CWGMV.push (CWGMV.fibre six) (n + 1))
    (CWGMV.fibre_bijective_low six e (by omega))
  let v := LinearEquiv.ofBijective (CWGMV.push (CWGMV.fibre five) (n + 1))
    (CWGMV.fibre_bijective_low five f hn)
  exact u.symm.trans v.symm

theorem second_zero : Subsingleton (CWGMV.H G 2) := by
  have := singularHomology_euclSphere_subsingleton ℤ 3 (by decide) 2 (by decide) (by decide)
  exact ((low (n := 1) (by decide)).trans
    (Homeomorph.singularHomologyEquiv ℤ lastSphere 2)).toEquiv.subsingleton

/-- The third integral homology of G₂ is infinite cyclic. -/
def third : CWGMV.H G 3 ≃ₗ[ℤ] ℤ :=
  (low (n := 2) (by decide)).trans (CWGMV.topEquiv lastSphere (by decide))

end TopologyByExample.CWGTwo
