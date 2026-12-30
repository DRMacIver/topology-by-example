/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PlanarLipschitz.IntegralCriterion
import TopologyByExample.Theorems.PlanarLipschitz.Subspaces

/-!
# Detecting connectedness by small increases of distance

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Metric Function
open TopologyByExample.PlaneFixed

namespace TopologyByExample.PlanarLipschitz

open MeasureTheory

/-- Fixed points for all maps satisfying a prescribed additive expansion
bound at sufficiently small distances. -/
def SmallErrorFixed (X : Type*) [MetricSpace X] (E : ℝ → ℝ) : Prop :=
  ∀ f : X → X, ∀ ε > (0 : ℝ), (∀ x y : X, dist x y ∈ Ioo 0 ε →
    dist (f x) (f y) ≤ dist x y + E (dist x y)) → ∃ x, f x = x

variable {E : ℝ → ℝ}

/-- An isometry satisfies each nonnegative error allowance. -/
theorem SmallErrorFixed.isometry {X : Type*} [MetricSpace X] (h : SmallErrorFixed X E)
    (hp : ∀ t ∈ Ioc 0 1, 0 < E t) {f : X → X} (hf : Isometry f) : ∃ x, f x = x := by
  refine h f 1 zero_lt_one fun x y hxy ↦ ?_
  rw [hf.dist_eq]
  exact le_add_of_nonneg_right (hp _ ⟨hxy.1, hxy.2.le⟩).le

/-- On a disconnected compact metric space there is a fixed-point-free
map collapsing all sufficiently close pairs. -/
theorem disconnected_witness {X : Type*} [MetricSpace X] [CompactSpace X]
    (h : ¬ConnectedSpace X) :
    ∃ f : X → X, (∀ x, f x ≠ x) ∧ ∃ δ > 0, ∀ x y : X, dist x y < δ → f x = f y := by
  classical
  cases isEmpty_or_nonempty X with
  | inl h => exact ⟨id, isEmptyElim, 1, zero_lt_one, isEmptyElim⟩
  | inr hX =>
    have hn : ¬PreconnectedSpace X := fun hp ↦
      h (ConnectedSpace.mk (toPreconnectedSpace := hp) hX)
    have he : ∃ p : X → Bool, Continuous p ∧ ∃ a b, p a ≠ p b := by
      by_contra! he
      exact hn (preconnectedSpace_of_forall_constant he)
    obtain ⟨p, hp, a, b, he⟩ := he
    have hab : a ≠ b := fun e ↦ he (congrArg p e)
    let r : Bool → X := fun t ↦ if t = p a then b else a
    let f := r ∘ p
    have hf : Continuous f := (continuous_of_discreteTopology (f := r)).comp hp
    obtain ⟨δ, hd, hu⟩ := Metric.uniformContinuous_iff.mp
      (CompactSpace.uniformContinuous_of_continuous hf) _ (dist_pos.mpr hab)
    refine ⟨f, ?_, δ, hd, ?_⟩
    · intro x
      by_cases hx : p x = p a
      · exact fun e ↦ he (hx.symm.trans (congrArg p
          (show b = x by simpa [f, r, hx] using e).symm))
      exact fun e ↦ hx (congrArg p (show a = x by simpa [f, r, hx] using e).symm)
    intro x y hxy
    have ht := hu hxy
    by_cases hx : p x = p a <;> by_cases hy : p y = p a <;>
      simp [f, r, hx, hy, dist_comm b a] at ht ⊢

/-- The integral fixed-point theorem characterises connectedness among
compact plane sets with connected complement. -/
theorem small_error_iff_connected {K : Set ℂ} (hk : IsCompact K) (ho : IsConnected Kᶜ)
    (hE : MonotoneOn E (Ioc 0 1)) (hp : ∀ t ∈ Ioc 0 1, 0 < E t)
    (hd : ¬IntegrableOn (fun t ↦ t / E t) (Ioc 0 1)) :
    SmallErrorFixed K E ↔ IsConnected K := by
  constructor
  · intro h
    let : CompactSpace K := isCompact_iff_compactSpace.mp hk
    apply isConnected_iff_connectedSpace.mpr
    by_contra hn
    obtain ⟨f, hf, δ, ht, hu⟩ := disconnected_witness hn
    have he (x y : K) (hxy : dist x y ∈ Ioo 0 (min δ 1)) :
        dist (f x) (f y) ≤ dist x y + E (dist x y) := by
      obtain ⟨h1, h2⟩ := lt_min_iff.mp hxy.2
      rw [hu x y h1, dist_self]
      exact add_nonneg hxy.1.le (hp _ ⟨hxy.1, h2.le⟩).le
    obtain ⟨x, hx⟩ := h f _ (lt_min ht zero_lt_one) he
    exact hf x hx
  intro hc f ε hε hf
  refine subtype_fixed (fixed_of_integral hk hc ho (ambient_maps f) hε hE hp hd ?_)
  intro x hx y hy hxy
  rw [ambient_apply f hx, ambient_apply f hy]
  exact hf ⟨x, hx⟩ ⟨y, hy⟩ hxy

end TopologyByExample.PlanarLipschitz
