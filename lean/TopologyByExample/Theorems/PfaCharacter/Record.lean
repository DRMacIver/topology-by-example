/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PfaCharacter.Options
public import TopologyByExample.Theorems.NoSModels

/-!
# Countable records of labels and tests

A record includes labels, relations on finite lists, and the codes of earlier records.
The coding of countable sets is the one used in the game for right-separated spaces.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.PfaCharacter

open Set Topology TopologicalSpace OrdinalCombinatorics CompactHausdorff

variable {X : Type} [TopologicalSpace X]

/-- Entries that may occur in a record. -/
abbrev Item (X : Type) [TopologicalSpace X] := NoS.Datum (Label X)

/-- A record of parameters used in the game. -/
abbrev Record (X : Type) [TopologicalSpace X] := Set (Item X)

/-- A recorded label. -/
def pt (y : Label X) : Item X := .inl y

/-- A recorded relation on lists. -/
def test (R : Set (List (Label X))) : Item X := .inr (.inl R)

/-- A code for an earlier record. -/
def code (A : Record X) : Item X := .inr (.inr (NoS.tag A))

/-- Labels belonging to the record. -/
def labels (A : Record X) : Set (Label X) := pt ⁻¹' A

/-- Relations belonging to the record. -/
def tests (A : Record X) : Set (Set (List (Label X))) := test ⁻¹' A

/-- Regions in the record, including those reserved for future labels. -/
def regions (A : Record X) : Set (Region X) :=
  Label.base '' labels A ∪ Label.future '' labels A

variable {A B : Record X}

theorem count_labels (ha : A.Countable) : (labels A).Countable :=
  ha.preimage_of_injOn fun _ _ _ _ e ↦ Sum.inl.inj e

theorem count_tests (ha : A.Countable) : (tests A).Countable :=
  ha.preimage_of_injOn fun _ _ _ _ e ↦ Sum.inl.inj (Sum.inr.inj e)

theorem count_regions (ha : A.Countable) : (regions A).Countable :=
  ((count_labels ha).image _).union ((count_labels ha).image _)

theorem regions_mono (h : A ⊆ B) : regions A ⊆ regions B :=
  union_subset_union (image_mono (preimage_mono h)) (image_mono (preimage_mono h))

/-- Decisions for the parameters of A can be made with parameters from B. -/
structure Supports (A B : Record X) : Prop where
  /-- Relations with one label prescribed. -/
  tails : ∀ R ∈ tests A, ∀ y ∈ labels A, after R y ∈ tests B
  /-- One decision in the record for each subproblem. -/
  choices : ∀ E ∈ regions A, ∀ R ∈ tests A, ∀ n, ∃ Q ∈ regions B, Q ≤ E ∧
    ∃ S ⊆ labels B, Decided R n Q S

theorem Supports.mono {C : Record X} (h : Supports A B) (hs : B ⊆ C) : Supports A C := by
  refine ⟨fun R hr y hy ↦ hs (h.tails R hr y hy), ?_⟩
  intro E he R hr n
  obtain ⟨Q, hq, hle, S, hS, hd⟩ := h.choices E he R hr n
  exact ⟨Q, regions_mono hs hq, hle, S, hS.trans (preimage_mono hs), hd⟩

end TopologyByExample.PfaCharacter
