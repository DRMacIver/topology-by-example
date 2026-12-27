/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Bridge.AgreementIn
public import TopologyByExample.Forcing.Examples.LaverModel
import TopologyByExample.Forcing.Constructible.Axioms
import TopologyByExample.Forcing.ProperIteration.Iterands
import TopologyByExample.Forcing.ProperPreservation.SparseAgreement

/-!
# Sparse agreement in the Laver model

Laver forcing has the Laver property and adds a function which avoids the functions of the ground
model. So sparse agreement holds in the Laver model over a model of CH.

This file was written by Codex (OpenAI's AI model) and Claude (Anthropic's AI model) working under
the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open ProperIteration ProperPreservation

/-- The countable support iteration of Laver forcing of length `ω₂` over a model of CH satisfies
sparse agreement for families of size at most `ℵ₁`. -/
theorem sparseAgreementIn_laver (M : CTM.{u}) (hCH : CHIn M.carrier)
    {G : Set ZFSet.{u}} (hG : IsGeneric (laverIterPoset M) G) :
    SparseAgreementIn (M.extend (laverIterPoset M) hG).carrier :=
  AllLaver.sparseAgreementIn (S := laverIterSpec M) supplies_laver_hasLaverProperty.stage
    (allPic_laver.chStages hCH) (fun β hβ ↦ ⟨β, hβ, fun _ h ↦ h, fun h K hK ↦
      supplies_laver_addsAvoiding.stage _ h K hK⟩) hG

/-- A countable transitive model of sparse agreement. -/
theorem exists_ctm_sparseAgreement : ∃ M : CTM.{u}, SparseAgreementIn M.carrier := by
  obtain ⟨M, _, hGCH, _, _⟩ := exists_ctm_constructible.{u}
  obtain ⟨G, hG, _⟩ := exists_generic M (laverIterPoset M) (laverIterPoset M).one_mem_P
  exact ⟨_, sparseAgreementIn_laver M (gchIn_implies_chIn hGCH) hG⟩

end TopologyByExample.Forcing
