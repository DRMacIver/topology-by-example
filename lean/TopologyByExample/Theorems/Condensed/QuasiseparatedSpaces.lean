/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.CompactTests
public import TopologyByExample.Theorems.Condensed.Quasiseparated
public import TopologyByExample.Theorems.Condensed.PullbackComparison
import TopologyByExample.Theorems.Condensed.PullbackEpi
import TopologyByExample.Theorems.Condensed.FiniteCovers

/-!
# Quasiseparatedness from the closed diagonal on compact tests

It suffices to test quasiseparatedness on compact Hausdorff sources. For a
`k₂`-Hausdorff target their pullback is represented by a closed subset of the product.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

public section

open CategoryTheory Limits

universe u

namespace TopologyByExample.CondensedTopology.Ordinary

/-- Quasiseparatedness can be tested using just pairs of representables. -/
theorem quasiseparated_iff_pullbacks (X : CondensedSet.{u}) :
    Quasiseparated X ↔ ∀ (K L : CompHaus.{u}) (f : obj K ⟶ X) (g : obj L ⟶ X),
      Quasicompact (pullback f g) := by
  refine ⟨fun h K L f g ↦ h f g (quasicompact_obj K) (quasicompact_obj L), ?_⟩
  intro h Y Z f g hY hZ
  obtain ⟨K, i, _⟩ := hY.exists_epi
  obtain ⟨L, j, _⟩ := hZ.exists_epi
  exact @Quasicompact.of_epi _ _ (h K L (i ≫ f) (j ≫ g)) _ (epi_pullbackLift f g i j)

/-- Compact Hausdorff tests with closed coincidence loci give a quasiseparated
ordinary condensed set. -/
theorem quasiseparated_obj_of_kTwoHausdorff (H : Type u) [TopologicalSpace H]
    [h : CompactTests.KTwoHausdorff H] : Quasiseparated (obj H) := by
  apply (quasiseparated_iff_pullbacks _).mpr
  intro K L a b
  obtain ⟨f, rfl⟩ := map_surjective K H a
  obtain ⟨g, rfl⟩ := map_surjective L H b
  have hc : IsClosed {p : K × L | f p.1 = g p.2} :=
    h.out (K × L) _ _ (f.continuous.comp continuous_fst) (g.continuous.comp continuous_snd)
  have : CompactSpace {p : K × L | f p.1 = g p.2} := isCompact_iff_compactSpace.mp hc.isCompact
  exact (quasicompact_obj _).of_iso (pullbackIso f g)

/-- Every Hausdorff space gives a quasiseparated ordinary condensed set. -/
theorem quasiseparated_obj (H : Type u) [TopologicalSpace H] [T2Space H] :
    Quasiseparated (obj H) := by
  have : CompactTests.KOneHausdorff H := CompactTests.t2_k1h
  have : CompactTests.KTwoHausdorff H := CompactTests.k1h_k2h
  exact quasiseparated_obj_of_kTwoHausdorff H

end TopologyByExample.CondensedTopology.Ordinary
