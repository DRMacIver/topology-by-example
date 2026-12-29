/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PairCancellation.Collars
public import TopologyByExample.Theorems.FixedPointCancellation.Three.RemoveAxis
import TopologyByExample.Crosswalk.AssertDecl

/-!
# From transport of the image arc to pair removal

A motion taking the image arc to a forward position is sufficient
when its final map preserves the fixed set and the local germs.
Corrections at the ends reduce arbitrary source and sink data to
a motion stationary on endpoint neighbourhoods.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology Metric Filter

namespace TopologyByExample.FixedPointIndex.Cancellation.Three

variable {X : Type} [MetricSpace X] {e : Space → X} {O : Set X} {f : X ≃ₜ X}
  {D : Isotopy X}

/-- A source and a sink in the chosen coordinates. -/
structure Radial (f : X ≃ₜ X) (e : Space → X) : Prop where
  /-- The negative end is a doubling source. -/
  left : ∀ᶠ z in 𝓝 (0 : Space), f (e z) = e ((2 : ℝ) • z)
  /-- The positive end is a halving sink. -/
  right : ∀ᶠ z in 𝓝 ((1, 0) : Space), f (e z) = e ((1, 0) + (1 / 2 : ℝ) • (z - (1, 0)))

theorem Radial.zero (h : Radial f e) : f (e 0) = e 0 := by
  simpa only [smul_zero] using h.left.self_of_nhds

theorem Radial.one (h : Radial f e) : f (e (1, 0)) = e (1, 0) := by
  simpa only [sub_self, smul_zero, add_zero] using h.right.self_of_nhds

theorem Radial.post (h : Radial f e) (he : IsOpenEmbedding e) (hd : Preserves f D O) :
    Radial (f.trans (D.map 1)) e := by
  constructor
  · filter_upwards [h.left, hd.germ he h.zero] with z hz hz'
    exact hz'.trans hz
  filter_upwards [h.right, hd.germ he h.one] with z hz hz'
  exact hz'.trans hz

/-- The required final action on the interval. -/
def Advances (f : X → X) (e : Space → X) : Prop :=
  ∀ s ∈ Icc (0 : ℝ) 1, ∃ u ∈ Icc (0 : ℝ) 1,
    f (e (s, 0)) = e (u, 0) ∧ (s ∈ Ioo (0 : ℝ) 1 → s < u)

/-- Relative transport of a parametrised arc within a forward invariant
open set, allowing the final arc to overlap the original one. -/
def Transport (X : Type) [MetricSpace X] : Prop :=
  ∀ {e : Space → X} {O W : Set X} {f : X ≃ₜ X} {G : Isotopy X}, IsOpenEmbedding e →
    IsOpen W → e 0 ∈ W → e (1, 0) ∈ W → (∀ t x, x ∈ W → G.map t x = x) →
    IsOpen O → MapsTo f O O → (∀ s ∈ Icc (0 : ℝ) 1, e (s, 0) ∈ O) →
    (∀ x ∈ O, f x = x → x = e 0 ∨ x = e (1, 0)) →
    (∀ t s, s ∈ Ioo (0 : ℝ) 1 → G.map t (f (e (s, 0))) ∈ O) →
    Radial f e → Advances (G.map 1 ∘ f) e →
    ∃ K, Preserves f K O ∧ Advances (K.map 1 ∘ f) e

theorem Transport.remove (h : Transport X) (he : IsOpenEmbedding e)
    {W : Set X} {G : Isotopy X}
    (hw : IsOpen W) (hx : e 0 ∈ W) (hy : e (1, 0) ∈ W)
    (hg : ∀ t x, x ∈ W → G.map t x = x)
    (ho : IsOpen O) (hO : MapsTo f O O) (ha : ∀ s ∈ Icc (0 : ℝ) 1, e (s, 0) ∈ O)
    (hf : ∀ x ∈ O, f x = x → x = e 0 ∨ x = e (1, 0))
    (ht : ∀ t s, s ∈ Ioo (0 : ℝ) 1 → G.map t (f (e (s, 0))) ∈ O)
    (hr : Radial f e) (hm : Advances (G.map 1 ∘ f) e) :
    Removable f O (e 0) (e (1, 0)) := by
  obtain ⟨K, hk, hm'⟩ := h he hw hx hy hg ho hO ha hf ht hr hm
  have h' := hr.post he hk
  exact (remove_axis (f := f.trans (K.map 1)) he ho ha hm' h'.left h'.right).post
    hk.support hk.fixed hk.last

end TopologyByExample.FixedPointIndex.Cancellation.Three
