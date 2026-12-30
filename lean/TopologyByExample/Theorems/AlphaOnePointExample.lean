/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaOnePointReal
public import TopologyByExample.Spaces.CompactPsiFullTree
public import TopologyByExample.Theorems.AlphaProperties
import TopologyByExample.Spaces.RealExtensions
import TopologyByExample.Theorems.AlphaInfinity
import TopologyByExample.Theorems.FrechetAlpha
import TopologyByExample.Theorems.UltranormalAndRealcompact

/-!
# A compact hereditarily realcompact space separating α₃ and α₂

The compactified space of all binary branches inherits hereditary
realcompactness from the original Ψ-space. The antichain obstruction
to strict Fréchet selection rules out the second α-property.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set TopologicalSpace

namespace TopologyByExample.PsiPartitions.FullTree

/-- Labels in two copies of Cantor space give a coarser metrizable topology. -/
private theorem ground_submetrizable : SubmetrizableSpace Ground := by
  obtain ⟨f, hf, hi⟩ := branches.continuous_injection univ
  exact RealExtension.submetrizableSpace_of_continuous_injective hf hi

/-- The compactified full binary branch space is hereditarily realcompact. -/
theorem compact_hereditary_realcompact : HereditarilyRealcompactSpace (OnePoint Ground) := by
  have : T2Space Ground := tree.t2Space
  have : PrespectralSpace Ground := tree.compactOpenBasis
  have : SubmetrizableSpace Ground := ground_submetrizable
  have : HereditarilyRealcompactSpace Ground :=
    SatV3.hereditarilyRealcompactSpace_of_submetrizable
      (tree.cardinality_le.trans (Cardinal.cantor _).le)
  exact Alpha.hereditary_realcompact_onePoint

/-- Hereditary realcompactness and compactness are compatible with the third
α-property and failure of the second. -/
theorem compact_hereditary_three_not_two :
    ∃ (X : Type) (_ : TopologicalSpace X), CompactSpace X ∧ HereditarilyRealcompactSpace X ∧
      Alpha.Space .three X ∧ ¬ Alpha.Space .two X := by
  have : PrespectralSpace Ground := tree.compactOpenBasis
  have : SubmetrizableSpace Ground := ground_submetrizable
  refine ⟨OnePoint Ground, inferInstance, inferInstance, compact_hereditary_realcompact,
    Alpha.three_onePoint_submetrizable, ?_⟩
  intro h
  have : FrechetUrysohnSpace (OnePoint Ground) := compact_stronglyFrechet.frechet
  exact compact_not_strictlyFrechet StrictlyFrechetUrysohn.of_alphaTwo

end TopologyByExample.PsiPartitions.FullTree
