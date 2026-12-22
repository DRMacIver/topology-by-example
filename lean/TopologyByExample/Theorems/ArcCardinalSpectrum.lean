/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArcHulls
public import TopologyByExample.Theorems.ArcDispersionTraces
public import TopologyByExample.Theorems.BranchEndpoints
import TopologyByExample.Theorems.EmbeddingHeredity

/-!
# The cardinal spectrum for arc connectedness and countable dispersion

Evgenii Pavlov's trace bound and endpoint example give the two ends of the
argument. Taking arc-connected hulls of closed discrete sets in the example
fills the entire interval. Heredity uses Deklan Webster's theorem on continuous
injections.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology Cardinal

namespace TopologyByExample.ArcConnectedSpace

/-- Every size between the continuum and two to the continuum occurs,
with a closed discrete subset of the same size. -/
theorem exists_with_closed_discrete {κ : Cardinal.{0}} (lo : 𝔠 ≤ κ) (hi : κ ≤ 2 ^ 𝔠) :
    ∃ (X : Type) (_ : TopologicalSpace X), ArcConnectedSpace X ∧
      HasCountableDispersionSet X ∧ #X = κ ∧
      ∃ (Y : Type) (_ : TopologicalSpace Y), DiscreteTopology Y ∧ #Y = κ ∧
        ∃ g : Y → X, IsClosedEmbedding g := by
  obtain ⟨X, t, ha, hd, -, -, -, Y, tY, hy, hY, f, hf⟩ := BranchEndpoints.witness
  obtain ⟨T, ht⟩ := le_mk_iff_exists_set.mp (hi.trans_eq hY.symm)
  have he := hf.comp (isClosed_discrete T).isClosedEmbedding_subtypeVal
  obtain ⟨S, hs, hsize, g, hg, -⟩ := exists_closed_hull he (lo.trans_eq ht.symm)
  exact ⟨S, inferInstance, hs,
    hasCountableDispersionSet_of_injective Subtype.val_injective continuous_subtypeVal,
    hsize.trans ht, T, inferInstance, inferInstance, ht, g, hg⟩

/-- Exact spectrum of nondegenerate arc-connected spaces admitting a
countable dispersion set. -/
theorem spectrum (κ : Cardinal.{0}) :
    (∃ (X : Type) (_ : TopologicalSpace X), Nontrivial X ∧
      ArcConnectedSpace X ∧ HasCountableDispersionSet X ∧ #X = κ) ↔
    𝔠 ≤ κ ∧ κ ≤ 2 ^ 𝔠 := by
  constructor
  · rintro ⟨X, t, hn, ha, hd, rfl⟩
    exact ⟨continuum_le, ArcDispersionTraces.bound⟩
  · rintro ⟨lo, hi⟩
    obtain ⟨X, t, ha, hd, hX, -⟩ := exists_with_closed_discrete lo hi
    have : Infinite X := aleph0_le_mk_iff.mp (aleph0_le_continuum.trans (lo.trans_eq hX.symm))
    exact ⟨X, t, inferInstance, ha, hd, hX⟩

end TopologyByExample.ArcConnectedSpace
