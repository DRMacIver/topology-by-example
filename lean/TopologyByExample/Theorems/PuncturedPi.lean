/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PuncturedProducts
import Mathlib.Topology.Homeomorph.Lemmas

/-!
# Deleting a point from an indexed product

Splitting off a coordinate reduces the question to the product of two spaces.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set

namespace TopologyByExample

/-- A product of at least two nontrivial preconnected spaces has no cut point. -/
theorem isPreconnected_compl_singleton_pi {ι : Type*} [Nontrivial ι] {Y : ι → Type*}
    [∀ i, TopologicalSpace (Y i)] [∀ i, PreconnectedSpace (Y i)] [∀ i, Nontrivial (Y i)]
    (p : ∀ i, Y i) : IsPreconnected ({p}ᶜ : Set (∀ i, Y i)) := by
  classical
  obtain ⟨i, j, hij⟩ := exists_pair_ne ι
  have : Nontrivial (∀ k : {k // k ≠ i}, Y k) := Pi.nontrivial_at ⟨j, hij.symm⟩
  let e := Homeomorph.piSplitAt i Y
  rw [← e.isPreconnected_image, e.image_compl, image_singleton]
  exact isPreconnected_compl_singleton_prod _

end TopologyByExample
