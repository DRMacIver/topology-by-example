/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.DiamondRowsProfiles
public import TopologyByExample.Spaces.DiamondRowsCharacter
public import TopologyByExample.Spaces.DiamondRowsCompact
public import TopologyByExample.Spaces.DiamondRowsSectors
public import TopologyByExample.Spaces.DiamondRowsBases
public import TopologyByExample.Spaces.DiamondRowsInfinite

/-!
# The family of nonempty countable powers of diamond rows

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Cardinal Topology TopologicalSpace

namespace TopologyByExample.DiamondRows

open Tsaban

/-- The guesses of bounded countable sets already enumerate all reals. -/
theorem Schedule.ch (D : Schedule) : Cardinal.continuum.{0} = ℵ₁ := by
  let e : ℕ ↪ Ω := Infinite.natEmbedding Ω
  choose stage hs he using fun E : Set ℕ ↦
    D.support_guess ((Set.to_countable E).image e)
  have hi : Function.Injective stage := by
    intro A B hab
    have hh := (he A).symm.trans ((congrArg D.guess hab).trans (he B))
    exact Set.image_injective.mpr e.injective (congrArg Prod.snd hh)
  have h := Cardinal.mk_le_of_injective hi
  rw [mk_set, mk_nat, two_power_aleph0, card_Omega] at h
  exact h.antisymm aleph_one_le_continuum

namespace Construction

/-- One choice of the construction for each proof of diamond. -/
def ofDiamond (h : OrdinalCombinatorics.Diamond) : Construction :=
  Classical.choice (exists_of_diamond h)

variable (C : Construction)

/-- Every nonempty countable power still has exactly ℵ₁ points. -/
theorem cardinal (J : Type) [Nonempty J] [Countable J] : #(J → C.Space) = ℵ₁ := by
  rcases finite_or_infinite J with h | h
  · exact C.matched.card_finite J
  · exact (C.matched.card_infinite J).trans C.oracle.schedule.ch

/-- Equivalently, the cardinality of each such power is the continuum. -/
theorem continuum (J : Type) [Nonempty J] [Countable J] : #(J → C.Space) = 𝔠 :=
  (C.cardinal J).trans C.oracle.schedule.ch.symm

/-- Every countable power admits disjoint clopen refinements of open covers. -/
theorem ultraparacompact (J : Type) [Countable J] : UltraparacompactSpace (J → C.Space) := by
  have := C.power J
  have := C.zero J
  exact ultra_of_zero_lindelof

/-- In subspaces of countable powers first countability and separability
are both equivalent to the existence of a countable base. -/
theorem subspaces {J : Type} [Countable J] (A : Set (J → C.Space)) :
    (FirstCountableTopology A ↔ SecondCountableTopology A) ∧
    (SeparableSpace A ↔ SecondCountableTopology A) :=
  ⟨⟨fun _ ↦ C.first_second A, fun _ ↦ inferInstance⟩,
    ⟨fun _ ↦ C.separable_second A, fun _ ↦ inferInstance⟩⟩

end Construction

end TopologyByExample.DiamondRows
