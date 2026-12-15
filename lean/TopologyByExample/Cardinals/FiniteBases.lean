/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Separation.AlexandrovDiscrete
public import TopologyByExample.Cardinals.Finite
public import TopologyByExample.Theorems.Sapirovskii.Basic

/-!
# Networks and local cardinal functions of finite spaces

In any Alexandrov space the least open supersets of members of a network
form a basis. At a point the least open neighbourhood alone gives both
a local basis and a local π-base. It also ensures that membership in a
closure can always be witnessed by a singleton.

For pseudocharacter we consider T₁ spaces. A T₁ Alexandrov space is discrete,
so a single open set isolates any point. In a one-point space even the empty
family suffices.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set TopologicalSpace Cardinal

namespace TopologyByExample.Cardinals.Unfloored

universe u

/-- The least size of a network, with no infinite floor. -/
noncomputable def networkWeight (X : Type u) [TopologicalSpace X] : Cardinal.{u} :=
  sInf {κ : Cardinal.{u} | ∃ N : Set (Set X), IsNetwork N ∧ #N = κ}

/-- The supremum of the local characters, with no infinite floor. -/
noncomputable def character (X : Type u) [TopologicalSpace X] : Cardinal.{u} :=
  ⨆ x : X, localCharacter X x

/-- The supremum of the local π-characters, with no infinite floor. -/
noncomputable abbrev piCharacter (X : Type u) [TopologicalSpace X] : Cardinal.{u} :=
  OpenProblems.topPiCharacter X

/-- The supremum of the local pseudocharacters on a T₁ space, with no infinite floor. -/
noncomputable abbrev pseudocharacter (X : Type u) [TopologicalSpace X] : Cardinal.{u} :=
  OpenProblems.topPseudocharacter X

/-- The least bound on sizes of subsets witnessing closure, with no infinite floor. -/
noncomputable abbrev tightness (X : Type u) [TopologicalSpace X] : Cardinal.{u} :=
  OpenProblems.topTightness X

variable (X : Type u) [TopologicalSpace X]

/-- Restoring the infinite floor recovers classical network weight. -/
theorem networkWeight_eq_max : Cardinals.networkWeight X = max ℵ₀ (networkWeight X) := rfl

/-- Restoring the infinite floor recovers classical character. -/
theorem character_eq_max : Cardinals.character X = max ℵ₀ (character X) := rfl

/-- Restoring the infinite floor recovers classical π-character. -/
theorem piCharacter_eq_max : Cardinals.piCharacter X = max ℵ₀ (piCharacter X) := rfl

/-- Restoring the infinite floor recovers classical pseudocharacter. -/
theorem pseudocharacter_eq_max : Cardinals.pseudocharacter X = max ℵ₀ (pseudocharacter X) := rfl

/-- Restoring the infinite floor recovers classical tightness. -/
theorem tightness_eq_max : Cardinals.tightness X = max ℵ₀ (tightness X) := rfl

/-! ## Network weight -/

/-- Every basis is a network. -/
theorem networkWeight_le_weight : networkWeight X ≤ weight X := by
  refine le_csInf ⟨_, _, isTopologicalBasis_opens, rfl⟩ ?_
  rintro κ ⟨B, hB, rfl⟩
  exact csInf_le (OrderBot.bddBelow _)
    ⟨B, fun _ _ hu hx ↦ hB.exists_subset_of_mem_open hx hu, rfl⟩

/-- In an Alexandrov space, replacing each member of a network by its least
open superset produces a basis. -/
theorem isTopologicalBasis_nhdsKer_of_isNetwork [AlexandrovDiscrete X] {N : Set (Set X)}
    (hN : IsNetwork N) : IsTopologicalBasis (nhdsKer '' N) := by
  refine isTopologicalBasis_of_isOpen_of_nhds ?_ ?_
  · rintro _ ⟨n, hn, rfl⟩
    exact isOpen_nhdsKer
  · intro x U hx hU
    obtain ⟨n, hn, hxn, hsub⟩ := hN x U hU hx
    exact ⟨_, mem_image_of_mem _ hn, subset_nhdsKer hxn, nhdsKer_minimal hsub hU⟩

/-- Network weight and weight agree on every Alexandrov space. -/
theorem networkWeight_eq_weight [AlexandrovDiscrete X] : networkWeight X = weight X := by
  refine le_antisymm (networkWeight_le_weight X) ?_
  refine le_csInf ⟨_, {U : Set X | IsOpen U}, fun _ U ho hx ↦ ⟨U, ho, hx, Subset.rfl⟩,
    rfl⟩ ?_
  rintro κ ⟨N, hN, rfl⟩
  refine le_trans (b := #(nhdsKer '' N)) ?_ mk_image_le
  exact csInf_le (OrderBot.bddBelow _) ⟨_, isTopologicalBasis_nhdsKer_of_isNetwork X hN, rfl⟩

/-- In particular, the network weight of a finite T₀ space counts its points. -/
theorem networkWeight_eq_mk [AlexandrovDiscrete X] [T0Space X] : networkWeight X = #X :=
  (networkWeight_eq_weight X).trans (weight_eq_mk X)

/-! ## Local bases -/

/-- A local π-base must refine the whole space, so it has at least one member. -/
theorem one_le_localPiCharacter (x : X) : 1 ≤ localPiCharacter X x := by
  apply Sapirovskii.le_topPiCharacterAt_iff.mpr
  intro B hB
  obtain ⟨b, hb, _⟩ := hB.2 univ isOpen_univ (mem_univ x)
  exact Cardinal.one_le_iff_ne_zero.mpr (mk_set_ne_zero_iff.mpr ⟨b, hb⟩)

/-- Each open neighbourhood basis is also a local π-base. -/
theorem localPiCharacter_le_localCharacter (x : X) :
    localPiCharacter X x ≤ localCharacter X x := by
  obtain ⟨B, ho, hb, hc⟩ := exists_nhds_basis_mk_eq_localCharacter x
  rw [← hc]
  exact Sapirovskii.topPiCharacterAt_le_mk
    ⟨fun b h ↦ ⟨(ho b h).1, ⟨x, (ho b h).2⟩⟩, hb⟩

/-- The least open neighbourhood alone forms a local basis. -/
theorem localCharacter_eq_one [AlexandrovDiscrete X] (x : X) :
    localCharacter X x = 1 := by
  refine le_antisymm ?_ ((one_le_localPiCharacter X x).trans
    (localPiCharacter_le_localCharacter X x))
  refine le_trans (b := #({nhdsKer {x}} : Set (Set X))) ?_ (mk_singleton _).le
  refine localCharacter_le_of_basis ?_ ?_
  · rintro _ rfl
    exact ⟨isOpen_nhdsKer, subset_nhdsKer (mem_singleton x)⟩
  · intro U hU hx
    exact ⟨_, mem_singleton _, nhdsKer_minimal (singleton_subset_iff.mpr hx) hU⟩

/-- The local π-character of any point of an Alexandrov space is one. -/
theorem localPiCharacter_eq_one [AlexandrovDiscrete X] (x : X) :
    localPiCharacter X x = 1 :=
  le_antisymm ((localPiCharacter_le_localCharacter X x).trans_eq (localCharacter_eq_one X x))
    (one_le_localPiCharacter X x)

/-- The character of a nonempty Alexandrov space is one. -/
theorem character_eq_one [AlexandrovDiscrete X] [Nonempty X] : character X = 1 := by
  obtain ⟨x⟩ := ‹Nonempty X›
  exact le_antisymm (ciSup_le' fun y ↦ (localCharacter_eq_one X y).le)
    ((localCharacter_eq_one X x).ge.trans (le_ciSup bddAbove_of_small x))

/-- The π-character of a nonempty Alexandrov space is one. -/
theorem piCharacter_eq_one [AlexandrovDiscrete X] [Nonempty X] : piCharacter X = 1 := by
  obtain ⟨x⟩ := ‹Nonempty X›
  exact le_antisymm (ciSup_le' fun y ↦ (localPiCharacter_eq_one X y).le)
    ((one_le_localPiCharacter X x).trans (le_ciSup bddAbove_of_small x))

/-- The empty space has character zero. -/
theorem character_eq_zero [IsEmpty X] : character X = 0 :=
  bot_unique (ciSup_le' fun x ↦ isEmptyElim x)

/-- The empty space has π-character zero. -/
theorem piCharacter_eq_zero [IsEmpty X] : piCharacter X = 0 :=
  bot_unique (ciSup_le' fun x ↦ isEmptyElim x)

/-! ## Pseudocharacter -/

/-- A point of a nontrivial discrete space needs exactly one open set to isolate it. -/
theorem localPseudocharacter_eq_one [DiscreteTopology X] [Nontrivial X] (x : X) :
    localPseudocharacter X x = 1 := by
  have h : ∃ U : Set (Set X), (∀ u ∈ U, IsOpen u) ∧ ⋂₀ U = {x} ∧ #U = 1 :=
    ⟨{{x}}, fun _ _ ↦ isOpen_discrete _, by simp, mk_singleton _⟩
  refine le_antisymm (csInf_le (OrderBot.bddBelow _) h) (le_csInf ⟨1, h⟩ ?_)
  rintro κ ⟨U, _, hi, rfl⟩
  apply Cardinal.one_le_iff_ne_zero.mpr
  apply mk_set_ne_zero_iff.mpr
  obtain ⟨y, hy⟩ := exists_ne x
  by_contra he
  have hm : y ∈ ⋂₀ U := mem_sInter.mpr fun u hu ↦ (he ⟨u, hu⟩).elim
  rw [hi] at hm
  exact hy hm

/-- In particular, every nontrivial finite T₁ space has pseudocharacter one. -/
theorem pseudocharacter_eq_one [DiscreteTopology X] [Nontrivial X] :
    pseudocharacter X = 1 := by
  obtain ⟨x⟩ := (inferInstance : Nonempty X)
  exact le_antisymm (ciSup_le' fun y ↦ (localPseudocharacter_eq_one X y).le)
    ((localPseudocharacter_eq_one X x).ge.trans (le_ciSup bddAbove_of_small x))

/-- In a space of at most one point the empty family isolates every point. -/
theorem pseudocharacter_eq_zero [Subsingleton X] : pseudocharacter X = 0 := by
  refine bot_unique (ciSup_le' fun x ↦ ?_)
  change localPseudocharacter X x ≤ 0
  refine csInf_le (OrderBot.bddBelow _) ⟨∅, by simp, ?_, by simp⟩
  rw [sInter_empty]
  ext y
  simp [Subsingleton.elim y x]

/-! ## Tightness -/

/-- A point in a closure can be witnessed by a singleton from its least neighbourhood. -/
theorem tightness_eq_one [AlexandrovDiscrete X] [Nonempty X] : tightness X = 1 := by
  have h : ∀ (A : Set X) (x : X), x ∈ closure A → ∃ B ⊆ A, #B ≤ 1 ∧ x ∈ closure B := by
    intro A x hx
    obtain ⟨y, hy, hyA⟩ := mem_closure_iff.mp hx (nhdsKer {x}) isOpen_nhdsKer
      (subset_nhdsKer (mem_singleton x))
    refine ⟨{y}, singleton_subset_iff.mpr hyA, (mk_singleton _).le, ?_⟩
    exact mem_closure_iff.mpr fun U hU hxU ↦
      ⟨y, nhdsKer_minimal (singleton_subset_iff.mpr hxU) hU hy, mem_singleton _⟩
  refine le_antisymm (csInf_le (OrderBot.bddBelow _) h) (le_csInf ⟨1, h⟩ ?_)
  intro κ hκ
  obtain ⟨x⟩ := ‹Nonempty X›
  obtain ⟨B, _, hB, hx⟩ := hκ univ x (subset_closure (mem_univ _))
  exact le_trans (Cardinal.one_le_iff_ne_zero.mpr
    (mk_set_ne_zero_iff.mpr (closure_nonempty_iff.mp ⟨x, hx⟩))) hB

/-- The empty space has tightness zero. -/
theorem tightness_eq_zero [IsEmpty X] : tightness X = 0 := by
  refine bot_unique (csInf_le (OrderBot.bddBelow _) ?_)
  exact fun _ x ↦ isEmptyElim x

end TopologyByExample.Cardinals.Unfloored
