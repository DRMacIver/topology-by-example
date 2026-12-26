/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Opit1GeneralContinuaAlgCp
public import TopologyByExample.OpenProblems.Opit2Ch18To37
import TopologyByExample.OpenProblems.Resolved.MultiCatLayer055
import TopologyByExample.OpenProblems.Resolved.Opit1GeneralContinuaAlgCpPart02
import TopologyByExample.Spaces.OdSpace.Approximation
import TopologyByExample.Spaces.OdSpace.Obstruction
import TopologyByExample.Spaces.OdSpace.Proper

/-!
# Young's continuum and Lewis's hierarchy

Apply the stationary inverse limit for every number of arms, including
a triod above the two-od. Transport the fourth level to the planar models.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.OdLike

open Opit1GeneralContinuaAlgCp Opit2Ch18To37 OdSpace

private theorem upper (n : ℕ) : letI := metric n
    IsSimpleModLike (n + 1) (Space n) := by
  let := metric n
  refine ⟨⟨⟨inferInstance, inferInstance, inferInstance, inferInstance⟩, inferInstance⟩,
    fun ε hε ↦ ?_⟩
  obtain ⟨k, hk⟩ := small_fibres n ε hε
  exact ⟨stage n k, (stage n k).continuous, surjective_stage n k, fun _ x y hx hy ↦
    hk k le_rfl x y (hx.trans hy.symm)⟩

private theorem lower {n : ℕ} (hn : 2 ≤ n) : letI := metric n
    ¬ IsSimpleModLike n (Space n) := by
  let := metric n
  intro h
  obtain ⟨ε, hε, hq⟩ := large_fibre hn
  obtain ⟨q, hc, -, hd⟩ := h.2 ε hε
  obtain ⟨x, y, he, hxy⟩ := hq ⟨q, hc⟩
  exact hxy.not_gt (hd (q y) x y he rfl)

/-- Each level has an atriodic example which is not like the preceding star
(TBE-OP-2048). -/
theorem lewis : LewisAtriodicNOdLikeHierarchy := by
  intro n hn
  let := metric n
  exact ⟨Space n, metric n, atriodic_of_proper_subcontinua_arcs (upper n).1.1 proper_arc,
    upper n, lower hn⟩

/-- All nondegenerate proper subcontinua of the fourth example are arcs
(TBE-OP-3324, also TBE-OP-4227). -/
theorem young : YoungProperSubcontinuaArcsSimpleFourOdNotTriodLike := by
  let := metric 3
  exact ⟨Space 3, metric 3, kLike_congr Od4.planarEquiv.symm (upper 3),
    fun h ↦ lower (n := 3) (by decide) (kLike_congr Od3.planarEquiv h), proper_arc⟩

/-- The simple-four-od-like, non-triod-like continuum is atriodic (TBE-OP-2035). -/
theorem cook_ingram_lelek : CookIngramLelekAtriodicSimpleFourOdNotTriodLike :=
  young_implies_four_triod young

end TopologyByExample.OpenProblems.Solutions.OdLike
