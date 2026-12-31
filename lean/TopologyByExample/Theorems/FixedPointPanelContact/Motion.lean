/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointPanelContact.Realize
public import TopologyByExample.Theorems.FixedPointPanel.Move

/-!
# Composing realisations on a parametrised subarc

An active subarc and a compact stationary remainder make up the
image of the source. The active subarc stays disjoint from the source
at the end of each motion.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.FixedPointIndex.PanelContact

open ArcAvoidance Crossing Panel

variable {X : Type} [MetricSpace X] {C O B : Set X} {f : X ≃ₜ X}
  {β γ η : ℝ → X}

/-- Data at the start of a chain of panel moves. -/
structure Ready (f : X ≃ₜ X) (O C B : Set X) (β : ℝ → X) : Prop where
  /-- Patch in which to work. -/
  patch : IsOpen O
  /-- The patch is free of fixed points. -/
  free : ∀ x ∈ O, f x ≠ x
  /-- The source is compact. -/
  source : IsCompact C
  /-- It lies on a line in some chart. -/
  axis : OnAxis C
  /-- The stationary remainder is compact. -/
  obstacle : IsCompact B
  /-- No stationary point lies in the patch. -/
  clear : Disjoint O B
  /-- Decomposition of the image. -/
  image : f '' C = β '' Icc 0 1 ∪ B
  /-- The active subarc is continuous. -/
  cont : ContinuousOn β (Icc 0 1)
  /-- It starts clear of the source. -/
  start : Disjoint (β '' Icc 0 1) C

/-- A motion from one parametrised subarc to another, realised by a
change of the map that leaves the fixed set unaltered. -/
def Motion (f : X ≃ₜ X) (O C B : Set X) (β γ : ℝ → X) : Prop :=
  ∃ pre post : Isotopy X, Supported pre O ∧ Supported post O ∧
    (∀ x, post.map 1 (f (pre.map 1 x)) = x ↔ f x = x) ∧
    EqOn (pre.map 1) id C ∧ EqOn (post.map 1) id B ∧
    ∀ s ∈ Icc (0 : ℝ) 1, post.map 1 (β s) = γ s

theorem Motion.of_eqOn (h : EqOn β γ (Icc 0 1)) : Motion f O C B β γ :=
  have hs : Supported (Isotopy.refl X) O :=
    ⟨∅, isCompact_empty, empty_subset _, fun _ _ _ ↦ rfl⟩
  ⟨_, _, hs, hs, fun _ ↦ Iff.rfl, fun _ _ ↦ rfl, fun _ _ ↦ rfl, fun _ hs ↦ h hs⟩

theorem Motion.of_first (h : Motion f O C B β η) (hr : Ready f O C B β)
    (hd : Disjoint (η '' Icc 0 1) C)
    (hnext : ∀ g, Ready g O C B η → Motion g O C B η γ) :
    Motion f O C B β γ := by
  obtain ⟨P, Q, hP, hQ, hf, hc, hb, he⟩ := h
  let g := ((P.map 1).trans f).trans (Q.map 1)
  have him : g '' C = η '' Icc 0 1 ∪ B := by
    change (Q.map 1 ∘ f ∘ P.map 1) '' C = _
    rw [image_comp, image_comp, image_congr hc, image_id, hr.image,
      image_union, image_image, image_congr hb, image_id]
    exact congrArg (· ∪ B) (image_congr he)
  have hct : ContinuousOn η (Icc 0 1) :=
    ((Q.map 1).continuous.comp_continuousOn hr.cont).congr
      (fun s hs ↦ (he s hs).symm)
  have hg : Ready g O C B η :=
    ⟨hr.patch, fun x hx h ↦ hr.free x hx ((hf x).mp h), hr.source, hr.axis,
      hr.obstacle, hr.clear, him, hct, hd⟩
  obtain ⟨P', Q', hP', hQ', hf', hc', hb', he'⟩ := hnext g hg
  exact ⟨_, _, hP'.trans hP, hQ.trans hQ', fun x ↦ (hf' x).trans (hf x),
    fun x hx ↦ (congrArg (P.map 1) (hc' hx)).trans (hc hx),
    fun x hx ↦ (congrArg (Q'.map 1) (hb hx)).trans (hb' hx),
    fun s hs ↦ (congrArg (Q'.map 1) (he s hs)).trans (he' s hs)⟩

end TopologyByExample.FixedPointIndex.PanelContact
