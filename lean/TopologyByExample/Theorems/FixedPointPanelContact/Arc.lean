/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointPanelContact.Chain
import TopologyByExample.Theorems.FixedPointPanel.Factor
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Moving a subarc of the image without changing fixed points

Factor an ambient isotopy relative to open collars and realise its
panels. Only the moving points of the arc need to have their tracks
in the free patch.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.FixedPointIndex.PanelContact

open ArcAvoidance Crossing Panel

local notation "V" => ℝ × ℝ × ℝ

variable {X : Type} [MetricSpace X] [CompactSpace X] {e : V → X}
  {C O W B : Set X} {f : X ≃ₜ X} {β : ℝ → X}

/-- Realise an ambient isotopy of an image subarc relative to
neighbourhoods of both endpoints. Only the initial and final subarcs
must miss the whole source. -/
theorem Ready.move (H : Ready f O C B β) (he : IsOpenEmbedding e)
    (hβ : ∀ s ∈ Icc (0 : ℝ) 1, β s = e (s, 0))
    (G : Isotopy X) (hW : IsOpen W) (h₀ : β 0 ∈ W) (h₁ : β 1 ∈ W)
    (hfix : ∀ t x, x ∈ W → G.map t x = x)
    (ho : ∀ t s, s ∈ Ioo (0 : ℝ) 1 → β s ∉ W → G.map t (β s) ∈ O)
    (hd : Disjoint ((G.map 1 ∘ β) '' Icc 0 1) C) :
    Motion f O C B β (G.map 1 ∘ β) := by
  let γ (s : ℝ) := if s ∈ Icc (0 : ℝ) 1 then G.map 1 (β s) else β s
  have hγ : EqOn γ (G.map 1 ∘ β) (Icc 0 1) := fun _ hs ↦ ite_eq_left hs
  have h := factor_relative (he.comp TorusTrick.split.isOpenEmbedding)
    (β := β) (fun s hs ↦ hβ s hs) G hW h₀ h₁ hfix H.patch ho hγ
    (fun _ hs ↦ (ite_eq_right hs).symm)
  have hc := isCompact_Icc.image_of_continuousOn
    ((G.map 1).continuous.comp_continuousOn H.cont)
  rw [← image_congr hγ] at hd hc
  obtain ⟨P, Q, hP, hQ, hf, hp, hq, hm⟩ := H.chain h hc hd
  exact ⟨P, Q, hP, hQ, hf, hp, hq, fun s hs ↦ (hm s hs).trans (hγ hs)⟩

assert_standard_axioms Ready.move

end TopologyByExample.FixedPointIndex.PanelContact
