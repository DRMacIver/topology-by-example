/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FiniteLevelsProfiles

/-!
# The role of the continuum hypothesis in the finite-level examples

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function

namespace TopologyByExample.FiniteLevels

namespace Point

open Cardinal

variable {k n : ℕ}

/-- The size test on the two examples built over the reals. -/
theorem real_size (h : k < n) : #(Point ℝ k n) = aleph 1 ↔ continuum.{0} = aleph 1 := by
  rw [cardinality h, mk_real]

/-- Subparacompactness of the singletons and pairs of reals. -/
theorem pairs_subpara : SubparacompactSpace (Point ℝ 1 2) ↔ continuum.{0} = aleph 1 := by
  rw [order_one (by decide) (by decide), mk_real]
  exact ⟨fun h ↦ le_antisymm h aleph_one_le_continuum, Eq.le⟩

theorem ordinal_size (h : k < n) : #(Point OmegaOne k n) = aleph 1 :=
  (cardinality h).trans OrdinalCardinalities.omegaOne

/-- Existence of continuum many closed discrete points among
nonempty subsets of the countable ordinals of size at most three. -/
theorem discrete_triples :
    (∃ S : Set (Point OmegaOne 1 3), IsClosed S ∧ IsDiscrete S ∧ 𝔠 ≤ #S) ↔
      continuum.{0} = aleph 1 := by
  constructor
  · rintro ⟨S, _, _, hs⟩
    exact le_antisymm ((hs.trans (mk_set_le S)).trans_eq (ordinal_size (by decide)))
      aleph_one_le_continuum
  exact fun h ↦ big_discrete (by decide) (by decide) (h.le.trans_eq
    OrdinalCardinalities.omegaOne.symm)

end Point

end TopologyByExample.FiniteLevels
