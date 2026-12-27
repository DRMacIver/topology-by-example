/-
Copyright (c) 2026 Kaarel Kurik, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Kaarel Kurik, David R. MacIver
-/
module

public import MLC.RectFact
public import MLC.ArcCnt
public import MLC.ArcCntB
public import MLC.SfM
public import MLC.PunctD
public import MLC.CovFactA
public import MLC.PlaneRestA
public import MLC.PlaneRestB
public import MLC.SdH
public import MLC.CaraC
public import MLC.Canonical
public import MLC.CoreAD
public import MLC.QuadMapC
public import MLC.UzD

public section

/-!
# The topological facts used by the count, without hypotheses

`MLC/SurfaceTrim*.lean` and `MLC/SurfaceCover*.lean` take facts of the topology of surfaces as hypotheses. All of them are proved elsewhere; here they are together, with nothing left to assume.
`SCov.ArcFact` is not needed: it was only used for `CountFor`.

Original formalization by Claude (Anthropic's AI model) for Kaarel Kurik.
Adapted by Codex (OpenAI's AI model) under the direction of David R. MacIver.
See the ComplexDynamics port notes for sources and changes.
-/

namespace MLC.Ct

theorem rectFact : SCov.RectFact := RectF.rectFact schoenflies SCov.covFact RectF.uniformization
theorem countFor : ∃ T₀ : ℕ → ℕ → ℕ → ℕ, SCov.CountFor T₀ := ArcCnt.exists_countFor Sf.arcBound_all ArcCnt.punctRank SCov.covFact
theorem punctFact : SCov.PunctFact := Punct.punctFact
theorem diskChart : Pseudo.DiskChart := PlaneRest.diskChart Sd.riemannMapping
theorem collapseFact : Pseudo.CollapseFact := PlaneRest.collapseFact Sd.riemannMapping (Cara.caratheodory schoenflies)

end MLC.Ct
