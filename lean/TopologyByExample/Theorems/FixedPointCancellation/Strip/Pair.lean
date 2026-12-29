/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCancellation.Strip.Evict
public import TopologyByExample.Theorems.FixedPointCancellation.Strip.Frame
public import TopologyByExample.Theorems.FixedPointCancellation.Strip.Thin
public import Mathlib.Analysis.Convex.Basic
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Reduction of pair cancellation to a single strip

Take the negative point first. An affine chart may be chosen thin enough
to avoid all other fixed points on the entire proposed strip. Undo the
coordinate change after the cancellation.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Metric Topology Filter

namespace TopologyByExample.FixedPointIndex.Cancellation

open Lefschetz

variable {n : ℕ} {X : Type} [MetricSpace X] [CompactSpace X] [CWComplexSpace X]

theorem StripRemoval.pair (h : StripRemoval X n) (I : Index X)
    {J : Isotopy X} {e : D n → X} {S U : Set (D n)}
    (ha : FiniteAffine (J.map 1) e S) (ho : IsOpen U) (hc : Convex ℝ U) (hs : S ⊆ U)
    (hm : MapsTo (J.map 1) (e '' U) (range e)) {x y : D n} (hx : x ∈ S) (hy : y ∈ S)
    (hne : x ≠ y) (hd : Disjoint (openSegment ℝ x y) S)
    (h₁ : I.eval {e x} ⟨J.map 1, (J.map 1).continuous⟩ = -1)
    (h₂ : I.eval {e y} ⟨J.map 1, (J.map 1).continuous⟩ = 1) :
    ∃ J' : Isotopy X, FiniteAffine (J'.map 1) e (S \ {x, y}) ∧
      MapsTo (J'.map 1) (e '' U) (range e) := by
  obtain ⟨T, L, ht, h₀, h₁', he, hf⟩ := thin_frame ha.finite hne hd
  have hr : range (e ∘ T) = range e := by rw [range_comp, T.surjective.range_eq, image_univ]
  have hu : (e ∘ T) '' (T ⁻¹' U) = e '' U := by
    rw [image_comp, image_preimage_eq _ T.surjective]
  have hd' : T ⁻¹' (S \ {x, y}) = (T ⁻¹' S) \ {0, ((1, 0), 0)} := by
    ext p
    simp only [mem_preimage, Set.mem_sdiff, mem_insert_iff, mem_singleton_iff,
      ← h₀, ← h₁', T.injective.eq_iff]
  have hm' : MapsTo (J.map 1) ((e ∘ T) '' (T ⁻¹' U)) (range (e ∘ T)) := by rwa [hu, hr]
  have hb := ha.pull T L ht
  obtain ⟨J', hb', hm''⟩ := h.on_axis I hb (by rwa [mem_preimage, h₀])
    (by rwa [mem_preimage, h₁']) (ho.preimage T.continuous) hm'
    (fun s hs' ↦ by
      rw [mem_preimage, he]
      apply hc.segment_subset (hs hx) (hs hy)
      rw [segment_eq_image']
      exact ⟨s, hs', rfl⟩)
    (fun s hs' z hz ↦ by rw [← hd']; exact hf s hs' z hz)
    (by rwa [Function.comp_apply, h₀]) (by rwa [Function.comp_apply, h₁'])
  rw [← hd'] at hb'
  rw [hr, hu] at hm''
  exact ⟨J', hb'.unpull L ht, hm''⟩

assert_standard_axioms StripRemoval.pair

end TopologyByExample.FixedPointIndex.Cancellation
