/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Connected.Basic
public import Mathlib.Topology.MetricSpace.Pseudo.Lemmas
import Mathlib.Order.Filter.Finite

/-!
# Uniform shrinking of connected inverse images

Connected subsets lying over a sufficiently small target may shrink
uniformly with the iteration depth even when individual inverse
branches are unavailable. A local hypothesis suffices over a compact
set of targets. Such shrinking forces every connected set whose
iterates all stay small to have at most one point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Metric Filter

namespace TopologyByExample

variable {X : Type*} [PseudoMetricSpace X] {f : X → X} {K : Set X} {r : ℝ}

/-- The connected pieces of deep inverse images of one target shrink
uniformly. -/
def ShrinkingPreimages (f : X → X) (U : Set X) : Prop :=
  ∀ ε > (0 : ℝ), ∀ᶠ n : ℕ in atTop, ∀ A : Set X, IsPreconnected A →
    MapsTo (f^[n]) A U → ∀ x ∈ A, ∀ y ∈ A, dist x y < ε

/-- Uniform shrinking for all balls of a common radius centred on a set. -/
def ShrinkingPreimagesOn (f : X → X) (K : Set X) (r : ℝ) : Prop :=
  ∀ ε > (0 : ℝ), ∀ᶠ n : ℕ in atTop, ∀ z ∈ K, ∀ A : Set X, IsPreconnected A →
    MapsTo (f^[n]) A (ball z r) → ∀ x ∈ A, ∀ y ∈ A, dist x y < ε

/-- On a compact set it is enough to check the shrinking condition over
a single open neighbourhood of each point. -/
theorem exists_shrinkingPreimagesOn (hk : IsCompact K)
    (h : ∀ x ∈ K, ∃ U : Set X, IsOpen U ∧ x ∈ U ∧ ShrinkingPreimages f U) :
    ∃ r > 0, ShrinkingPreimagesOn f K r := by
  classical
  choose U ho hm hU using fun x : K ↦ h x x.property
  obtain ⟨t, hcov⟩ := hk.elim_finite_subcover U ho
    (fun x hx ↦ mem_iUnion.mpr ⟨⟨x, hx⟩, hm _⟩)
  have hc : K ⊆ ⋃ i : t, U i := by simpa only [iUnion_subtype] using hcov
  obtain ⟨r, hr, hs⟩ := lebesgue_number_lemma_of_metric hk (fun _ ↦ ho _) hc
  refine ⟨r, hr, fun ε hε ↦ ?_⟩
  have he : ∀ᶠ n : ℕ in atTop, ∀ i ∈ t, ∀ A : Set X, IsPreconnected A →
      MapsTo (f^[n]) A (U i) → ∀ x ∈ A, ∀ y ∈ A, dist x y < ε :=
    (eventually_all_finite t.finite_toSet).mpr fun i _ ↦ hU i ε hε
  filter_upwards [he] with n hn z hz A hA hmap
  obtain ⟨i, hi⟩ := hs z hz
  exact hn i i.property A hA (hmap.mono_right hi)

/-- If all iterates of a connected set lie in small balls over the target,
the original set has zero diameter. -/
theorem ShrinkingPreimagesOn.dist_eq_zero (h : ShrinkingPreimagesOn f K r)
    {A : Set X} (hc : IsPreconnected A)
    (hm : ∀ n : ℕ, ∃ z ∈ K, MapsTo (f^[n]) A (ball z r))
    {x y : X} (hx : x ∈ A) (hy : y ∈ A) : dist x y = 0 := by
  by_contra hn
  obtain ⟨n, h'⟩ := (h _ (lt_of_le_of_ne dist_nonneg (Ne.symm hn))).exists
  obtain ⟨z, hz, hmap⟩ := hm n
  exact lt_irrefl _ (h' z hz A hc hmap x hx y hy)

end TopologyByExample
