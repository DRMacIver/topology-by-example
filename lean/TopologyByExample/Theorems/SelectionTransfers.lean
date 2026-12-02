/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.GammaImplications
public import TopologyByExample.Theorems.ContinuousSelections

/-!
# Selection properties under continuous surjections

Single gamma-to-open selection passes to continuous surjective images.
Distinct enumerated target covers have proper point-cofinite pullbacks, so
the family conventions and possible repeated selections remain explicit.
The bounded-image characterizations also transfer Menger and Hurewicz
selection to zero-dimensional Lindelof images.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.SelectionPrinciples

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]

/-- Single gamma-to-open selections pass through continuous surjections. -/
theorem sOne_gamma_open_of_continuous_surjective (f : X → Y) (hf : Continuous f)
    (hs : Function.Surjective f) (hX : SOne (gammaCovers X) (openCovers X)) :
    SOne (gammaCovers Y) (openCovers Y) := by
  classical
  intro 𝒰 h𝒰
  choose V hV hi using fun n ↦ (h𝒰 n).2.exists_injective_sequence
  let W (n k : ℕ) := f ⁻¹' V n k
  have hproper (n k : ℕ) : W n k ≠ Set.univ := by
    intro he
    have hfull : V n k = Set.univ := by
      apply Set.eq_univ_of_forall
      intro y
      obtain ⟨x, rfl⟩ := hs y
      exact (he.symm ▸ mem_univ x : x ∈ W n k)
    exact (h𝒰 n).1.not_univ (hfull ▸ hV n k)
  have hW (n : ℕ) : range (W n) ∈ gammaCovers X := by
    have hγ := isGammaCover_range_of_eventually (W n) (hproper n) fun x ↦
      (h𝒰 n).2.eventually_mem_of_injective (hV n) (hi n) (f x)
    refine ⟨⟨hγ.toIsCover, ?_⟩, hγ⟩
    rintro _ ⟨k, rfl⟩
    exact ((h𝒰 n).1.isOpen _ (hV n k)).preimage hf
  obtain ⟨R, hR, hc⟩ := hX (fun n ↦ range (W n)) hW
  choose k hk using hR
  refine ⟨fun n ↦ V n (k n), fun n ↦ hV n _, ⟨⟨range_nonempty _, ?_, ?_⟩, ?_⟩⟩
  · intro y
    obtain ⟨x, rfl⟩ := hs y
    obtain ⟨_, ⟨n, rfl⟩, hxn⟩ := hc.covers x
    refine ⟨V n (k n), mem_range_self n, ?_⟩
    change x ∈ W n (k n)
    rwa [hk n]
  · rintro ⟨n, hn⟩
    exact (h𝒰 n).1.not_univ (hn ▸ hV n (k n))
  · rintro _ ⟨n, rfl⟩
    exact (h𝒰 n).1.isOpen _ (hV n (k n))

variable [ZeroDimensionalSpace Y] [LindelofSpace Y]

/-- A continuous surjective image with the stated base conditions remains Hurewicz. -/
theorem hurewicz_of_continuous_surjective (f : X → Y) (hf : Continuous f)
    (hs : Function.Surjective f) (hX : Hurewicz X) : Hurewicz Y := by
  apply hurewicz_of_continuous_images_bounded
  intro Ψ hΨ
  have h := hX.isEventuallyBounded_range (hΨ.comp hf)
  rwa [hs.range_comp] at h

/-- A continuous surjective image with the stated base conditions remains Menger. -/
theorem menger_of_continuous_surjective (f : X → Y) (hf : Continuous f)
    (hs : Function.Surjective f) (hX : Menger X) : Menger Y := by
  apply menger_of_continuous_images_not_dominating
  intro Ψ hΨ
  have h := hX.not_isDominating_range (hΨ.comp hf)
  rwa [hs.range_comp] at h

end TopologyByExample.SelectionPrinciples
