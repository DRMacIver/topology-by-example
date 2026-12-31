/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCrossing.Free
public import TopologyByExample.Theorems.FixedPointCrossing.Middle
import Mathlib.Analysis.Complex.Basic

/-!
# A guide through a single contact

The portion of the guide returning to the guide avoids the stationary
compactum. Indeed any return from it would have to start at the sole
contact and end at the initial point of the same vertical segment.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.FixedPointIndex.Crossing

local notation "V" => ℝ × ℝ × ℝ

open ArcAvoidance

variable {X : Type} [MetricSpace X] {e : V → X} {a b h t : ℝ}
  {l r : ℝ → ℝ} {O B C : Set X} {f : X ≃ₜ X}

/-- The graph of a height function in the vertical coordinate plane. -/
def edge (e : V → X) (a b : ℝ) (l : ℝ → ℝ) : Set X :=
  (fun s ↦ e (s, 0, l s)) '' Icc a b

private theorem axis (he : IsOpenEmbedding e) : OnAxis (guide e l t h) := by
  let P := (Homeomorph.prodCongr (Homeomorph.refl ℝ) Complex.equivRealProdCLM.toHomeomorph).trans
    (Homeomorph.prodComm ℝ (ℝ × ℝ))
  let Q := (P.trans (Homeomorph.prodAssoc ℝ ℝ ℝ)).trans (Homeomorph.addLeft (t, 0, 0))
  refine ⟨e ∘ Q, he.comp Q.isOpenEmbedding, ?_⟩
  rintro _ ⟨z, _, rfl⟩
  refine ⟨z, congrArg e ?_⟩
  change (t, (0 : ℝ), (0 : ℝ)) + ((0 : ℂ).re, (0 : ℂ).im, z) = _
  simp

/-- Data for changing the image of a compactum along a vertical strip.
The fixed remainder of the image may contain the stationary ends. -/
structure Setup (f : X ≃ₜ X) (O C B : Set X) (e : V → X) (a b : ℝ)
    (l r : ℝ → ℝ) : Prop where
  /-- Ordered heights with matching ends. -/
  heights : Heights a b l r
  /-- A chart for the motion. -/
  chart : IsOpenEmbedding e
  /-- The patch in which changes are permitted. -/
  patch : IsOpen O
  /-- The patch contains no fixed points. -/
  free : ∀ x ∈ O, f x ≠ x
  /-- The stationary compactum. -/
  source : IsCompact C
  /-- The part of its image that must stay fixed. -/
  obstacle : IsCompact B
  /-- The lower graph and protected subset constitute the original image. -/
  image : f '' C = edge e a b l ∪ B
  /-- The whole closed strip belongs to the patch. -/
  inside : strip e a b l r ⊆ O
  /-- Every nontrivial segment misses the protected set. -/
  clear : ∀ s ∈ Icc a b, l s < r s → ∀ z ∈ Icc (l s) (r s), e (s, 0, z) ∉ B

private theorem start (H : Setup f O C B e a b l r) (ht : t ∈ Icc a b)
    (hh : h ∈ Ioo (l t) (r t)) {x} (hx : x ∈ guide e l t h) (hc : x ∈ f '' C) :
    x = e (t, 0, l t) := by
  obtain ⟨z, hz, rfl⟩ := hx
  rw [H.image] at hc
  rcases hc with ⟨s, _, hs⟩ | hb
  · obtain rfl : s = t := congrArg Prod.fst (H.chart.injective hs)
    exact hs.symm
  exact (H.clear t ht (hh.1.trans hh.2) z ⟨hz.1, hz.2.trans hh.2.le⟩ hb).elim

/-- Preserve the image of the compactum pointwise while clearing a
neighbourhood of the guide for a further motion. -/
theorem Setup.prepare [LocallyCompactSpace X] (H : Setup f O C B e a b l r)
    (ht : t ∈ Icc a b) (hh : h ∈ Ioo (l t) (r t))
    (hc : strip e a b l r ∩ C ⊆ {e (t, 0, h)})
    (hne : f (e (t, 0, h)) ≠ e (t, 0, l t)) :
    ∃ J : Isotopy X, Supported J O ∧ (∀ x ∈ C, J.map 1 (f x) = f x) ∧
      (∀ x, J.map 1 (f x) = x ↔ f x = x) ∧
      ∃ U, IsOpen U ∧ guide e l t h ⊆ U ∧ U ⊆ O ∧
        Disjoint ((f.trans (J.map 1)) '' U) U := by
  have hsub : guide e l t h ⊆ strip e a b l r := by
    rintro _ ⟨z, hz, rfl⟩
    exact ⟨t, ht, z, ⟨hz.1, hz.2.trans hh.2.le⟩, rfl⟩
  have hd : IsCompact (guide e l t h) :=
    isCompact_Icc.image (H.chart.continuous.comp (by fun_prop))
  have ha := axis (l := l) (t := t) (h := h) H.chart
  refine free_guide H.patch H.free H.source hd (hsub.trans H.inside)
    (ha.separablePair hd hd ha) ?_
  rintro x ⟨hx, hx'⟩ hy
  have he : x = e (t, 0, h) := hc ⟨hsub hx', hx⟩
  exact hne ((congrArg f he.symm).trans (start H ht hh hy (mem_image_of_mem _ hx)))

end TopologyByExample.FixedPointIndex.Crossing
