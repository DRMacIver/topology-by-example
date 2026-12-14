/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Spaces.FiniteSupportExtension
public import TopologyByExample.Theorems.AntiSequential
public import TopologyByExample.Theorems.CocountableTopology
public import TopologyByExample.Theorems.PSpaces
import TopologyByExample.Theorems.CompactHausdorffCore
import TopologyByExample.Theorems.CompactHausdorffDyadicTheorems
import TopologyByExample.Theorems.FamilyMainClosures
import TopologyByExample.Theorems.SampleTrivialResolutions

/-!
# Finite support extensions of cocountable spaces

The support condition on open sets is preserved by arbitrary intersections.
Thus the finite support extension of a P-space is again a P-space. Starting from
an uncountable set with the cocountable topology gives an anticompact example
without countable tightness or weak local compactness.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology

namespace TopologyByExample.FiniteSupportExtension

/-- The trace of a Gδ set on the original P-space is open, and the vertex condition
on open sets passes to the intersection. -/
instance {Y : Type*} [TopologicalSpace Y] [PSpace Y] : PSpace (FiniteSupportExtension Y) where
  isOpen_of_isGδ s hs := by
    refine isOpen_iff.mpr ⟨isOpen_of_isGδ (hs.preimage continuous_base), ?_⟩
    obtain ⟨U, ho, rfl⟩ := hs.eq_iInter_nat
    intro F hF x hx
    exact mem_iInter.mpr fun n ↦ (isOpen_iff.mp (ho n)).2 F (mem_iInter.mp hF n) x hx

/-- The finite support extension of the reals with the cocountable topology. -/
abbrev CocountableReals := FiniteSupportExtension (CocountableTopology ℝ)

namespace CocountableReals

/-- Countable intersections of open sets remain open. -/
theorem pSpace : PSpace CocountableReals := by
  have : PSpace (CocountableTopology ℝ) := SampleTrivialResolutions.cocountableTopology_pSpace
  infer_instance

/-- The embedded cocountable subspace witnesses failure of countable tightness. -/
theorem not_countablyTightSpace : ¬CountablyTightSpace CocountableReals := by
  intro h
  exact FamilyMainClosures.cocountable_not_countablyTightSpace (X := ℝ)
    (CompactHausdorff.countablyTight_of_isEmbedding isOpenEmbedding_base.isEmbedding)

/-- Weak local compactness would make this anticompact space Alexandrov discrete,
hence first countable and countably tight. -/
theorem not_weaklyLocallyCompactSpace : ¬WeaklyLocallyCompactSpace CocountableReals := by
  intro h
  have : AlexandrovDiscrete CocountableReals :=
    alexandrovDiscrete_of_anticompactSpace_of_weaklyLocallyCompactSpace
  exact not_countablyTightSpace CompactHausdorff.sequential_countablyTight

end CocountableReals

end TopologyByExample.FiniteSupportExtension
