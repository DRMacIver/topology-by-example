/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PairCancellation.Together
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Stationary collars at a source and a sink

Given an isotopy from the original map to a target map with
matching radial germs, correct the original map at both ends.
After this change the remaining isotopy is stationary on a
common open neighbourhood of the endpoints.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology Metric Filter

namespace TopologyByExample.FixedPointIndex.Cancellation.Three

variable {X : Type} [MetricSpace X] {x : X} {O : Set X}
  {G D J T : Isotopy X} {f : X ≃ₜ X} {e : Space → X}

theorem relative_at (hj : ∀ t, J.map t x = x) (ht : ∀ t, T.map t x = x) :
    ∀ t, (J.inverse.trans T).map t x = x := by
  intro t
  change T.map t ((J.map t).symm x) = x
  rw [(J.map t).symm_apply_eq.mpr (hj t).symm, ht]

theorem relative_last (he : IsOpenEmbedding e) {p : Space} (hj : J.map 1 (e p) = e p)
    (h : ∀ᶠ z in 𝓝 p, T.map 1 (e z) = J.map 1 (e z)) :
    (J.inverse.trans T).map 1 =ᶠ[𝓝 (e p)] id := by
  have ht : Tendsto (J.map 1).symm (𝓝 (e p)) (𝓝 (e p)) := by
    simpa only [(J.map 1).symm_apply_eq.mpr hj.symm] using
      (J.map 1).symm.continuous.tendsto (e p)
  filter_upwards [ht (he.image_mem_nhds.mpr h)] with y hy
  obtain ⟨v, hv, hvy⟩ := hy
  change T.map 1 ((J.map 1).symm y) = y
  rw [← hvy, show T.map 1 (e v) = J.map 1 (e v) from hv, hvy,
    (J.map 1).apply_symm_apply]

theorem Agree.collar (h : Agree D G x) (hx : ∀ t, G.map t x = x) :
    ∀ᶠ y in 𝓝 x, ∀ t, (D.inverse.trans G).map t y = y := by
  filter_upwards [h.inverse hx] with y hy
  exact fun t ↦ (congrArg (G.map t) (hy t)).trans ((G.map t).apply_symm_apply _)

theorem Preserves.germ (h : Preserves f D O) {p : Space}
    (he : IsOpenEmbedding e) (hf : f (e p) = e p) :
    ∀ᶠ z in 𝓝 p, D.map 1 (f (e z)) = f (e z) := by
  have ht : Tendsto (f ∘ e) (𝓝 p) (𝓝 (e p)) := by
    simpa only [comp_apply, hf] using (f.continuous.comp he.continuous).tendsto p
  exact ht.eventually (h.last _ hf)

variable [CompactSpace X]

/-- Change the original map without affecting its fixed germs, so that
the remaining isotopy to the target is stationary on both end collars. -/
theorem collars (he : IsOpenEmbedding e) (ho : IsOpen O) (hx : e 0 ∈ O) (hy : e (1, 0) ∈ O)
    (hf : ∀ z ∈ O, f z = z → z = e 0 ∨ z = e (1, 0))
    (h₀ : ∀ᶠ z in 𝓝 (0 : Space), f (e z) = e ((2 : ℝ) • z))
    (h₁ : ∀ᶠ z in 𝓝 ((1, 0) : Space), f (e z) = e ((1, 0) + (1 / 2 : ℝ) • (z - (1, 0))))
    (hs : G ∈ Isotopy.supportedIn O)
    (hg : ∀ t, G.map t (e 0) = e 0) (hg' : ∀ t, G.map t (e (1, 0)) = e (1, 0))
    (hl : G.map 1 =ᶠ[𝓝 (e 0)] id) (hl' : G.map 1 =ᶠ[𝓝 (e (1, 0))] id) :
    ∃ (D K : Isotopy X) (W : Set X), Preserves f D O ∧ K ∈ Isotopy.supportedIn O ∧
      IsOpen W ∧ e 0 ∈ W ∧ e (1, 0) ∈ W ∧ (∀ t z, z ∈ W → K.map t z = z) ∧
      ∀ z, K.map 1 (D.map 1 z) = G.map 1 z := by
  obtain ⟨D, hd, ha, hb⟩ := both_ends he ho hx hy hf h₀ h₁ hg hg' hl hl'
  let K := D.inverse.trans G
  let W := {z | ∀ t, K.map t z = z}
  refine ⟨D, K, interior W, hd, Isotopy.trans_mem_supportedIn
    (Isotopy.inverse_mem_supportedIn hd.support) hs, isOpen_interior,
    mem_interior_iff_mem_nhds.mpr (ha.collar hg),
    mem_interior_iff_mem_nhds.mpr (hb.collar hg'),
    fun t z hz ↦ (show z ∈ W from interior_subset hz) t, ?_⟩
  exact fun z ↦ congrArg (G.map 1) ((D.map 1).symm_apply_apply z)

assert_standard_axioms collars

end TopologyByExample.FixedPointIndex.Cancellation.Three
