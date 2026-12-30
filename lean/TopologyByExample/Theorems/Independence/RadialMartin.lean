/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Independence.CechMartin
public import TopologyByExample.Theorems.CompactRadialMA
import TopologyByExample.Theorems.CompletelyBaireCriteria

/-!
# Radial Čech-complete spaces under Martin's axiom

Radiality can replace countable tightness in the separability criterion.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.Independence

open Cardinal hiding univ

/-- Radial Čech-complete ccc spaces are separable under MA at `ℵ₁`. -/
theorem cech_radial_separable {X : Type*} [TopologicalSpace X]
    (hma : SetTheory.MartinsAxiomKappa (aleph 1))
    [CechCompleteSpace X] [RadialSpace X]
    (hccc : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable) : SeparableSpace X := by
  have := CechCompleteSpace.t35 (X := X)
  have : BaireSpace X := CompletelyBaire.baire CompletelyBaire.of_cechComplete
  obtain ⟨A, ha, hc⟩ := covers_omegaOne (X := X)
  exact CompactHausdorff.maAlephOne_covers_ccc_radial_separable A ha hc hma hccc

end TopologyByExample.Independence
