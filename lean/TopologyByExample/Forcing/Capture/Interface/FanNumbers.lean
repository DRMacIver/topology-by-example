/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Interface.FamilyRequest
public import TopologyByExample.Forcing.Capture.Interface.Task
public import TopologyByExample.Forcing.Cardinals.SmallSets
public import TopologyByExample.Forcing.Sequence.NaturalNumbers
import TopologyByExample.Forcing.PowerCollapse.Sequences

/-!
# Cardinal consequences of the ordinary requests

A family of at most the first uncountable size has a single request
that brings all its members into one model with a fan generic. For
functions this generic gives an eventual upper bound. For sets of
natural numbers, when using a constant filter, the range of the
generic branch is not split by any member of the family.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWide.FanRuns

open TransitiveModel CapturePatterns CaptureIteration.Plan CaptureFormula

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {R : FanTask.{u}} {L : Auxiliary.{u}} {Z T A : ZFSet.{u}}

/-- A single fan extension over a model containing every member of a small family. -/
theorem appears_family (h : FanRuns V W R) (ht : T ∈ V) (hs : SmallIn V T)
    (ha : A ∈ W) (hsub : ∀ x ∈ A, x ⊆ T) (hc : SmallIn W A) :
    ∃ N : CTM.{u}, (∀ x ∈ A, x ∈ N.carrier) ∧
      ∃ F : CaptureFan.System N.carrier, (∃ i Y, R i Y N F) ∧
        ∃ G, ∃ hg : IsGeneric F.poset G, (N.extend _ hg).carrier ⊆ W := by
  obtain ⟨Y, hy, hY, he⟩ := family_request h.sub h.aleph1 ht hs ha hsub hc
  obtain ⟨i, N, hn, hy', _, ⟨F, rfl, hr⟩, hg⟩ := h.visit Y hy fun _ h ↦ indices_subset (hY h)
  exact ⟨N, he _ inferInstance hn hy', F, ⟨i, Y, hr⟩, hg⟩

/-- Every family of functions of size at most the first uncountable cardinal is bounded. -/
theorem not_bounding (h : FanRuns V W R) : ¬ BoundingNumberEqAleph1In W := by
  rintro ⟨A, hA, ha, hsub, hu⟩
  have hs : ∀ x ∈ A, x ⊆ natPairs := fun _ h ↦ (mem_omegaFunsIn.mp (hsub h)).2.1
  obtain ⟨N, hn, F, -, G, hg, he⟩ := h.appears_family natPairs_mem
    (smallIn_of_isCountableIn natPairs_mem isCountableIn_natPairs) hA hs ha
  obtain ⟨g, hG, hd⟩ := F.addsDominating G hg
  obtain ⟨hm, hf⟩ := mem_omegaFunsIn.mp hG
  obtain ⟨x, hx, he'⟩ := hu _ (mem_omegaFunsIn.mpr ⟨he hm, hf⟩)
  exact he' (hd x (mem_omegaFunsIn.mpr ⟨hn x hx, (mem_omegaFunsIn.mp (hsub hx)).2⟩))

/-- Constant systems prevent a splitting family of size at most the first
uncountable cardinal. -/
theorem not_splitting (h : FanRuns V W (ConstantStage L Z)) :
    ¬ SplittingNumberEqAleph1In W := by
  rintro ⟨A, hA, hs, ha, hu⟩
  obtain ⟨N, hn, F, ⟨_, _, U, hU, hv, rfl, -⟩, G, hg, he⟩ := h.appears_family omega_mem
    (hasInjectionIn_of_subset omega_mem omega_subset_aleph1In) hA (fun _ h ↦ (hs _ h).1) ha
  obtain ⟨Y, hy, hi, hh⟩ := CaptureFan.addsUnsplit hU hv G hg
  obtain ⟨x, hx, h⟩ := hu Y ((mem_powersetIn omega_mem).mpr ⟨he hy, hi.1⟩) hi
  exact hh x (hn _ hx) h

end TopologyByExample.Forcing.CaptureWide.FanRuns
