/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.GoodDowkerNonhereditary
public import TopologyByExample.Spaces.GoodDowkerInitial

/-!
# The ordinal foundation of Good's Dowker manifold

The ordinal Dowker construction is complete under the explicit club-guessing-star
hypothesis. This module collects the compact local bases, normality, and the two
covering and hereditary-separation obstructions needed by the manifold client.
It does not assert the existence of a manifold or its Euclidean charts.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.GoodDowker

open OrdinalCombinatorics

/-- Good's ordinal Dowker space, with the guessing hypothesis explicit. -/
abbrev OrdinalDowker (h : ClubGuessingStar) := OrdinalSpace (Classical.choice h)

/-- Compact clopen local bases in the explicit ordinal construction. -/
theorem ordinal_compact_bases (h : ClubGuessingStar) :
    ∀ a : OrdinalDowker h,
      (𝓝 a).HasBasis (fun _ : ℕ ↦ True)
        (basicSet (Classical.choice h) stationaryLevels.level a) ∧
      ∀ k, IsCompact (basicSet (Classical.choice h) stationaryLevels.level a k) ∧
        IsClopen (basicSet (Classical.choice h) stationaryLevels.level a k) := by
  intro a
  exact ⟨hasBasis_basicSet _ _ a, fun k ↦
    ⟨isCompact_basicSet _ _ a k, isClopen_basicSet _ _ a k⟩⟩

/-- The proper ordinal initial stages are countable metrizable clopen subspaces. -/
theorem ordinal_initial_segments (h : ClubGuessingStar) (b : OmegaOne) :
    Countable (Initial (Classical.choice h) stationaryLevels.level b) ∧
    MetrizableSpace (Initial (Classical.choice h) stationaryLevels.level b) ∧
    IsClopen {a : OrdinalDowker h | a ≤ ofOrdinal (Classical.choice h) stationaryLevels.level b} ∧
    IsOpenEmbedding (Subtype.val : Initial (Classical.choice h) stationaryLevels.level b →
      OrdinalDowker h) :=
  ⟨inferInstance, inferInstance, isClopen_initial _ _ b, isOpenEmbedding_initial _ _ b⟩

/-- The proved ordinal-space properties used by the surface construction. -/
theorem ordinal_properties (h : ClubGuessingStar) :
    T2Space (OrdinalDowker h) ∧ FirstCountableTopology (OrdinalDowker h) ∧
    LocallyCompactSpace (OrdinalDowker h) ∧ ZeroDimensionalSpace (OrdinalDowker h) ∧
    ScatteredSpace (OrdinalDowker h) ∧ NormalSpace (OrdinalDowker h) ∧
    ¬CountablyMetacompactSpace (OrdinalDowker h) ∧
    ¬CompletelyNormalSpace (OrdinalDowker h) :=
  ⟨inferInstance, inferInstance, inferInstance, inferInstance, inferInstance, inferInstance,
    not_countablyMetacompactSpace _ _, not_completelyNormalSpace _ _⟩

end TopologyByExample.GoodDowker
