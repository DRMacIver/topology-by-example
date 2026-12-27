/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PengWuPowers.Threshold

/-!
# Finite powers of the oscillation groups

Coordinate projection reflects the obstruction to the ω-cover property. The
group structure and embeddings are uniform in the number of factors.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.PengWuPowers

open Set Cardinal Topology TopologicalSpace

/-- A finite power of the group with threshold n. -/
abbrev Power (n k : ℕ) := Fin k → Space n

variable {n k : ℕ}

theorem group_power : AdmitsTopologicalGroupStructure (Power n k) :=
  PolishSpaces.admitsTopologicalGroupStructure_of_addGroup

theorem nontrivial_power (hk : 0 < k) : Nontrivial (Power n k) := by
  rw [← one_lt_iff_nontrivial, cardinality_power n hk]
  exact one_lt_aleph0.trans aleph0_lt_aleph_one

theorem not_separable_finite (hk : 0 < k) : ¬SeparableSpace (Power n k) :=
  not_separable_power n hk

theorem not_omega_power (hk : 0 < k) :
    ¬CoverGames.CountableSubcover .omega (Power n k) := by
  intro h
  let f (x : Fin (n + 1) → Power n k) (i : Fin (n + 1)) := x i ⟨0, hk⟩
  have : LindelofSpace (Fin (n + 1) → Power n k) := h.lindelof_pi _
  exact not_lindelof_power (Nat.lt_succ_self n)
    (.of_continuous_surjective (f := f) (by unfold f; fun_prop) fun y ↦ ⟨fun i _ ↦ y i, rfl⟩)

end TopologyByExample.PengWuPowers
