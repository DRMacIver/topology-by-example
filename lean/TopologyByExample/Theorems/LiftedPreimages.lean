/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ShrinkingPreimages
import Mathlib.Topology.Connected.LocallyConnected
import Mathlib.Topology.Separation.Hausdorff

/-!
# Shrinking inverse images via parametrisations

To bound the size of connected inverse images it suffices to
parametrise a neighbourhood of each point over the target. A compact
parameter set controls both the open image and its closure.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter

namespace TopologyByExample

variable {Y X : Type*} [TopologicalSpace Y] [PseudoMetricSpace X] [T2Space X]
  {D L : Set Y} {U A : Set X} {g : Y → X}

/-- If a parameter domain covers an open piece of a connected set and
any point of the set covered by the compact enlargement is already covered
by the domain, then the domain covers the entire set. -/
theorem subset_image_of_closure_control (ha : IsPreconnected A)
    (hu : IsOpen (g '' D)) (hd : D ⊆ L) (hk : IsCompact L) (hg : ContinuousOn g L)
    (hm : (A ∩ g '' D).Nonempty) (hc : ∀ t ∈ L, g t ∈ A → t ∈ D) : A ⊆ g '' D := by
  apply ha.subset_of_closure_inter_subset hu hm
  rintro x ⟨hx, hx'⟩
  have he := closure_minimal (image_mono hd) (hk.image_of_continuousOn hg).isClosed
  obtain ⟨t, ht, rfl⟩ := he hx
  exact mem_image_of_mem g (hc _ ht hx')

/-- A lifting criterion for shrinking. The target parametrisation need
not be injective, and the lift may depend on the chosen point. -/
theorem shrinkingPreimages_of_lifts {f : X → X} {q : Y → X}
    (hd : D ⊆ L) (hk : IsCompact L) (hq : U ⊆ q '' D)
    (hs : ∀ t ∈ L, q t ∈ U → t ∈ D)
    (h : ∀ ε > (0 : ℝ), ∀ᶠ n : ℕ in atTop, ∀ w ∈ D, ∀ x : X, f^[n] x = q w →
      ∃ g : Y → X, ContinuousOn g L ∧ IsOpen (g '' D) ∧ g w = x ∧
        (∀ t ∈ L, f^[n] (g t) = q t) ∧ ∀ s ∈ L, ∀ t ∈ L, dist (g s) (g t) < ε) :
    ShrinkingPreimages f U := by
  intro ε hε
  filter_upwards [h ε hε] with n hn A ha hm x hx y hy
  obtain ⟨w, hw, he⟩ := hq (hm hx)
  obtain ⟨g, hc, ho, hx', hg, hsmall⟩ := hn w hw x he.symm
  have h₁ : (A ∩ g '' D).Nonempty := ⟨x, hx, w, hw, hx'⟩
  have h₂ (t) (ht : t ∈ L) (ht' : g t ∈ A) : t ∈ D :=
    hs t ht ((hg t ht).symm ▸ hm ht')
  obtain ⟨t, ht, rfl⟩ := subset_image_of_closure_control ha ho hd hk hc h₁ h₂ hy
  rw [← hx']
  exact hsmall _ (hd hw) _ (hd ht)

end TopologyByExample
