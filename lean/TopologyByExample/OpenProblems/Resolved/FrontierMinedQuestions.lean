/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Axioms.ConsolidatedPart01
public import TopologyByExample.OpenProblems.FrontierMined.Questions
public import TopologyByExample.Spaces.CompleteMetricBiconnectedProfile
import TopologyByExample.Theorems.BiconnectedObstructions
public import TopologyByExample.Theorems.EllentuckCountableMetacompactness

/-!
# Consolidated module `TopologyByExample.OpenProblems.Resolved.FrontierMinedQuestions`

Consolidated from 2 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: AgyProfilesBiconnectedCH.lean
section _Consolidated_001

/-!
# Consistent existence of a completely metrizable biconnected space without a dispersion point

Under the Continuum Hypothesis (`Cardinal.continuum.{0} = Cardinal.aleph 1`, certified by
`TopologyByExample.Forcing.chIndependentOfZFC`), the space `CompleteMetricBiconnected.Space` is a
nontrivial completely metrizable (hence metrizable) biconnected space with no dispersion point.
This establishes consistent existence (`consistent` half-awards) for `TBE-OP-0700` and
`TBE-OP-1186`.

The ZFC equivalence with TBE-OP-5011 uses the path obstruction from
`BiconnectedObstructions`, adapting the argument for TBE-OP-5395.
The CH example comes from David R. MacIver's construction in
`Spaces.CompleteMetricBiconnected`.

Antigravity (Gemini 4 Neon) supplied the CH applications. Codex (GPT-6)
added the equivalence under Evgenii Pavlov's direction.
-/

open Cardinal TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.AgyProfilesBiconnectedCH

open TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.CompleteMetricBiconnected

public section

/-- `TBE-OP-0700`: under `CH`, there exists a nontrivial metrizable biconnected space without a
dispersion point. -/
theorem op0700 (hCH : continuum.{0} = aleph 1) :
    Vol1ZfcMetrizableBiconnectedNoDispersion := by
  have : IsCompletelyMetrizableSpace (Space hCH) := isCompletelyMetrizableSpace hCH
  exact ⟨Space hCH, inferInstance, nontrivial hCH, inferInstance,
    biconnectedSpace hCH, not_hasDispersionPoint hCH⟩

/-- `TBE-OP-1186`: under `CH`, there exists a nontrivial completely metrizable biconnected space
without a dispersion point. -/
theorem op1186 (hCH : continuum.{0} = aleph 1) :
    Vol1ZfcCompletelyMetrizableBiconnectedNoDispersion :=
  ⟨Space hCH, inferInstance, nontrivial hCH, isCompletelyMetrizableSpace hCH,
    biconnectedSpace hCH, not_hasDispersionPoint hCH⟩

/-- In a metrizable biconnected space the path condition detects nontriviality. -/
theorem op5011_iff_op0700 :
    ConnectednessSeparationCoveringRowMUA4x002NotPathConnectedAndBiconnectedAH2C7F2A ↔
      Vol1ZfcMetrizableBiconnectedNoDispersion := by
  constructor
  · rintro ⟨X, t, hb, hd, hm, hp⟩
    refine ⟨X, t, ?_, hm, hb, hd⟩
    by_contra hs
    rw [not_nontrivial_iff_subsingleton] at hs
    exact hp ⟨fun x y ↦ Subsingleton.elim x y ▸ Joined.refl x⟩
  · rintro ⟨X, t, hx, hm, hb, hd⟩
    refine ⟨X, t, hb, hd, hm, ?_⟩
    intro hp
    have : MetrizableSpace X := hm
    have : BiconnectedSpace X := hb
    have h : TotallyPathDisconnectedSpace X := BiconnectedSpace.totallyPathDisconnectedSpace
    obtain ⟨x, y, hxy⟩ := hx
    exact hxy (h.eq_of_joined x y (hp.joined x y))

end

end TopologyByExample.OpenProblems.Solutions.AgyProfilesBiconnectedCH

end _Consolidated_001

-- Source: TbeOp2211.lean
section _Consolidated_002

/-!
# TBE-OP-2211: The Ellentuck space is not countably metacompact

The proof is `TopologyByExample.Ellentuck.not_countablyMetacompactSpace`; this file applies it to
the catalogue statement and to its equivalent formulation for van Douwen's space `Ω`.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2211

/-- The Ellentuck space fails countable metacompactness. -/
public theorem disproved : ¬ FrontierMined.EllentuckCountableMetacompactness :=
  Ellentuck.not_countablyMetacompactSpace

/-- The equivalent powerset formulation asked by van Douwen and Scott. -/
public theorem omega_disproved : ¬ CountablyMetacompactSpace VanDouwenOmega :=
  VanDouwenOmega.not_countablyMetacompactSpace

end TopologyByExample.OpenProblems.Solutions.TbeOp2211

end _Consolidated_002
