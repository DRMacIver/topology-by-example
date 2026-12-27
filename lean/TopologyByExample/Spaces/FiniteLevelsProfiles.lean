/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.OrdinalCardinalities
public import TopologyByExample.Spaces.FiniteLevelsCharacter
public import TopologyByExample.Spaces.FiniteLevelsCovers
public import TopologyByExample.Spaces.FiniteLevelsCozero
public import TopologyByExample.Spaces.FiniteLevelsDimPair
public import TopologyByExample.Spaces.FiniteLevelsGames
public import TopologyByExample.Spaces.FiniteLevelsLarge
public import TopologyByExample.Spaces.FiniteLevelsLowerDim
public import TopologyByExample.Spaces.FiniteLevelsMotions
public import TopologyByExample.Spaces.FiniteLevelsOrbits
public import TopologyByExample.Spaces.FiniteLevelsOrderOne
public import TopologyByExample.Spaces.FiniteLevelsRank
public import TopologyByExample.Spaces.FiniteLevelsShift
public import TopologyByExample.Spaces.FiniteLevelsStrong
public import TopologyByExample.Spaces.FiniteLevelsSubspaces
public import TopologyByExample.Spaces.FiniteLevelsVertices
public import TopologyByExample.Spaces.FiniteLevelsWeak

/-!
# Finite-subset profiles on uncountable sets

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function

namespace TopologyByExample.FiniteLevels

open Cardinal

/-- The set of all sets of reals, used as a set of coordinates. -/
def Large := Set ℝ

instance : Uncountable Large :=
  (singleton_injective (α := ℝ)).uncountable

theorem large_card : #Large = 2 ^ 𝔠 := by
  change #(Set ℝ) = _
  rw [mk_set, mk_real]

namespace Point

variable {D : Type} [Uncountable D] {k n : ℕ}

theorem cardinality (h : k < n) : #(Point D k n) = #D :=
  (sizes h.le (Nat.zero_le k |>.trans_lt h)).1

theorem not_hereditary (h : k < n) (hn : 2 ≤ n) :
    ¬HereditarilyRealcompactSpace (Point D k n) := by
  rcases Nat.eq_zero_or_pos k with rfl | hp
  · exact not_hereditaryRealcompact hn
  intro hr
  exact not_realcompact (D := D) hp h (realcompact_of_embedding IsEmbedding.id)

theorem not_complete (h : k < n) (hn : 2 ≤ n) :
    ¬CompletelyNormalSpace (Point D k n) := by
  rcases Nat.eq_zero_or_pos k with rfl | hp
  · exact not_completelyNormal hn
  intro hc
  exact not_normal (D := D) hp h inferInstance

omit [Uncountable D] in
theorem pairs_dim (h : k = 1 ∧ n = 2) : DimAtMostOneSpace (Point D k n) := by
  rw [h.1, h.2]
  exact dim_pair

end Point

end TopologyByExample.FiniteLevels
