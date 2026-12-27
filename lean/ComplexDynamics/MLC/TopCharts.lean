/-
Copyright (c) 2026 Kaarel Kurik, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Kaarel Kurik, David R. MacIver
-/
module

public import MLC.ArmWire

@[expose] public section

/-! # The top theorem with fewer accepted hypotheses: steps that the papers argue are proved, and repeated facts are removed

Original formalization by Claude (Anthropic's AI model) for Kaarel Kurik.
Adapted by Codex (OpenAI's AI model) under the direction of David R. MacIver.
See the ComplexDynamics port notes for sources and changes.
-/

open Set Filter Topology Metric Complex

namespace MLC
open MLC.Annul MLC.Primitive MLC.SatFam

/-- The fields of `ArmWire.CenterFacts` that are not consequences of the other hypotheses. ALL FIELDS ARE PROVED (`VertexRest.full`); see the label of each. -/
structure CenterRest : Prop where
  blaschke : Delay.BlaschkeModel
  omega : Delay.OmegaRiemann
  julia : ArmWire.JuliaExt
  rays : ArmWire.AllRays
  index : ArmLoop.JordanIndex
  riemann : OuterB.JordanRiemann

/-- all fields of `ArmWire.CenterFacts` -/
lemma CenterRest.full (h : CenterRest) (B' : SatTextbook) (hB : Vertex.BasinFact) (hP : AMap.ParabolicFact) (hJ : AMap.JordanFact) (hc : Delay.CenterBasins)
    (hm : Delay.BoettcherMotion) : ArmWire.CenterFacts :=
  ⟨B'.schottky, hB, hP, hJ, B'.unif', B'.unif, B'.gaussBonnet, h.blaschke, hc, h.omega, hm, h.julia, h.rays, h.index, h.riemann⟩

end MLC
