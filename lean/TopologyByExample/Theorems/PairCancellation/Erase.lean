/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PairCancellation.Axis
public import TopologyByExample.Theorems.FixedPointCancellation.Strip.Frame
import TopologyByExample.Theorems.FixedPointCancellation.Strip.Thin
import TopologyByExample.Theorems.FixedPointCancellation.Strip.Setup
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Erasing a pair with all surviving points stationary

Choose a frame taking the unit interval to a clear segment
between opposite charges. After the radial cancellation we undo
this change of coordinates and retain the prescribed affine
chart for the smaller fixed locus.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology Metric Filter

namespace TopologyByExample.FixedPointIndex.Cancellation.Three

open Lefschetz

variable {X : Type} [MetricSpace X] {J : Isotopy X}
  {e : D 1 → X} {S : Set (D 1)} {x y : D 1}

theorem erase (hm : Removable (J.map 1) (e '' (S \ {x, y}))ᶜ (e x) (e y))
    (a : FiniteAffine (J.map 1) e S) (h : Relative J e S) :
    ∃ L : Isotopy X, FiniteAffine (L.map 1) e (S \ {x, y}) ∧ Relative L e (S \ {x, y}) := by
  obtain ⟨F, hF, hf, hg⟩ := hm
  refine ⟨J.trans F, ⟨a.chart, a.finite.sdiff, fun z ↦ ?_, fun p hp ↦ ?_⟩, ?_⟩
  · change F.map 1 (J.map 1 z) = z ↔ _
    rw [hf, a.fixed]
    constructor
    · rintro ⟨⟨p, hp, rfl⟩, hx, hy⟩
      exact ⟨p, ⟨hp, fun h ↦ Or.elim h (fun h' ↦ hx (congrArg e h'))
        (fun h' ↦ hy (congrArg e h'))⟩, rfl⟩
    rintro ⟨p, hp, rfl⟩
    exact ⟨mem_image_of_mem e hp.1, fun h ↦ hp.2 (.inl (a.chart.injective h)),
      fun h ↦ hp.2 (.inr (a.chart.injective h))⟩
  · obtain ⟨A, hA⟩ := a.affine p hp.1
    have hfix := h 1 p hp.1
    have ht : Tendsto (J.map 1 ∘ e) (𝓝 p) (𝓝 (e p)) := by
      simpa only [comp_apply, hfix] using ((J.map 1).continuous.comp a.chart.continuous).tendsto p
    exact ⟨A, hA.congr (ht.eventually (hg (e p) hfix
      (fun h ↦ hp.2 (.inl (a.chart.injective h))) (fun h ↦ hp.2 (.inr (a.chart.injective h)))))⟩
  intro t z hz
  exact (congrArg (F.map t) (h t z hz.1)).trans (hF t _ (fun hn ↦ hn (mem_image_of_mem e hz)))

variable [CompactSpace X] [CWComplexSpace X]

/-- Pair removal with no global constraint on the image of the segment. -/
theorem RadialRemoval.pair (hr : RadialRemoval X) (I : Index X)
    (a : FiniteAffine (J.map 1) e S) (h : Relative J e S)
    (hx : x ∈ S) (hy : y ∈ S) (hne : x ≠ y) (hd : Disjoint (openSegment ℝ x y) S)
    (hi : I.eval {e x} ⟨J.map 1, (J.map 1).continuous⟩ = -1)
    (hj : I.eval {e y} ⟨J.map 1, (J.map 1).continuous⟩ = 1) :
    ∃ L : Isotopy X, FiniteAffine (L.map 1) e (S \ {x, y}) ∧ Relative L e (S \ {x, y}) := by
  obtain ⟨T, P, ht, h₀, h₁, -, hf⟩ := thin_frame a.finite hne hd
  have hd' : T ⁻¹' (S \ {x, y}) = (T ⁻¹' S) \ {0, ((1, 0), 0)} := by
    ext p
    simp only [mem_preimage, Set.mem_sdiff, mem_insert_iff, mem_singleton_iff,
      ← h₀, ← h₁, T.injective.eq_iff]
  have hx' : 0 ∈ T ⁻¹' S := by rwa [mem_preimage, h₀]
  have hy' : ((1, 0), 0) ∈ T ⁻¹' S := by rwa [mem_preimage, h₁]
  have hn : (0 : D 1) ≠ ((1, 0), 0) := fun he ↦ hne (h₀.symm.trans ((congrArg T he).trans h₁))
  obtain ⟨K, hk, hr', hl, hu⟩ := normalize I (a.pull T P ht)
    (fun t z hz ↦ h t _ hz) hx' hy' hn (by rwa [comp_apply, h₀]) (by rwa [comp_apply, h₁])
  have hm := hr.axis hk hr' hx' hy'
    (fun s hs ↦ by rw [← hd']; exact hf s hs 0 ⟨le_rfl, tent_nonneg hs⟩) hl hu
  obtain ⟨L, hL, hrel⟩ := erase hm hk hr'
  rw [← hd'] at hL hrel
  refine ⟨L, hL.unpull P ht, ?_⟩
  intro t z hz
  obtain ⟨w, rfl⟩ := T.surjective z
  exact hrel t w hz

assert_standard_axioms RadialRemoval.pair

end TopologyByExample.FixedPointIndex.Cancellation.Three
