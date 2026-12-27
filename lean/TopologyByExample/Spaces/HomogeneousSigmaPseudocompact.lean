/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.HomogeneousSigmaFactorization
public import TopologyByExample.Spaces.HomogeneousSigmaAbsorption
public import TopologyByExample.Theorems.CompactnessVariants

/-!
# Pseudocompactness of Σ-products

For second countable factors, every real function factors through a
countable power. Conversely a countably infinite power is a continuous
image whenever the original index set is infinite.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.HomogeneousSigma

variable {A X : Type} [TopologicalSpace X] [Infinite A] {b : A → X}

theorem pseudo_power (h : PseudocompactSpace (sigmaSet b)) : PseudocompactSpace (ℕ → X) := by
  obtain ⟨e⟩ := absorbs b ℕ
  exact .of_surjective (continuous_fst.comp e.symm.continuous) fun u ↦
    ⟨e (u, base b), congrArg Prod.fst (e.symm_apply_apply (u, base b))⟩

theorem pseudo_iff [SecondCountableTopology X] :
    PseudocompactSpace (sigmaSet b) ↔ PseudocompactSpace (ℕ → X) := by
  refine ⟨pseudo_power, fun h ↦ ⟨fun f ↦ ?_⟩⟩
  obtain ⟨E, he, g, hg, hgf⟩ := factors f f.continuous
  have := he.to_subtype
  obtain ⟨i, hi⟩ := Countable.exists_injective_nat E
  have : Nonempty X := ⟨b (Classical.arbitrary A)⟩
  have hp : PseudocompactSpace (E → X) :=
    .of_surjective (show Continuous (fun x : ℕ → X ↦ x ∘ i) from
      continuous_pi fun j ↦ continuous_apply (i j)) hi.surjective_comp_right
  obtain ⟨hu, hl⟩ := hp.bddAbove_and_bddBelow_range ⟨g, hg⟩
  have hs : range f ⊆ range g := by
    rintro _ ⟨x, rfl⟩
    exact ⟨_, hgf x⟩
  exact ⟨hu.mono hs, hl.mono hs⟩

end TopologyByExample.HomogeneousSigma
