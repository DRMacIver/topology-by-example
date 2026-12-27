/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FunctionallyCountable
public import TopologyByExample.Theorems.Disconnectedness
import TopologyByExample.Theorems.CpCompactScattered
import TopologyByExample.Theorems.ScatteredDyadic
import Mathlib.Analysis.Real.Cardinality

/-!
# Scatteredness of functionally countable compacta

A scattered compact space has only countable real images. In the Hausdorff case
a nonscattered compact space maps continuously onto the interval.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set TopologicalSpace

namespace TopologyByExample.FunctionallyCountable

variable {X : Type*} [TopologicalSpace X]

/-- Countably many compact subspaces suffice in a scattered space. -/
theorem of_sigmaCompact_scattered [SigmaCompactSpace X] [ScatteredSpace X] :
    FunctionallyCountable X := by
  refine of_cover (compactCovering X) (fun n ↦ ?_) (fun x ↦ mem_iUnion.mp ?_)
  · have : CompactSpace (compactCovering X n) :=
      isCompact_iff_compactSpace.mp (isCompact_compactCovering X n)
    have : ScatteredSpace (compactCovering X n) :=
      ScatteredSpace.of_injective Subtype.val_injective continuous_subtypeVal
    exact fun _ hf ↦ ScatteredSpace.countable_range hf
  · rw [iUnion_compactCovering]
    exact mem_univ x

/-- A functionally countable compact Hausdorff space is scattered. -/
theorem scattered [CompactSpace X] [T2Space X] (h : FunctionallyCountable X) :
    ScatteredSpace X := by
  by_contra hn
  obtain ⟨f, hf, hs⟩ := exists_surjective_unitInterval_of_not_scattered hn
  have : Uncountable unitInterval := by
    rw [← Cardinal.aleph0_lt_mk_iff, Cardinal.mk_unitInterval]
    exact Cardinal.aleph0_lt_continuum
  exact not_countable (countable_coe_iff.mpr (by
    simpa only [range_comp, hs.range_eq, image_univ, Subtype.range_coe] using
      h _ (continuous_subtypeVal.comp hf) : Set.Countable unitInterval))

end TopologyByExample.FunctionallyCountable
