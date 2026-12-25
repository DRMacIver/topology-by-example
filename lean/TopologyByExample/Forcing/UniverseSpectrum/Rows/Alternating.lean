/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.UniverseSpectrum.Rows.Bounds
public import TopologyByExample.Forcing.UniverseSpectrum.Rows.Collapse
public import TopologyByExample.Forcing.ProperModels.Assembly
import TopologyByExample.Forcing.UniverseSpectrum.Rows.PowerBase

/-!
# Iterands for alternating constructions

An iterand supplied over each ground of CH gives a strict extension for each choice
of the power of `ℵ₁`, once the seven entries are known for its alternation with the
tree poset. Quantifying over generics after choosing the iterand is essential.

This file adapts proofs by Claude (Anthropic's AI model) in
`Forcing.ProperModels.Assembly`.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.UniverseProfile.Pattern

open TransitiveModel ProperIteration

/-- The seven properties follow in every generic extension by the specified alternating
iteration. The choice of iterand can depend on the model. -/
@[expose] def Alternating (x : Pattern) : Prop :=
  ∀ M : CTM.{u}, CHIn M.carrier → ∃ A : CSIterSpec M (aleph2In M.carrier),
    Supplies A (fun N Q ↦ IsPicIn N.carrier Q) ∧ Supplies A AddsReal ∧
    ∀ G (hG : IsGeneric (csIterPoset M (souslinFree A) (ZFSet.mem_insert _ _)) G),
      x.Fits (M.extend _ hG).carrier

variable {x : Pattern}

/-- The shared iteration forces the large-power profile and Souslin's hypothesis. -/
theorem Alternating.raised (h : x.Alternating.{u}) : x.Raised.{u} true := by
  apply CTM.Builds.step builds_powerBase
  rintro M ⟨hCH, -, hp⟩
  obtain ⟨A, hA, hAr, hx⟩ := h M hCH
  refine Raised.of_ch M (csIterPoset M (souslinFree A) (ZFSet.mem_insert _ _)) hCH ?_
  intro G hG
  obtain ⟨hc, hpow, hS, -⟩ := souslinFree_spec hCH hp hA hAr hG
  exact ⟨hc, hpow, iff_of_true rfl hS, hx G hG⟩

/-- The optional collapse supplies the second power coordinate. -/
theorem Alternating.both (h : x.Alternating.{u}) (power : Bool) :
    UniformlyPresented.{u} (x.ordinary power true) :=
  h.raised.both power

end TopologyByExample.Forcing.UniverseProfile.Pattern
