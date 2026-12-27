/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.HoustonAndNadlerContinua
import TopologyByExample.Spaces.WeightedSubsetConeStability
import TopologyByExample.Spaces.PseudoArc
import Mathlib.Tactic.NormNum

/-!
# Pseudo-instability is not local

Take the weighted subset cone of the pseudo-arc and add a single
interval below it. At height one half on the spine the two spaces
have identical neighbourhoods. Adjoining one point witnesses
pseudo-instability in the first space. The extra interval forces
every sufficiently small perturbation in the second space to hit
the chosen point.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set TopologicalSpace
open TopologyByExample.WeightedSubsetCone TopologyByExample.UnstablePoint

namespace TopologyByExample.OpenProblems.Resolved

open HoustonAndNadlerContinua

private theorem pseudo_iff {Y : Type} [TopologicalSpace Y] (y : Y) :
    IsPseudoUnstablePoint y ↔ PseudoAvoids {y} := by
  constructor
  · rintro ⟨T, t, a, H, ⟨⟨hn, hk, hc, -⟩, hm⟩, hh, hi, he⟩
    let _ := metrizableSpaceMetric T
    exact ⟨T, inferInstance, a, H, hk, hc, hn, hh, hi, fun c h x ↦ he x c h⟩
  rintro ⟨T, d, a, H, hk, hc, hn, hh, hi, he⟩
  exact ⟨T, inferInstance, a, H, ⟨⟨hn, hk, hc, inferInstance⟩, inferInstance⟩,
    hh, hi, fun x c h ↦ he c h x⟩

private theorem cone_continuum {X : Type} [MetricSpace X] [CompactSpace X] (p : X)
    {m : ℝ} (hm : m < 1) : IsMetricContinuum (Space p m) := by
  have := contractible p hm.le
  exact ⟨⟨WeightedSubsetCone.nontrivial p hm, compactSpace p m, inferInstance, inferInstance⟩,
    inferInstance⟩

/-- Kuperberg's Houston Problem 30 (TBE-OP-4444) has a negative answer,
even for contractible metric continua. -/
theorem not_kuperbergPseudoUnstabilityLocalInvariant :
    ¬ KuperbergPseudoUnstabilityLocalInvariant := by
  intro h
  let X := PseudoArcConstruction.Space
  have : TotallyPathDisconnectedSpace X := PseudoArcConstruction.totallyPathDisconnectedSpace
  let p : X := Classical.arbitrary X
  have hl : (-1 : ℝ) < 0 := by norm_num
  have ha : (0 : ℝ) < 1 / 2 := by norm_num
  have hb : (1 : ℝ) / 2 < 1 := by norm_num
  obtain ⟨x, y, hx, hy, he⟩ := locality_counterexample p hl ha hb
  exact hy ((pseudo_iff y).mp (h _ _ x y (cone_continuum p zero_lt_one)
    (cone_continuum p (hl.trans zero_lt_one)) he ((pseudo_iff x).mpr hx)))

end TopologyByExample.OpenProblems.Resolved
