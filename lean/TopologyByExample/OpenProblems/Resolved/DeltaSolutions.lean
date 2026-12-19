/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.RecentProgress3Part2
public import TopologyByExample.OpenProblems.SpmAndArxivSurveys
import TopologyByExample.Theorems.DeltaReal
import TopologyByExample.Theorems.DeltaPytkeev

/-!
# Consequences of a δ-set without the γ property

The same example answers both liminf questions negatively under CH and
gives the negative consistency direction for Sakai's Pytkeev problem.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions

open RecentProgress3Part2 SpmAndArxivSurveys SelectionPrinciples

/-- TBE-OP-1408 has a counterexample under CH. -/
theorem not_op1408_of_ch (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    ¬GerlitsNagyMetricSigmaPropertyImpliesGammaSpace := by
  obtain ⟨X, hd, hn⟩ := DeltaExample.exists_real hCH
  exact fun h ↦ hn (h X inferInstance inferInstance hd)

/-- The same space refutes TBE-OP-1409 under CH. -/
theorem not_op1409_of_ch (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    ¬GerlitsNagySigmaPropertyImpliesGammaSpace := by
  obtain ⟨X, hd, hn⟩ := DeltaExample.exists_real hCH
  exact fun h ↦ hn (h X inferInstance hd)

/-- Identify the catalogue's real function space with the pointwise operator. -/
def cpEquivPointwise (X : Type*) [TopologicalSpace X] :
    CpSpace X ≃ₜ PointwiseFunctionSpace X ℝ where
  toFun f := ⟨⟨f.val, f.property⟩⟩
  invFun f := ⟨f.toFun, f.toContinuousMap.continuous⟩
  left_inv _ := rfl
  right_inv _ := rfl
  continuous_toFun := continuous_induced_rng.mpr continuous_subtypeVal
  continuous_invFun := PointwiseFunctionSpace.isEmbedding_toFun.continuous.subtype_mk _

/-- TBE-OP-0775 has a counterexample under CH. -/
theorem not_op0775_of_ch (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    ¬SpmSakaiPytkeevCpImpliesFrechetUrysohnReals := by
  obtain ⟨X, hd, hn⟩ := DeltaExample.exists_real hCH
  intro h
  have hp := PointwiseFunctionSpace.pytkeev_of_delta (Y := ℝ) hd
  have := h X (hp.of_homeomorph (cpEquivPointwise X).symm).out
  exact hn (PointwiseFunctionSpace.frechet_iff_gerlitsNagy.mp
    (cpEquivPointwise X).symm.isInducing.frechetUrysohnSpace)

end TopologyByExample.OpenProblems.Solutions
