/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SectionSum.Compact
public import TopologyByExample.Theorems.NetworkExtensions

/-!
# Countable k-networks pass to compact-covering images

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.SectionSum

noncomputable section

/-- Compact covering is enough, with no separation hypothesis on the image. -/
theorem network_image {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    [CountableKNetwork X] {f : X → Y} (hf : Continuous f)
    (h : ∀ A : Set Y, IsCompact A → ∃ B : Set X, IsCompact B ∧ f '' B = A) :
    CountableKNetwork Y := by
  obtain ⟨N, hc, hn⟩ := CountableKNetwork.pseudobase (X := X)
  apply CountableKNetwork.of_pseudobase (hc.image (fun U ↦ f '' U))
  intro A ha V hv hs
  obtain ⟨B, hb, rfl⟩ := h A ha
  obtain ⟨U, hu, he, hw⟩ := hn B hb _ (hv.preimage hf) (image_subset_iff.mp hs)
  exact ⟨f '' U, mem_image_of_mem _ hu, image_mono he, image_subset_iff.mpr hw⟩

variable {K : Type} [TopologicalSpace K] {p : Ultrafilter ℕ} {a : ℕ → K}

theorem network (hp : (p : Filter ℕ) ≤ cofinite) [CountableKNetwork (ℕ × K)] :
    CountableKNetwork (Space p a) := by
  refine network_image (f := put p a) continuous_put fun A ha ↦
    ⟨val '' A, (compact_iff hp _).mp ha, ?_⟩
  rw [image_image, show (fun x ↦ put p a (val x)) = id from rfl, image_id]

end

end TopologyByExample.SectionSum
