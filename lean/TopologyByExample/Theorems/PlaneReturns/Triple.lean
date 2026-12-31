/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PlaneReturns.Cover
public import TopologyByExample.Theorems.PlaneReturns.Plane
public import TopologyByExample.Theorems.FixedPointCompactExtension
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Independent small motions towards three dense open sets

Compress the three sets in the chart separately. Uniform continuity
on the closed chart ball controls all three extended isotopies.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology Metric Filter

namespace TopologyByExample.FixedPointIndex.PlaneReturns
variable {X : Type} [MetricSpace X] {e : Space → X} {p : Space}
  {K A B C : Set X} {R ε : ℝ}

/-- An isotopy supported on a given set with a uniform bound throughout. -/
structure Small (H : Isotopy X) (U : Set X) (ε : ℝ) : Prop where
  /-- Fixed outside the designated set. -/
  support : H ∈ Isotopy.supportedIn U
  /-- Uniform displacement bound. -/
  near : ∀ t x, dist (H.map t x) x < ε

private theorem extend (he : IsOpenEmbedding e) (p : Space) (R : ℝ) (hε : 0 < ε) :
    ∃ δ > 0, ∀ ⦃S : Set Space⦄ ⦃T : Set X⦄, IsCompact S → Movable p R δ S →
      IsOpen T → Dense T → ∃ H : Isotopy X, Small H (e '' ball p R) ε ∧
        ∀ x ∈ S, H.map 1 (e x) ∈ T := by
  obtain ⟨δ, hd, h⟩ := extend_small_isotopy he (isCompact_closedBall p R) hε
  refine ⟨δ, hd, fun S T hs hm ho hd ↦ ?_⟩
  obtain ⟨G, hg, hg', ht⟩ :=
    hm hs Subset.rfl (ho.preimage he.continuous) (hd.preimage he.isOpenMap)
  obtain ⟨H, hH, hH', heq⟩ :=
    h G (fun t x hx ↦ hg t x (fun h ↦ hx (ball_subset_closedBall h))) hg'
  refine ⟨H, ⟨?_, hH'⟩, fun x hx ↦ ?_⟩
  · intro t x hx
    by_cases h : x ∈ e '' closedBall p R
    · obtain ⟨y, -, rfl⟩ := h
      rw [heq, hg _ _ (fun h ↦ hx (mem_image_of_mem _ h))]
    exact hH t x h
  rw [heq]
  exact ht hx

/-- A compact subset of the coordinate plane in a chart ball is covered
by three pieces, each carried into its designated dense open target by
an independent small isotopy in the chart ball. -/
theorem triple (he : IsOpenEmbedding e) (hk : IsCompact K) (hp : K ⊆ e '' {x | x 2 = 0})
    (hR : 0 < R) (hs : K ⊆ e '' ball p R)
    (ha : IsOpen A) (ha' : Dense A) (hb : IsOpen B) (hb' : Dense B)
    (hc : IsOpen C) (hc' : Dense C) (hε : 0 < ε) :
    ∃ F G H : Isotopy X, Small F (e '' ball p R) ε ∧ Small G (e '' ball p R) ε ∧
      Small H (e '' ball p R) ε ∧
      ∀ x ∈ K, F.map 1 x ∈ A ∨ G.map 1 x ∈ B ∨ H.map 1 x ∈ C := by
  obtain ⟨δ, hd, h⟩ := extend he p R hε
  have hk' := compact_preimage he hk (hs.trans (image_subset_range _ _))
  obtain ⟨S, T, U, hS, hT, hU, hku, ms, mt, mu⟩ := cover hk'
    (fun _ hx ↦ he.injective.mem_set_image.mp (hp hx)) hR
    (fun _ hx ↦ he.injective.mem_set_image.mp (hs hx)) hd
  obtain ⟨F, hf, hf'⟩ := h hS ms ha ha'
  obtain ⟨G, hg, hg'⟩ := h hT mt hb hb'
  obtain ⟨H, hh, hh'⟩ := h hU mu hc hc'
  refine ⟨F, G, H, hf, hg, hh, fun x hx ↦ ?_⟩
  obtain ⟨y, -, rfl⟩ := hs hx
  rcases hku (show y ∈ e ⁻¹' K from hx) with hy | hy | hy
  · exact Or.inl (hf' y hy)
  · exact Or.inr (Or.inl (hg' y hy))
  exact Or.inr (Or.inr (hh' y hy))

assert_standard_axioms triple

end TopologyByExample.FixedPointIndex.PlaneReturns
