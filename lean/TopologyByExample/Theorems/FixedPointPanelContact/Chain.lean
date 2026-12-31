/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointPanelContact.Intermediate
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Realising finite chains of panel moves

By induction on the chain, move the first intermediate arc off
the source while fixing the prescribed start and finish. The
remaining chain is transported by the same homeomorphism.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.FixedPointIndex.PanelContact

open ArcAvoidance Crossing Panel Relation

variable {X : Type} [MetricSpace X] [CompactSpace X] {C O B : Set X}
  {f : X ≃ₜ X} {β γ : ℝ → X}

private theorem follow (h : ReflTransGen (Move O) β γ) (hc : IsCompact (γ '' Icc 0 1))
    (hd : Disjoint (γ '' Icc 0 1) C) (J : X ≃ₜ X) (hJ : MapsTo J O O)
    (hγ : EqOn (J ∘ γ) γ (Icc 0 1)) (H : Ready f O C B (J ∘ β)) :
    Motion f O C B (J ∘ β) γ := by
  induction h using ReflTransGen.head_induction_on generalizing J f with
  | refl => exact Motion.of_eqOn hγ
  | @head β η h _ ih =>
    obtain ⟨e, a, b, l, r, D⟩ := h
    obtain ⟨K, hK, hk, D', hη⟩ := H.clean (transport D J hJ (fun _ _ ↦ rfl)) hc hd
    refine (H.step D' hη).of_first H hη fun g hg ↦ ?_
    exact ih (J.trans K) (hK.comp hJ)
      (fun s hs ↦ (congrArg K (hγ hs)).trans (hk hs)) hg

/-- Realise a finite chain of panels for which only the initial and
final subarcs are assumed disjoint from the source. -/
theorem Ready.chain (H : Ready f O C B β) (h : ReflTransGen (Move O) β γ)
    (hc : IsCompact (γ '' Icc 0 1)) (hd : Disjoint (γ '' Icc 0 1) C) :
    Motion f O C B β γ :=
  follow h hc hd (.refl X) (fun _ hx ↦ hx) (fun _ _ ↦ rfl) H

assert_standard_axioms Ready.chain

end TopologyByExample.FixedPointIndex.PanelContact
