/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.MonographQuestions
import TopologyByExample.Theorems.PolishSpacesPseudoArc
import TopologyByExample.Theorems.PolishSpacesClassic2
import TopologyByExample.Theorems.Consolidated.Sweep30Part03
import TopologyByExample.Theorems.UltrametricPairs
import TopologyByExample.Theorems.UltraparacompactProducts

/-!
# A Baire family of pseudo-arcs

The base is ultraparacompact, which keeps the dimension bound of the compact fibre. Connected
fibres with the fixed-point property rule out any compatible topological group law.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open Set Topology TopologicalSpace
open TopologyByExample.PolishSpaces

namespace TopologyByExample.OpenProblems.Resolved.BairePseudoArc

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]

private theorem noGroup [Nonempty X] [TotallyDisconnectedSpace X] [PreconnectedSpace Y]
    [Nontrivial Y] (h : FixedPointProperty Y) : ¬ AdmitsTopologicalGroupStructure (X × Y) := by
  rintro ⟨⟨g, hg⟩⟩
  let _ : Group (X × Y) := g
  let _ : IsTopologicalGroup (X × Y) := hg
  obtain ⟨a⟩ := ‹Nonempty X›
  obtain ⟨b, c, hbc⟩ := exists_pair_ne Y
  let d := (a, b) * (a, c)⁻¹
  let f : Y → X × Y := fun y ↦ d * (a, y)
  have hf : Continuous f := continuous_const.mul (continuous_const.prodMk continuous_id)
  have hc : f c = (a, b) := inv_mul_cancel_right _ _
  have hc' : (f c).1 = a := congrArg Prod.fst hc
  have hs := (isPreconnected_range (continuous_fst.comp hf)).subsingleton
  obtain ⟨y, hy⟩ := h.out (Prod.snd ∘ f) (continuous_snd.comp hf)
  have he : f y = (a, y) :=
    Prod.ext (hs ⟨y, rfl⟩ ⟨c, hc'⟩) hy
  have hd : d = 1 := mul_right_cancel (he.trans (one_mul (a, y)).symm)
  exact hbc (congrArg Prod.snd (mul_inv_eq_one.mp hd))

/-- TBE-OP-11628. The product of Baire space with the pseudo-arc. -/
public theorem proved : FrontierMined.PolishObstructionRowMUA11628 := by
  have : AdmitsTopologicalGroupStructure (ℕ → ℕ) := baireSpace_admitsTopologicalGroupStructure
  have : BihomogeneousSpace (ℕ → ℕ) := admitsTopologicalGroupStructure_bihomogeneous
  have : HomogeneousSpace (ℕ → ℕ) := bihomogeneous_homogeneous
  have : HomogeneousSpace PseudoArcConstruction.Space := pseudoArc_homogeneous
  have : UltrametrizableSpace (ℕ → ℕ) := ultrametrizable_nat_power
  have : UltraparacompactSpace (ℕ → ℕ) := UltrametrizableSpace.ultraparacompact
  refine ⟨(ℕ → ℕ) × PseudoArcConstruction.Space, inferInstance, inferInstance, inferInstance,
    ?_, ?_, prod_homogeneous, noGroup pseudoArc_fixedPointProperty,
    dimAtMostOne_prod_of_ultraparacompact pseudoArc_dimAtMostOne⟩
  · apply Solutions.Sweep30F1Toolkit.prod_not_locallyConnected_left
    apply not_locallyConnectedSpace_of_not_discreteTopology
    intro hd
    exact piNat_not_hasIsolatedPoint (X := ℕ) ⟨0, isOpen_discrete _⟩
  · intro h
    have : NowhereLocallyCompactSpace (ℕ → ℕ) :=
      piNat_nowhereLocallyCompact fun _ ↦ noncompact_univ ℕ isCompact_univ
    have : NowhereLocallyCompactSpace ((ℕ → ℕ) × PseudoArcConstruction.Space) :=
      prod_nowhereLocallyCompact_of_left
    exact (sigmaCompact_t2_baire_nowhereLocallyCompact_isEmpty
      (X := (ℕ → ℕ) × PseudoArcConstruction.Space)).false (Classical.arbitrary _)

end TopologyByExample.OpenProblems.Resolved.BairePseudoArc
