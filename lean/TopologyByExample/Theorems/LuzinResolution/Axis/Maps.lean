/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LuzinResolution.Axis.Tests
public import TopologyByExample.Theorems.LuzinResolution.Axis.Clamps

/-!
# The self-maps of a selected axis

All self-maps are retractions onto intervals. The only
autohomeomorphism is the identity, and different axes do
not admit even nonconstant maps between them.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LuzinResolution

namespace Axis

open Midpoint

open Selection

variable {L : Set ℝ} {E : Set ℝ → Set ℝ}

/-- Every continuous self-map of a member is clamping to a
closed subinterval, allowing a one-point interval. -/
theorem self_maps (h : Family L E) (i : Set ℝ) (f : Points (E i) → Points (E i)) :
    Continuous f ↔ ∃ a b, pos a ≤ pos b ∧ f = clip a b := by
  refine ⟨fun hf ↦ clip_of_between f fun p q hn ↦ (h.between hf p q hn).2, ?_⟩
  rintro ⟨a, b, hab, rfl⟩
  exact continuous_clip a b hab

theorem retracts (h : Family L E) (i : Set ℝ) {f : Points (E i) → Points (E i)}
    (hf : Continuous f) (p) : f (f p) = f p := by
  obtain ⟨a, b, hab, rfl⟩ := (self_maps h i f).mp hf
  exact clip_idempotent a b hab p

theorem rigid (h : Family L E) (i : Set ℝ) : RigidSpace (Points (E i)) :=
  ⟨fun e ↦ Homeomorph.ext fun p ↦ e.injective (retracts h i e.continuous p)⟩

/-- CH gives a pairwise incomparable family indexed by all sets of reals,
with complete control of endomorphisms. -/
theorem incomparable (ch : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    ∃ E : Set ℝ → Set ℝ, (∀ i, Thin (E i) ∧ Throughout (E i) ∧
      ConnectedSpace (Points (E i)) ∧ PunctiformSpace (Points (E i)) ∧
      StronglyChoquetSpace (Points (E i)) ∧ SubmetrizableSpace (Points (E i)) ∧
      FixedPointProperty (Points (E i)) ∧ RigidSpace (Points (E i)) ∧
      ∀ f : Points (E i) → Points (E i), Continuous f ↔ ∃ a b, pos a ≤ pos b ∧ f = clip a b) ∧
      (∀ i j, i ≠ j → ∀ f : Points (E i) → Points (E j), Continuous f → ∀ p q, f p = f q) ∧
      ∀ i j, Nonempty (Points (E i) ≃ₜ Points (E j)) → i = j := by
  obtain ⟨L, E, h⟩ := family ch
  refine ⟨E, fun i ↦ ⟨h.member i, h.throughout i, connected (h.member i),
    punctiform (h.member i) (h.throughout i), choquet _, submetric _, fixed (h.member i),
    rigid h i, self_maps h i⟩, fun _ _ hn _ hf ↦ h.constant hn hf, ?_⟩
  rintro i j ⟨e⟩
  by_contra hn
  obtain ⟨p, q, hpq⟩ := exists_pair_ne (Points (E i))
  exact hpq (e.injective (h.constant hn e.continuous p q))

end Axis

end TopologyByExample.LuzinResolution
