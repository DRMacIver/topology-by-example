/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ChartGood.Longitude
public import TopologyByExample.Spaces.ChartGood.Factor
public import TopologyByExample.Theorems.ChartGood.Cozero
public import TopologyByExample.Theorems.ChartGood.Escape
public import TopologyByExample.Spaces.SmallDiagonalOrdinals
public import TopologyByExample.Theorems.HomotopyMoreLong
public import TopologyByExample.Theorems.EmbeddingHeredity
public import TopologyByExample.Theorems.ProjectiveProperties
public import TopologyByExample.Theorems.PolishSpacesProperties
import Mathlib.Tactic.Linarith

/-!
# Consequences of longitude and height on Good’s surface

The open long ray retract obstructs contractibility, Dieudonné
completeness and a small diagonal. The dense strip and its
projection give cozero complements. Continuous images in spaces
with a Hausdorff Gδ diagonal are σ-compact.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.ChartGood

open GoodManifold OrdinalCombinatorics TopologicalSpace

variable {D : StageData} (H : Model D)

private def mid : Ioo (0 : ℝ) 1 := ⟨1 / 2, by norm_num, by norm_num⟩

include H

/-- The long retract rules out a contraction. -/
theorem Model.not_contractible : ¬ ContractibleSpace D.Space := by
  intro h
  exact HomotopyMore.openRay (contractibleSpace_of_retract
    ⟨_, H.row_continuous mid⟩ ⟨_, H.proj_continuous⟩ (row_proj D mid))

/-- The long retract rules out a complete compatible uniformity. -/
theorem Model.not_dieudonne : ¬ DieudonneCompleteSpace D.Space :=
  not_complete_of_retract (fun _ ↦ OpenLongRay.bddAbove_of_countable)
    (H.row_continuous mid) H.proj_continuous (row_proj D mid)

/-- The long retract precludes a small diagonal. -/
theorem Model.not_small : ¬ SmallDiagonal D.Space :=
  fun h ↦ OpenLongRay.not_smallDiagonal (SmallDiagonal.of_injective
    (H.row_continuous mid) (row_proj D mid).injective h)

/-- A self-map without fixed points sends every point to half its
height on a fixed vertical inside the strip. -/
theorem Model.not_fixedPoint : ¬ FixedPointProperty D.Space := by
  intro h
  let half (p : D.Space) : Ioo (0 : ℝ) 1 :=
    ⟨alt p / 2, half_pos (alt_mem p).1, by linarith [(alt_mem p).2]⟩
  have hc : Continuous half := (H.vertical.div_const 2).subtype_mk _
  obtain ⟨p, hp⟩ := h.out _
    (H.strip.continuous.comp ((continuous_const (y := OpenLongRay.r 0)).prodMk hc))
  have he : alt p / 2 = alt p := congrArg alt hp
  linarith [(alt_mem p).1]

/-- The full space admits cozero complements. -/
theorem Model.cozero [NormalSpace D.Space] : CozeroComplementedSpace D.Space :=
  cozero_of_dense_product (fun _ ↦ OpenLongRay.bddAbove_of_countable)
    H.strip.continuous H.dense H.proj_continuous
    (show IsEmbedding (Subtype.val : Ioo (0 : ℝ) 1 → ℝ) from IsEmbedding.subtypeVal) H.vertical
    (fun _ ↦ rfl) (fun _ ↦ rfl) (prefix_countable D)

/-- Every separable metrizable image is σ-compact. -/
theorem Model.projective : ProjectivelySigmaCompact D.Space := by
  intro Y _ _ _ f hf hs
  have h := H.sigmaCompact hf isClosed_diagonal.isGδ
  rwa [hs.range_eq, isSigmaCompact_univ_iff] at h

end TopologyByExample.ChartGood
