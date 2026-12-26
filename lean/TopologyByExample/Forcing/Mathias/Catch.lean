/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Iteration.Continuum
import TopologyByExample.Forcing.Iteration.CaptureFamilies

/-!
# Catching small families in countable-support iterations

A family of at most `ℵ₁` subsets of a small ground-model set in the final model of a proper
countable-support iteration of length `ω₂` over CH belongs to an earlier model.
Cardinal preservation supplies the hypotheses of `StageCapture.countableSupport_family`,
which uses the witness argument in Vinicius de Oliveira Rodrigues, *Teoria dos Conjuntos*,
Theorem 16.4.10.

This file was written by Codex (OpenAI's AI model) and Claude (Anthropic's AI model) working under
the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

/-- A family of at most `ℵ₁` subsets of a ground-model set of size at most `ℵ₁` belongs to an
intermediate model. -/
theorem csIter_catch_aleph1_set {M : CTM.{u}} (spec : CSIterSpec M (aleph2In M.carrier))
    (hCH : CHIn M.carrier) (hp : CSIterAllProper M spec) (hi : CSIterStageIsoFixed M spec)
    {G : Set ZFSet.{u}} (hG : IsGeneric (csIterPoset M spec (ZFSet.mem_insert _ _)) G)
    {B F : ZFSet.{u}} (hB : B ∈ M.carrier) (hB1 : HasInjectionIn M.carrier B (aleph1In M.carrier))
    (hF : F ∈ (M.extend _ hG).carrier) (hFB : ∀ f ∈ F, f ⊆ B)
    (hF1 : HasInjectionIn (M.extend _ hG).carrier F (aleph1In (M.extend _ hG).carrier)) :
    ∃ (α : ZFSet.{u}) (hα : α ∈ aleph2In M.carrier),
      F ∈ (M.extend _ (csIter_generic_restrict spec (ZFSet.mem_insert_of_mem _ hα)
        (ZFSet.mem_insert _ _) (csIter_subset_kappa spec (ZFSet.mem_insert_of_mem _ hα))
          hG)).carrier := by
  exact StageCapture.countableSupport_family spec hG
    (csIter_alephNatIn_eq spec hCH hp hi hG 1) (csIter_alephNatIn_eq spec hCH hp hi hG 2)
    hB hB1 hF hFB hF1

end TopologyByExample.Forcing
