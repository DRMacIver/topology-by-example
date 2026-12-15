/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

import TopologyByExample.Operators.CocountableRefinement
import TopologyByExample.Spaces.KnasterKuratowskiFan
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05

/-!
# Solution to `TBE-OP-9407` via `CocountableRefinement KnasterKuratowskiFan`

Resolves `TBE-OP-9407` in ZFC using `CocountableRefinement KnasterKuratowskiFan`: refining the
Knaster–Kuratowski fan by all cocountable sets preserves the dispersion point and failure of strong
connectedness while eliminating all nontrivial convergent sequences.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology TopologicalSpace
open TopologyByExample
open TopologyByExample.CocountableRefinement

namespace TopologyByExample.OpenProblems.Solutions.Batch38

private abbrev RefFan := CocountableRefinement KnasterKuratowskiFan

private lemma fan_nontrivial : Nontrivial KnasterKuratowskiFan := by
  refine ⟨⟨KnasterKuratowski.apexPt, KnasterKuratowski.toFan KnasterKuratowski.baseParam, ?_⟩⟩
  have hmem : KnasterKuratowski.toFan KnasterKuratowski.baseParam ∈
      range KnasterKuratowski.toFan := ⟨KnasterKuratowski.baseParam, rfl⟩
  rw [KnasterKuratowski.range_toFan] at hmem
  exact fun h ↦ hmem h.symm

private lemma fan_hasDispersionPoint : HasDispersionPoint KnasterKuratowskiFan :=
  @HasDispersionPoint.mk KnasterKuratowskiFan _ KnasterKuratowskiFan.preconnectedSpace
    ⟨KnasterKuratowski.apexPt, KnasterKuratowski.isTotallyDisconnected_compl_apexPt⟩

private lemma fan_not_stronglyConnected : ¬StronglyConnectedSpace KnasterKuratowskiFan := by
  intro hsc
  let f : C(KnasterKuratowskiFan, ℝ) := ⟨fun x ↦ x.val.2, continuous_snd.comp continuous_subtypeVal⟩
  have heq := hsc.apply_eq_apply f KnasterKuratowski.apexPt
    (KnasterKuratowski.toFan KnasterKuratowski.baseParam)
  have h1 : f KnasterKuratowski.apexPt = 1 / 2 := rfl
  have h2 : f (KnasterKuratowski.toFan KnasterKuratowski.baseParam) < 1 / 2 :=
    KnasterKuratowski.baseParam.property.2.1.2
  linarith

private lemma refFan_hasDispersionPoint : HasDispersionPoint RefFan := by
  have : BaireSpace KnasterKuratowskiFan := KnasterKuratowskiFan.baireSpace
  have : Nontrivial KnasterKuratowskiFan := fan_nontrivial
  have : HasDispersionPoint KnasterKuratowskiFan := fan_hasDispersionPoint
  exact CocountableRefinement.hasDispersionPoint

private lemma refFan_not_stronglyConnected : ¬StronglyConnectedSpace RefFan :=
  CocountableRefinement.not_stronglyConnectedSpace fan_not_stronglyConnected

/-- Solution to `TBE-OP-9407`: has a dispersion point, no nontrivial convergent sequences, not
strongly connected. -/
theorem tbeOp9407 : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9407 :=
  ⟨RefFan, inferInstance, refFan_hasDispersionPoint, not_hasNontrivialConvergentSequence,
    refFan_not_stronglyConnected⟩

end TopologyByExample.OpenProblems.Solutions.Batch38
