/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Laver.Stage
public import TopologyByExample.Forcing.Laver.TailLocalization

/-!
# Sparse agreement in the Laver model

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

/-- The length-ω₂ countable support iteration of Laver forcing over a model of CH
satisfies sparse agreement for families of size at most ℵ₁. -/
theorem sparseAgreementIn_laver (M : CTM.{u}) (hCH : CHIn M.carrier)
    {G : Set ZFSet.{u}} (hG : IsGeneric (laverIterPoset M) G) :
    SparseAgreementIn (M.extend (laverIterPoset M) hG).carrier :=
  laver_sparseAgreementIn M hCH hG (laverIter_localization M hG)

/-- A countable transitive model of sparse agreement. -/
theorem exists_ctm_sparseAgreement : ∃ M : CTM.{u}, SparseAgreementIn M.carrier := by
  obtain ⟨M, _, hGCH, _, _⟩ := exists_ctm_constructible.{u}
  obtain ⟨G, hG, _⟩ := exists_generic M (laverIterPoset M) (laverIterPoset M).one_mem_P
  exact ⟨_, sparseAgreementIn_laver M (gchIn_implies_chIn hGCH) hG⟩

end TopologyByExample.Forcing
