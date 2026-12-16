/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Data.Fin.Basic
public import Mathlib.Order.Filter.Ultrafilter.Cardinality
public import Mathlib.Order.Preorder.Finite
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.Tactic.LinearCombination
public import Mathlib.Topology.AlexandrovDiscrete
public import Mathlib.Topology.Baire.LocallyCompactRegular
public import Mathlib.Topology.Compactification.OnePoint.Basic
public import Mathlib.Topology.Compactness.SigmaCompact
public import Mathlib.Topology.Separation.AlexandrovDiscrete
public import TopologyByExample.Cardinals.Basic
public import TopologyByExample.Cardinals.Inequalities
import TopologyByExample.Crosswalk.AssertDecl
public import TopologyByExample.Operators.ConsolidatedPart01
public import TopologyByExample.Operators.ConsolidatedPart02
public import TopologyByExample.Spaces.CWComplexes.Bundle06
public import TopologyByExample.Spaces.GroupsAndActions.Bundle04
public import TopologyByExample.Spaces.General.Bundle17
public import TopologyByExample.Theorems.SetTheoretic.Bundle01
public import TopologyByExample.Theorems.Sapirovskii.Bundle01
public import TopologyByExample.Theorems.SetTheoretic.Bundle07

/-!
# `TopologyByExample.Cardinals.ConsolidatedPart01`

Consolidated from 20 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Cardinals.Bridges
section _Consolidated_001

/-!
# Cardinal functions and qualitative properties

The countability tests here use the hereditary properties of the space.
For a discrete space the singletons witness the full cellularity and the
whole space witnesses the full extent. Both bounds use the infinite floor.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Cardinal Set TopologicalSpace

namespace TopologyByExample.Cardinals

universe u

variable {X : Type u} [TopologicalSpace X]

/-- Hereditary separability as a countable bound on hereditary density. -/
theorem hereditaryDensity_countable_iff :
    hereditaryDensity X = ℵ₀ ↔ HereditarilySeparableSpace X :=
  hereditaryDensity_eq_aleph0_iff.trans ⟨fun h ↦ ⟨h⟩, fun h ↦ h.out⟩

/-- Hereditary Lindelöfness as a countable bound on the hereditary Lindelöf degree. -/
theorem hereditaryLindelof_countable_iff :
    hereditaryLindelof X = ℵ₀ ↔ HereditarilyLindelofSpace X := by
  rw [hereditaryLindelof_eq_aleph0_iff]
  exact ⟨fun h ↦ ⟨fun s _ ↦ isLindelof_iff_lindelofSpace.mpr (h s)⟩,
    fun _ s ↦ isLindelof_iff_lindelofSpace.mp (HereditarilyLindelofSpace.isLindelof s)⟩

/-- The singletons of a discrete space form a disjoint family of nonempty open sets. -/
theorem card_le_cellularity_of_discrete (X : Type u) [TopologicalSpace X] [DiscreteTopology X] :
    card X ≤ cellularity X := by
  refine max_le (aleph0_le_cellularity X) ?_
  let f : X → Set X := fun x ↦ {x}
  rw [← Cardinal.mk_range_eq f singleton_injective]
  apply mk_le_cellularity
  · rintro _ ⟨x, rfl⟩
    exact ⟨isOpen_discrete _, singleton_nonempty _⟩
  · rintro _ ⟨x, rfl⟩ _ ⟨y, rfl⟩ h
    exact disjoint_singleton.mpr (fun e ↦ h (congrArg f e))

/-- A discrete space is itself closed and discrete. -/
theorem card_le_extent_of_discrete (X : Type u) [TopologicalSpace X] [DiscreteTopology X] :
    card X ≤ extent X := by
  refine max_le (aleph0_le_extent X) ?_
  have hb : BddAbove {κ : Cardinal.{u} | ∃ D : Set X, IsClosed D ∧ DiscreteTopology D ∧ #D = κ} :=
    ⟨#X, by rintro _ ⟨D, _, _, rfl⟩; exact mk_set_le D⟩
  exact (le_csSup hb ⟨univ, isClosed_univ, inferInstance, mk_univ⟩).trans (le_max_right _ _)

/-- Bounding both arguments of the weight join law bounds the weight. -/
theorem weight_le_of_card_character {κ : Cardinal.{u}} (h : card X ≤ κ)
    (hχ : character X ≤ κ) : weight X ≤ κ :=
  (weight_le_max_card_character X).trans (max_le h hχ)

end TopologyByExample.Cardinals

end

end _Consolidated_001

-- Source: TopologyByExample.Cardinals.Finite
section _Consolidated_002

/-!
# Weight, density, π-weight and cellularity of finite spaces

Without an infinite floor these cardinal functions detect two features of a finite
topology. The weight counts distinct least neighbourhoods. The other three count
minimal nonempty open sets. In a finite T₀ space these are the number of points
and the number of isolated points respectively. The formulae include the empty space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set TopologicalSpace Cardinal

namespace TopologyByExample.Cardinals.Unfloored

universe u

/-- The least cardinality of a basis, with no infinite floor. -/
noncomputable abbrev weight (X : Type u) [TopologicalSpace X] : Cardinal.{u} :=
  OpenProblems.topWeight X

/-- The least cardinality of a dense subset, with no infinite floor. -/
noncomputable def density (X : Type u) [TopologicalSpace X] : Cardinal.{u} :=
  sInf {κ : Cardinal.{u} | ∃ D : Set X, Dense D ∧ #D = κ}

/-- The least cardinality of a π-base, with no infinite floor. -/
noncomputable def piWeight (X : Type u) [TopologicalSpace X] : Cardinal.{u} :=
  sInf {κ : Cardinal.{u} | ∃ B : Set (Set X), IsPiBase B ∧ #B = κ}

/-- The supremum of the sizes of cellular families, with no infinite floor. -/
noncomputable abbrev cellularity (X : Type u) [TopologicalSpace X] : Cardinal.{u} :=
  OpenProblems.topCellularity X

variable (X : Type u) [TopologicalSpace X]

/-- Restoring the infinite floor recovers classical weight. -/
theorem weight_eq_max : Cardinals.weight X = max ℵ₀ (weight X) := rfl

/-- Restoring the infinite floor recovers classical density. -/
theorem density_eq_max : Cardinals.density X = max ℵ₀ (density X) := rfl

/-- Restoring the infinite floor recovers classical π-weight. -/
theorem piWeight_eq_max : Cardinals.piWeight X = max ℵ₀ (piWeight X) := rfl

/-- Restoring the infinite floor recovers classical cellularity. -/
theorem cellularity_eq_max : Cardinals.cellularity X = max ℵ₀ (cellularity X) := rfl

/-! ## Least neighbourhoods -/

section Alexandrov

variable [AlexandrovDiscrete X]

/-- The least neighbourhoods of points form a basis in an Alexandrov space. -/
theorem isTopologicalBasis_range_nhdsKer :
    IsTopologicalBasis (range fun x : X ↦ nhdsKer {x}) := by
  refine isTopologicalBasis_of_isOpen_of_nhds ?_ ?_
  · rintro _ ⟨x, rfl⟩
    exact isOpen_nhdsKer
  · intro x U hx hU
    exact ⟨_, ⟨x, rfl⟩, subset_nhdsKer (mem_singleton x),
      nhdsKer_minimal (singleton_subset_iff.2 hx) hU⟩

/-- Every basis contains all least neighbourhoods. -/
theorem range_nhdsKer_subset_basis {B : Set (Set X)} (hB : IsTopologicalBasis B) :
    (range fun x : X ↦ nhdsKer {x}) ⊆ B := by
  rintro _ ⟨x, rfl⟩
  obtain ⟨V, hV, hxV, hsub⟩ := hB.exists_subset_of_mem_open
    (subset_nhdsKer (mem_singleton x)) isOpen_nhdsKer
  change nhdsKer {x} ∈ B
  exact hsub.antisymm (nhdsKer_minimal (singleton_subset_iff.2 hxV) (hB.isOpen hV)) ▸ hV

/-- Weight counts the distinct least neighbourhoods in an Alexandrov space. -/
theorem weight_eq_mk_range_nhdsKer : weight X = #(range fun x : X ↦ nhdsKer {x}) := by
  have hB := isTopologicalBasis_range_nhdsKer X
  apply le_antisymm
  · exact csInf_le (OrderBot.bddBelow _) ⟨_, hB, rfl⟩
  · refine le_csInf ⟨_, _, hB, rfl⟩ ?_
    rintro κ ⟨B, h, rfl⟩
    exact mk_le_mk_of_subset (range_nhdsKer_subset_basis X h)

/-- In particular, the weight of a finite T₀ space counts its points. -/
theorem weight_eq_mk [T0Space X] : weight X = #X := by
  rw [weight_eq_mk_range_nhdsKer]
  apply mk_range_eq
  intro x y h
  apply nhds_injective
  rw [← principal_nhdsKer_singleton, ← principal_nhdsKer_singleton]
  exact congrArg Filter.principal h

end Alexandrov

/-! ## Cardinal inequalities without the infinite floor -/

/-- Every dense set meets each member of a cellular family in a different point. -/
theorem cellularity_le_density : cellularity X ≤ density X := by
  refine le_csInf ⟨_, univ, dense_univ, rfl⟩ ?_
  rintro κ ⟨D, hD, rfl⟩
  refine csSup_le ⟨0, ∅, by simp, by simp, by simp⟩ ?_
  rintro μ ⟨U, hU, hdisj, rfl⟩
  have hmeet (u : U) : ∃ d : D, d.val ∈ u.val := by
    obtain ⟨x, hx, hxD⟩ := hD.inter_open_nonempty u.val (hU u u.property).1 (hU u u.property).2
    exact ⟨⟨x, hxD⟩, hx⟩
  choose f hf using hmeet
  apply mk_le_of_injective (f := f)
  intro u v huv
  apply Subtype.ext
  by_contra hne
  have hv : (f u).val ∈ v.val := huv.symm ▸ hf v
  exact disjoint_left.mp (hdisj u.property v.property hne) (hf u) hv

/-- Choosing one point in each member of a π-base gives a dense set. -/
theorem density_le_piWeight : density X ≤ piWeight X := by
  let B := {U : Set X | IsOpen U ∧ U.Nonempty}
  have hB : IsPiBase B := ⟨fun _ h ↦ h, fun U hU hne ↦ ⟨U, ⟨hU, hne⟩, Subset.rfl⟩⟩
  refine le_csInf ⟨_, B, hB, rfl⟩ ?_
  rintro κ ⟨A, hA, rfl⟩
  choose f hf using fun a : A ↦ (hA.1 a a.property).2
  refine le_trans ?_ (mk_range_le (f := f))
  refine csInf_le (OrderBot.bddBelow _) ⟨range f, dense_iff_inter_open.2 ?_, rfl⟩
  intro U hU hne
  obtain ⟨a, ha, haU⟩ := hA.2 U hU hne
  exact ⟨_, haU (hf ⟨a, ha⟩), mem_range_self _⟩

/-! ## Minimal nonempty open sets -/

/-- The collection of minimal nonempty open subsets of a space. -/
def minimalOpens : Set (Set X) := {U | Minimal (fun V : Set X ↦ IsOpen V ∧ V.Nonempty) U}

/-- Two distinct minimal nonempty open sets have empty intersection. -/
theorem pairwiseDisjoint_minimalOpens : (minimalOpens X).PairwiseDisjoint id := by
  intro U hU V hV hne
  simp only [minimalOpens, mem_ofPred_eq] at hU hV
  apply disjoint_left.2
  intro x hx hy
  have h : IsOpen (U ∩ V) ∧ (U ∩ V).Nonempty := ⟨hU.1.1.inter hV.1.1, x, hx, hy⟩
  exact hne ((hU.eq_of_ge h inter_subset_left).trans (hV.eq_of_le h inter_subset_right))

/-- The number of minimal nonempty open sets is a lower bound for cellularity. -/
theorem mk_minimalOpens_le_cellularity : #(minimalOpens X) ≤ cellularity X := by
  refine le_csSup ⟨#(Set X), ?_⟩
    ⟨minimalOpens X, fun _ h ↦ h.1, pairwiseDisjoint_minimalOpens X, rfl⟩
  rintro κ ⟨U, -, -, rfl⟩
  exact mk_set_le U

/-- In a finite space every nonempty open set contains a minimal one. -/
theorem isPiBase_minimalOpens [Finite X] : IsPiBase (minimalOpens X) := by
  refine ⟨fun _ h ↦ h.1, ?_⟩
  intro U hU hne
  obtain ⟨V, hsub, hmin⟩ := Finite.exists_le_minimal
    (p := fun V : Set X ↦ IsOpen V ∧ V.Nonempty) (a := U) ⟨hU, hne⟩
  exact ⟨V, hmin, hsub⟩

/-- The unfloored π-weight of a finite space counts the minimal nonempty opens. -/
theorem piWeight_eq_mk_minimalOpens [Finite X] : piWeight X = #(minimalOpens X) :=
  le_antisymm (csInf_le (OrderBot.bddBelow _) ⟨_, isPiBase_minimalOpens X, rfl⟩)
    ((mk_minimalOpens_le_cellularity X).trans
      ((cellularity_le_density X).trans (density_le_piWeight X)))

/-- The unfloored density of a finite space counts the minimal nonempty opens. -/
theorem density_eq_mk_minimalOpens [Finite X] : density X = #(minimalOpens X) :=
  le_antisymm ((density_le_piWeight X).trans_eq (piWeight_eq_mk_minimalOpens X))
    ((mk_minimalOpens_le_cellularity X).trans (cellularity_le_density X))

/-- The unfloored cellularity of a finite space counts the minimal nonempty opens. -/
theorem cellularity_eq_mk_minimalOpens [Finite X] : cellularity X = #(minimalOpens X) :=
  le_antisymm ((cellularity_le_density X).trans_eq (density_eq_mk_minimalOpens X))
    (mk_minimalOpens_le_cellularity X)

/-- In a T₀ space minimal nonempty open sets correspond to isolated points. -/
theorem mk_minimalOpens_eq_mk_isolated [T0Space X] :
    #(minimalOpens X) = #{x : X | IsOpen ({x} : Set X)} := by
  have h : minimalOpens X = (fun x : X ↦ ({x} : Set X)) '' {x | IsOpen ({x} : Set X)} := by
    ext U
    constructor
    · intro hU
      simp only [minimalOpens, mem_ofPred_eq] at hU
      obtain ⟨x, rfl⟩ := minimal_nonempty_open_eq_singleton hU.1.1 hU.1.2
        (fun _ hsub hne ho ↦ hU.eq_of_le ⟨ho, hne⟩ hsub)
      exact ⟨x, hU.1.1, rfl⟩
    · rintro ⟨x, hx, rfl⟩
      refine ⟨⟨hx, singleton_nonempty x⟩, ?_⟩
      rintro V ⟨_, y, hy⟩ hsub
      exact singleton_subset_iff.2 ((mem_singleton_iff.1 (hsub hy)) ▸ hy)
  rw [h, mk_image_eq singleton_injective]

/-- The unfloored density of a finite T₀ space is its number of isolated points. -/
theorem density_eq_mk_isolated [Finite X] [T0Space X] :
    density X = #{x : X | IsOpen ({x} : Set X)} :=
  (density_eq_mk_minimalOpens X).trans (mk_minimalOpens_eq_mk_isolated X)

end TopologyByExample.Cardinals.Unfloored

end

end _Consolidated_002

-- Source: TopologyByExample.Cardinals.FiniteBases
section _Consolidated_003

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

end

end _Consolidated_003

-- Source: TopologyByExample.Cardinals.FiniteLindelof
section _Consolidated_004

/-!
# The Lindelöf degree of a finite space

In a finite space the inclusion-maximal least neighbourhoods form an irredundant
open cover refining every open cover. Their number is the unfloored Lindelöf degree.
Under T₀ this is exactly the number of closed points.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set
open Cardinal hiding univ

namespace TopologyByExample.Cardinals.Unfloored

universe u

/-- The least cardinal bounding the size of subcovers, with no infinite floor. -/
noncomputable abbrev lindelofDegree (X : Type u) [TopologicalSpace X] : Cardinal.{u} :=
  OpenProblems.topLindelofDegree X

variable (X : Type u) [TopologicalSpace X]

/-- Restoring the infinite floor recovers the classical Lindelöf degree. -/
theorem lindelofDegree_eq_max :
    Cardinals.lindelofDegree X = max ℵ₀ (lindelofDegree X) := rfl

/-- The inclusion-maximal members of the collection of singleton neighbourhood kernels. -/
def maximalKernels : Set (Set X) :=
  {V | Maximal (· ∈ range fun x : X ↦ nhdsKer {x}) V}

/-- In a finite space every point belongs to some maximal kernel. -/
theorem sUnion_maximalKernels [Finite X] : ⋃₀ maximalKernels X = univ := by
  refine sUnion_eq_univ_iff.2 fun x ↦ ?_
  obtain ⟨V, hsub, hV⟩ := Finite.exists_le_maximal
    (p := (· ∈ range fun y : X ↦ nhdsKer {y})) (a := nhdsKer {x}) ⟨x, rfl⟩
  exact ⟨V, hV, hsub (subset_nhdsKer (mem_singleton x))⟩

/-- Given any open cover, each maximal kernel lies in one member of the cover. -/
theorem exists_superset_of_mem_maximalKernels {U : Set (Set X)}
    (ho : ∀ W ∈ U, IsOpen W) (hc : ⋃₀ U = univ) {V : Set X} (hV : V ∈ maximalKernels X) :
    ∃ W ∈ U, V ⊆ W := by
  obtain ⟨x, rfl⟩ := hV.1
  obtain ⟨W, hW, hx⟩ := sUnion_eq_univ_iff.mp hc x
  exact ⟨W, hW, nhdsKer_minimal (singleton_subset_iff.2 hx) (ho W hW)⟩

/-- A subcover of the maximal kernels contains every maximal kernel. -/
theorem maximalKernels_irredundant [AlexandrovDiscrete X] {U : Set (Set X)}
    (hU : U ⊆ maximalKernels X) (hc : ⋃₀ U = univ) : U = maximalKernels X := by
  have ho (W) (hW : W ∈ U) : IsOpen W := by
    obtain ⟨x, rfl⟩ := (hU hW).1
    exact isOpen_nhdsKer
  apply hU.antisymm
  intro V hV
  obtain ⟨W, hW, hsub⟩ := exists_superset_of_mem_maximalKernels X ho hc hV
  exact (hsub.antisymm (hV.2 (hU hW).1 hsub)).symm ▸ hW

/-- In a finite space the unfloored Lindelöf degree counts the maximal kernels. -/
theorem lindelofDegree_eq_mk_maximalKernels [Finite X] :
    lindelofDegree X = #(maximalKernels X) := by
  apply le_antisymm
  · refine csInf_le (OrderBot.bddBelow _) ?_
    intro U ho hc
    choose f hf hsub using fun V : maximalKernels X ↦
      exists_superset_of_mem_maximalKernels X ho hc V.property
    refine ⟨range f, range_subset_iff.2 hf, mk_range_le, sUnion_eq_univ_iff.2 ?_⟩
    intro x
    obtain ⟨V, hV, hx⟩ := sUnion_eq_univ_iff.mp (sUnion_maximalKernels X) x
    exact ⟨_, mem_range_self ⟨V, hV⟩, hsub ⟨V, hV⟩ hx⟩
  · refine le_csInf ⟨#(Set X), fun U _ hc ↦ ⟨U, Subset.rfl, mk_set_le U, hc⟩⟩ ?_
    intro κ hκ
    have ho (V) (hV : V ∈ maximalKernels X) : IsOpen V := by
      obtain ⟨x, rfl⟩ := hV.1
      exact isOpen_nhdsKer
    obtain ⟨U, hU, hle, hc⟩ := hκ _ ho (sUnion_maximalKernels X)
    exact maximalKernels_irredundant X hU hc ▸ hle

/-- In a T₀ space a singleton kernel is maximal exactly at a closed point. -/
theorem nhdsKer_mem_maximalKernels_iff [T0Space X] (x : X) :
    nhdsKer {x} ∈ maximalKernels X ↔ IsClosed ({x} : Set X) := by
  rw [← closure_subset_iff_isClosed]
  constructor
  · intro hx y hy
    have hxy := specializes_iff_mem_closure.2 hy
    have hsub := hx.2 (show nhdsKer {y} ∈ range (fun z : X ↦ nhdsKer {z}) from ⟨y, rfl⟩)
      (specializes_iff_nhdsKer_subset.1 hxy)
    exact mem_singleton_iff.2 (((specializes_iff_nhdsKer_subset.2 hsub).antisymm hxy).eq)
  · intro hx
    refine ⟨⟨x, rfl⟩, ?_⟩
    rintro _ ⟨y, rfl⟩ hsub
    have hxy : x ⤳ y := specializes_iff_nhdsKer_subset.2 hsub
    obtain rfl := mem_singleton_iff.1 (hx (specializes_iff_mem_closure.1 hxy))
    exact le_rfl

/-- In a finite T₀ space the unfloored Lindelöf degree counts the closed points. -/
theorem lindelofDegree_eq_mk_closed [Finite X] [T0Space X] :
    lindelofDegree X = #{x : X | IsClosed ({x} : Set X)} := by
  have h : maximalKernels X = (fun x : X ↦ nhdsKer {x}) '' {x | IsClosed ({x} : Set X)} := by
    ext V
    constructor
    · intro hV
      obtain ⟨x, rfl⟩ := hV.1
      exact ⟨x, (nhdsKer_mem_maximalKernels_iff X x).1 hV, rfl⟩
    · rintro ⟨x, hx, rfl⟩
      exact (nhdsKer_mem_maximalKernels_iff X x).2 hx
  rw [lindelofDegree_eq_mk_maximalKernels, h]
  apply mk_image_eq
  intro x y hxy
  apply nhds_injective
  rw [← principal_nhdsKer_singleton, ← principal_nhdsKer_singleton]
  exact congrArg Filter.principal hxy

end TopologyByExample.Cardinals.Unfloored

end

end _Consolidated_004

-- Source: TopologyByExample.Cardinals.FiniteProfileGrid
section _Consolidated_005

/-!
# A weighted antichain bound on the cube of three-element chains

Give the three ranks weights 3, 6 and 4, and each vertex the product of the
coordinate weights. The middle level weighs 648. An integer flow runs up the
edges, saturating the weight leaving each vertex below the middle and entering
each vertex above it. Consequently any antichain weighs at most 648.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.Cardinals.Unfloored.SignRanks

/-- Half the sum over the three levels of the space of nonzero sign triples,
for a function constant on each level. -/
def weigh (f : Fin 3 → ℕ) : ℕ := 3 * f 0 + 6 * f 1 + 4 * f 2

set_option maxHeartbeats 2000000 in
-- Normalizing the 52 weighted inequalities together exceeds the default limit.
/-- The value of `p` records whether a vertex lies above a member of the
antichain. Its increase pays for the weight of any vertex in the antichain. -/
theorem grid (a p : Fin 3 → Fin 3 → Fin 3 → ℕ)
    (start : ∀ i j k, a i j k ≤ p i j k)
    (finish : ∀ i j k, p i j k ≤ 1)
    (step0 : ∀ i j k x, i < x → p i j k + a x j k ≤ p x j k)
    (step1 : ∀ i j k y, j < y → p i j k + a i y k ≤ p i y k)
    (step2 : ∀ i j k z, k < z → p i j k + a i j z ≤ p i j z) :
    weigh (fun i ↦ weigh (fun j ↦ weigh (a i j))) ≤ 648 := by
  unfold weigh
  linear_combination
    27 * step2 0 0 0 1 (by decide) +
    36 * step2 0 0 1 2 (by decide) +
    18 * step1 0 0 1 1 (by decide) +
    54 * step2 0 1 0 1 (by decide) +
    54 * step2 1 0 0 1 (by decide) +
    36 * step1 0 0 2 1 (by decide) +
    36 * step2 0 1 1 2 (by decide) +
    72 * step1 0 1 1 2 (by decide) +
    36 * step0 0 2 0 1 (by decide) +
    72 * step2 1 0 1 2 (by decide) +
    36 * step1 1 0 1 1 (by decide) +
    108 * step2 1 1 0 1 (by decide) +
    36 * step2 2 0 0 1 (by decide) +
    48 * step1 0 1 2 2 (by decide) +
    24 * step0 0 1 2 1 (by decide) +
    72 * step0 0 2 1 1 (by decide) +
    72 * step1 1 0 2 1 (by decide) +
    48 * step2 1 1 1 2 (by decide) +
    72 * step1 1 1 1 2 (by decide) +
    96 * step0 1 1 1 2 (by decide) +
    48 * step0 1 2 0 2 (by decide) +
    48 * step2 2 0 1 2 (by decide) +
    24 * step1 2 0 1 1 (by decide) +
    24 * step2 2 1 0 1 (by decide) +
    48 * step0 0 2 2 1 (by decide) +
    48 * step1 1 1 2 2 (by decide) +
    96 * step0 1 1 2 2 (by decide) +
    96 * step0 1 2 1 2 (by decide) +
    64 * step0 1 2 2 2 (by decide) +
    27 * start 0 0 0 +
    27 * start 0 0 1 +
    54 * start 0 1 0 +
    36 * start 0 1 1 +
    36 * start 0 2 0 +
    54 * start 1 0 0 +
    54 * start 1 0 1 +
    108 * start 1 1 0 +
    72 * start 1 1 1 +
    36 * start 1 2 0 +
    24 * finish 1 2 0 +
    48 * finish 1 2 1 +
    32 * finish 1 2 2 +
    36 * start 2 0 0 +
    36 * start 2 0 1 +
    48 * finish 2 0 2 +
    72 * start 2 1 0 +
    48 * finish 2 1 0 +
    144 * finish 2 1 1 +
    96 * finish 2 1 2 +
    48 * finish 2 2 0 +
    96 * finish 2 2 1 +
    64 * finish 2 2 2

end TopologyByExample.Cardinals.Unfloored.SignRanks

end

end _Consolidated_005

-- Source: TopologyByExample.Cardinals.LargePowerMarked
section _Consolidated_006

/-!
# Finite subsets of a cube with marked vertices

A point consists of a finite set of vertices of a binary cube and a subset of
these vertices singled out by marks. A basic neighbourhood fixes the image of
the entire finite set on finitely many coordinates, and fixes the presence or
absence of a mark at each of finitely many vertices. These tests commute with
unions of pairs, making that operation continuous.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set

namespace TopologyByExample.Cardinals.MarkedCube

/-- A finite set of vertices with some vertices marked. -/
@[ext]
structure Point (I : Type) where
  /-- The finite set of vertices. -/
  support : Finset (I → Bool)
  /-- The marked vertices. -/
  marks : Finset (I → Bool)
  /-- Every marked vertex is present. -/
  sub : marks ⊆ support

variable {I : Type}

/-- Restrict a vertex to finitely many coordinates. -/
def restrict (t : Finset I) (x : I → Bool) : (↥t → Bool) := fun i ↦ x i.val

open Classical in
/-- The image of a finite set of vertices on a finite set of coordinates. -/
def trace (t : Finset I) (S : Finset (I → Bool)) := S.image (restrict t)

/-- All points matching the prescribed support projection and marking tests. -/
def basic (p : Point I) (t : Finset I) (F : Finset (I → Bool)) :=
  {q : Point I | trace t p.support = trace t q.support ∧
    ∀ x ∈ F, x ∈ p.marks ↔ x ∈ q.marks}

theorem mem_basic (p : Point I) (t : Finset I) (F : Finset (I → Bool)) : p ∈ basic p t F :=
  ⟨rfl, fun _ _ ↦ Iff.rfl⟩

private theorem trace_mono {S T : Finset (I → Bool)} {t u : Finset I} (ht : t ⊆ u)
    (h : trace u S = trace u T) : trace t S = trace t T := by
  classical
  let f : (↥u → Bool) → (↥t → Bool) := fun a i ↦ a ⟨i.val, ht i.property⟩
  have hh := congrArg (Finset.image f) h
  simp only [trace, Finset.image_image] at hh
  exact hh

theorem basic_mono {p : Point I} {t u : Finset I} {F G : Finset (I → Bool)}
    (ht : t ⊆ u) (hF : F ⊆ G) : basic p u G ⊆ basic p t F :=
  fun _ h ↦ ⟨trace_mono ht h.1, fun x hx ↦ h.2 x (hF hx)⟩

instance : TopologicalSpace (Point I) where
  IsOpen U := ∀ p ∈ U, ∃ t F, basic p t F ⊆ U
  isOpen_univ _ _ := ⟨∅, ∅, subset_univ _⟩
  isOpen_inter _ _ h₁ h₂ p hp := by
    classical
    obtain ⟨t, F, h⟩ := h₁ p hp.1
    obtain ⟨u, G, k⟩ := h₂ p hp.2
    exact ⟨t ∪ u, F ∪ G, fun _ hx ↦
      ⟨h (basic_mono Finset.subset_union_left Finset.subset_union_left hx),
        k (basic_mono Finset.subset_union_right Finset.subset_union_right hx)⟩⟩
  isOpen_sUnion S hS p hp := by
    obtain ⟨U, hU, hpU⟩ := mem_sUnion.mp hp
    obtain ⟨t, F, h⟩ := hS U hU p hpU
    exact ⟨t, F, h.trans (subset_sUnion_of_mem hU)⟩

theorem isOpen_iff {U : Set (Point I)} :
    IsOpen U ↔ ∀ p ∈ U, ∃ t F, basic p t F ⊆ U := Iff.rfl

theorem isOpen_basic (p : Point I) (t : Finset I) (F : Finset (I → Bool)) :
    IsOpen (basic p t F) := by
  refine isOpen_iff.mpr fun q hq ↦ ⟨t, F, fun r hr ↦ ?_⟩
  exact ⟨hq.1.trans hr.1, fun x hx ↦ (hq.2 x hx).trans (hr.2 x hx)⟩

open Classical in
/-- Unite the supports and the markings separately. -/
def join (p q : Point I) : Point I :=
  ⟨p.support ∪ q.support, p.marks ∪ q.marks, Finset.union_subset_union p.sub q.sub⟩

open Classical in
@[simp] theorem join_support (p q : Point I) : (join p q).support = p.support ∪ q.support :=
  rfl

open Classical in
@[simp] theorem join_marks (p q : Point I) : (join p q).marks = p.marks ∪ q.marks :=
  rfl

/-- The union of marked pairs varies continuously with both arguments. -/
theorem continuous_join : Continuous (fun x : Point I × Point I ↦ join x.1 x.2) := by
  classical
  refine continuous_def.mpr fun U hU ↦ isOpen_iff_forall_mem_open.mpr ?_
  rintro ⟨p, q⟩ hpq
  obtain ⟨t, F, h⟩ := isOpen_iff.mp hU (join p q) hpq
  refine ⟨basic p t F ×ˢ basic q t F, ?_, (isOpen_basic p t F).prod (isOpen_basic q t F),
    mem_basic .., mem_basic ..⟩
  rintro ⟨a, b⟩ ⟨ha, hb⟩
  apply h
  refine ⟨?_, fun x hx ↦ ?_⟩
  · simp only [join_support, trace, Finset.image_union]
    exact congrArg₂ (· ∪ ·) ha.1 hb.1
  · simp only [join_marks, Finset.mem_union]
    exact or_congr (ha.2 x hx) (hb.2 x hx)

assert_standard_axioms continuous_join

end TopologyByExample.Cardinals.MarkedCube

end

end _Consolidated_006

-- Source: TopologyByExample.Cardinals.LargePowerMarkedCompact
section _Consolidated_007

/-!
# Compact layers of marked finite subsets

The points with singleton support form a compact subspace. Open sets covering
the unmarked points yield a cover of the binary cube by cylinders. A finite
selection of these covers all but finitely many of the marked points as well.
Continuity of union now gives a countable compact cover of the whole space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Cardinal

namespace TopologyByExample.Cardinals.MarkedCube

variable {I : Type}

private def plain (x : I → Bool) : Point I := ⟨{x}, ∅, Finset.empty_subset _⟩

private def flagged (x : I → Bool) : Point I := ⟨{x}, {x}, Finset.Subset.refl _⟩

private def singles (I : Type) : Set (Point I) := range plain ∪ range flagged

private theorem isCompact_singles (I : Type) : IsCompact (singles I) := by
  classical
  refine isCompact_iff_finite_subcover.mpr ?_
  intro ι U hU hcov
  have hplain (x : I → Bool) : ∃ i, plain x ∈ U i :=
    mem_iUnion.mp (hcov (Or.inl (mem_range_self x)))
  have hflag (x : I → Bool) : ∃ i, flagged x ∈ U i :=
    mem_iUnion.mp (hcov (Or.inr (mem_range_self x)))
  choose u hu using hplain
  choose v hv using hflag
  choose t F htest using fun x ↦ isOpen_iff.mp (hU (u x)) (plain x) (hu x)
  let C (x : I → Bool) := {y | restrict (t x) x = restrict (t x) y}
  have hopen (x : I → Bool) : IsOpen (C x) := by
    have hc : Continuous (restrict (t x)) := continuous_pi fun i ↦ continuous_apply i.val
    have heq : C x = restrict (t x) ⁻¹' {restrict (t x) x} := by
      ext y
      simp [C, eq_comm]
    rw [heq]
    exact (isOpen_discrete _).preimage hc
  have hcover : (univ : Set (I → Bool)) ⊆ ⋃ x, C x := fun y _ ↦ mem_iUnion.mpr ⟨y, rfl⟩
  obtain ⟨A, hA⟩ := isCompact_univ.elim_finite_subcover C hopen hcover
  let B := A.biUnion F
  refine ⟨A.image u ∪ B.image v, ?_⟩
  rintro _ (⟨y, rfl⟩ | ⟨y, rfl⟩)
  · obtain ⟨x, hx, hxy⟩ := mem_iUnion₂.mp (hA (mem_univ y))
    refine mem_iUnion₂.mpr ⟨u x, Finset.mem_union_left _ (Finset.mem_image_of_mem u hx),
      htest x ?_⟩
    exact ⟨by simpa [plain, trace] using (show restrict (t x) x = restrict (t x) y from hxy),
      fun _ _ ↦ Iff.rfl⟩
  · by_cases hy : y ∈ B
    · exact mem_iUnion₂.mpr ⟨v y, Finset.mem_union_right _ (Finset.mem_image_of_mem v hy), hv y⟩
    obtain ⟨x, hx, hxy⟩ := mem_iUnion₂.mp (hA (mem_univ y))
    refine mem_iUnion₂.mpr ⟨u x, Finset.mem_union_left _ (Finset.mem_image_of_mem u hx),
      htest x ?_⟩
    refine ⟨by simpa [plain, flagged, trace] using
      (show restrict (t x) x = restrict (t x) y from hxy), fun z hz ↦ ?_⟩
    have hne : z ≠ y := fun h ↦ hy (Finset.mem_biUnion.mpr ⟨x, hx, h ▸ hz⟩)
    simp [plain, flagged, hne]

private def stages (I : Type) : ℕ → Set (Point I)
  | 0 => {⟨∅, ∅, Finset.empty_subset _⟩}
  | n + 1 => (fun p : Point I × Point I ↦ join p.1 p.2) '' (stages I n ×ˢ singles I)

private theorem isCompact_stages (I : Type) (n : ℕ) : IsCompact (stages I n) := by
  induction n with
  | zero => exact isCompact_singleton
  | succ n ih => exact (ih.prod (isCompact_singles I)).image continuous_join

private theorem mem_stages (S R : Finset (I → Bool)) (h : R ⊆ S) :
    ∃ n, (⟨S, R, h⟩ : Point I) ∈ stages I n := by
  classical
  induction S using Finset.induction_on generalizing R with
  | empty =>
    obtain rfl := Finset.subset_empty.mp h
    exact ⟨0, rfl⟩
  | @insert x S hx ih =>
    have hsub : R.erase x ⊆ S := by
      intro y hy
      obtain ⟨hne, hyR⟩ := Finset.mem_erase.mp hy
      exact (Finset.mem_insert.mp (h hyR)).resolve_left hne
    obtain ⟨n, hn⟩ := ih (R.erase x) hsub
    let p : Point I := ⟨S, R.erase x, hsub⟩
    by_cases hR : x ∈ R
    · refine ⟨n + 1, (p, flagged x), ⟨hn, Or.inr (mem_range_self x)⟩, ?_⟩
      apply Point.ext <;> simp [p, flagged, Finset.insert_erase hR]
    · refine ⟨n + 1, (p, plain x), ⟨hn, Or.inl (mem_range_self x)⟩, ?_⟩
      apply Point.ext <;> simp [p, plain, Finset.erase_eq_of_notMem hR]

/-- Each point is a finite union of marked or unmarked singletons. -/
theorem sigmaCompactSpace (I : Type) : SigmaCompactSpace (Point I) := by
  refine ⟨⟨stages I, isCompact_stages I, eq_univ_of_forall ?_⟩⟩
  rintro ⟨S, R, h⟩
  exact mem_iUnion.mpr (mem_stages S R h)

/-- The space of marked finite sets is Lindelöf. -/
theorem lindelof_eq (I : Type) : lindelofDegree (Point I) = ℵ₀ := by
  let _ := sigmaCompactSpace I
  exact lindelofDegree_eq_aleph0_iff.mpr inferInstance

assert_standard_axioms lindelof_eq

end TopologyByExample.Cardinals.MarkedCube

end

end _Consolidated_007

-- Source: TopologyByExample.Cardinals.LargePowerPeakMeagre
section _Consolidated_008

/-!
# Well-ordered families of eventually increasing words

A continuous map from a second-countable space into the product of
countably many one-point compactifications of a discrete alphabet
cannot visit a well-ordered scale on a nonmeagre set, provided the
individual fibers over scale points have empty interior.

For a nonmeagre family of preimages, take a countable dense sample.
If each initial segment is meagre, then above any prescribed member
there are nonmeagrely many later ones. These are covered by countably
many closed sets of points whose words dominate the prescribed word
beyond a fixed coordinate, with infinity allowed. One such closed
set must contain a sample point in its interior. Thus the sample is
cofinal and the whole family is meagre, a contradiction.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Cardinals

open Set Function TopologicalSpace

namespace ScaleCone

variable {I L : Type} [LinearOrder I] [LinearOrder L]

/-- A family strictly increasing under eventual domination. -/
def Increasing (b : L → ℕ → I) : Prop :=
  ∀ ⦃α β : L⦄, α < β → ∃ n : ℕ, ∀ k ≥ n, b α k < b β k

/-- Discrete letters with one point added at infinity. -/
abbrev Word (I : Type) := ℕ → OnePoint I

/-- Read an ordinary word as a word in the extended alphabet. -/
def plain (a : ℕ → I) : Word I := fun k => a k

theorem Increasing.injective {b : L → ℕ → I} (hb : Increasing b) :
    Injective (fun α => plain (b α)) := by
  intro α β he
  have hle : ∀ ⦃γ δ⦄, plain (b γ) = plain (b δ) → δ ≤ γ := by
    intro γ δ h
    by_contra! hlt
    obtain ⟨k, hk⟩ := hb hlt
    exact (hk k le_rfl).ne (OnePoint.coe_injective (congrFun h k))
  exact le_antisymm (hle he.symm) (hle he)

variable [TopologicalSpace I] [DiscreteTopology I]

omit [LinearOrder I] in
theorem isOpen_letter (i : I) : IsOpen ({(i : OnePoint I)} : Set (OnePoint I)) := by
  simpa using (OnePoint.isOpenMap_coe (X := I) _ (isOpen_discrete ({i} : Set I)))

variable {T : Type} [TopologicalSpace T]

/-- Beyond n, every finite letter must be strictly larger than the corresponding
letter of a. This condition is closed. -/
private def dominates (f : T → Word I) (a : ℕ → I) (n : ℕ) : Set T :=
  ⋂ k ≥ n, ⋂ i : I, ⋂ (_ : i ≤ a k), {x : T | f x k ≠ i}

private theorem closed_dominates {f : T → Word I} (hf : Continuous f) (a : ℕ → I) (n : ℕ) :
    IsClosed (dominates f a n) := by
  refine isClosed_iInter fun k => isClosed_iInter fun _ =>
    isClosed_iInter fun i => isClosed_iInter fun _ => ?_
  exact ((isOpen_letter i).preimage ((continuous_apply k).comp hf)).isClosed_compl

omit [TopologicalSpace I] [DiscreteTopology I] [TopologicalSpace T] in
private theorem mem_dominates {f : T → Word I} {x : T} {a d : ℕ → I}
    (hx : f x = plain d) {n : ℕ} :
    x ∈ dominates f a n ↔ ∀ k ≥ n, a k < d k := by
  simp only [dominates, mem_iInter, mem_ofPred, hx, plain, ne_eq, OnePoint.coe_eq_coe]
  constructor
  · intro h k hk
    exact lt_of_not_ge fun hle => h k hk (d k) hle rfl
  · rintro h k hk i hi rfl
    exact (h k hk).not_ge hi

omit [TopologicalSpace I] [DiscreteTopology I] [TopologicalSpace T] in
private theorem Increasing.lt_of_mem {b : L → ℕ → I} (hb : Increasing b)
    {f : T → Word I} {x : T} {α β : L} (hx : f x = plain (b β))
    {n : ℕ} (hd : x ∈ dominates f (b α) n) : α < β := by
  have h := (mem_dominates hx).mp hd
  rcases lt_trichotomy α β with hl | rfl | hg
  · exact hl
  · exact (lt_irrefl _ (h n le_rfl)).elim
  obtain ⟨m, hm⟩ := hb hg
  exact False.elim <| (h (max m n) (le_max_right _ _)).not_ge (hm _ (le_max_left _ _)).le

private theorem meagre_of_initial_segments [SecondCountableTopology T]
    {b : L → ℕ → I} (hb : Increasing b) {f : T → Word I} (hf : Continuous f)
    (S : Set L) (hS : ∀ α ∈ S, IsMeagre {x : T | ∃ β ∈ S, β ≤ α ∧ f x = plain (b β)}) :
    IsMeagre {x : T | ∃ α ∈ S, f x = plain (b α)} := by
  let A := {x : T | ∃ α ∈ S, f x = plain (b α)}
  obtain ⟨D, hDc, hDA, hAD⟩ := exists_countable_dense_subset A
  have hindex (y : D) : ∃ α ∈ S, f y.val = plain (b α) := hDA y.property
  choose a ha he using hindex
  have : Countable D := hDc
  by_contra hn
  apply hn
  refine (isMeagre_iUnion (fun y : D => hS (a y) (ha y))).mono ?_
  rintro x ⟨α, hα, hx⟩
  have hit : ∃ n, ∃ y ∈ A, y ∈ interior (dominates f (b α) n) := by
    by_contra! hmiss
    apply hn
    have hfront (n : ℕ) : IsMeagre (frontier (dominates f (b α) n)) :=
      IsNowhereDense.isMeagre
        (isClosed_frontier.isNowhereDense_iff.mpr
          (interior_frontier (closed_dominates hf (b α) n)))
    refine ((hS α hα).union (isMeagre_iUnion hfront)).mono ?_
    rintro y ⟨β, hβ, hy⟩
    rcases le_or_gt β α with h | h
    · exact Or.inl ⟨β, hβ, h, hy⟩
    obtain ⟨n, hk⟩ := hb h
    refine Or.inr (mem_iUnion.mpr ⟨n, ?_⟩)
    rw [(closed_dominates hf (b α) n).frontier_eq]
    exact ⟨(mem_dominates hy).mpr hk, hmiss n y ⟨β, hβ, hy⟩⟩
  obtain ⟨n, y, hy, hyi⟩ := hit
  obtain ⟨z, hz, hzD⟩ := mem_closure_iff.mp (hAD hy) _ isOpen_interior hyi
  let w : D := ⟨z, hzD⟩
  exact mem_iUnion.mpr ⟨w, α, hα, (hb.lt_of_mem (he w) (interior_subset hz)).le, hx⟩

/-- Under the empty-interior condition on individual fibers,
the entire preimage of the scale is meagre. -/
theorem meagre_scale [SecondCountableTopology T] [WellFoundedLT L]
    {b : L → ℕ → I} (hb : Increasing b) {f : T → Word I} (hf : Continuous f)
    (hempty : ∀ α, interior {x : T | f x = plain (b α)} = ∅) :
    IsMeagre {x : T | ∃ α, f x = plain (b α)} := by
  have hinit (α : L) : IsMeagre {x : T | ∃ β ≤ α, f x = plain (b β)} := by
    induction α using WellFoundedLT.induction with
    | ind α ih =>
      have hl := meagre_of_initial_segments hb hf (Iio α) (fun β hβ =>
        (ih β hβ).mono (by rintro x ⟨γ, _, h, he⟩; exact ⟨γ, h, he⟩))
      have hc : IsClosed {x : T | f x = plain (b α)} := isClosed_eq hf continuous_const
      have he := (hc.isNowhereDense_iff.mpr (hempty α)).isMeagre
      refine (hl.union he).mono ?_
      rintro x ⟨β, h, hx⟩
      rcases h.eq_or_lt with rfl | hlt
      · exact Or.inr hx
      exact Or.inl ⟨β, hlt, hx⟩
  simpa using meagre_of_initial_segments hb hf univ (fun α _ =>
    (hinit α).mono (by rintro x ⟨β, _, h, he⟩; exact ⟨β, h, he⟩))

assert_standard_axioms meagre_scale

end ScaleCone

end TopologyByExample.Cardinals

end

end _Consolidated_008

-- Source: TopologyByExample.Cardinals.LargePowerPeakReflect
section _Consolidated_009

/-!
# Reflecting empty interiors to second-countable compact subsets

Suppose a compact space embeds into a cube so that every point has
countable support. Given countably many maps on the space, we can find
a nonempty compact second-countable subspace in which their fibers with
empty interior still have empty interior. Starting with a single point,
close a countable sample under adding witnesses to nonconstancy on
finite tests over the supports of points already seen. Its closure
has these properties.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Cardinals

open Set Function TopologicalSpace

namespace ScaleCone

variable {X E J Y : Type} [Countable J]

private def used (e : X → E → Bool) (S : Set X) : Set E :=
  ⋃ x ∈ S, {i | e x i = true}

private theorem used_mono {e : X → E → Bool} {S T : Set X} (h : S ⊆ T) :
    used e S ⊆ used e T := iUnion₂_mono' fun x hx => ⟨x, h hx, Subset.rfl⟩

/-- Countable samples closed under seeking changes of a single map
on a finite test using coordinates in the support of the sample. -/
private theorem exists_sample [Nonempty X] (e : X → E → Bool)
    (he : ∀ x, {i | e x i = true}.Countable) (f : X → J → Y) :
    ∃ S : Set X, S.Nonempty ∧ S.Countable ∧
      ∀ x ∈ S, ∀ F : Set E, F.Finite → F ⊆ used e S → ∀ j : J,
        (∃ y, (∀ i ∈ F, e y i = e x i) ∧ f y j ≠ f x j) →
        ∃ y ∈ S, (∀ i ∈ F, e y i = e x i) ∧ f y j ≠ f x j := by
  classical
  let test (p : X × Set E × J) (y : X) :=
    (∀ i ∈ p.2.1, e y i = e p.1 i) ∧ f y p.2.2 ≠ f p.1 p.2.2
  let change (p : X × Set E × J) : X :=
    if h : ∃ y, test p y then h.choose else p.1
  let step (S : Set X) :=
    S ∪ change '' (S ×ˢ {F : Set E | F.Finite ∧ F ⊆ used e S} ×ˢ univ)
  have step_count (S : Set X) (hs : S.Countable) : (step S).Countable := by
    have hu : (used e S).Countable := hs.biUnion fun x _ => he x
    exact hs.union ((hs.prod ((countable_ofPred_finite_subset hu).prod countable_univ)).image _)
  let x₀ := Classical.arbitrary X
  let A : ℕ → Set X := Nat.rec {x₀} fun _ S => step S
  have hmono : Monotone A := monotone_nat_of_le_succ fun _ => subset_union_left
  have hA (n : ℕ) : (A n).Countable := by
    induction n with
    | zero => exact countable_singleton _
    | succ n ih => exact step_count _ ih
  refine ⟨⋃ n, A n, ⟨x₀, mem_iUnion.mpr ⟨0, rfl⟩⟩, countable_iUnion hA, ?_⟩
  intro x hx F hfin hF j hex
  have havail : ∃ m, F ⊆ used e (A m) := by
    clear hex
    induction F, hfin using Set.Finite.induction_on with
    | empty => exact ⟨0, empty_subset _⟩
    | @insert i F _ _ ih =>
      obtain ⟨y, hy, hi⟩ := mem_iUnion₂.mp (hF (mem_insert i F))
      obtain ⟨n, hn⟩ := mem_iUnion.mp hy
      obtain ⟨m, hm⟩ := ih (fun _ h => hF (mem_insert_of_mem _ h))
      refine ⟨max m n, insert_subset ?_ (hm.trans (used_mono (hmono (le_max_left _ _))))⟩
      exact mem_iUnion₂.mpr ⟨y, hmono (le_max_right _ _) hn, hi⟩
  obtain ⟨n, hn⟩ := mem_iUnion.mp hx
  obtain ⟨m, hm⟩ := havail
  let p := (x, F, j)
  refine ⟨change p, mem_iUnion.mpr ⟨max n m + 1, Or.inr ⟨p,
    ⟨hmono (le_max_left _ _) hn, ⟨hfin, hm.trans (used_mono (hmono (le_max_right _ _)))⟩,
      mem_univ _⟩, rfl⟩⟩, ?_⟩
  have hp : ∃ y, test p y := hex
  change test p (change p)
  simp only [change, dite_eq_left hp]
  exact hp.choose_spec

variable [TopologicalSpace X]

private theorem isOpen_test {e : X → E → Bool} (h : Continuous e) (x : X)
    {F : Set E} (hF : F.Finite) : IsOpen {y : X | ∀ i ∈ F, e y i = e x i} := by
  rw [show {y : X | ∀ i ∈ F, e y i = e x i} = ⋂ i ∈ F, (fun y => e y i) ⁻¹' {e x i} by
    ext; simp]
  exact hF.isOpen_biInter fun i _ =>
    (isOpen_discrete _).preimage ((continuous_apply i).comp h)

private theorem exists_finite_test {e : X → E → Bool} (he : Topology.IsEmbedding e)
    {U : Set X} (hU : IsOpen U) {x : X} (hx : x ∈ U) :
    ∃ F : Finset E, ∀ y, (∀ i ∈ F, e y i = e x i) → y ∈ U := by
  obtain ⟨V, hv, rfl⟩ := he.toIsInducing.isOpen_iff.mp hU
  have hvx := hv.mem_nhds (show e x ∈ V from hx)
  simp only [nhds_pi, Filter.mem_pi'] at hvx
  obtain ⟨F, s, hs, hsub⟩ := hvx
  refine ⟨F, fun y hy => hsub (fun i hi => ?_)⟩
  rw [hy i hi]
  exact mem_of_mem_nhds (hs i)

theorem reflect_fibers [Nonempty X] [CompactSpace X]
    (e : X → E → Bool) (hc : Continuous e) (hi : Injective e)
    (he : ∀ x, {i | e x i = true}.Countable) (f : X → J → Y) :
    ∃ T : Set X, T.Nonempty ∧ IsCompact T ∧ SecondCountableTopology T ∧
      ∀ j : J, ∀ y : Y, interior {x | f x j = y} = ∅ →
        interior {x : T | f x.val j = y} = ∅ := by
  obtain ⟨S, hS, hs, hchange⟩ := exists_sample e he f
  let T := closure S
  let A := used e S
  have hA : A.Countable := hs.biUnion fun x _ => he x
  have : Countable A := hA
  let e' (x : T) (i : A) := e x.val i.val
  have hc' : Continuous e' := continuous_pi fun i =>
    ((continuous_apply i.val).comp hc).comp continuous_subtypeVal
  have hi' : Injective e' := by
    intro x y h
    refine Subtype.ext (hi (funext fun i => ?_))
    by_cases ha : i ∈ A
    · exact congrFun h ⟨i, ha⟩
    have hfalse : ∀ z : T, e z.val i ≠ true := by
      intro z hz
      have hopen := (isOpen_discrete ({true} : Set Bool)).preimage ((continuous_apply i).comp hc)
      obtain ⟨w, hw, hwS⟩ := mem_closure_iff.mp z.property _ hopen hz
      exact ha (mem_iUnion₂.mpr ⟨w, hwS, hw⟩)
    exact Bool.eq_iff_iff.mpr (iff_of_false (hfalse x) (hfalse y))
  have hTc : IsCompact T := isClosed_closure.isCompact
  have : CompactSpace T := isCompact_iff_compactSpace.mp hTc
  have he' := (hc'.isClosedEmbedding hi').isEmbedding
  refine ⟨T, hS.closure, hTc, he'.secondCountableTopology, fun j y hempty => ?_⟩
  by_contra hn
  let U := interior {x : T | f x.val j = y}
  obtain ⟨z, hz⟩ := Set.ne_empty_iff_nonempty.mp hn
  obtain ⟨V, hV, hVU⟩ := isOpen_induced_iff.mp (show IsOpen U from isOpen_interior)
  have hzV : z.val ∈ V := show z ∈ Subtype.val ⁻¹' V by rw [hVU]; exact hz
  obtain ⟨x, hxV, hxS⟩ := mem_closure_iff.mp z.property V hV hzV
  let x' : T := ⟨x, subset_closure hxS⟩
  have hxU : x' ∈ U := by rw [← hVU]; exact hxV
  have heq : f x j = y := interior_subset hxU
  obtain ⟨F, hF⟩ := exists_finite_test he' (U := U) isOpen_interior hxU
  let B : Set E := Subtype.val '' (F : Set A)
  have hB : B.Finite := F.finite_toSet.image _
  have hBA : B ⊆ A := fun _ ⟨a, _, h⟩ => h ▸ a.property
  have hex : ∃ w, (∀ i ∈ B, e w i = e x i) ∧ f w j ≠ f x j := by
    by_contra! h
    have hh : x ∈ interior {u | f u j = y} :=
      interior_maximal (fun w hw => (h w hw).trans heq)
        (isOpen_test hc x hB) (show ∀ i ∈ B, e x i = e x i from fun _ _ => rfl)
    rwa [hempty] at hh
  obtain ⟨w, hw, hwB, hne⟩ := hchange x hxS B hB hBA j hex
  have hwU := hF ⟨w, subset_closure hw⟩ (fun i hi => hwB i.val ⟨i, hi, rfl⟩)
  exact hne ((show f w j = y from interior_subset hwU).trans heq.symm)

assert_standard_axioms reflect_fibers

end ScaleCone

end TopologyByExample.Cardinals

end

end _Consolidated_009

-- Source: TopologyByExample.Cardinals.LargePowerPeakAvoid
section _Consolidated_010

/-!
# Avoiding all scale points on several coordinates

Countable products of one-point compactifications of discrete alphabets
embed in cubes by recording the finite letter at each place. The images
have countable support. Combining reflection with the category argument
therefore gives simultaneous avoidance on any compact subspace, without
assuming second countability of the alphabet.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Cardinals

open Set Function TopologicalSpace

namespace ScaleCone

variable {I L J T : Type} [TopologicalSpace I] [DiscreteTopology I]
  [Countable J] [TopologicalSpace T]

private def bits (f : T → J → Word I) (x : T) (p : J × ℕ × I) : Bool :=
  by classical exact decide (f x p.1 p.2.1 = p.2.2)

omit [Countable J] in
private theorem bits_continuous {f : T → J → Word I} (hc : Continuous f) :
    Continuous (bits f) := by
  refine continuous_pi fun ⟨j, k, a⟩ => (continuous_bool_rng true).mpr ?_
  have h : IsClopen ({(a : OnePoint I)} : Set (OnePoint I)) :=
    ⟨isClosed_singleton, isOpen_letter a⟩
  have h' : Continuous (fun x => f x j k) :=
    (continuous_apply k).comp ((continuous_apply j).comp hc)
  simpa only [bits, preimage, mem_singleton_iff, decide_eq_true_eq] using h.preimage h'

omit [Countable J] [TopologicalSpace I] [DiscreteTopology I] [TopologicalSpace T] in
private theorem bits_injective {f : T → J → Word I} (hi : Injective f) : Injective (bits f) := by
  intro x y h
  refine hi (funext fun j => funext fun k => ?_)
  have hiff (a : I) : f x j k = a ↔ f y j k = a := by
    have he := Bool.eq_iff_iff.mp (congrFun h (j, k, a))
    simpa [bits] using he
  rcases eq_or_ne (f x j k) OnePoint.infty with hx | hx
  · rcases eq_or_ne (f y j k) OnePoint.infty with hy | hy
    · exact hx.trans hy.symm
    obtain ⟨a, ha⟩ := OnePoint.ne_infty_iff_exists.mp hy
    exact ((hiff a).mpr ha.symm).trans ha
  obtain ⟨a, ha⟩ := OnePoint.ne_infty_iff_exists.mp hx
  exact ha.symm.trans ((hiff a).mp ha.symm).symm

omit [TopologicalSpace I] [DiscreteTopology I] [TopologicalSpace T] in
private theorem bits_countable (f : T → J → Word I) (x : T) :
    {p | bits f x p = true}.Countable := by
  refine countable_of_injective_of_countable_image
    (f := fun p : J × ℕ × I => (p.1, p.2.1)) ?_ (to_countable _)
  rintro ⟨j, k, a⟩ ha ⟨j', k', b⟩ hb h
  obtain ⟨rfl, rfl⟩ := Prod.mk.inj h
  simp only [mem_ofPred, bits, decide_eq_true_eq] at ha hb
  rw [OnePoint.coe_injective (ha.symm.trans hb)]

variable [LinearOrder I] [LinearOrder L] [WellFoundedLT L]

/-- If all scale fibers over the specified coordinates have empty interior,
then some point avoids the scale on all those coordinates. -/
theorem exists_avoiding [Nonempty T] [CompactSpace T]
    {b : L → ℕ → I} (hb : Increasing b) {f : T → J → Word I}
    (hc : Continuous f) (hi : Injective f) (A : Set J)
    (hempty : ∀ j ∈ A, ∀ α : L, interior {x : T | f x j = plain (b α)} = ∅) :
    ∃ x : T, ∀ j ∈ A, ∀ α : L, f x j ≠ plain (b α) := by
  obtain ⟨S, hs, hsc, hs2, hr⟩ := reflect_fibers (bits f) (bits_continuous hc)
    (bits_injective hi) (bits_countable f) f
  have : Nonempty S := hs.to_subtype
  have : CompactSpace S := isCompact_iff_compactSpace.mp hsc
  have : T2Space T := (hc.isClosedEmbedding hi).isEmbedding.t2Space
  have hm (j : J) (hj : j ∈ A) : IsMeagre {x : S | ∃ α, f x.val j = plain (b α)} :=
    meagre_scale hb (((continuous_apply j).comp hc).comp continuous_subtypeVal)
      (fun α => hr j _ (hempty j hj α))
  by_contra! h
  apply not_isMeagre_of_isOpen (isOpen_univ (X := S)) univ_nonempty
  refine (isMeagre_biUnion (to_countable A) hm).mono ?_
  intro x _
  obtain ⟨j, hj, α, he⟩ := h x.val
  exact mem_iUnion₂.mpr ⟨j, hj, α, he⟩

assert_standard_axioms exists_avoiding

end ScaleCone

end TopologyByExample.Cardinals

end

end _Consolidated_010

-- Source: TopologyByExample.Cardinals.LargePowerPeakLindelof
section _Consolidated_011

/-!
# Lindelöf images of finite products with a scale isolated

Isolate each member of an eventually strictly increasing well-ordered
family of words in the compact product alphabet. All finite powers of
the refinement are Lindelöf. We prove this in a form applying directly
to images continuous for the refined topology.

Induct on the number of coordinates still free in a compact set.
Remove all relatively ordinary open regions with countable subcovers.
If a free coordinate is fixed at a scale point on an open subset of
the remainder, apply induction on that fiber. Its complement in a small
closed neighbourhood is a countable union of compact sets missing the
remainder, hence also countably covered. Otherwise simultaneous avoidance
gives a point needing no new isolations, and one open set covers a
relative neighbourhood.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Cardinals

open Set Function TopologicalSpace

namespace ScaleCone

variable {X ι : Type}

private def Covered (U : ι → Set X) (C : Set X) : Prop :=
  ∃ t : Set ι, t.Countable ∧ C ⊆ ⋃ i ∈ t, U i

private theorem Covered.mono {U : ι → Set X} {C D : Set X}
    (h : Covered U C) (hd : D ⊆ C) : Covered U D := by
  obtain ⟨t, ht, hc⟩ := h
  exact ⟨t, ht, hd.trans hc⟩

private theorem Covered.union {U : ι → Set X} {C D : Set X}
    (h : Covered U C) (h' : Covered U D) : Covered U (C ∪ D) := by
  obtain ⟨s, hs, hc⟩ := h
  obtain ⟨t, ht, hd⟩ := h'
  exact ⟨s ∪ t, hs.union ht, union_subset
    (hc.trans (biUnion_subset_biUnion_left subset_union_left))
    (hd.trans (biUnion_subset_biUnion_left subset_union_right))⟩

private theorem Covered.biUnion {U : ι → Set X} {A : Type} {V : A → Set X} {B : Set A}
    (hb : B.Countable) (h : ∀ a ∈ B, Covered U (V a)) :
    Covered U (⋃ a ∈ B, V a) := by
  choose! t ht hc using h
  refine ⟨⋃ a ∈ B, t a, hb.biUnion ht, ?_⟩
  intro x hx
  obtain ⟨a, ha, hxa⟩ := mem_iUnion₂.mp hx
  obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp (hc a ha hxa)
  exact mem_iUnion₂.mpr ⟨i, mem_iUnion₂.mpr ⟨a, ha, hi⟩, hxi⟩

variable [TopologicalSpace X]

private def remainder (U : ι → Set X) (C : Set X) :=
  C \ (⋃ V ∈ {V : Set X | IsOpen V ∧ Covered U (C ∩ V)}, V)

private theorem compact_remainder {U : ι → Set X} {C : Set X} (hc : IsCompact C) :
    IsCompact (remainder U C) :=
  hc.inter_right (isOpen_biUnion (s := {V : Set X | IsOpen V ∧ Covered U (C ∩ V)})
    (f := id) (fun _ hv => hv.1)).isClosed_compl

private theorem covered_of_disjoint_remainder {U : ι → Set X} {C D : Set X}
    (hd : IsCompact D) (hsub : D ⊆ C) (hdisj : ∀ x ∈ D, x ∉ remainder U C) :
    Covered U D := by
  let B := {V : Set X | IsOpen V ∧ Covered U (C ∩ V)}
  have h : D ⊆ ⋃ V ∈ B, V := by
    intro x hx
    by_contra hnot
    exact hdisj x hx ⟨hsub hx, hnot⟩
  obtain ⟨b, hb, hfin, hDb⟩ := hd.elim_finite_subcover_image (b := B)
    (c := id) (fun _ hv => hv.1) h
  refine (Covered.biUnion (V := fun V => C ∩ V) hfin.countable
    (fun _ hv => (hb hv).2)).mono ?_
  intro x hx
  obtain ⟨V, hV, hxV⟩ := mem_iUnion₂.mp (hDb hx)
  exact mem_iUnion₂.mpr ⟨V, hV, hsub hx, hxV⟩

private theorem not_covered_at_remainder {U : ι → Set X} {C V : Set X}
    {x : X} (hx : x ∈ remainder U C) (hv : IsOpen V) (hxv : x ∈ V) :
    ¬ Covered U (C ∩ V) :=
  fun h => hx.2 (mem_iUnion₂.mpr ⟨V, ⟨hv, h⟩, hxv⟩)

variable {I L J : Type} [TopologicalSpace I] [DiscreteTopology I]

private theorem empty_interior_fiber {U : ι → Set (J → Word I)}
    {C : Set (J → Word I)} (hc : IsCompact C) (j : J) (a : ℕ → I)
    (hgood : Covered U (C ∩ {x | x j = plain a})) :
    interior {x : remainder U C | x.val j = plain a} = ∅ := by
  by_contra hn
  obtain ⟨x, hx⟩ := ne_empty_iff_nonempty.mp hn
  obtain ⟨V, hv, hve⟩ := isOpen_induced_iff.mp
    (show IsOpen (interior {x : remainder U C | x.val j = plain a}) from isOpen_interior)
  have hxv : x.val ∈ V := show x ∈ Subtype.val ⁻¹' V by rw [hve]; exact hx
  obtain ⟨W, ⟨hxw, hw⟩, hwv⟩ := (hasBasis_opens_closure x.val).mem_iff.mp (hv.mem_nhds hxv)
  let D (n : ℕ) := C ∩ closure W ∩ {y : J → Word I | y j n ≠ a n}
  have hd (n : ℕ) : Covered U (D n) := by
    have heval : Continuous (fun y : J → Word I => y j n) :=
      (continuous_apply n).comp (continuous_apply j)
    have hclosed : IsClosed {y : J → Word I | y j n ≠ a n} :=
      ((isOpen_letter (a n)).preimage heval).isClosed_compl
    refine covered_of_disjoint_remainder ((hc.inter_right isClosed_closure).inter_right hclosed)
      (fun _ hy => hy.1.1) (fun y hy hyr => ?_)
    have hy' : (⟨y, hyr⟩ : remainder U C) ∈ Subtype.val ⁻¹' V := hwv hy.1.2
    rw [hve] at hy'
    exact hy.2 (congrFun (show y j = plain a from interior_subset hy') n)
  apply not_covered_at_remainder x.property hw hxw
  refine (hgood.union (Covered.biUnion (V := D) countable_univ (fun n _ => hd n))).mono ?_
  intro y hy
  by_cases he : y j = plain a
  · exact Or.inl ⟨hy.1, he⟩
  obtain ⟨n, hn⟩ := Function.ne_iff.mp he
  exact Or.inr (mem_iUnion₂.mpr ⟨n, mem_univ _, ⟨hy.1, subset_closure hy.2⟩, hn⟩)

variable [LinearOrder I] [LinearOrder L] [WellFoundedLT L] [Finite J]

private theorem covered_compact {b : L → ℕ → I} (hb : Increasing b)
    (U : ι → Set (J → Word I))
    (hU : ∀ x, ∃ i V, IsOpen V ∧ x ∈ V ∧
      ∀ y ∈ V, (∀ j α, x j = plain (b α) → y j = plain (b α)) → y ∈ U i)
    (A : Finset J) (C : Set (J → Word I)) (hc : IsCompact C)
    (hfixed : ∀ j ∉ A, ∀ x ∈ C, ∀ y ∈ C, x j = y j) : Covered U C := by
  classical
  induction A using Finset.strongInductionOn generalizing C with
  | _ A ih =>
    by_contra hbad
    have hr : (remainder U C).Nonempty := by
      by_contra hn
      exact hbad (covered_of_disjoint_remainder hc Subset.rfl (fun x _ hx => hn ⟨x, hx⟩))
    have : Nonempty (remainder U C) := hr.to_subtype
    have : CompactSpace (remainder U C) := isCompact_iff_compactSpace.mp (compact_remainder hc)
    have hempty (j : J) (hj : j ∈ A) (α : L) :
        interior {x : remainder U C | x.val j = plain (b α)} = ∅ := by
      apply empty_interior_fiber hc
      refine ih (A.erase j) (Finset.erase_ssubset hj) _
        (hc.inter_right (isClosed_eq (continuous_apply j) continuous_const)) ?_
      intro k hk x hx y hy
      by_cases hkj : k = j
      · subst k
        exact (show x j = plain (b α) from hx.2).trans (Eq.symm hy.2)
      exact hfixed k (fun h => hk (Finset.mem_erase.mpr ⟨hkj, h⟩)) x hx.1 y hy.1
    obtain ⟨x, hx⟩ := exists_avoiding (T := remainder U C) hb continuous_subtypeVal
      Subtype.val_injective (A : Set J) hempty
    obtain ⟨i, V, hv, hxv, hlocal⟩ := hU x.val
    apply not_covered_at_remainder x.property hv hxv
    refine ⟨{i}, countable_singleton _, fun y hy => mem_iUnion₂.mpr
      ⟨i, rfl, hlocal y hy.2 (fun j α h => ?_)⟩⟩
    by_cases hj : j ∈ A
    · exact (hx j hj α h).elim
    exact (hfixed j hj y hy.1 x.val x.property.1).trans h

/-- An image of the finite power is Lindelöf if its neighbourhoods
pull back to sets open after isolating the words in the family b. -/
theorem lindelof_image {b : L → ℕ → I}
    (hb : Increasing b) (g : (J → Word I) → X)
    (hg : ∀ x, ∀ U : Set X, IsOpen U → g x ∈ U →
      ∃ V : Set (J → Word I), IsOpen V ∧ x ∈ V ∧
        ∀ y ∈ V, (∀ i α, x i = plain (b α) → y i = plain (b α)) → g y ∈ U) :
    IsLindelof (range g) := by
  classical
  let := Fintype.ofFinite J
  rw [isLindelof_iff_countable_subcover]
  intro K U hopen hcover
  have hU : ∀ x, ∃ i V, IsOpen V ∧ x ∈ V ∧
      ∀ y ∈ V, (∀ j α, x j = plain (b α) → y j = plain (b α)) → y ∈ g ⁻¹' U i := by
    intro x
    obtain ⟨i, hi⟩ := mem_iUnion.mp (hcover (mem_range_self x))
    exact ⟨i, hg x (U i) (hopen i) hi⟩
  obtain ⟨t, ht, hsub⟩ := covered_compact hb (fun i => g ⁻¹' U i) hU
    Finset.univ univ isCompact_univ (fun j hj => (hj (Finset.mem_univ _)).elim)
  refine ⟨t, ht, ?_⟩
  rintro _ ⟨x, rfl⟩
  obtain ⟨i, hi, hx⟩ := mem_iUnion₂.mp (hsub (mem_univ x))
  exact mem_iUnion₂.mpr ⟨i, hi, hx⟩

assert_standard_axioms lindelof_image

end ScaleCone

end TopologyByExample.Cardinals

end

end _Consolidated_011

-- Source: TopologyByExample.Cardinals.LargePowerPeakScale
section _Consolidated_012

/-!
# A long increasing family on the first singular cardinal

At coordinate n use an alphabet of size ℵ_(n+1). A family of at most
ℵ_ω earlier words is exhausted by increasing pieces of sizes at most ℵ_n.
By regularity one can strictly dominate the nth piece at coordinate n.
Recursion gives a strictly increasing family of length the successor of
ℵ_ω under eventual domination. Cofinality in the product is unnecessary.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Cardinal Set Function
open scoped Ordinal

namespace TopologyByExample.Cardinals.ScaleCone

/-- Alphabet of cardinality ℵ_ω. -/
abbrev Alphabet := (aleph.{0} ω).ord.ToType

/-- Stages of the recursion. -/
abbrev Stage := (Order.succ (aleph.{0} ω)).ord.ToType

private abbrev Digit (n : ℕ) := (aleph.{0} ((n : Ordinal) + 1)).ord.ToType

private def pos {a : Ordinal.{0}} (x : a.ToType) := (Ordinal.ToType.mk.symm x).val

private theorem eventually_lt (i : Alphabet) :
    ∃ n : ℕ, ∀ k ≥ n, pos i < (aleph (k : Ordinal)).ord := by
  have h : pos i < (aleph ω).ord := (Ordinal.ToType.mk.symm i).property
  conv at h =>
    rhs
    rw [ord_aleph, ← Ordinal.apply_omega0_of_isNormal Ordinal.isNormal_omega]
  obtain ⟨n, hn⟩ := Ordinal.lt_iSup_iff.mp h
  refine ⟨n, fun k hk ↦ ?_⟩
  rw [ord_aleph (k : Ordinal)]
  exact hn.trans_le (Ordinal.omega.monotone (Nat.cast_le.mpr hk))

private theorem pieces {X : Type} (hx : #X ≤ aleph ω) :
    ∃ F : ℕ → Set X, (∀ n, #(F n) ≤ aleph (n : Ordinal)) ∧
      ∀ x, ∃ n : ℕ, ∀ k ≥ n, x ∈ F k := by
  obtain ⟨e⟩ : Nonempty (X ↪ Alphabet) := hx.trans_eq (mk_ord_toType _).symm
  let F (n : ℕ) := {x : X | pos (e x) < (aleph (n : Ordinal)).ord}
  refine ⟨F, fun n ↦ ?_, fun x ↦ eventually_lt (e x)⟩
  let g (x : F n) : (aleph (n : Ordinal.{0})).ord.ToType :=
    Ordinal.ToType.mk ⟨pos (e x.val), x.property⟩
  have hi : Injective g := by
    intro x y he
    apply Subtype.ext
    apply e.injective
    apply Ordinal.ToType.mk.symm.injective
    have he' := congrArg pos he
    simp only [g, pos, OrderIso.symm_apply_apply] at he'
    exact Subtype.ext he'
  exact (mk_le_of_injective hi).trans_eq (mk_ord_toType _)

private theorem dominate {X : Type} (hx : #X ≤ aleph ω) (w : X → ∀ n, Digit n) :
    ∃ b : ∀ n, Digit n, ∀ x, ∃ n : ℕ, ∀ k ≥ n, w x k < b k := by
  obtain ⟨F, hF, he⟩ := pieces hx
  have h (n : ℕ) : ∃ d : Digit n, ∀ x ∈ F n, w x n < d := by
    let g (x : F n) := w x.val n
    have hc : Order.cof (Digit n) = aleph ((n : Ordinal) + 1) := by
      rw [Ordinal.cof_toType, (isRegular_aleph_add_one _).cof_ord]
    have hn : ¬ IsCofinal (range g) := by
      intro hh
      have hlt : aleph (n : Ordinal.{0}) < aleph ((n : Ordinal) + 1) :=
        aleph.strictMono (lt_add_one _)
      exact hlt.not_ge (hc.ge.trans ((Order.cof_le hh).trans (mk_range_le.trans (hF n))))
    obtain ⟨d, hd⟩ := not_isCofinal_iff.mp hn
    exact ⟨d, fun x hx ↦ hd _ (mem_range_self (⟨x, hx⟩ : F n))⟩
  choose b hb using h
  refine ⟨b, fun x ↦ ?_⟩
  obtain ⟨n, hn⟩ := he x
  exact ⟨n, fun k hk ↦ hb k x (hn k hk)⟩

private def letter (n : ℕ) (x : Digit n) : Alphabet :=
  Ordinal.ToType.mk ⟨pos x, lt_of_lt_of_le (Ordinal.ToType.mk.symm x).property
    (ord_le_ord.mpr (aleph.monotone (by simp)))⟩

private theorem letter_lt (n : ℕ) {x y : Digit n} (h : x < y) : letter n x < letter n y :=
  Ordinal.ToType.mk.strictMono (show pos x < pos y from Ordinal.ToType.mk.symm.strictMono h)

/-- A strictly increasing family for eventual domination of length (ℵ_ω)⁺. -/
theorem exists_scale : ∃ (I L : Type) (_ : LinearOrder I) (_ : LinearOrder L)
    (_ : WellFoundedLT L) (b : L → ℕ → I), #I = aleph ω ∧ #L = Order.succ (aleph ω) ∧
      Increasing b := by
  have hs (j : Stage) : #(Iio j) ≤ aleph ω := by
    have h := Cardinal.mk_Iio_lt j (by rw [mk_ord_toType, Ordinal.type_toType])
    rw [mk_ord_toType] at h
    exact Order.lt_succ_iff.mp h
  let F (j : Stage) (p : ∀ i, i < j → ∀ n, Digit n) :=
    (dominate (hs j) (fun i ↦ p i.val i.property)).choose
  let w := wellFounded_lt.fix F
  have hw (j : Stage) : w j = F j (fun i _ ↦ w i) := WellFounded.fix_eq _ _ _
  refine ⟨Alphabet, Stage, inferInstance, inferInstance, inferInstance,
    fun j n ↦ letter n (w j n), mk_ord_toType _, mk_ord_toType _, fun i j hij ↦ ?_⟩
  obtain ⟨n, hn⟩ := (dominate (hs j) (fun t ↦ w t.val)).choose_spec ⟨i, hij⟩
  refine ⟨n, fun k hk ↦ letter_lt k ?_⟩
  rw [hw j]
  exact hn k hk

assert_standard_axioms exists_scale

end TopologyByExample.Cardinals.ScaleCone

end

end _Consolidated_012

-- Source: TopologyByExample.Cardinals.LargePowerPeakTrace
section _Consolidated_013

/-!
# Finite unions of delayed paths

Each word records its initial segments in a binary cube, starting at
a specified length and stopping at the first infinite letter. A point is
the union of the records of finitely many words. Its marks are those
scale words that occur in this finite family. They are intrinsic to
the point because precisely their prefixes occur arbitrarily late.

Refine the ordinary topology by requiring all marks of a point to
persist in nearby points. A fixed finite list of delays gives a
Lindelöf image of the corresponding product of words. Countably many
such images cover the space.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Cardinals

open Set Function TopologicalSpace

namespace ScaleCone

variable {I L J : Type}

/-- A finite word, including its length. -/
abbrev Test (I : Type) := Σ n : ℕ, Fin n → I

/-- Read the initial segment of a word after its starting time. -/
def passes (s : ℕ) (x : Word I) (t : Test I) : Prop :=
  s ≤ t.1 ∧ ∀ k : Fin t.1, x k.val = t.2 k

/-- The union of the recorded prefixes of a family of delayed paths. -/
def merge (s : J → ℕ) (x : J → Word I) (t : Test I) : Bool := by
  classical
  exact decide (∃ j : J, passes (s j) (x j) t)

theorem merge_eq_true (s : J → ℕ) (x : J → Word I) (t : Test I) :
    merge s x t = true ↔ ∃ j : J, passes (s j) (x j) t := by simp [merge]

/-- Each mark is witnessed by arbitrarily long prefixes. -/
def marks (b : L → ℕ → I) (x : Test I → Bool) : Set L :=
  {α | ∀ N : ℕ, ∃ n ≥ N, x ⟨n, fun k => b α k.val⟩ = true}

theorem mem_marks_merge [Finite J] {b : L → ℕ → I} {s : J → ℕ} {x : J → Word I} {α : L} :
    α ∈ marks b (merge s x) ↔ ∃ j, x j = plain (b α) := by
  classical
  constructor
  · intro h
    by_contra! hne
    choose d hd using fun j => Function.ne_iff.mp (hne j)
    obtain ⟨N, hN⟩ := (finite_range d).bddAbove
    obtain ⟨n, hn, ht⟩ := h (N + 1)
    obtain ⟨j, _, hj⟩ := (merge_eq_true _ _ _).mp ht
    exact hd j (hj ⟨d j, Nat.lt_of_le_of_lt (hN (mem_range_self j)) hn⟩)
  · rintro ⟨j, hj⟩ N
    refine ⟨max N (s j), le_max_left _ _, (merge_eq_true _ _ _).mpr ⟨j, le_max_right _ _, ?_⟩⟩
    exact fun k => congrFun hj k.val

/-- A point is an ordinary trace, with b specifying which marks are tested. -/
@[ext] structure Point (b : L → ℕ → I) where
  /-- The test results. -/
  val : Test I → Bool
  /-- A presentation by finitely many delayed paths. -/
  presentation : ∃ (m : ℕ) (s : Fin m → ℕ) (x : Fin m → Word I), val = merge s x

/-- Every finite family has a point representing its trace. -/
def pointOf (b : L → ℕ → I) [Finite J] (s : J → ℕ) (x : J → Word I) : Point b := by
  let := Fintype.ofFinite J
  let e := (Fintype.equivFin J).symm
  refine ⟨merge s x, _, s ∘ e, x ∘ e, funext fun t => Bool.eq_iff_iff.mpr ?_⟩
  simp only [merge_eq_true, comp_apply]
  exact e.surjective.exists

theorem pointOf_val (b : L → ℕ → I) [Finite J] (s : J → ℕ) (x : J → Word I) :
    (pointOf b s x).val = merge s x := rfl

theorem marks_finite [LinearOrder I] [LinearOrder L] {b : L → ℕ → I}
    (hb : Increasing b) (p : Point b) : (marks b p.val).Finite := by
  obtain ⟨m, s, x, hx⟩ := p.presentation
  have h := (finite_range x).preimage hb.injective.injOn
  exact h.subset (fun α hα => mem_marks_merge.mp (hx ▸ hα))

variable {b : L → ℕ → I}

instance : TopologicalSpace (Point b) where
  IsOpen U := ∀ x ∈ U, ∃ V : Set (Test I → Bool), IsOpen V ∧ x.val ∈ V ∧
    ∀ y : Point b, marks b x.val ⊆ marks b y.val → y.val ∈ V → y ∈ U
  isOpen_univ _ _ := ⟨univ, isOpen_univ, trivial, fun _ _ _ => trivial⟩
  isOpen_inter _ _ h₁ h₂ x hx := by
    obtain ⟨V₁, hV₁, hx₁, hsub₁⟩ := h₁ x hx.1
    obtain ⟨V₂, hV₂, hx₂, hsub₂⟩ := h₂ x hx.2
    exact ⟨V₁ ∩ V₂, hV₁.inter hV₂, ⟨hx₁, hx₂⟩,
      fun y hxy hy => ⟨hsub₁ y hxy hy.1, hsub₂ y hxy hy.2⟩⟩
  isOpen_sUnion S hS x hx := by
    obtain ⟨U, hUS, hxU⟩ := mem_sUnion.mp hx
    obtain ⟨V, hV, hxV, hsub⟩ := hS U hUS x hxU
    exact ⟨V, hV, hxV, fun y hxy hy => mem_sUnion.mpr ⟨U, hUS, hsub y hxy hy⟩⟩

theorem isOpen_iff {U : Set (Point b)} :
    IsOpen U ↔ ∀ x ∈ U, ∃ V : Set (Test I → Bool), IsOpen V ∧ x.val ∈ V ∧
      ∀ y : Point b, marks b x.val ⊆ marks b y.val → y.val ∈ V → y ∈ U := Iff.rfl

/-- A cone restricts an ordinary open by requiring the given marks. -/
def cone (b : L → ℕ → I) (F : Set L) (V : Set (Test I → Bool)) : Set (Point b) :=
  {y | F ⊆ marks b y.val ∧ y.val ∈ V}

theorem isOpen_cone (b : L → ℕ → I) (F : Set L) {V : Set (Test I → Bool)} (hV : IsOpen V) :
    IsOpen (cone b F V) :=
  isOpen_iff.mpr fun _ hx => ⟨V, hV, hx.2, fun _ hxy hy => ⟨hx.1.trans hxy, hy⟩⟩

theorem continuous_val : Continuous (Point.val (b := b)) :=
  continuous_def.mpr fun V hV => isOpen_iff.mpr fun _ hx => ⟨V, hV, hx, fun _ _ hy => hy⟩

instance : T2Space (Point b) where
  t2 a c hne := by
    obtain ⟨U, V, hU, hV, ha, hc, hdisj⟩ :=
      t2_separation (show a.val ≠ c.val from fun h => hne (Point.ext h))
    exact ⟨Point.val ⁻¹' U, Point.val ⁻¹' V, hU.preimage continuous_val, hV.preimage continuous_val,
      ha, hc, hdisj.preimage _⟩

variable [TopologicalSpace I] [DiscreteTopology I]

private theorem continuous_merge [Finite J] (s : J → ℕ) :
    Continuous (merge (I := I) s) := by
  refine continuous_pi fun t => (continuous_bool_rng true).mpr ?_
  have h (j : J) : IsClopen {x : J → Word I | passes (s j) (x j) t} := by
    by_cases hj : s j ≤ t.1
    · have he : {x : J → Word I | passes (s j) (x j) t} =
          ⋂ k : Fin t.1, {x : J → Word I | x j k.val = t.2 k} := by
        ext; simp [passes, hj]
      rw [he]
      refine isClopen_iInter_of_finite fun k => ?_
      have hcont : Continuous (fun x : J → Word I => x j k.val) :=
        (continuous_apply k.val).comp (continuous_apply j)
      exact (show IsClopen ({(t.2 k : OnePoint I)} : Set (OnePoint I)) from
        ⟨isClosed_singleton, isOpen_letter _⟩).preimage hcont
    · simp [passes, hj, isClopen_empty]
  have he : (fun x : J → Word I => merge s x t) ⁻¹' {true} =
      ⋃ j : J, {x : J → Word I | passes (s j) (x j) t} := by
    ext; simp [merge_eq_true]
  rw [he]
  exact isClopen_iUnion_of_finite h

/-- Each specified list of starting times gives a Lindelöf subspace. -/
theorem lindelof_presentation [LinearOrder I] [LinearOrder L] [WellFoundedLT L]
    (hb : Increasing b) [Finite J] (s : J → ℕ) :
    IsLindelof (range (pointOf b s)) := by
  refine lindelof_image hb _ (fun x U hU hx => ?_)
  obtain ⟨V, hv, hxv, hs⟩ := isOpen_iff.mp hU _ hx
  refine ⟨merge s ⁻¹' V, hv.preimage (continuous_merge s), hxv,
    fun y hy he => hs _ (fun α hα => ?_) hy⟩
  obtain ⟨j, hj⟩ := mem_marks_merge.mp hα
  exact mem_marks_merge.mpr ⟨j, he j α hj⟩

/-- All points are covered by the countably many choices of finite lists of delays. -/
theorem lindelof [LinearOrder I] [LinearOrder L] [WellFoundedLT L]
    (hb : Increasing b) : LindelofSpace (Point b) := by
  have he : (univ : Set (Point b)) =
      ⋃ m : ℕ, ⋃ s : Fin m → ℕ, range (pointOf b s) := by
    refine Set.Subset.antisymm ?_ (subset_univ _)
    intro p _
    obtain ⟨m, s, x, h⟩ := p.presentation
    exact mem_iUnion.mpr ⟨m, mem_iUnion.mpr ⟨s, x, Point.ext h.symm⟩⟩
  apply isLindelof_univ_iff.mp
  rw [he]
  exact isLindelof_iUnion fun _ => isLindelof_iUnion (lindelof_presentation hb)

assert_standard_axioms lindelof

end ScaleCone

end TopologyByExample.Cardinals

end

end _Consolidated_013

-- Source: TopologyByExample.Cardinals.LargePowerSingularRefine
section _Consolidated_014

/-!
# Closing finite cylinders under witnesses for large covering degree

For a cover of a countable power, call a set bad if no small subfamily
covers it. Given a small collection of tests on the factor, a bad cylinder
has a point where every further refinement by these tests stays bad.
Adjoin the singleton tests at all coordinates of one such point for each
bad cylinder. Iterate countably often. Each finite cylinder over the
enlarged collection occurs at a finite stage. Its witness then uses only
points for which we have singleton tests.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Cardinal

namespace TopologyByExample.Cardinals.SingularTests

variable {X : Type} {κ : Cardinal.{0}}

/-- A subset which cannot be covered by at most κ members of U. -/
def Bad (κ : Cardinal.{0}) (U : Set (Set X)) (V : Set X) : Prop :=
  ¬ ∃ W ⊆ U, #W ≤ κ ∧ V ⊆ ⋃₀ W

private theorem avoid_good (hk : ℵ₀ ≤ κ) {U : Set (Set X)} {V : Set X}
    (hv : Bad κ U V) {B : Set (Set X)} (hb : #B ≤ κ) :
    ∃ x ∈ V, ∀ W ∈ B, x ∈ W → Bad κ U (V ∩ W) := by
  classical
  let G := {W ∈ B | ¬Bad κ U (V ∩ W)}
  have hg : #G ≤ κ := (mk_le_mk_of_subset (sep_subset _ _)).trans hb
  have sub (w : G) : ∃ F ⊆ U, #F ≤ κ ∧ V ∩ w.val ⊆ ⋃₀ F := not_not.mp w.property.2
  choose F hs hm hc using sub
  by_contra! h
  refine hv ⟨⋃ w, F w, iUnion_subset hs, (mk_iUnion_le _).trans
    ((mul_le_mul' hg (ciSup_le' hm)).trans_eq (mul_eq_self hk)), ?_⟩
  intro x hx
  obtain ⟨W, hw, hxw, he⟩ := h x hx
  obtain ⟨w, hwf, hxw'⟩ := mem_sUnion.mp (hc ⟨W, hw, he⟩ ⟨hx, hxw⟩)
  exact mem_sUnion.mpr ⟨w, mem_iUnion.mpr ⟨_, hwf⟩, hxw'⟩

/-- Restrict an initial block of coordinates independently. -/
def box {n : ℕ} (p : Fin n → Set X) : Set (ℕ → X) := {x | ∀ i, x i.val ∈ p i}

private def boxes (B : Set (Set X)) : Set (Set (ℕ → X)) :=
  {V | ∃ n : ℕ, ∃ p : Fin n → Set X, (∀ i, p i ∈ B) ∧ V = box p}

private theorem mk_boxes_le (hk : ℵ₀ ≤ κ) {B : Set (Set X)} (hb : #B ≤ κ) :
    #(boxes B) ≤ κ := by
  let g (p : Σ n : ℕ, Fin n → B) := box (fun i ↦ (p.2 i).val)
  have hs : boxes B ⊆ range g := by
    rintro _ ⟨n, p, hp, rfl⟩
    exact ⟨⟨n, fun i ↦ ⟨_, hp i⟩⟩, rfl⟩
  refine (mk_le_mk_of_subset hs).trans (mk_range_le.trans ?_)
  rw [mk_sigma]
  refine (sum_le_mk_mul_iSup _).trans
    ((mul_le_mul' (mk_nat.le.trans hk) (ciSup_le' ?_)).trans_eq (mul_eq_self hk))
  intro n
  rw [mk_arrow, lift_id, lift_id]
  exact (power_le_power_right hb).trans (pow_le hk (lt_aleph0_of_finite _))

private theorem close_boxes (hk : ℵ₀ ≤ κ) {T : Set (Set X)} (ht : #T ≤ κ)
    (g : Set (ℕ → X) → ℕ → X) :
    ∃ B : Set (Set X), T ⊆ B ∧ #B ≤ κ ∧
      ∀ V ∈ boxes B, ∀ j, {g V j} ∈ B := by
  let add (C : Set (Set X)) := C ∪ ⋃ v : boxes C, range (fun j ↦ ({g v.val j} : Set X))
  let F : ℕ → Set (Set X) := Nat.rec T (fun _ C ↦ add C)
  have hmono : Monotone F := monotone_nat_of_le_succ fun _ ↦ subset_union_left
  have hm (n : ℕ) : #↥(F n) ≤ κ := by
    induction n with
    | zero => exact ht
    | succ n ih =>
      have h : #(⋃ v : boxes (F n), range (fun j ↦ ({g v.val j} : Set X))) ≤ κ :=
        (mk_iUnion_le _).trans ((mul_le_mul' (mk_boxes_le hk ih)
          (ciSup_le' fun _ ↦ mk_range_le.trans (mk_nat.le.trans hk))).trans_eq
            (mul_eq_self hk))
      exact (mk_union_le _ _).trans ((add_le_add ih h).trans_eq (add_eq_self hk))
  refine ⟨⋃ n, F n, subset_iUnion F 0, (mk_iUnion_le _).trans
    ((mul_le_mul' (mk_nat.le.trans hk) (ciSup_le' hm)).trans_eq (mul_eq_self hk)), ?_⟩
  rintro _ ⟨n, p, hp, rfl⟩ j
  choose m h using fun i ↦ mem_iUnion.mp (hp i)
  obtain ⟨k, hk⟩ := (finite_range m).bddAbove
  have hbox : box p ∈ boxes (F k) :=
    ⟨n, p, fun i ↦ hmono (hk (mem_range_self i)) (h i), rfl⟩
  exact mem_iUnion.mpr ⟨k + 1, Or.inr
    (mem_iUnion.mpr ⟨⟨box p, hbox⟩, mem_range_self j⟩)⟩

/-- If a power has a large cover, select a point x such that each finite
test around it has a witness y whose coordinate singletons are available.
Every additional basic test at y still fails to give a small subcover. -/
theorem bad_boxes (hk : ℵ₀ ≤ κ) {T : Set (Set X)} (ht : #T ≤ κ)
    {U : Set (Set (ℕ → X))} (hu : Bad κ U univ) :
    ∃ (B : Set (Set X)) (x : ℕ → X), T ⊆ B ∧
      ∀ (n : ℕ) (p : Fin n → Set X), (∀ i, p i ∈ B) → x ∈ box p →
        ∃ y ∈ box p, (∀ j, {y j} ∈ B) ∧
          ∀ q : Fin n → Set X, (∀ i, q i ∈ T) → y ∈ box q →
            Bad κ U (box p ∩ box q) := by
  classical
  have htest := mk_boxes_le hk ht
  obtain ⟨w, _⟩ := avoid_good hk hu htest
  have witness (V : Set (ℕ → X)) : ∃ y, Bad κ U V →
      y ∈ V ∧ ∀ W ∈ boxes T, y ∈ W → Bad κ U (V ∩ W) := by
    by_cases hv : Bad κ U V
    · obtain ⟨y, hy⟩ := avoid_good hk hv htest
      exact ⟨y, fun _ ↦ hy⟩
    exact ⟨w, fun h ↦ (hv h).elim⟩
  choose g hg using witness
  obtain ⟨B, hs, hb, hcl⟩ := close_boxes hk ht g
  obtain ⟨x, _, hx⟩ := avoid_good hk hu (mk_boxes_le hk hb)
  refine ⟨B, x, hs, fun n p hp hxp ↦ ?_⟩
  have hv : box p ∈ boxes B := ⟨n, p, hp, rfl⟩
  have hbad : Bad κ U (box p) := by simpa only [univ_inter] using hx _ hv hxp
  obtain ⟨hy, hy'⟩ := hg _ hbad
  exact ⟨_, hy, hcl _ hv, fun q hq ↦ hy' _ ⟨n, q, hq, rfl⟩⟩

assert_standard_axioms bad_boxes

end TopologyByExample.Cardinals.SingularTests

end

end _Consolidated_014

-- Source: TopologyByExample.Cardinals.LargePowerSingularGeneric
section _Consolidated_015

/-!
# A test criterion for small Lindelöf degree in a countable power

For each coordinate, either the chosen point has an available singleton
test, or each stage gives a different point in its current test. Move to
a later test excluding that different point. A limit in the latter case
must work even when replacing the approximating points by arbitrary
members of the corresponding later tests. Every point of a bad cylinder
can then be approximated in the relevant coordinates, giving a contradiction
to the cover at the resulting limit point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Cardinal Filter Topology

namespace TopologyByExample.Cardinals.SingularTests

variable {X I : Type} [LinearOrder I] [Nonempty I] {κ : Cardinal.{0}}

/-- A witness in each finite cylinder, with a later test separating
all the coordinates where a singleton is unavailable. -/
private theorem steps (hk : ℵ₀ ≤ κ) (P : X → I → Set X)
    (hp : ∀ x i, x ∈ P x i)
    (hs : ∀ x y, x ≠ y → ∃ i, ∀ j ≥ i, y ∉ P x j)
    {T : Set (Set X)} (ht : #T ≤ κ) (hpt : ∀ x i, P x i ∈ T)
    {U : Set (Set (ℕ → X))} (hu : Bad κ U univ) :
    ∃ (x : ℕ → X) (D : Set X) (s : ℕ → I) (y : ℕ → ℕ → X), Monotone s ∧
      (∀ j, x j ∉ D → ∀ᶠ n in atTop, y n j ∈ P (x j) (s n) ∧
        y n j ∉ P (x j) (s (n + 1))) ∧
      ∀ n, Bad κ U {z | ∀ j < n, (x j ∈ D → z j = x j) ∧
        z j ∈ P (y n j) (s (n + 1))} := by
  classical
  obtain ⟨B, x, hB, hx⟩ := bad_boxes hk ht hu
  let D : Set X := {a | {a} ∈ B}
  let p (n : ℕ) (i : I) (j : Fin n) :=
    if x j.val ∈ D then ({x j.val} : Set X) else P (x j.val) i
  have h (n : ℕ) (i : I) := hx n (p n i)
    (by
      intro j
      unfold p
      split
      · assumption
      exact hB (hpt _ _))
    (by
      intro j
      unfold p
      split
      · exact rfl
      exact hp _ _)
  choose Y hY hD hbad using h
  have next (n : ℕ) (i : I) :
      ∃ k ≥ i, ∀ j < n, x j ∉ D → Y n i j ∉ P (x j) k := by
    let J := {j : Fin n // x j.val ∉ D}
    have hne (j : J) : x j.val.val ≠ Y n i j.val.val := by
      intro he
      exact j.property (he.symm ▸ (show Y n i j.val.val ∈ D from hD n i _))
    choose k hk using fun j : J ↦ hs _ _ (hne j)
    obtain ⟨t, ht⟩ := (finite_range k).bddAbove
    refine ⟨max i t, le_max_left _ _, fun j hj hd ↦ ?_⟩
    let a : J := ⟨⟨j, hj⟩, hd⟩
    exact hk a _ ((ht (mem_range_self a)).trans (le_max_right _ _))
  choose step hle hn using next
  let s : ℕ → I := Nat.rec (Classical.arbitrary I) fun n i ↦ step n i
  refine ⟨x, D, s, fun n ↦ Y n (s n), monotone_nat_of_le_succ fun n ↦ hle n _, ?_, ?_⟩
  · intro j hj
    filter_upwards [eventually_gt_atTop j] with n hjn
    have h := hY n (s n) ⟨j, hjn⟩
    exact ⟨by simpa [p, hj] using h, hn n (s n) j hjn hj⟩
  intro n
  let q (j : Fin n) := P (Y n (s n) j.val) (s (n + 1))
  have hw := hbad n (s n) q (fun _ ↦ hpt _ _) (fun _ ↦ hp _ _)
  rintro ⟨W, hu, hm, hc⟩
  refine hw ⟨W, hu, hm, fun z hz ↦ hc ?_⟩
  intro j hj
  refine ⟨fun he ↦ ?_, hz.2 ⟨j, hj⟩⟩
  have h := hz.1 ⟨j, hj⟩
  simpa [p, he] using h

variable [TopologicalSpace X]

/-- A small collection of separating tests with stable limits gives a
bound on the Lindelöf degree of the countable power. -/
theorem power_lindelof_of_tests (hk : ℵ₀ ≤ κ) (P : X → I → Set X)
    (hp : ∀ x i, x ∈ P x i)
    (hs : ∀ x y, x ≠ y → ∃ i, ∀ j ≥ i, y ∉ P x j)
    {T : Set (Set X)} (ht : #T ≤ κ) (hpt : ∀ x i, P x i ∈ T)
    (hl : ∀ (x : X) (s : ℕ → I) (y : ℕ → X), Monotone s →
      (∀ᶠ n in atTop, y n ∈ P x (s n) ∧ y n ∉ P x (s (n + 1))) →
        ∃ z : X, ∀ u : ℕ → X, (∀ᶠ n in atTop, u n ∈ P (y n) (s (n + 1))) →
          Tendsto u atTop (𝓝 z)) :
    lindelofDegree (ℕ → X) ≤ κ := by
  refine (lindelofDegree_le_iff hk).mpr fun U ho hc ↦ ?_
  suffices h : ¬ Bad κ U univ by
    obtain ⟨W, hs, hm, he⟩ := not_not.mp h
    exact ⟨W, hs, hm, Set.eq_univ_of_forall fun _ ↦ he (mem_univ _)⟩
  intro hu
  obtain ⟨x, D, s, y, hm, hy, hbad⟩ := steps hk P hp hs ht hpt hu
  have hlim (j : ℕ) : ∃ z : X, ∀ u : ℕ → X, (∀ᶠ n in atTop,
      (x j ∈ D → u n = x j) ∧ u n ∈ P (y n j) (s (n + 1))) → Tendsto u atTop (𝓝 z) := by
    by_cases hd : x j ∈ D
    · refine ⟨x j, fun u h ↦ tendsto_const_nhds.congr' ?_⟩
      filter_upwards [h] with n hn
      exact (hn.1 hd).symm
    obtain ⟨z, hz⟩ := hl (x j) s (fun n ↦ y n j) hm (hy j hd)
    exact ⟨z, fun u h ↦ hz u (h.mono fun _ h ↦ h.2)⟩
  choose z hz using hlim
  obtain ⟨V, hv, hV⟩ := mem_sUnion.mp (show z ∈ ⋃₀ U from hc.symm ▸ mem_univ _)
  have ex (n : ℕ) : ∃ u : ℕ → X, u ∉ V ∧ ∀ j < n,
      (x j ∈ D → u j = x j) ∧ u j ∈ P (y n j) (s (n + 1)) := by
    by_contra h
    refine hbad n ⟨{V}, singleton_subset_iff.mpr hv, ?_, ?_⟩
    · rw [mk_singleton]
      exact one_le_aleph0.trans hk
    · rw [sUnion_singleton]
      exact fun u hu ↦ of_not_not fun hn ↦ h ⟨u, hn, hu⟩
  choose u hn hu using ex
  have htu : Tendsto u atTop (𝓝 z) := by
    refine tendsto_pi_nhds.mpr fun j ↦ hz j _ ?_
    filter_upwards [eventually_gt_atTop j] with n hj
    exact hu n j hj
  obtain ⟨n, h⟩ := (htu.eventually ((ho _ hv).eventually_mem hV)).exists
  exact hn n h

assert_standard_axioms power_lindelof_of_tests

end TopologyByExample.Cardinals.SingularTests

end

end _Consolidated_015

-- Source: TopologyByExample.Cardinals.Operators
section _Consolidated_016

/-!
# Operator calculus for topological cardinal functions

This module establishes how topological cardinal functions behave under disjoint sums, products,
subspaces, and continuous surjections.

## Main results

* **Tropical (max-additive) laws for disjoint sums `X ⊕ Y`:**
  Every invariant in the Classic Six satisfies `f (X ⊕ Y) = max (f X) (f Y)`:
  `card_sum`, `weight_sum`, `density_sum`, `cellularity_sum`, `lindelofDegree_sum`, and
  `character_sum`.
* **Product laws for `X × Y`:**
  `card_prod`, `weight_prod`, `character_prod`, `density_prod_le`,
  `lindelofDegree_prod_compact_right` (via the tube lemma), and exact formulas for
  `Discrete × Y` (`cellularity_prod_discrete_left`, `density_prod_discrete_left`,
  `lindelofDegree_prod_discrete_left`).
* **Subspace, compactness, and surjection laws:**
  `lindelofDegree_compact`, `lindelofDegree_sigmaCompact`, `character_subtype_le`,
  `cellularity_dense_subtype`, `localCharacter_dense_subtype` (for `RegularSpace`), and
  monotonicity of `c`, `d`, `L` under continuous surjections.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set TopologicalSpace Topology Cardinal Filter Function

namespace TopologyByExample.Cardinals

universe u

variable {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]

/-! ### Helper arithmetic -/

private theorem add_eq_max_of_aleph0_le {a b : Cardinal.{u}}
    (ha : (ℵ₀ : Cardinal.{u}) ≤ a) :
    a + b = max a b :=
  Cardinal.add_eq_max ha

private theorem mk_iUnion_le_mul' {ι : Type u} {α : Type u} (f : ι → Set α)
    {κ : Cardinal.{u}} (hκ : ∀ i, #(f i) ≤ κ) :
    #(⋃ i, f i) ≤ #ι * κ := by
  let g : (Σ i : ι, f i) → ⋃ i, f i :=
    fun p ↦ ⟨p.2.val, mem_iUnion.mpr ⟨p.1, p.2.property⟩⟩
  have hsurj : Surjective g := by
    rintro ⟨a, ha⟩
    rcases mem_iUnion.mp ha with ⟨i, hi⟩
    exact ⟨⟨i, ⟨a, hi⟩⟩, rfl⟩
  calc
    #(⋃ i, f i) ≤ #(Σ i : ι, f i) := Cardinal.mk_le_of_surjective hsurj
    _ = Cardinal.sum (fun i : ι ↦ #(f i)) := Cardinal.mk_sigma _
    _ ≤ Cardinal.sum (fun _ : ι ↦ κ) := Cardinal.sum_le_sum _ _ hκ
    _ = #ι * κ := by rw [Cardinal.sum_const, Cardinal.lift_id, Cardinal.lift_id]

/-! ### Disjoint sums: the tropical (max-additive) calculus -/

/-- `card (X ⊕ Y) = max (card X) (card Y)`. -/
theorem card_sum (X Y : Type u) : card (X ⊕ Y) = max (card X) (card Y) := by
  refine le_antisymm ?_ ?_
  · rw [card_le_iff ((aleph0_le_card X).trans (le_max_left _ _)), Cardinal.mk_sum,
      Cardinal.lift_id, Cardinal.lift_id]
    calc
      #X + #Y ≤ card X + card Y := add_le_add (mk_le_card X) (mk_le_card Y)
      _ = max (card X) (card Y) := add_eq_max_of_aleph0_le (aleph0_le_card X)
  · refine max_le ?_ ?_
    · exact max_le_max_left _ (Cardinal.mk_le_of_injective Sum.inl_injective)
    · exact max_le_max_left _ (Cardinal.mk_le_of_injective Sum.inr_injective)

/-- `weight (X ⊕ Y) = max (weight X) (weight Y)`. -/
theorem weight_sum (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    weight (X ⊕ Y) = max (weight X) (weight Y) := by
  refine le_antisymm ?_ (max_le ?_ ?_)
  · have hinf : (ℵ₀ : Cardinal.{u}) ≤ max (weight X) (weight Y) :=
      (aleph0_le_weight X).trans (le_max_left _ _)
    rw [weight_le_iff hinf]
    obtain ⟨BX, hBX, hBXcard⟩ := exists_basis_mk_le_weight X
    obtain ⟨BY, hBY, hBYcard⟩ := exists_basis_mk_le_weight Y
    let B : Set (Set (X ⊕ Y)) :=
      ((fun U ↦ Sum.inl '' U) '' BX) ∪ ((fun V ↦ Sum.inr '' V) '' BY)
    refine ⟨B, ?_, ?_⟩
    · refine isTopologicalBasis_of_isOpen_of_nhds ?_ ?_
      · rintro _ (⟨U, hU, rfl⟩ | ⟨V, hV, rfl⟩)
        · exact isOpenMap_inl U (hBX.isOpen hU)
        · exact isOpenMap_inr V (hBY.isOpen hV)
      · rintro (x | y) W hxW hW
        · have hUopen : IsOpen (Sum.inl ⁻¹' W) := hW.preimage continuous_inl
          obtain ⟨U, hUB, hxU, hUW⟩ := hBX.exists_subset_of_mem_open hxW hUopen
          refine ⟨Sum.inl '' U, Or.inl ⟨U, hUB, rfl⟩, ⟨x, hxU, rfl⟩, ?_⟩
          rintro _ ⟨x', hx', rfl⟩; exact hUW hx'
        · have hVopen : IsOpen (Sum.inr ⁻¹' W) := hW.preimage continuous_inr
          obtain ⟨V, hVB, hyV, hVW⟩ := hBY.exists_subset_of_mem_open hxW hVopen
          refine ⟨Sum.inr '' V, Or.inr ⟨V, hVB, rfl⟩, ⟨y, hyV, rfl⟩, ?_⟩
          rintro _ ⟨y', hy', rfl⟩; exact hVW hy'
    · calc
        #B ≤ #(((fun U ↦ Sum.inl '' U) '' BX) : Set (Set (X ⊕ Y))) +
              #(((fun V ↦ Sum.inr '' V) '' BY) : Set (Set (X ⊕ Y))) := Cardinal.mk_union_le _ _
        _ ≤ #BX + #BY := add_le_add Cardinal.mk_image_le Cardinal.mk_image_le
        _ ≤ weight X + weight Y := add_le_add hBXcard hBYcard
        _ = max (weight X) (weight Y) :=
          add_eq_max_of_aleph0_le (aleph0_le_weight X)
  · rw [weight_le_iff (aleph0_le_weight (X ⊕ Y))]
    obtain ⟨B, hB, hBcard⟩ := exists_basis_mk_le_weight (X ⊕ Y)
    refine ⟨(fun U ↦ Sum.inl ⁻¹' U) '' B, ?_, (Cardinal.mk_image_le).trans hBcard⟩
    refine isTopologicalBasis_of_isOpen_of_nhds ?_ ?_
    · rintro _ ⟨U, hU, rfl⟩; exact (hB.isOpen hU).preimage continuous_inl
    · intro x U hxU hU
      obtain ⟨V, hVB, hxV, hVU⟩ := hB.exists_subset_of_mem_open
        (show Sum.inl x ∈ Sum.inl '' U from ⟨x, hxU, rfl⟩) (isOpenMap_inl U hU)
      refine ⟨Sum.inl ⁻¹' V, ⟨V, hVB, rfl⟩, hxV, fun x' hx' ↦ ?_⟩
      rcases hVU hx' with ⟨x'', hx'', hEq⟩
      exact Sum.inl_injective hEq ▸ hx''
  · rw [weight_le_iff (aleph0_le_weight (X ⊕ Y))]
    obtain ⟨B, hB, hBcard⟩ := exists_basis_mk_le_weight (X ⊕ Y)
    refine ⟨(fun U ↦ Sum.inr ⁻¹' U) '' B, ?_, (Cardinal.mk_image_le).trans hBcard⟩
    refine isTopologicalBasis_of_isOpen_of_nhds ?_ ?_
    · rintro _ ⟨U, hU, rfl⟩; exact (hB.isOpen hU).preimage continuous_inr
    · intro y U hyU hU
      obtain ⟨V, hVB, hyV, hVU⟩ := hB.exists_subset_of_mem_open
        (show Sum.inr y ∈ Sum.inr '' U from ⟨y, hyU, rfl⟩) (isOpenMap_inr U hU)
      refine ⟨Sum.inr ⁻¹' V, ⟨V, hVB, rfl⟩, hyV, fun y' hy' ↦ ?_⟩
      rcases hVU hy' with ⟨y'', hy'', hEq⟩
      exact Sum.inr_injective hEq ▸ hy''

/-- `density (X ⊕ Y) = max (density X) (density Y)`. -/
theorem density_sum (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    density (X ⊕ Y) = max (density X) (density Y) := by
  refine le_antisymm ?_ (max_le ?_ ?_)
  · rw [density_le_iff ((aleph0_le_density X).trans (le_max_left _ _))]
    obtain ⟨DX, hDX, hDXcard⟩ := exists_dense_mk_le_density X
    obtain ⟨DY, hDY, hDYcard⟩ := exists_dense_mk_le_density Y
    refine ⟨(Sum.inl '' DX) ∪ (Sum.inr '' DY), ?_, ?_⟩
    · rw [dense_iff_inter_open]
      intro U hU ⟨p, hpU⟩
      rcases p with x | y
      · obtain ⟨x', hx'U, hx'D⟩ :=
          hDX.inter_open_nonempty (Sum.inl ⁻¹' U) (hU.preimage continuous_inl) ⟨x, hpU⟩
        exact ⟨Sum.inl x', hx'U, Or.inl ⟨x', hx'D, rfl⟩⟩
      · obtain ⟨y', hy'U, hy'D⟩ :=
          hDY.inter_open_nonempty (Sum.inr ⁻¹' U) (hU.preimage continuous_inr) ⟨y, hpU⟩
        exact ⟨Sum.inr y', hy'U, Or.inr ⟨y', hy'D, rfl⟩⟩
    · calc
        #((Sum.inl '' DX) ∪ (Sum.inr '' DY) : Set (X ⊕ Y))
          ≤ #(Sum.inl '' DX) + #(Sum.inr '' DY) := Cardinal.mk_union_le _ _
        _ ≤ #DX + #DY := add_le_add Cardinal.mk_image_le Cardinal.mk_image_le
        _ ≤ density X + density Y := add_le_add hDXcard hDYcard
        _ = max (density X) (density Y) :=
          add_eq_max_of_aleph0_le (aleph0_le_density X)
  · rw [density_le_iff (aleph0_le_density (X ⊕ Y))]
    obtain ⟨D, hD, hDcard⟩ := exists_dense_mk_le_density (X ⊕ Y)
    refine ⟨Sum.inl ⁻¹' D, ?_, ?_⟩
    · rw [dense_iff_inter_open]
      intro U hU hne
      obtain ⟨p, hpU, hpD⟩ := hD.inter_open_nonempty (Sum.inl '' U) (isOpenMap_inl U hU)
        (hne.image Sum.inl)
      rcases hpU with ⟨x, hxU, rfl⟩
      exact ⟨x, hxU, hpD⟩
    · exact (Cardinal.mk_le_of_injective
        (f := fun x : (Sum.inl ⁻¹' D : Set X) ↦ (⟨Sum.inl x.val, x.property⟩ : D))
        fun _ _ h ↦ Subtype.ext (Sum.inl_injective (congrArg Subtype.val h))).trans hDcard
  · rw [density_le_iff (aleph0_le_density (X ⊕ Y))]
    obtain ⟨D, hD, hDcard⟩ := exists_dense_mk_le_density (X ⊕ Y)
    refine ⟨Sum.inr ⁻¹' D, ?_, ?_⟩
    · rw [dense_iff_inter_open]
      intro U hU hne
      obtain ⟨p, hpU, hpD⟩ := hD.inter_open_nonempty (Sum.inr '' U) (isOpenMap_inr U hU)
        (hne.image Sum.inr)
      rcases hpU with ⟨y, hyU, rfl⟩
      exact ⟨y, hyU, hpD⟩
    · exact (Cardinal.mk_le_of_injective
        (f := fun y : (Sum.inr ⁻¹' D : Set Y) ↦ (⟨Sum.inr y.val, y.property⟩ : D))
        fun _ _ h ↦ Subtype.ext (Sum.inr_injective (congrArg Subtype.val h))).trans hDcard

/-- `cellularity (X ⊕ Y) = max (cellularity X) (cellularity Y)`. -/
theorem cellularity_sum (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    cellularity (X ⊕ Y) = max (cellularity X) (cellularity Y) := by
  refine le_antisymm ?_ (max_le ?_ ?_)
  · rw [cellularity_le_iff ((aleph0_le_cellularity X).trans (le_max_left _ _))]
    intro U hopen hdisj
    let UX : Set (Set X) := {V : Set X | ∃ u ∈ U, V = Sum.inl ⁻¹' u ∧ V.Nonempty}
    let UY : Set (Set Y) := {V : Set Y | ∃ u ∈ U, V = Sum.inr ⁻¹' u ∧ V.Nonempty}
    have hUXopen : ∀ v ∈ UX, IsOpen v ∧ v.Nonempty := by
      rintro v ⟨u, hu, rfl, hne⟩; exact ⟨(hopen u hu).1.preimage continuous_inl, hne⟩
    have hUXdisj : UX.PairwiseDisjoint id := by
      rintro v₁ ⟨u₁, hu₁, rfl, -⟩ v₂ ⟨u₂, hu₂, rfl, -⟩ hne
      have hne' : u₁ ≠ u₂ := fun h ↦ hne (congrArg (Sum.inl ⁻¹' ·) h)
      exact (hdisj hu₁ hu₂ hne').preimage Sum.inl
    have hUYopen : ∀ v ∈ UY, IsOpen v ∧ v.Nonempty := by
      rintro v ⟨u, hu, rfl, hne⟩; exact ⟨(hopen u hu).1.preimage continuous_inr, hne⟩
    have hUYdisj : UY.PairwiseDisjoint id := by
      rintro v₁ ⟨u₁, hu₁, rfl, -⟩ v₂ ⟨u₂, hu₂, rfl, -⟩ hne
      have hne' : u₁ ≠ u₂ := fun h ↦ hne (congrArg (Sum.inr ⁻¹' ·) h)
      exact (hdisj hu₁ hu₂ hne').preimage Sum.inr
    have hUXle : #UX ≤ cellularity X := mk_le_cellularity hUXopen hUXdisj
    have hUYle : #UY ≤ cellularity Y := mk_le_cellularity hUYopen hUYdisj
    let U₁ : Set (Set (X ⊕ Y)) := {u ∈ U | (Sum.inl ⁻¹' u).Nonempty}
    let U₂ : Set (Set (X ⊕ Y)) := {u ∈ U | (Sum.inr ⁻¹' u).Nonempty}
    have hUsub : U ⊆ U₁ ∪ U₂ := by
      intro u hu
      rcases (hopen u hu).2 with ⟨x | y, hp⟩
      · exact Or.inl ⟨hu, ⟨x, hp⟩⟩
      · exact Or.inr ⟨hu, ⟨y, hp⟩⟩
    have hU₁le : #U₁ ≤ #UX := by
      refine Cardinal.mk_le_of_injective
        (f := fun u : U₁ ↦ (⟨Sum.inl ⁻¹' u.val, ⟨u.val, u.property.1, rfl, u.property.2⟩⟩ : UX)) ?_
      intro u₁ u₂ h
      by_contra hne
      have hd : Disjoint (Sum.inl ⁻¹' u₁.val) (Sum.inl ⁻¹' u₂.val) :=
        (hdisj u₁.property.1 u₂.property.1 (fun h' ↦ hne (Subtype.ext h'))).preimage Sum.inl
      have heq : Sum.inl ⁻¹' u₁.val = Sum.inl ⁻¹' u₂.val := congrArg Subtype.val h
      rw [heq] at hd
      rcases u₂.property.2 with ⟨x, hx⟩
      exact Set.disjoint_left.mp hd hx hx
    have hU₂le : #U₂ ≤ #UY := by
      refine Cardinal.mk_le_of_injective
        (f := fun u : U₂ ↦ (⟨Sum.inr ⁻¹' u.val, ⟨u.val, u.property.1, rfl, u.property.2⟩⟩ : UY)) ?_
      intro u₁ u₂ h
      by_contra hne
      have hd : Disjoint (Sum.inr ⁻¹' u₁.val) (Sum.inr ⁻¹' u₂.val) :=
        (hdisj u₁.property.1 u₂.property.1 (fun h' ↦ hne (Subtype.ext h'))).preimage Sum.inr
      have heq : Sum.inr ⁻¹' u₁.val = Sum.inr ⁻¹' u₂.val := congrArg Subtype.val h
      rw [heq] at hd
      rcases u₂.property.2 with ⟨y, hy⟩
      exact Set.disjoint_left.mp hd hy hy
    calc
      #U ≤ #((U₁ ∪ U₂ : Set (Set (X ⊕ Y)))) := Cardinal.mk_le_mk_of_subset hUsub
      _ ≤ #U₁ + #U₂ := Cardinal.mk_union_le U₁ U₂
      _ ≤ #UX + #UY := add_le_add hU₁le hU₂le
      _ ≤ cellularity X + cellularity Y := add_le_add hUXle hUYle
      _ = max (cellularity X) (cellularity Y) :=
        add_eq_max_of_aleph0_le (aleph0_le_cellularity X)
  · rw [cellularity_le_iff (aleph0_le_cellularity (X ⊕ Y))]
    intro U hopen hdisj
    let V : Set (Set (X ⊕ Y)) := (fun u ↦ Sum.inl '' u) '' U
    have hVopen : ∀ v ∈ V, IsOpen v ∧ v.Nonempty := by
      rintro _ ⟨u, hu, rfl⟩; exact ⟨isOpenMap_inl u (hopen u hu).1, (hopen u hu).2.image Sum.inl⟩
    have hVdisj : V.PairwiseDisjoint id := by
      rintro _ ⟨u₁, hu₁, rfl⟩ _ ⟨u₂, hu₂, rfl⟩ hne
      exact Set.disjoint_image_of_injective Sum.inl_injective
        (hdisj hu₁ hu₂ (fun h ↦ hne (congrArg (Sum.inl '' ·) h)))
    have hinj : Set.InjOn (fun u : Set X ↦ (Sum.inl : X → X ⊕ Y) '' u) U :=
      fun _ _ _ _ h ↦ Sum.inl_injective.image_injective h
    calc
      #U = #V := (Cardinal.mk_image_eq_of_injOn _ _ hinj).symm
      _ ≤ cellularity (X ⊕ Y) := mk_le_cellularity hVopen hVdisj
  · rw [cellularity_le_iff (aleph0_le_cellularity (X ⊕ Y))]
    intro U hopen hdisj
    let V : Set (Set (X ⊕ Y)) := (fun u ↦ Sum.inr '' u) '' U
    have hVopen : ∀ v ∈ V, IsOpen v ∧ v.Nonempty := by
      rintro _ ⟨u, hu, rfl⟩; exact ⟨isOpenMap_inr u (hopen u hu).1, (hopen u hu).2.image Sum.inr⟩
    have hVdisj : V.PairwiseDisjoint id := by
      rintro _ ⟨u₁, hu₁, rfl⟩ _ ⟨u₂, hu₂, rfl⟩ hne
      exact Set.disjoint_image_of_injective Sum.inr_injective
        (hdisj hu₁ hu₂ (fun h ↦ hne (congrArg (Sum.inr '' ·) h)))
    have hinj : Set.InjOn (fun u : Set Y ↦ (Sum.inr : Y → X ⊕ Y) '' u) U :=
      fun _ _ _ _ h ↦ Sum.inr_injective.image_injective h
    calc
      #U = #V := (Cardinal.mk_image_eq_of_injOn _ _ hinj).symm
      _ ≤ cellularity (X ⊕ Y) := mk_le_cellularity hVopen hVdisj

/-- `lindelofDegree (X ⊕ Y) = max (lindelofDegree X) (lindelofDegree Y)`. -/
theorem lindelofDegree_sum (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    lindelofDegree (X ⊕ Y) = max (lindelofDegree X) (lindelofDegree Y) := by
  refine le_antisymm ?_ (max_le ?_ ?_)
  · rw [lindelofDegree_le_iff ((aleph0_le_lindelofDegree X).trans (le_max_left _ _))]
    intro U hopen hcov
    let UX : Set (Set X) := (fun u ↦ Sum.inl ⁻¹' u) '' U
    let UY : Set (Set Y) := (fun u ↦ Sum.inr ⁻¹' u) '' U
    have hUXopen : ∀ v ∈ UX, IsOpen v := by
      rintro _ ⟨u, hu, rfl⟩; exact (hopen u hu).preimage continuous_inl
    have hUXcov : ⋃₀ UX = Set.univ := by
      ext x
      simp only [mem_sUnion, mem_univ, iff_true]
      have hx : Sum.inl x ∈ ⋃₀ U := by rw [hcov]; trivial
      rcases mem_sUnion.mp hx with ⟨u, hu, hxu⟩
      exact ⟨Sum.inl ⁻¹' u, ⟨u, hu, rfl⟩, hxu⟩
    have hUYopen : ∀ v ∈ UY, IsOpen v := by
      rintro _ ⟨u, hu, rfl⟩; exact (hopen u hu).preimage continuous_inr
    have hUYcov : ⋃₀ UY = Set.univ := by
      ext y
      simp only [mem_sUnion, mem_univ, iff_true]
      have hy : Sum.inr y ∈ ⋃₀ U := by rw [hcov]; trivial
      rcases mem_sUnion.mp hy with ⟨u, hu, hyu⟩
      exact ⟨Sum.inr ⁻¹' u, ⟨u, hu, rfl⟩, hyu⟩
    obtain ⟨VX, hVXsub, hVXcard, hVXcov⟩ := exists_subcover_mk_le_lindelofDegree hUXopen hUXcov
    obtain ⟨VY, hVYsub, hVYcard, hVYcov⟩ := exists_subcover_mk_le_lindelofDegree hUYopen hUYcov
    choose gX hgXU hgXeq using fun v : VX ↦ hVXsub v.property
    choose gY hgYU hgYeq using fun v : VY ↦ hVYsub v.property
    refine ⟨range gX ∪ range gY, ?_, ?_, ?_⟩
    · rintro _ (⟨v, rfl⟩ | ⟨v, rfl⟩)
      · exact hgXU v
      · exact hgYU v
    · calc
        #((range gX ∪ range gY : Set (Set (X ⊕ Y)))) ≤ #(range gX) + #(range gY) :=
          Cardinal.mk_union_le _ _
        _ ≤ #VX + #VY := add_le_add Cardinal.mk_range_le Cardinal.mk_range_le
        _ ≤ lindelofDegree X + lindelofDegree Y := add_le_add hVXcard hVYcard
        _ = max (lindelofDegree X) (lindelofDegree Y) :=
          add_eq_max_of_aleph0_le (aleph0_le_lindelofDegree X)
    · ext p
      simp only [mem_sUnion, mem_univ, iff_true]
      rcases p with x | y
      · have hx : x ∈ ⋃₀ VX := by rw [hVXcov]; trivial
        rcases mem_sUnion.mp hx with ⟨v, hvVX, hxv⟩
        refine ⟨gX ⟨v, hvVX⟩, Or.inl ⟨⟨v, hvVX⟩, rfl⟩, ?_⟩
        have heq : Sum.inl ⁻¹' gX ⟨v, hvVX⟩ = v := hgXeq ⟨v, hvVX⟩
        have hx' : x ∈ Sum.inl ⁻¹' gX ⟨v, hvVX⟩ := heq.symm ▸ hxv
        exact hx'
      · have hy : y ∈ ⋃₀ VY := by rw [hVYcov]; trivial
        rcases mem_sUnion.mp hy with ⟨v, hvVY, hyv⟩
        refine ⟨gY ⟨v, hvVY⟩, Or.inr ⟨⟨v, hvVY⟩, rfl⟩, ?_⟩
        have heq : Sum.inr ⁻¹' gY ⟨v, hvVY⟩ = v := hgYeq ⟨v, hvVY⟩
        have hy' : y ∈ Sum.inr ⁻¹' gY ⟨v, hvVY⟩ := heq.symm ▸ hyv
        exact hy'
  · rw [lindelofDegree_le_iff (aleph0_le_lindelofDegree (X ⊕ Y))]
    intro U hopen hcov
    let 𝒲 : Set (Set (X ⊕ Y)) := insert (range Sum.inr) ((fun u ↦ Sum.inl '' u) '' U)
    have h𝒲open : ∀ w ∈ 𝒲, IsOpen w := by
      rintro w (rfl | ⟨u, hu, rfl⟩)
      · exact isOpen_range_inr
      · exact isOpenMap_inl u (hopen u hu)
    have h𝒲cov : ⋃₀ 𝒲 = Set.univ := by
      ext (x | y)
      · simp only [mem_sUnion, mem_univ, iff_true]
        have hx : x ∈ ⋃₀ U := by rw [hcov]; trivial
        rcases mem_sUnion.mp hx with ⟨u, hu, hxu⟩
        exact ⟨Sum.inl '' u, Or.inr ⟨u, hu, rfl⟩, ⟨x, hxu, rfl⟩⟩
      · simp only [mem_sUnion, mem_univ, iff_true]
        exact ⟨range Sum.inr, Or.inl rfl, ⟨y, rfl⟩⟩
    obtain ⟨V, hVsub, hVcard, hVcov⟩ := exists_subcover_mk_le_lindelofDegree h𝒲open h𝒲cov
    let V' : Set (Set (X ⊕ Y)) := {v ∈ V | v ≠ range Sum.inr}
    refine ⟨(fun v ↦ Sum.inl ⁻¹' v) '' V', ?_, ?_, ?_⟩
    · rintro _ ⟨v, ⟨hvV, hvne⟩, rfl⟩
      rcases hVsub hvV with rfl | ⟨u, hu, rfl⟩
      · exact absurd rfl hvne
      · simpa [Set.preimage_image_eq u Sum.inl_injective] using hu
    · exact (Cardinal.mk_image_le).trans
        ((Cardinal.mk_le_mk_of_subset (s := V') (t := V) fun _ h ↦ h.1).trans hVcard)
    · ext x
      simp only [mem_sUnion, mem_univ, iff_true]
      have hx : Sum.inl x ∈ ⋃₀ V := by rw [hVcov]; trivial
      rcases mem_sUnion.mp hx with ⟨v, hvV, hxv⟩
      have hvne : v ≠ range Sum.inr := by
        rintro rfl
        rcases hxv with ⟨y, hy⟩
        exact Sum.inl_ne_inr hy.symm
      exact ⟨Sum.inl ⁻¹' v, ⟨v, ⟨hvV, hvne⟩, rfl⟩, hxv⟩
  · rw [lindelofDegree_le_iff (aleph0_le_lindelofDegree (X ⊕ Y))]
    intro U hopen hcov
    let 𝒲 : Set (Set (X ⊕ Y)) := insert (range Sum.inl) ((fun u ↦ Sum.inr '' u) '' U)
    have h𝒲open : ∀ w ∈ 𝒲, IsOpen w := by
      rintro w (rfl | ⟨u, hu, rfl⟩)
      · exact isOpen_range_inl
      · exact isOpenMap_inr u (hopen u hu)
    have h𝒲cov : ⋃₀ 𝒲 = Set.univ := by
      ext (x | y)
      · simp only [mem_sUnion, mem_univ, iff_true]
        exact ⟨range Sum.inl, Or.inl rfl, ⟨x, rfl⟩⟩
      · simp only [mem_sUnion, mem_univ, iff_true]
        have hy : y ∈ ⋃₀ U := by rw [hcov]; trivial
        rcases mem_sUnion.mp hy with ⟨u, hu, hyu⟩
        exact ⟨Sum.inr '' u, Or.inr ⟨u, hu, rfl⟩, ⟨y, hyu, rfl⟩⟩
    obtain ⟨V, hVsub, hVcard, hVcov⟩ := exists_subcover_mk_le_lindelofDegree h𝒲open h𝒲cov
    let V' : Set (Set (X ⊕ Y)) := {v ∈ V | v ≠ range Sum.inl}
    refine ⟨(fun v ↦ Sum.inr ⁻¹' v) '' V', ?_, ?_, ?_⟩
    · rintro _ ⟨v, ⟨hvV, hvne⟩, rfl⟩
      rcases hVsub hvV with rfl | ⟨u, hu, rfl⟩
      · exact absurd rfl hvne
      · simpa [Set.preimage_image_eq u Sum.inr_injective] using hu
    · exact (Cardinal.mk_image_le).trans
        ((Cardinal.mk_le_mk_of_subset (s := V') (t := V) fun _ h ↦ h.1).trans hVcard)
    · ext y
      simp only [mem_sUnion, mem_univ, iff_true]
      have hy : Sum.inr y ∈ ⋃₀ V := by rw [hVcov]; trivial
      rcases mem_sUnion.mp hy with ⟨v, hvV, hyv⟩
      have hvne : v ≠ range Sum.inl := by
        rintro rfl
        rcases hyv with ⟨x, hx⟩
        exact Sum.inl_ne_inr hx
      exact ⟨Sum.inr ⁻¹' v, ⟨v, ⟨hvV, hvne⟩, rfl⟩, hyv⟩

/-- Local character at `Sum.inl x` in `X ⊕ Y` equals `localCharacter X x`. -/
theorem localCharacter_inl (x : X) :
    localCharacter (X ⊕ Y) (Sum.inl x) = localCharacter X x := by
  refine le_antisymm ?_ ?_
  · obtain ⟨B, hopen, hbase, hcard⟩ := exists_nhds_basis_mk_eq_localCharacter x
    rw [← hcard]
    refine (localCharacter_le_of_basis (B := (fun u ↦ Sum.inl '' u) '' B) ?_ ?_).trans
      Cardinal.mk_image_le
    · rintro _ ⟨u, hu, rfl⟩
      exact ⟨isOpenMap_inl u (hopen u hu).1, ⟨x, (hopen u hu).2, rfl⟩⟩
    · intro U hU hxU
      obtain ⟨u, huB, huSub⟩ := hbase (Sum.inl ⁻¹' U) (hU.preimage continuous_inl) hxU
      refine ⟨Sum.inl '' u, ⟨u, huB, rfl⟩, ?_⟩
      rintro _ ⟨x', hx', rfl⟩; exact huSub hx'
  · obtain ⟨B, hopen, hbase, hcard⟩ :=
      exists_nhds_basis_mk_eq_localCharacter (X := X ⊕ Y) (Sum.inl x)
    rw [← hcard]
    refine (localCharacter_le_of_basis (B := (fun u ↦ Sum.inl ⁻¹' u) '' B) ?_ ?_).trans
      Cardinal.mk_image_le
    · rintro _ ⟨u, hu, rfl⟩
      exact ⟨(hopen u hu).1.preimage continuous_inl, (hopen u hu).2⟩
    · intro U hU hxU
      obtain ⟨u, huB, huSub⟩ := hbase (Sum.inl '' U) (isOpenMap_inl U hU) ⟨x, hxU, rfl⟩
      refine ⟨Sum.inl ⁻¹' u, ⟨u, huB, rfl⟩, fun x' hx' ↦ ?_⟩
      rcases huSub hx' with ⟨x'', hx'', hEq⟩
      exact Sum.inl_injective hEq ▸ hx''

/-- Local character at `Sum.inr y` in `X ⊕ Y` equals `localCharacter Y y`. -/
theorem localCharacter_inr (y : Y) :
    localCharacter (X ⊕ Y) (Sum.inr y) = localCharacter Y y := by
  refine le_antisymm ?_ ?_
  · obtain ⟨B, hopen, hbase, hcard⟩ := exists_nhds_basis_mk_eq_localCharacter y
    rw [← hcard]
    refine (localCharacter_le_of_basis (B := (fun u ↦ Sum.inr '' u) '' B) ?_ ?_).trans
      Cardinal.mk_image_le
    · rintro _ ⟨u, hu, rfl⟩
      exact ⟨isOpenMap_inr u (hopen u hu).1, ⟨y, (hopen u hu).2, rfl⟩⟩
    · intro U hU hyU
      obtain ⟨u, huB, huSub⟩ := hbase (Sum.inr ⁻¹' U) (hU.preimage continuous_inr) hyU
      refine ⟨Sum.inr '' u, ⟨u, huB, rfl⟩, ?_⟩
      rintro _ ⟨y', hy', rfl⟩; exact huSub hy'
  · obtain ⟨B, hopen, hbase, hcard⟩ :=
      exists_nhds_basis_mk_eq_localCharacter (X := X ⊕ Y) (Sum.inr y)
    rw [← hcard]
    refine (localCharacter_le_of_basis (B := (fun u ↦ Sum.inr ⁻¹' u) '' B) ?_ ?_).trans
      Cardinal.mk_image_le
    · rintro _ ⟨u, hu, rfl⟩
      exact ⟨(hopen u hu).1.preimage continuous_inr, (hopen u hu).2⟩
    · intro U hU hyU
      obtain ⟨u, huB, huSub⟩ := hbase (Sum.inr '' U) (isOpenMap_inr U hU) ⟨y, hyU, rfl⟩
      refine ⟨Sum.inr ⁻¹' u, ⟨u, huB, rfl⟩, fun y' hy' ↦ ?_⟩
      rcases huSub hy' with ⟨y'', hy'', hEq⟩
      exact Sum.inr_injective hEq ▸ hy''

/-- `character (X ⊕ Y) = max (character X) (character Y)`. -/
theorem character_sum (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    character (X ⊕ Y) = max (character X) (character Y) := by
  refine le_antisymm ?_ (max_le ?_ ?_)
  · refine max_le ((aleph0_le_character X).trans (le_max_left _ _)) (ciSup_le' ?_)
    rintro (x | y)
    · rw [localCharacter_inl]
      exact (localCharacter_le_character x).trans (le_max_left _ _)
    · rw [localCharacter_inr]
      exact (localCharacter_le_character y).trans (le_max_right _ _)
  · refine max_le (aleph0_le_character (X ⊕ Y)) (ciSup_le' fun x ↦ ?_)
    rw [← localCharacter_inl (Y := Y) x]
    exact localCharacter_le_character (Sum.inl x)
  · refine max_le (aleph0_le_character (X ⊕ Y)) (ciSup_le' fun y ↦ ?_)
    rw [← localCharacter_inr (X := X) y]
    exact localCharacter_le_character (Sum.inr y)

/-! ### Compactness, subspaces, and continuous surjections -/

/-- Every compact space has Lindelöf degree `ℵ₀`. -/
theorem lindelofDegree_compact (X : Type u) [TopologicalSpace X] [CompactSpace X] :
    lindelofDegree X = (ℵ₀ : Cardinal.{u}) :=
  lindelofDegree_eq_aleph0_iff.mpr inferInstance

/-- Every `σ`-compact space has Lindelöf degree `ℵ₀`. -/
theorem lindelofDegree_sigmaCompact (X : Type u) [TopologicalSpace X] [SigmaCompactSpace X] :
    lindelofDegree X = (ℵ₀ : Cardinal.{u}) :=
  lindelofDegree_eq_aleph0_iff.mpr inferInstance

omit [TopologicalSpace X] in
/-- Subspace monotonicity of cardinality: `card Y ≤ card X`. -/
theorem card_subtype_le (S : Set X) : card S ≤ card X :=
  max_le_max_left _ (Cardinal.mk_set_le S)

/-- Subspace monotonicity of character: `character S ≤ character X`. -/
theorem character_subtype_le (S : Set X) : character S ≤ character X := by
  rw [character_le_iff (aleph0_le_character X)]
  intro x
  obtain ⟨B, hopen, hbase, hcard⟩ := exists_nhds_basis_mk_eq_localCharacter x.val
  refine ⟨(fun u : Set X ↦ (Subtype.val : S → X) ⁻¹' u) '' B, ?_, ?_,
    (Cardinal.mk_image_le).trans (hcard.symm ▸ localCharacter_le_character x.val)⟩
  · rintro _ ⟨u, hu, rfl⟩
    exact ⟨(hopen u hu).1.preimage continuous_subtypeVal, (hopen u hu).2⟩
  · intro U hU hxU
    rcases isOpen_induced_iff.mp hU with ⟨V, hVopen, rfl⟩
    obtain ⟨u, huB, huV⟩ := hbase V hVopen hxU
    exact ⟨Subtype.val ⁻¹' u, ⟨u, huB, rfl⟩, preimage_mono huV⟩

/-- Cellularity of a dense subspace equals the cellularity of the ambient space. -/
theorem cellularity_dense_subtype {D : Set X} (hD : Dense D) :
    cellularity D = cellularity X := by
  refine le_antisymm ?_ ?_
  · rw [cellularity_le_iff (aleph0_le_cellularity X)]
    intro U hopen hdisj
    choose V hVopen hVeq using fun u : U ↦ isOpen_induced_iff.mp (hopen u.val u.property).1
    have hVne : ∀ u : U, (V u).Nonempty := by
      intro u
      rcases (hopen u.val u.property).2 with ⟨x, hxu⟩
      have : x ∈ Subtype.val ⁻¹' V u := by rw [hVeq u]; exact hxu
      exact ⟨x.val, this⟩
    have hVdisj : ∀ u₁ u₂ : U, u₁ ≠ u₂ → Disjoint (V u₁) (V u₂) := by
      intro u₁ u₂ hne
      rw [Set.disjoint_iff_inter_eq_empty]
      by_contra hneI
      obtain ⟨z, hzV, hzD⟩ := hD.inter_open_nonempty (V u₁ ∩ V u₂)
        ((hVopen u₁).inter (hVopen u₂)) (Set.ne_empty_iff_nonempty.mp hneI)
      have h1 : (⟨z, hzD⟩ : D) ∈ u₁.val := by rw [← hVeq u₁]; exact hzV.1
      have h2 : (⟨z, hzD⟩ : D) ∈ u₂.val := by rw [← hVeq u₂]; exact hzV.2
      exact Set.disjoint_left.mp (hdisj u₁.property u₂.property (fun h ↦ hne (Subtype.ext h))) h1 h2
    have hVinj : Injective V := by
      intro u₁ u₂ h
      by_contra hne
      have hd := hVdisj u₁ u₂ hne
      rw [h] at hd
      rcases hVne u₂ with ⟨z, hz⟩
      exact Set.disjoint_left.mp hd hz hz
    have hopenR : ∀ v ∈ range V, IsOpen v ∧ v.Nonempty := by
      rintro _ ⟨u, rfl⟩; exact ⟨hVopen u, hVne u⟩
    have hdisjR : (range V).PairwiseDisjoint id := by
      rintro _ ⟨u₁, rfl⟩ _ ⟨u₂, rfl⟩ hne
      exact hVdisj u₁ u₂ (fun h ↦ hne (congrArg V h))
    calc
      #U = #(range V) := (Cardinal.mk_range_eq V hVinj).symm
      _ ≤ cellularity X := mk_le_cellularity hopenR hdisjR
  · rw [cellularity_le_iff (aleph0_le_cellularity D)]
    intro U hopen hdisj
    let φ : U → Set D := fun u ↦ (Subtype.val : D → X) ⁻¹' u.val
    have hφne : ∀ u : U, (φ u).Nonempty := by
      intro u
      obtain ⟨z, hzu, hzD⟩ :=
        hD.inter_open_nonempty u.val (hopen u.val u.property).1 (hopen u.val u.property).2
      exact ⟨⟨z, hzD⟩, hzu⟩
    have hφdisj : ∀ u₁ u₂ : U, u₁ ≠ u₂ → Disjoint (φ u₁) (φ u₂) := fun u₁ u₂ hne ↦
      (hdisj u₁.property u₂.property (fun h ↦ hne (Subtype.ext h))).preimage Subtype.val
    have hφinj : Injective φ := by
      intro u₁ u₂ h
      by_contra hne
      have hd := hφdisj u₁ u₂ hne
      rw [h] at hd
      rcases hφne u₂ with ⟨z, hz⟩
      exact Set.disjoint_left.mp hd hz hz
    have hopenR : ∀ v ∈ range φ, IsOpen v ∧ v.Nonempty := by
      rintro _ ⟨u, rfl⟩
      exact ⟨(hopen u.val u.property).1.preimage continuous_subtypeVal, hφne u⟩
    have hdisjR : (range φ).PairwiseDisjoint id := by
      rintro _ ⟨u₁, rfl⟩ _ ⟨u₂, rfl⟩ hne
      exact hφdisj u₁ u₂ (fun h ↦ hne (congrArg φ h))
    calc
      #U = #(range φ) := (Cardinal.mk_range_eq φ hφinj).symm
      _ ≤ cellularity D := mk_le_cellularity hopenR hdisjR

/-- In a regular space, the local character at any point of a dense subspace equals its local
character in the ambient space. -/
theorem localCharacter_dense_subtype [RegularSpace X] {D : Set X} (hD : Dense D) (x : D) :
    localCharacter D x = localCharacter X x.val := by
  refine le_antisymm ?_ ?_
  · obtain ⟨B, hopen, hbase, hcard⟩ := exists_nhds_basis_mk_eq_localCharacter x.val
    rw [← hcard]
    refine (localCharacter_le_of_basis (B := (fun u : Set X ↦ (Subtype.val : D → X) ⁻¹' u) '' B)
      ?_ ?_).trans Cardinal.mk_image_le
    · rintro _ ⟨u, hu, rfl⟩
      exact ⟨(hopen u hu).1.preimage continuous_subtypeVal, (hopen u hu).2⟩
    · intro U hU hxU
      rcases isOpen_induced_iff.mp hU with ⟨V, hVopen, rfl⟩
      obtain ⟨u, huB, huV⟩ := hbase V hVopen hxU
      exact ⟨Subtype.val ⁻¹' u, ⟨u, huB, rfl⟩, preimage_mono huV⟩
  · obtain ⟨B, hopen, hbase, hcard⟩ := exists_nhds_basis_mk_eq_localCharacter x
    choose V hVopen hVeq using fun b : B ↦ isOpen_induced_iff.mp (hopen b.val b.property).1
    let C : Set (Set X) := range fun b : B ↦ interior (closure (V b))
    have hCopen : ∀ c ∈ C, IsOpen c ∧ x.val ∈ c := by
      rintro _ ⟨b, rfl⟩
      refine ⟨isOpen_interior, ?_⟩
      have hxb : x.val ∈ V b := by
        have := (hopen b.val b.property).2
        rwa [← hVeq b] at this
      exact interior_maximal subset_closure (hVopen b) hxb
    have hCbase : ∀ U, IsOpen U → x.val ∈ U → ∃ c ∈ C, c ⊆ U := by
      intro U hU hxU
      obtain ⟨W, hWopen, hxW, hWcl⟩ :=
        isCompact_singleton.exists_isOpen_closure_subset
          (by simpa [nhdsSet_singleton] using hU.mem_nhds hxU)
      replace hxW : x.val ∈ W := hxW rfl
      obtain ⟨b, hbB, hbW⟩ := hbase (Subtype.val ⁻¹' W)
        (hWopen.preimage continuous_subtypeVal) hxW
      let b' : B := ⟨b, hbB⟩
      refine ⟨interior (closure (V b')), ⟨b', rfl⟩, ?_⟩
      have hVsub : closure (V b') ⊆ closure W := by
        rw [isClosed_closure.closure_subset_iff]
        intro z hzV
        rw [mem_closure_iff]
        intro O hO hzO
        obtain ⟨d, hdOV, hdD⟩ :=
          hD.inter_open_nonempty (O ∩ V b') (hO.inter (hVopen b')) ⟨z, hzO, hzV⟩
        have hdb : (⟨d, hdD⟩ : D) ∈ b := by
          have heq : (Subtype.val : D → X) ⁻¹' V b' = b := hVeq b'
          rw [← heq]; exact hdOV.2
        exact ⟨d, hdOV.1, hbW hdb⟩
      exact interior_subset.trans (hVsub.trans hWcl)
    calc
      localCharacter X x.val ≤ #C := localCharacter_le_of_basis hCopen hCbase
      _ ≤ #B := Cardinal.mk_range_le
      _ = localCharacter D x := hcard

/-- Continuous surjections do not increase density. -/
theorem density_le_of_continuous_surjective {f : X → Y} (hf : Continuous f) (hsurj : Surjective f) :
    density Y ≤ density X := by
  rw [density_le_iff (aleph0_le_density X)]
  obtain ⟨D, hD, hDcard⟩ := exists_dense_mk_le_density X
  exact ⟨f '' D, hsurj.denseRange.dense_image hf hD, Cardinal.mk_image_le.trans hDcard⟩

/-- Continuous surjections do not increase cellularity. -/
theorem cellularity_le_of_continuous_surjective {f : X → Y} (hf : Continuous f)
    (hsurj : Surjective f) : cellularity Y ≤ cellularity X := by
  rw [cellularity_le_iff (aleph0_le_cellularity X)]
  intro U hopen hdisj
  let φ : U → Set X := fun u ↦ f ⁻¹' u.val
  have hφne : ∀ u : U, (φ u).Nonempty := by
    intro u
    rcases (hopen u.val u.property).2 with ⟨y, hyu⟩
    obtain ⟨x, rfl⟩ := hsurj y
    exact ⟨x, hyu⟩
  have hφdisj : ∀ u₁ u₂ : U, u₁ ≠ u₂ → Disjoint (φ u₁) (φ u₂) := fun u₁ u₂ hne ↦
    (hdisj u₁.property u₂.property (fun h ↦ hne (Subtype.ext h))).preimage f
  have hφinj : Injective φ := by
    intro u₁ u₂ h
    by_contra hne
    have hd := hφdisj u₁ u₂ hne
    rw [h] at hd
    rcases hφne u₂ with ⟨x, hx⟩
    exact Set.disjoint_left.mp hd hx hx
  have hopenR : ∀ v ∈ range φ, IsOpen v ∧ v.Nonempty := by
    rintro _ ⟨u, rfl⟩; exact ⟨(hopen u.val u.property).1.preimage hf, hφne u⟩
  have hdisjR : (range φ).PairwiseDisjoint id := by
    rintro _ ⟨u₁, rfl⟩ _ ⟨u₂, rfl⟩ hne
    exact hφdisj u₁ u₂ (fun h ↦ hne (congrArg φ h))
  calc
    #U = #(range φ) := (Cardinal.mk_range_eq φ hφinj).symm
    _ ≤ cellularity X := mk_le_cellularity hopenR hdisjR

/-- Continuous surjections do not increase Lindelöf degree. -/
theorem lindelofDegree_le_of_continuous_surjective {f : X → Y} (hf : Continuous f)
    (hsurj : Surjective f) : lindelofDegree Y ≤ lindelofDegree X := by
  rw [lindelofDegree_le_iff (aleph0_le_lindelofDegree X)]
  intro U hopen hcov
  let 𝒲 : Set (Set X) := (fun u ↦ f ⁻¹' u) '' U
  have h𝒲open : ∀ w ∈ 𝒲, IsOpen w := by
    rintro _ ⟨u, hu, rfl⟩; exact (hopen u hu).preimage hf
  have h𝒲cov : ⋃₀ 𝒲 = Set.univ := by
    ext x
    simp only [mem_sUnion, mem_univ, iff_true]
    have hx : f x ∈ ⋃₀ U := by rw [hcov]; trivial
    rcases mem_sUnion.mp hx with ⟨u, hu, hxu⟩
    exact ⟨f ⁻¹' u, ⟨u, hu, rfl⟩, hxu⟩
  obtain ⟨V, hVsub, hVcard, hVcov⟩ := exists_subcover_mk_le_lindelofDegree h𝒲open h𝒲cov
  choose g hgU hgeq using fun v : V ↦ hVsub v.property
  refine ⟨range g, by rintro _ ⟨v, rfl⟩; exact hgU v, Cardinal.mk_range_le.trans hVcard, ?_⟩
  ext y
  simp only [mem_sUnion, mem_univ, iff_true]
  obtain ⟨x, rfl⟩ := hsurj y
  have hx : x ∈ ⋃₀ V := by rw [hVcov]; trivial
  rcases mem_sUnion.mp hx with ⟨v, hvV, hxv⟩
  refine ⟨g ⟨v, hvV⟩, ⟨⟨v, hvV⟩, rfl⟩, ?_⟩
  have heq : f ⁻¹' g ⟨v, hvV⟩ = v := hgeq ⟨v, hvV⟩
  have hx' : x ∈ f ⁻¹' g ⟨v, hvV⟩ := heq.symm ▸ hxv
  exact hx'

/-! ### Products -/

/-- For nonempty spaces, `card (X × Y) = max (card X) (card Y)`. -/
theorem card_prod (X Y : Type u) [Nonempty X] [Nonempty Y] :
    card (X × Y) = max (card X) (card Y) := by
  refine le_antisymm ?_ (max_le ?_ ?_)
  · rw [card_le_iff ((aleph0_le_card X).trans (le_max_left _ _)), Cardinal.mk_prod,
      Cardinal.lift_id, Cardinal.lift_id]
    calc
      #X * #Y ≤ card X * card Y := mul_le_mul' (mk_le_card X) (mk_le_card Y)
      _ = max (card X) (card Y) := Cardinal.mul_eq_max (aleph0_le_card X) (aleph0_le_card Y)
  · obtain ⟨y₀⟩ := ‹Nonempty Y›
    exact max_le_max_left _ (Cardinal.mk_le_of_injective (f := fun x ↦ (x, y₀))
      fun _ _ h ↦ congrArg Prod.fst h)
  · obtain ⟨x₀⟩ := ‹Nonempty X›
    exact max_le_max_left _ (Cardinal.mk_le_of_injective (f := fun y ↦ (x₀, y))
      fun _ _ h ↦ congrArg Prod.snd h)

/-- For nonempty spaces, `weight (X × Y) = max (weight X) (weight Y)`. -/
theorem weight_prod (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y]
    [Nonempty X] [Nonempty Y] :
    weight (X × Y) = max (weight X) (weight Y) := by
  refine le_antisymm ?_ (max_le ?_ ?_)
  · rw [weight_le_iff ((aleph0_le_weight X).trans (le_max_left _ _))]
    obtain ⟨BX, hBX, hBXcard⟩ := exists_basis_mk_le_weight X
    obtain ⟨BY, hBY, hBYcard⟩ := exists_basis_mk_le_weight Y
    let B : Set (Set (X × Y)) := range fun p : BX × BY ↦ p.1.val ×ˢ p.2.val
    refine ⟨B, ?_, ?_⟩
    · have hprod := hBX.prod hBY
      have hBeq : B = image2 (· ×ˢ ·) BX BY := by
        ext W
        simp only [B, mem_range, mem_image2, Prod.exists, Subtype.exists]
        constructor
        · rintro ⟨a, ha, b, hb, rfl⟩; exact ⟨a, ha, b, hb, rfl⟩
        · rintro ⟨a, ha, b, hb, rfl⟩; exact ⟨a, ha, b, hb, rfl⟩
      rw [hBeq]
      exact hprod
    · calc
        #B ≤ #(BX × BY) := Cardinal.mk_range_le
        _ = #BX * #BY := by rw [Cardinal.mk_prod, Cardinal.lift_id, Cardinal.lift_id]
        _ ≤ weight X * weight Y := mul_le_mul' hBXcard hBYcard
        _ = max (weight X) (weight Y) :=
          Cardinal.mul_eq_max (aleph0_le_weight X) (aleph0_le_weight Y)
  · obtain ⟨y₀⟩ := ‹Nonempty Y›
    rw [weight_le_iff (aleph0_le_weight (X × Y))]
    obtain ⟨B, hB, hBcard⟩ := exists_basis_mk_le_weight (X × Y)
    refine ⟨(fun U ↦ (fun x : X ↦ (x, y₀)) ⁻¹' U) '' B, ?_, Cardinal.mk_image_le.trans hBcard⟩
    refine isTopologicalBasis_of_isOpen_of_nhds ?_ ?_
    · rintro _ ⟨U, hU, rfl⟩
      exact (hB.isOpen hU).preimage (continuous_id.prodMk continuous_const)
    · intro x U hxU hU
      obtain ⟨W, hWB, hxyW, hWU⟩ := hB.exists_subset_of_mem_open
        (show (x, y₀) ∈ U ×ˢ Set.univ from ⟨hxU, trivial⟩) (hU.prod isOpen_univ)
      exact ⟨(fun a : X ↦ (a, y₀)) ⁻¹' W, ⟨W, hWB, rfl⟩, hxyW, fun a ha ↦ (hWU ha).1⟩
  · obtain ⟨x₀⟩ := ‹Nonempty X›
    rw [weight_le_iff (aleph0_le_weight (X × Y))]
    obtain ⟨B, hB, hBcard⟩ := exists_basis_mk_le_weight (X × Y)
    refine ⟨(fun U ↦ (fun y : Y ↦ (x₀, y)) ⁻¹' U) '' B, ?_, Cardinal.mk_image_le.trans hBcard⟩
    refine isTopologicalBasis_of_isOpen_of_nhds ?_ ?_
    · rintro _ ⟨U, hU, rfl⟩
      exact (hB.isOpen hU).preimage (continuous_const.prodMk continuous_id)
    · intro y V hyV hV
      obtain ⟨W, hWB, hxyW, hWV⟩ := hB.exists_subset_of_mem_open
        (show (x₀, y) ∈ Set.univ ×ˢ V from ⟨trivial, hyV⟩) (isOpen_univ.prod hV)
      exact ⟨(fun b : Y ↦ (x₀, b)) ⁻¹' W, ⟨W, hWB, rfl⟩, hxyW, fun b hb ↦ (hWV hb).2⟩

/-- For nonempty spaces, `character (X × Y) = max (character X) (character Y)`. -/
theorem character_prod (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y]
    [Nonempty X] [Nonempty Y] :
    character (X × Y) = max (character X) (character Y) := by
  refine le_antisymm ?_ (max_le ?_ ?_)
  · rw [character_le_iff ((aleph0_le_character X).trans (le_max_left _ _))]
    rintro ⟨x, y⟩
    obtain ⟨BX, hBXopen, hBXbase, hBXcard⟩ := exists_nhds_basis_mk_eq_localCharacter x
    obtain ⟨BY, hBYopen, hBYbase, hBYcard⟩ := exists_nhds_basis_mk_eq_localCharacter y
    let B : Set (Set (X × Y)) := range fun p : BX × BY ↦ p.1.val ×ˢ p.2.val
    refine ⟨B, ?_, ?_, ?_⟩
    · rintro _ ⟨⟨u, v⟩, rfl⟩
      exact ⟨(hBXopen u.val u.property).1.prod (hBYopen v.val v.property).1,
        ⟨(hBXopen u.val u.property).2, (hBYopen v.val v.property).2⟩⟩
    · intro W hW hxyW
      rcases isOpen_prod_iff.mp hW x y hxyW with ⟨U, V, hU, hV, hxU, hyV, hUVsub⟩
      obtain ⟨u, huB, huU⟩ := hBXbase U hU hxU
      obtain ⟨v, hvB, hvV⟩ := hBYbase V hV hyV
      exact ⟨u ×ˢ v, ⟨⟨⟨u, huB⟩, ⟨v, hvB⟩⟩, rfl⟩, (prod_mono huU hvV).trans hUVsub⟩
    · calc
        #B ≤ #(BX × BY) := Cardinal.mk_range_le
        _ = #BX * #BY := by rw [Cardinal.mk_prod, Cardinal.lift_id, Cardinal.lift_id]
        _ ≤ character X * character Y :=
          mul_le_mul' (hBXcard.symm ▸ localCharacter_le_character x)
            (hBYcard.symm ▸ localCharacter_le_character y)
        _ = max (character X) (character Y) :=
          Cardinal.mul_eq_max (aleph0_le_character X) (aleph0_le_character Y)
  · obtain ⟨y₀⟩ := ‹Nonempty Y›
    rw [character_le_iff (aleph0_le_character (X × Y))]
    intro x
    obtain ⟨B, hopen, hbase, hcard⟩ := exists_nhds_basis_mk_eq_localCharacter (x, y₀)
    refine ⟨(fun U ↦ (fun a : X ↦ (a, y₀)) ⁻¹' U) '' B, ?_, ?_,
      Cardinal.mk_image_le.trans (hcard.symm ▸ localCharacter_le_character (x, y₀))⟩
    · rintro _ ⟨U, hU, rfl⟩
      exact ⟨(hopen U hU).1.preimage (continuous_id.prodMk continuous_const), (hopen U hU).2⟩
    · intro U hU hxU
      obtain ⟨W, hWB, hWsub⟩ := hbase (U ×ˢ Set.univ) (hU.prod isOpen_univ) ⟨hxU, trivial⟩
      refine ⟨(fun a : X ↦ (a, y₀)) ⁻¹' W, ⟨W, hWB, rfl⟩, fun a ha ↦ (hWsub ha).1⟩
  · obtain ⟨x₀⟩ := ‹Nonempty X›
    rw [character_le_iff (aleph0_le_character (X × Y))]
    intro y
    obtain ⟨B, hopen, hbase, hcard⟩ := exists_nhds_basis_mk_eq_localCharacter (x₀, y)
    refine ⟨(fun U ↦ (fun b : Y ↦ (x₀, b)) ⁻¹' U) '' B, ?_, ?_,
      Cardinal.mk_image_le.trans (hcard.symm ▸ localCharacter_le_character (x₀, y))⟩
    · rintro _ ⟨U, hU, rfl⟩
      exact ⟨(hopen U hU).1.preimage (continuous_const.prodMk continuous_id), (hopen U hU).2⟩
    · intro V hV hyV
      obtain ⟨W, hWB, hWsub⟩ := hbase (Set.univ ×ˢ V) (isOpen_univ.prod hV) ⟨trivial, hyV⟩
      refine ⟨(fun b : Y ↦ (x₀, b)) ⁻¹' W, ⟨W, hWB, rfl⟩, fun b hb ↦ (hWsub hb).2⟩

/-- `density (X × Y) ≤ max (density X) (density Y)`. -/
theorem density_prod_le (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    density (X × Y) ≤ max (density X) (density Y) := by
  rw [density_le_iff ((aleph0_le_density X).trans (le_max_left _ _))]
  obtain ⟨DX, hDX, hDXcard⟩ := exists_dense_mk_le_density X
  obtain ⟨DY, hDY, hDYcard⟩ := exists_dense_mk_le_density Y
  refine ⟨DX ×ˢ DY, hDX.prod hDY, ?_⟩
  calc
    #(DX ×ˢ DY : Set (X × Y)) = #(DX × DY) := Cardinal.mk_congr (Equiv.Set.prod DX DY)
    _ = #DX * #DY := by rw [Cardinal.mk_prod, Cardinal.lift_id, Cardinal.lift_id]
    _ ≤ density X * density Y := mul_le_mul' hDXcard hDYcard
    _ = max (density X) (density Y) :=
      Cardinal.mul_eq_max (aleph0_le_density X) (aleph0_le_density Y)

/-- Tube lemma for Lindelöf degree: `L(X × K) = L(X)` whenever `K` is compact and nonempty. -/
theorem lindelofDegree_prod_compact_right (X K : Type u) [TopologicalSpace X] [TopologicalSpace K]
    [CompactSpace K] [Nonempty K] :
    lindelofDegree (X × K) = lindelofDegree X := by
  refine le_antisymm ?_ ?_
  · rw [lindelofDegree_le_iff (aleph0_le_lindelofDegree X)]
    intro U hopen hcov
    -- For each `x : X`, `{x} × K` is compact, so finitely many sets in `U` cover it;
    -- by the tube lemma there is an open `W x ∋ x` with `W x ×ˢ univ` covered by those finitely
    -- many sets of `U`.
    have htube : ∀ x : X, ∃ (W : Set X) (F : Finset U),
        IsOpen W ∧ x ∈ W ∧ W ×ˢ (Set.univ : Set K) ⊆ ⋃ u ∈ F, u.val := by
      intro x
      have hKcov : ({x} ×ˢ (Set.univ : Set K)) ⊆ ⋃ u : U, u.val := by
        rintro ⟨x', y⟩ _
        have h : (x', y) ∈ ⋃₀ U := by rw [hcov]; trivial
        rcases mem_sUnion.mp h with ⟨u, huU, hmem⟩
        exact mem_iUnion.mpr ⟨⟨u, huU⟩, hmem⟩
      obtain ⟨F, hFcov⟩ := (isCompact_singleton.prod isCompact_univ).elim_finite_subcover
        (fun u : U ↦ u.val) (fun u ↦ hopen u.val u.property) hKcov
      have hopenF : IsOpen (⋃ u ∈ F, u.val) :=
        isOpen_biUnion fun u _ ↦ hopen u.val u.property
      obtain ⟨W, V, hWopen, _, hxW, hVuniv, hWV⟩ :=
        generalized_tube_lemma isCompact_singleton isCompact_univ hopenF hFcov
      refine ⟨W, F, hWopen, hxW rfl, ?_⟩
      exact (prod_mono Subset.rfl hVuniv).trans hWV
    choose W F hWopen hxW hWcov using htube
    let 𝒲 : Set (Set X) := range W
    have h𝒲open : ∀ w ∈ 𝒲, IsOpen w := by rintro _ ⟨x, rfl⟩; exact hWopen x
    have h𝒲cov : ⋃₀ 𝒲 = Set.univ := by
      ext x; exact ⟨fun _ ↦ trivial, fun _ ↦ ⟨W x, ⟨x, rfl⟩, hxW x⟩⟩
    obtain ⟨S, hSsub, hScard, hScov⟩ := exists_subcover_mk_le_lindelofDegree h𝒲open h𝒲cov
    choose g hg using fun s : S ↦ hSsub s.property
    let V : Set (Set (X × K)) := ⋃ s : S, (fun u : U ↦ u.val) '' (F (g s) : Set U)
    refine ⟨V, ?_, ?_, ?_⟩
    · intro v hv
      rcases mem_iUnion.mp hv with ⟨s, u, -, rfl⟩
      exact u.property
    · have hfin : ∀ s : S, #((fun u : U ↦ u.val) '' (F (g s) : Set U)) ≤ (ℵ₀ : Cardinal.{u}) :=
        fun s ↦ Cardinal.mk_image_le.trans (Cardinal.lt_aleph0_of_finite _).le
      calc
        #V ≤ #S * (ℵ₀ : Cardinal.{u}) := mk_iUnion_le_mul' _ hfin
        _ ≤ lindelofDegree X * (ℵ₀ : Cardinal.{u}) := mul_le_mul' hScard le_rfl
        _ = lindelofDegree X :=
          (Cardinal.mul_eq_max (aleph0_le_lindelofDegree X) le_rfl).trans
            (max_eq_left (aleph0_le_lindelofDegree X))
    · ext ⟨x, y⟩
      simp only [mem_sUnion, mem_univ, iff_true]
      have hx : x ∈ ⋃₀ S := by rw [hScov]; trivial
      rcases mem_sUnion.mp hx with ⟨s, hsS, hxs⟩
      have hxW : x ∈ W (g ⟨s, hsS⟩) := (hg ⟨s, hsS⟩).symm ▸ hxs
      have hxy := hWcov (g ⟨s, hsS⟩) (show (x, y) ∈ W (g ⟨s, hsS⟩) ×ˢ (Set.univ : Set K) from
        ⟨hxW, trivial⟩)
      rcases mem_iUnion₂.mp hxy with ⟨u, huF, hxyu⟩
      exact ⟨u.val, mem_iUnion.mpr ⟨⟨s, hsS⟩, ⟨u, huF, rfl⟩⟩, hxyu⟩
  · exact lindelofDegree_le_of_continuous_surjective continuous_fst Prod.fst_surjective

/-! ### Products with a discrete factor -/

/-- Cellularity of `D × Y` for nonempty discrete `D` and nonempty `Y` equals
`max (card D) (cellularity Y)`. -/
theorem cellularity_prod_discrete_left (D Y : Type u) [TopologicalSpace D] [DiscreteTopology D]
    [TopologicalSpace Y] [Nonempty D] [Nonempty Y] :
    cellularity (D × Y) = max (card D) (cellularity Y) := by
  refine le_antisymm ?_ (max_le ?_ ?_)
  · rw [cellularity_le_iff ((aleph0_le_card D).trans (le_max_left _ _))]
    intro U hopen hdisj
    let slice : D → Set (Set (D × Y)) := fun d ↦ {u ∈ U | ∃ y : Y, (d, y) ∈ u}
    have hUsub : U ⊆ ⋃ d : D, slice d := by
      intro u hu
      rcases (hopen u hu).2 with ⟨⟨d, y⟩, hdy⟩
      exact mem_iUnion.mpr ⟨d, hu, y, hdy⟩
    have hslice : ∀ d : D, #(slice d) ≤ cellularity Y := by
      intro d
      let φ : slice d → Set Y := fun u ↦ (fun y : Y ↦ (d, y)) ⁻¹' u.val
      have hφne : ∀ u : slice d, (φ u).Nonempty := fun u ↦ u.property.2
      have hφdisj : ∀ u₁ u₂ : slice d, u₁ ≠ u₂ → Disjoint (φ u₁) (φ u₂) := fun u₁ u₂ hne ↦
        (hdisj u₁.property.1 u₂.property.1 (fun h ↦ hne (Subtype.ext h))).preimage _
      have hφinj : Injective φ := by
        intro u₁ u₂ h
        by_contra hne
        have hd := hφdisj u₁ u₂ hne
        rw [h] at hd
        rcases hφne u₂ with ⟨y, hy⟩
        exact Set.disjoint_left.mp hd hy hy
      have hopenR : ∀ v ∈ range φ, IsOpen v ∧ v.Nonempty := by
        rintro _ ⟨u, rfl⟩
        exact ⟨(hopen u.val u.property.1).1.preimage (continuous_const.prodMk continuous_id),
          hφne u⟩
      have hdisjR : (range φ).PairwiseDisjoint id := by
        rintro _ ⟨u₁, rfl⟩ _ ⟨u₂, rfl⟩ hne
        exact hφdisj u₁ u₂ (fun h ↦ hne (congrArg φ h))
      calc
        #(slice d) = #(range φ) := (Cardinal.mk_range_eq φ hφinj).symm
        _ ≤ cellularity Y := mk_le_cellularity hopenR hdisjR
    calc
      #U ≤ #(⋃ d : D, slice d) := Cardinal.mk_le_mk_of_subset hUsub
      _ ≤ #D * cellularity Y := mk_iUnion_le_mul' slice hslice
      _ ≤ card D * cellularity Y := mul_le_mul' (mk_le_card D) le_rfl
      _ = max (card D) (cellularity Y) :=
        Cardinal.mul_eq_max (aleph0_le_card D) (aleph0_le_cellularity Y)
  · rw [card_le_iff (aleph0_le_cellularity (D × Y))]
    obtain ⟨y₀⟩ := ‹Nonempty Y›
    let φ : D → Set (D × Y) := fun d ↦ ({d} : Set D) ×ˢ Set.univ
    have hφinj : Injective φ := fun d₁ d₂ h ↦ by
      have : (d₁, y₀) ∈ φ d₂ := h ▸ ⟨rfl, trivial⟩
      exact this.1
    have hopenR : ∀ v ∈ range φ, IsOpen v ∧ v.Nonempty := by
      rintro _ ⟨d, rfl⟩
      exact ⟨(isOpen_discrete {d}).prod isOpen_univ, ⟨(d, y₀), rfl, trivial⟩⟩
    have hdisjR : (range φ).PairwiseDisjoint id := by
      rintro _ ⟨d₁, rfl⟩ _ ⟨d₂, rfl⟩ hne
      change Disjoint (φ d₁) (φ d₂)
      rw [Set.disjoint_left]
      rintro ⟨d, y⟩ ⟨h1, -⟩ ⟨h2, -⟩
      exact hne (congrArg φ (h1.symm.trans h2))
    calc
      #D = #(range φ) := (Cardinal.mk_range_eq φ hφinj).symm
      _ ≤ cellularity (D × Y) := mk_le_cellularity hopenR hdisjR
  · exact cellularity_le_of_continuous_surjective continuous_snd Prod.snd_surjective

/-- Density of `D × Y` for nonempty discrete `D` and nonempty `Y` equals
`max (card D) (density Y)`. -/
theorem density_prod_discrete_left (D Y : Type u) [TopologicalSpace D] [DiscreteTopology D]
    [TopologicalSpace Y] [Nonempty D] [Nonempty Y] :
    density (D × Y) = max (card D) (density Y) := by
  refine le_antisymm ?_ (max_le ?_ ?_)
  · exact (density_prod_le D Y).trans (max_le_max_right _ (density_le_card D))
  · exact (le_max_left (card D) (cellularity Y)).trans
      ((cellularity_prod_discrete_left D Y).symm ▸ cellularity_le_density (D × Y))
  · exact density_le_of_continuous_surjective continuous_snd Prod.snd_surjective

/-- Lindelöf degree of `D × Y` for nonempty discrete `D` and nonempty `Y` equals
`max (card D) (lindelofDegree Y)`. -/
theorem lindelofDegree_prod_discrete_left (D Y : Type u) [TopologicalSpace D] [DiscreteTopology D]
    [TopologicalSpace Y] [Nonempty D] [Nonempty Y] :
    lindelofDegree (D × Y) = max (card D) (lindelofDegree Y) := by
  refine le_antisymm ?_ (max_le ?_ ?_)
  · rw [lindelofDegree_le_iff ((aleph0_le_card D).trans (le_max_left _ _))]
    intro U hopen hcov
    have hslice : ∀ d : D, ∃ V ⊆ U, #V ≤ lindelofDegree Y ∧
        ({d} : Set D) ×ˢ (Set.univ : Set Y) ⊆ ⋃₀ V := by
      intro d
      let 𝒲 : Set (Set Y) := (fun u ↦ (fun y : Y ↦ (d, y)) ⁻¹' u) '' U
      have h𝒲open : ∀ w ∈ 𝒲, IsOpen w := by
        rintro _ ⟨u, hu, rfl⟩
        exact (hopen u hu).preimage (continuous_const.prodMk continuous_id)
      have h𝒲cov : ⋃₀ 𝒲 = Set.univ := by
        ext y
        simp only [mem_sUnion, mem_univ, iff_true]
        have h : (d, y) ∈ ⋃₀ U := by rw [hcov]; trivial
        rcases mem_sUnion.mp h with ⟨u, hu, hdy⟩
        exact ⟨(fun y' : Y ↦ (d, y')) ⁻¹' u, ⟨u, hu, rfl⟩, hdy⟩
      obtain ⟨S, hSsub, hScard, hScov⟩ := exists_subcover_mk_le_lindelofDegree h𝒲open h𝒲cov
      choose g hgU hgeq using fun s : S ↦ hSsub s.property
      refine ⟨range g, by rintro _ ⟨s, rfl⟩; exact hgU s, Cardinal.mk_range_le.trans hScard, ?_⟩
      rintro ⟨d', y⟩ ⟨hd', -⟩
      subst hd'
      have hy : y ∈ ⋃₀ S := by rw [hScov]; trivial
      rcases mem_sUnion.mp hy with ⟨s, hsS, hys⟩
      refine mem_sUnion.mpr ⟨g ⟨s, hsS⟩, ⟨⟨s, hsS⟩, rfl⟩, ?_⟩
      have heq : (fun y' : Y ↦ (d', y')) ⁻¹' g ⟨s, hsS⟩ = s := hgeq ⟨s, hsS⟩
      have hy' : y ∈ (fun y' : Y ↦ (d', y')) ⁻¹' g ⟨s, hsS⟩ := heq.symm ▸ hys
      exact hy'
    choose V hVsub hVcard hVcov using hslice
    refine ⟨⋃ d : D, V d, iUnion_subset hVsub, ?_, ?_⟩
    · calc
        #(⋃ d : D, V d) ≤ #D * lindelofDegree Y := mk_iUnion_le_mul' V hVcard
        _ ≤ card D * lindelofDegree Y := mul_le_mul' (mk_le_card D) le_rfl
        _ = max (card D) (lindelofDegree Y) :=
          Cardinal.mul_eq_max (aleph0_le_card D) (aleph0_le_lindelofDegree Y)
    · ext ⟨d, y⟩
      simp only [mem_sUnion, mem_univ, iff_true]
      obtain ⟨u, huV, hdy⟩ := mem_sUnion.mp (hVcov d
        (show (d, y) ∈ ({d} : Set D) ×ˢ (Set.univ : Set Y) from ⟨rfl, trivial⟩))
      exact ⟨u, mem_iUnion.mpr ⟨d, huV⟩, hdy⟩
  · obtain ⟨y₀⟩ := ‹Nonempty Y›
    rw [card_le_iff (aleph0_le_lindelofDegree (D × Y))]
    let 𝒰 : Set (Set (D × Y)) := range fun d : D ↦ ({d} : Set D) ×ˢ Set.univ
    have hopen : ∀ u ∈ 𝒰, IsOpen u := by
      rintro _ ⟨d, rfl⟩; exact (isOpen_discrete {d}).prod isOpen_univ
    have hcov : ⋃₀ 𝒰 = Set.univ := by
      ext ⟨d, y⟩
      exact ⟨fun _ ↦ trivial, fun _ ↦ ⟨({d} : Set D) ×ˢ Set.univ, ⟨d, rfl⟩, rfl, trivial⟩⟩
    obtain ⟨V, hVsub, hVcard, hVcov⟩ := exists_subcover_mk_le_lindelofDegree hopen hcov
    have hmem : ∀ d : D, (({d} : Set D) ×ˢ (Set.univ : Set Y)) ∈ V := by
      intro d
      have hd : (d, y₀) ∈ ⋃₀ V := by rw [hVcov]; trivial
      rcases mem_sUnion.mp hd with ⟨v, hvV, hdv⟩
      rcases hVsub hvV with ⟨d', rfl⟩
      have heq : d = d' := hdv.1
      rwa [heq]
    have hinj : Injective (fun d : D ↦ (⟨({d} : Set D) ×ˢ Set.univ, hmem d⟩ : V)) := by
      intro d₁ d₂ h
      have heq : (({d₁} : Set D) ×ˢ (Set.univ : Set Y)) = ({d₂} : Set D) ×ˢ Set.univ :=
        congrArg Subtype.val h
      have hsub : (d₁, y₀) ∈ ({d₂} : Set D) ×ˢ (Set.univ : Set Y) := heq ▸ ⟨rfl, trivial⟩
      exact hsub.1
    exact (Cardinal.mk_le_of_injective hinj).trans hVcard
  · exact lindelofDegree_le_of_continuous_surjective continuous_snd Prod.snd_surjective

end TopologyByExample.Cardinals

end

end _Consolidated_016

-- Source: TopologyByExample.Cardinals.Sizes
section _Consolidated_017

/-!
# Cardinalities of finite examples

These counts use the actual cardinality of the underlying type, including
when taking products, sums or one-point extensions of finite spaces.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Cardinal

namespace TopologyByExample.Cardinals.Sizes

open FinitePoset.Pi1Cert.Examples

/-- The finite presentation example has 93 points. -/
theorem finitePresentation : #(sample22851dffSpaceCode.Space) = 93 := by
  rw [← Nat.cast_card, sample22851dffSpace_card]
  norm_num

/-- The crown has two points on each of two levels. -/
theorem fourPointCrown : #FourPointCrown = 4 := by
  let e : FourPointCrown ≃ Bool × Bool :=
    ⟨fun x ↦ (x.top, x.side), fun p ↦ ⟨p.1, p.2⟩, fun _ ↦ rfl, fun _ ↦ rfl⟩
  rw [mk_congr e, mk_prod, lift_id, mk_bool]
  norm_num

/-- The closed extension of the indiscrete triple has four points. -/
theorem indiscreteThreeClosedExtension : #(ClosedExtension (WithTopology (Fin 3) ⊤)) = 4 := by
  rw [ClosedExtension, mk_option, SmallCardinalities.triple]
  norm_num

/-- The open extension of the indiscrete triple has four points. -/
theorem indiscreteThreeOpenExtension : #(OpenExtension (WithTopology (Fin 3) ⊤)) = 4 := by
  rw [OpenExtension, mk_option, SmallCardinalities.triple]
  norm_num

/-- The open extension of the singleton has two points. -/
theorem onePointOpenExtension : #(OpenExtension Unit) = 2 := by
  rw [OpenExtension, mk_option, mk_unit]
  norm_num

/-- The one-point compactification of the Sierpiński space has three points. -/
theorem onePointSierpinski : #(OnePoint Prop) = 3 :=
  SmallCardinalities.option_three mk_Prop

/-- The pseudocircle has four points. -/
theorem pseudocircle : #Pseudocircle = 4 := by
  rw [mk_fintype, show Fintype.card Pseudocircle = 4 by decide]
  norm_num

/-- The Sierpiński cube has eight points. -/
theorem sierpinskiCube : #SierpinskiCube = 8 := by
  classical
  rw [SierpinskiCube, mk_fintype, Fintype.card_fun, Fintype.card_prop, Fintype.card_fin]
  norm_num

/-- The Sierpiński square has four points. -/
theorem sierpinskiSquare : #(Prop × Prop) = 4 := by
  rw [mk_prod, lift_id, mk_Prop]
  norm_num

/-- The disjoint sum of two indiscrete pairs has four points. -/
theorem twoIndiscretePairs : #(WithTopology Bool ⊤ ⊕ WithTopology Bool ⊤) = 4 := by
  rw [mk_sum, lift_id, SmallCardinalities.pair]
  norm_num

end TopologyByExample.Cardinals.Sizes

end

end _Consolidated_017

-- Source: TopologyByExample.Cardinals.SpacesCore
section _Consolidated_018

/-!
# Core parameterized families of infinite Hausdorff spaces and their cardinal profiles

This module establishes exact Classic Six cardinal-function profiles `(c, d, w, L, χ, |X|)` for
the foundational parameterized families of infinite Hausdorff spaces, along with the general
combinatorial theorems that power them:

* **Hausdorff–Fichtenholz–Kantorovich independent families** (`independentPair`) of cardinality
  `2 ^ #α` on an infinite set of size `#α`, with every finite Boolean combination infinite.
* **Hewitt–Marczewski–Pondiczery theorem** (`density_cantorCube_le`): for any infinite cardinals
  `λ` and `κ ≤ 2 ^ λ`, `d({0, 1} ^ κ) ≤ λ`.
* **Marczewski's theorem** (`cellularity_cantorCube`): every Cantor cube `{0, 1} ^ κ` satisfies
  the countable chain condition (`c({0, 1} ^ κ) = ℵ₀`), proved via the finite `Δ`-system lemma.
* **Core parameterized families** (all `Infinite` and `T2Space`):
  1. `DiscreteCard κ`: `(κ, κ, κ, κ, ℵ₀, κ)` for any infinite `κ`.
  2. `FortCard κ` (one-point compactification of discrete `κ`): `(κ, κ, κ, ℵ₀, κ, κ)`.
  3. `CantorCube κ` (`{0, 1} ^ κ`): `c = ℵ₀, L = ℵ₀, w = χ = κ, |X| = 2 ^ κ`, plus HMP for `d`.
  4. `SigmaZero κ` (finite-support subspace of `{0, 1} ^ κ`): `(ℵ₀, κ, κ, ℵ₀, κ, κ)` for every
     infinite `κ` in ZFC.
  5. `SubspaceCantor κ` (subspace of `{0, 1} ^ ω` of size `κ`, `ℵ₀ ≤ κ ≤ 𝔠`):
     `(ℵ₀, ℵ₀, ℵ₀, ℵ₀, ℵ₀, κ)`.
  6. `CountableDenseCube κ` (countable dense subspace of `{0, 1} ^ κ`, `ℵ₀ ≤ κ ≤ 𝔠`):
     `(ℵ₀, ℵ₀, κ, ℵ₀, κ, ℵ₀)`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set TopologicalSpace Topology Cardinal Filter Function

namespace TopologyByExample.Cardinals

universe u

/-! ### Independent families (Hausdorff–Fichtenholz–Kantorovich) -/

/-- The index type for an independent family on `α`, having the same cardinality as `α` whenever
`α` is infinite. -/
abbrev IndepCarrier (α : Type u) := (Finset α × Finset (Finset α)) × ULift.{u} ℕ

/-- The `s`-th member of the Hausdorff–Fichtenholz–Kantorovich independent family on
`IndepCarrier α`. -/
def indepSet {α : Type u} (s : Set α) : Set (IndepCarrier α) :=
  open scoped Classical in {p | p.1.1.filter (· ∈ s) ∈ p.1.2}

/-- Every finite Boolean combination of `{indepSet s | s : Set α}` is infinite. -/
theorem indepSet_bool_comb_infinite {α : Type u} (P N : Finset (Set α)) (hdisj : Disjoint P N) :
    ((⋂ s ∈ P, indepSet s) ∩ (⋂ t ∈ N, (indepSet t)ᶜ)).Infinite := by
  classical
  have hdiff : ∀ s : P, ∀ t : N, ∃ c : α, (c ∈ s.val ∧ c ∉ t.val) ∨ (c ∈ t.val ∧ c ∉ s.val) := by
    intro s t
    have hne : s.val ≠ t.val := fun h ↦
      Finset.disjoint_left.mp hdisj s.property (h ▸ t.property)
    by_contra hall
    push Not at hall
    apply hne
    ext c
    have hc := hall c
    tauto
  choose c hc using hdiff
  let F : Finset α :=
    (P.attach.biUnion fun s ↦ N.attach.image fun t ↦ c s t)
  let p0 : Finset α × Finset (Finset α) := (F, P.image fun s ↦ F.filter (· ∈ s))
  have hp0 : ∀ n : ℕ, (p0, ULift.up n) ∈ (⋂ s ∈ P, indepSet s) ∩ (⋂ t ∈ N, (indepSet t)ᶜ) := by
    intro n
    refine ⟨?_, ?_⟩
    · simp only [mem_iInter, indepSet, mem_ofPred_eq, p0]
      intro s hsP
      exact Finset.mem_image_of_mem _ hsP
    · simp only [mem_iInter, mem_compl_iff, indepSet, mem_ofPred_eq, p0, Finset.mem_image,
        not_exists, not_and]
      intro t htN s hsP heq
      have hmem : c ⟨s, hsP⟩ ⟨t, htN⟩ ∈ F := by
        refine Finset.mem_biUnion.mpr ⟨⟨s, hsP⟩, Finset.mem_attach _ _, ?_⟩
        exact Finset.mem_image.mpr ⟨⟨t, htN⟩, Finset.mem_attach _ _, rfl⟩
      have hiff : c ⟨s, hsP⟩ ⟨t, htN⟩ ∈ F.filter (· ∈ s) ↔
          c ⟨s, hsP⟩ ⟨t, htN⟩ ∈ F.filter (· ∈ t) := by rw [heq]
      simp only [Finset.mem_filter, hmem, true_and] at hiff
      rcases hc ⟨s, hsP⟩ ⟨t, htN⟩ with ⟨hs, ht⟩ | ⟨ht, hs⟩
      · exact ht (hiff.mp hs)
      · exact hs (hiff.mpr ht)
  exact Set.infinite_of_injective_forall_mem
    (f := fun n : ℕ ↦ (p0, ULift.up n))
    (fun _ _ h ↦ by simpa using congrArg (fun x ↦ x.2.down) h) hp0

/-- Cardinality of `IndepCarrier α` equals `#α` for any infinite `α`. -/
theorem mk_indepCarrier {α : Type u} [Infinite α] : #(IndepCarrier α) = #α := by
  have hfin : #(Finset α) = #α := Cardinal.mk_finset_of_infinite α
  have hfin2 : #(Finset (Finset α)) = #α := by
    have : Infinite (Finset α) := by
      rw [← Cardinal.aleph0_le_mk_iff, hfin]; exact Cardinal.aleph0_le_mk α
    rw [Cardinal.mk_finset_of_infinite, hfin]
  have hnat : #(ULift.{u} ℕ) = (ℵ₀ : Cardinal.{u}) := by
    rw [Cardinal.mk_uLift, Cardinal.mk_nat, Cardinal.lift_aleph0]
  rw [IndepCarrier, Cardinal.mk_prod, Cardinal.mk_prod, Cardinal.lift_id, Cardinal.lift_id,
    Cardinal.lift_id, Cardinal.lift_id, hfin, hfin2, hnat,
    Cardinal.mul_eq_self (Cardinal.aleph0_le_mk α),
    Cardinal.mul_eq_max (Cardinal.aleph0_le_mk α) le_rfl,
    max_eq_left (Cardinal.aleph0_le_mk α)]

/-! ### Finite Δ-system lemma (for Marczewski's ccc theorem on Cantor cubes) -/

/-- Every uncountable family of finite subsets of `α` of fixed size `n` contains an uncountable
`Δ`-system (proved by induction on `n`). -/
private theorem exists_delta_system_of_size {α : Type u} [DecidableEq α] :
    ∀ (n : ℕ) (S : Set (Finset α)), ¬ S.Countable → (∀ F ∈ S, F.card = n) →
      ∃ (R : Finset α) (T : Set (Finset α)), T ⊆ S ∧ ¬ T.Countable ∧
        ∀ F ∈ T, ∀ G ∈ T, F ≠ G → F ∩ G = R := by
  intro n
  induction n with
  | zero =>
    intro S hS hcard
    have hsub : S ⊆ {∅} := fun F hF ↦ Finset.card_eq_zero.mp (hcard F hF)
    exact absurd ((Set.countable_singleton ∅).mono hsub) hS
  | succ n ih =>
    intro S hS hcard
    by_cases hpoint : ∃ x : α, ¬ {F ∈ S | x ∈ F}.Countable
    · obtain ⟨x, hx⟩ := hpoint
      let S' : Set (Finset α) := (fun F : Finset α ↦ F.erase x) '' {F ∈ S | x ∈ F}
      have hinj : Set.InjOn (fun F : Finset α ↦ F.erase x) {F ∈ S | x ∈ F} := by
        intro F hF G hG heq
        have h1 : insert x (F.erase x) = F := Finset.insert_erase hF.2
        have h2 : insert x (G.erase x) = G := Finset.insert_erase hG.2
        have heq' : F.erase x = G.erase x := heq
        rw [← h1, ← h2, heq']
      have hS'unc : ¬ S'.Countable := fun hcnt ↦ by
        have hmk : #({F ∈ S | x ∈ F}) = #S' := (Cardinal.mk_image_eq_of_injOn _ _ hinj).symm
        exact hx (Cardinal.le_aleph0_iff_set_countable.mp
          (hmk.le.trans (Cardinal.le_aleph0_iff_set_countable.mpr hcnt)))
      have hS'card : ∀ F' ∈ S', F'.card = n := by
        rintro _ ⟨F, ⟨hFS, hxF⟩, rfl⟩
        rw [Finset.card_erase_of_mem hxF, hcard F hFS]
        simp
      obtain ⟨R, T', hT'sub, hT'unc, hT'delta⟩ := ih S' hS'unc hS'card
      let T : Set (Finset α) := {F ∈ S | x ∈ F ∧ F.erase x ∈ T'}
      have hTsub : T ⊆ S := fun _ h ↦ h.1
      have hTimg : (fun F : Finset α ↦ F.erase x) '' T = T' := by
        ext F'
        constructor
        · rintro ⟨F, ⟨_, _, hFT'⟩, rfl⟩; exact hFT'
        · intro hFT'
          rcases hT'sub hFT' with ⟨F, ⟨hFS, hxF⟩, rfl⟩
          exact ⟨F, ⟨hFS, hxF, hFT'⟩, rfl⟩
      have hTunc : ¬ T.Countable := fun hcnt ↦ hT'unc (hTimg ▸ hcnt.image _)
      refine ⟨insert x R, T, hTsub, hTunc, fun F hF G hG hne ↦ ?_⟩
      have hne' : F.erase x ≠ G.erase x := fun h ↦ hne (hinj ⟨hF.1, hF.2.1⟩ ⟨hG.1, hG.2.1⟩ h)
      have hdelta := hT'delta (F.erase x) hF.2.2 (G.erase x) hG.2.2 hne'
      ext y
      simp only [Finset.mem_inter, Finset.mem_insert]
      by_cases hyx : y = x
      · subst hyx; simp [hF.2.1, hG.2.1]
      · have hy' : y ∈ F.erase x ∩ G.erase x ↔ y ∈ R := by rw [hdelta]
        simp only [Finset.mem_inter, Finset.mem_erase, hyx, ne_eq, not_false_eq_true,
          true_and] at hy'
        simp [hyx, hy']
    · push Not at hpoint
      let P : Set (Set (Finset α)) := {M | M ⊆ S ∧ M.Pairwise fun F G ↦ Disjoint F G}
      have hzorn : ∃ m, Maximal (· ∈ P) m := by
        refine zorn_subset P fun c hcP hchain ↦ ?_
        refine ⟨⋃₀ c, ⟨?_, ?_⟩, fun s hs ↦ subset_sUnion_of_mem hs⟩
        · rintro F ⟨m, hmc, hFm⟩; exact (hcP hmc).1 hFm
        · rintro F ⟨m₁, hm₁, hF⟩ G ⟨m₂, hm₂, hG⟩ hne
          rcases hchain.total hm₁ hm₂ with hle | hle
          · exact (hcP hm₂).2 (hle hF) hG hne
          · exact (hcP hm₁).2 hF (hle hG) hne
      obtain ⟨M, hMmax⟩ := hzorn
      obtain ⟨hMsub, hMdisj⟩ := hMmax.prop
      have hMunc : ¬ M.Countable := by
        intro hMcnt
        let U : Set α := ⋃ F ∈ M, (F : Set α)
        have hUcnt : U.Countable := hMcnt.biUnion fun F _ ↦ F.countable_toSet
        have hScov : S ⊆ ⋃ x ∈ U, {F ∈ S | x ∈ F} := by
          intro F hFS
          by_contra hnone
          simp only [mem_iUnion, mem_ofPred_eq, not_exists, not_and] at hnone
          have hdisjF : ∀ G ∈ M, Disjoint F G := by
            intro G hGM
            rw [Finset.disjoint_left]
            intro x hxF hxG
            exact hnone x (mem_biUnion hGM hxG) hFS hxF
          have hFnotM : F ∉ M := by
            intro hFM
            have hd := hdisjF F hFM
            have hneF : F.Nonempty := Finset.card_pos.mp (by rw [hcard F hFS]; omega)
            rcases hneF with ⟨x, hxF⟩
            exact Finset.disjoint_left.mp hd hxF hxF
          have hins : insert F M ∈ P := by
            refine ⟨insert_subset hFS hMsub, ?_⟩
            rintro A (rfl | hA) B (rfl | hB) hne
            · exact absurd rfl hne
            · exact hdisjF B hB
            · exact (hdisjF A hA).symm
            · exact hMdisj hA hB hne
          exact hFnotM (hMmax.eq_of_le hins (subset_insert F M) ▸ mem_insert F M)
        have hUunion : (⋃ x ∈ U, {F ∈ S | x ∈ F}).Countable :=
          hUcnt.biUnion fun x _ ↦ hpoint x
        exact hS (hUunion.mono hScov)
      refine ⟨∅, M, hMsub, hMunc, fun F hF G hG hne ↦ ?_⟩
      exact Finset.disjoint_iff_inter_eq_empty.mp (hMdisj hF hG hne)

/-- Any uncountable family of finite subsets of `α` contains an uncountable `Δ`-system. -/
theorem exists_uncountable_delta_system {α : Type u} [DecidableEq α] {S : Set (Finset α)}
    (hS : ¬ S.Countable) :
    ∃ (R : Finset α) (T : Set (Finset α)), T ⊆ S ∧ ¬ T.Countable ∧
      ∀ F ∈ T, ∀ G ∈ T, F ≠ G → F ∩ G = R := by
  have hcov : S ⊆ ⋃ n : ℕ, {F ∈ S | F.card = n} := fun F hF ↦ mem_iUnion.mpr ⟨F.card, hF, rfl⟩
  have hex : ∃ n : ℕ, ¬ {F ∈ S | F.card = n}.Countable := by
    by_contra hall
    push Not at hall
    exact hS ((Set.countable_iUnion hall).mono hcov)
  obtain ⟨n, hn⟩ := hex
  obtain ⟨R, T, hTsub, hTunc, hTdelta⟩ :=
    exists_delta_system_of_size n {F ∈ S | F.card = n} hn (fun _ h ↦ h.2)
  exact ⟨R, T, hTsub.trans (fun _ h ↦ h.1), hTunc, hTdelta⟩

/-! ### Classic Six profile vector -/

/-- The Classic Six cardinal-function vector `(c, d, w, L, χ, |X|)` of a topological space `X`. -/
noncomputable def classicSixVec (X : Type u) [TopologicalSpace X] : Fin 6 → Cardinal.{u}
  | 0 => cellularity X
  | 1 => density X
  | 2 => weight X
  | 3 => lindelofDegree X
  | 4 => character X
  | 5 => card X

/-- Tropical (max-additive) law for the Classic Six vector under disjoint sum. -/
theorem classicSixVec_sum (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] (i : Fin 6) :
    classicSixVec (X ⊕ Y) i = max (classicSixVec X i) (classicSixVec Y i) := by
  fin_cases i
  · exact cellularity_sum X Y
  · exact density_sum X Y
  · exact weight_sum X Y
  · exact lindelofDegree_sum X Y
  · exact character_sum X Y
  · exact card_sum X Y

/-! ### Family 1: Discrete space `DiscreteCard κ` -/

/-- The discrete space of cardinality `κ` (for `ℵ₀ ≤ κ`). -/
def DiscreteCard (κ : Cardinal.{u}) : Type u := κ.out

namespace DiscreteCard

instance (κ : Cardinal.{u}) : TopologicalSpace (DiscreteCard κ) := ⊥

instance (κ : Cardinal.{u}) : DiscreteTopology (DiscreteCard κ) := ⟨rfl⟩

instance (κ : Cardinal.{u}) : T2Space (DiscreteCard κ) := inferInstance

theorem infinite {κ : Cardinal.{u}} (hκ : (ℵ₀ : Cardinal.{u}) ≤ κ) : Infinite (DiscreteCard κ) := by
  rw [← Cardinal.aleph0_le_mk_iff]
  change ℵ₀ ≤ #κ.out
  rwa [Cardinal.mk_out]

theorem card_eq {κ : Cardinal.{u}} (hκ : (ℵ₀ : Cardinal.{u}) ≤ κ) :
    card (DiscreteCard κ) = κ := by
  have : Infinite (DiscreteCard κ) := infinite hκ
  rw [card_eq_mk]; exact Cardinal.mk_out κ

theorem cellularity_eq {κ : Cardinal.{u}} (hκ : (ℵ₀ : Cardinal.{u}) ≤ κ) :
    cellularity (DiscreteCard κ) = κ := by
  refine le_antisymm ((cellularity_le_card _).trans (card_eq hκ).le) ?_
  let φ : DiscreteCard κ → Set (DiscreteCard κ) := fun x ↦ {x}
  have hopen : ∀ u ∈ range φ, IsOpen u ∧ u.Nonempty := by
    rintro _ ⟨x, rfl⟩; exact ⟨isOpen_discrete {x}, ⟨x, rfl⟩⟩
  have hdisj : (range φ).PairwiseDisjoint id := by
    rintro _ ⟨x, rfl⟩ _ ⟨y, rfl⟩ hne
    exact Set.disjoint_singleton.mpr (fun h ↦ hne (congrArg φ h))
  calc
    κ = #(DiscreteCard κ) := (Cardinal.mk_out κ).symm
    _ = #(range φ) := (Cardinal.mk_range_eq φ singleton_injective).symm
    _ ≤ cellularity (DiscreteCard κ) := mk_le_cellularity hopen hdisj

theorem density_eq {κ : Cardinal.{u}} (hκ : (ℵ₀ : Cardinal.{u}) ≤ κ) :
    density (DiscreteCard κ) = κ :=
  le_antisymm ((density_le_card _).trans (card_eq hκ).le)
    ((cellularity_eq hκ).ge.trans (cellularity_le_density _))

theorem weight_eq {κ : Cardinal.{u}} (hκ : (ℵ₀ : Cardinal.{u}) ≤ κ) :
    weight (DiscreteCard κ) = κ := by
  refine le_antisymm ?_ ((density_eq hκ).ge.trans (density_le_weight _))
  rw [weight_le_iff hκ]
  refine ⟨range (fun x : DiscreteCard κ ↦ ({x} : Set (DiscreteCard κ))), ?_,
    Cardinal.mk_range_le.trans (Cardinal.mk_out κ).le⟩
  refine isTopologicalBasis_of_isOpen_of_nhds (by rintro _ ⟨x, rfl⟩; exact isOpen_discrete _) ?_
  intro x U hxU _
  exact ⟨{x}, ⟨x, rfl⟩, rfl, singleton_subset_iff.mpr hxU⟩

theorem lindelofDegree_eq {κ : Cardinal.{u}} (hκ : (ℵ₀ : Cardinal.{u}) ≤ κ) :
    lindelofDegree (DiscreteCard κ) = κ := by
  refine le_antisymm ((lindelofDegree_le_card _).trans (card_eq hκ).le) ?_
  have hcov : ⋃₀ (range (fun x : DiscreteCard κ ↦ ({x} : Set (DiscreteCard κ)))) = Set.univ := by
    ext x; exact ⟨fun _ ↦ trivial, fun _ ↦ ⟨{x}, ⟨x, rfl⟩, rfl⟩⟩
  obtain ⟨V, hVsub, hVcard, hVcov⟩ :=
    exists_subcover_mk_le_lindelofDegree (by rintro _ ⟨x, rfl⟩; exact isOpen_discrete _) hcov
  have hmem : ∀ x : DiscreteCard κ, ({x} : Set (DiscreteCard κ)) ∈ V := by
    intro x
    rcases mem_sUnion.mp (hVcov.symm ▸ mem_univ x) with ⟨v, hvV, hxv⟩
    rcases hVsub hvV with ⟨y, rfl⟩
    rwa [mem_singleton_iff.mp hxv]
  have hinj : Injective (fun x : DiscreteCard κ ↦ (⟨{x}, hmem x⟩ : V)) :=
    fun _ _ h ↦ singleton_injective (congrArg Subtype.val h)
  exact (Cardinal.mk_out κ).symm.trans_le ((Cardinal.mk_le_of_injective hinj).trans hVcard)

theorem character_eq (κ : Cardinal.{u}) : character (DiscreteCard κ) = (ℵ₀ : Cardinal.{u}) :=
  character_eq_aleph0_iff.mpr inferInstance

end DiscreteCard

/-! ### Family 2: Fort space `FortCard κ` (one-point compactification of discrete `κ`) -/

/-- The Fort space on `κ`: `Option κ.out` with `some x` isolated and neighborhoods of `none`
cofinite. It is compact Hausdorff of cardinality `κ`. -/
def FortCard (κ : Cardinal.{u}) : Type u := Option κ.out

namespace FortCard

instance (κ : Cardinal.{u}) : TopologicalSpace (FortCard κ) where
  IsOpen s := (none : FortCard κ) ∈ s → sᶜ.Finite
  isOpen_univ := fun _ ↦ by simp
  isOpen_inter s t hs ht hmem := by
    rw [compl_inter]
    exact (hs hmem.1).union (ht hmem.2)
  isOpen_sUnion S hS hmem := by
    rcases mem_sUnion.mp hmem with ⟨s, hsS, hns⟩
    exact (hS s hsS hns).subset (compl_subset_compl.mpr (subset_sUnion_of_mem hsS))

theorem isOpen_iff {κ : Cardinal.{u}} {s : Set (FortCard κ)} :
    IsOpen s ↔ (none : FortCard κ) ∈ s → sᶜ.Finite := Iff.rfl

instance (κ : Cardinal.{u}) : T2Space (FortCard κ) where
  t2 := by
    rintro (a | a) (b | b) hne
    · exact absurd rfl hne
    · refine ⟨({some b} : Set (FortCard κ))ᶜ, {some b}, ?_, ?_,
        (fun h ↦ by cases mem_singleton_iff.mp h), rfl, disjoint_compl_left⟩
      · rw [isOpen_iff]; intro _; rw [compl_compl]; exact finite_singleton _
      · rw [isOpen_iff]; intro h; cases mem_singleton_iff.mp h
    · refine ⟨{some a}, ({some a} : Set (FortCard κ))ᶜ, ?_, ?_,
        rfl, (fun h ↦ by cases mem_singleton_iff.mp h), disjoint_compl_right⟩
      · rw [isOpen_iff]; intro h; cases mem_singleton_iff.mp h
      · rw [isOpen_iff]; intro _; rw [compl_compl]; exact finite_singleton _
    · refine ⟨{some a}, {some b}, ?_, ?_, rfl, rfl, Set.disjoint_singleton.mpr hne⟩
      · rw [isOpen_iff]; intro h; cases mem_singleton_iff.mp h
      · rw [isOpen_iff]; intro h; cases mem_singleton_iff.mp h

instance (κ : Cardinal.{u}) : CompactSpace (FortCard κ) where
  isCompact_univ := by
    rw [isCompact_iff_finite_subcover]
    intro ι U hUopen hcov
    have hnone : (none : FortCard κ) ∈ ⋃ i, U i := hcov (mem_univ none)
    rcases mem_iUnion.mp hnone with ⟨i₀, hi₀⟩
    have hfin : (U i₀)ᶜ.Finite := (isOpen_iff.mp (hUopen i₀)) hi₀
    have hpick : ∀ x : ((U i₀)ᶜ : Set (FortCard κ)), ∃ i : ι, x.val ∈ U i := fun x ↦
      mem_iUnion.mp (hcov (mem_univ x.val))
    choose f hf using hpick
    classical
    let s : Finset ι := insert i₀ (hfin.toFinset.attach.image fun x ↦
      f ⟨x.val, hfin.mem_toFinset.mp x.property⟩)
    refine ⟨s, fun x _ ↦ ?_⟩
    by_cases hx : x ∈ U i₀
    · exact mem_biUnion (Finset.mem_insert_self i₀ _) hx
    · have hx' : x ∈ hfin.toFinset := hfin.mem_toFinset.mpr hx
      refine mem_biUnion (Finset.mem_insert_of_mem (Finset.mem_image.mpr
        ⟨⟨x, hx'⟩, Finset.mem_attach _ _, rfl⟩)) (hf ⟨x, hx⟩)

theorem infinite {κ : Cardinal.{u}} (hκ : (ℵ₀ : Cardinal.{u}) ≤ κ) : Infinite (FortCard κ) := by
  have : Infinite κ.out := by rw [← Cardinal.aleph0_le_mk_iff, Cardinal.mk_out]; exact hκ
  exact Infinite.of_injective (Option.some : κ.out → FortCard κ) (Option.some_injective _)

theorem card_eq {κ : Cardinal.{u}} (hκ : (ℵ₀ : Cardinal.{u}) ≤ κ) :
    card (FortCard κ) = κ := by
  have : Infinite (FortCard κ) := infinite hκ
  rw [card_eq_mk]
  change #(Option κ.out) = κ
  rw [Cardinal.mk_option, Cardinal.mk_out]
  exact (Cardinal.add_eq_max hκ).trans (max_eq_left (Cardinal.one_le_aleph0.trans hκ))

theorem cellularity_eq {κ : Cardinal.{u}} (hκ : (ℵ₀ : Cardinal.{u}) ≤ κ) :
    cellularity (FortCard κ) = κ := by
  refine le_antisymm ((cellularity_le_card _).trans (card_eq hκ).le) ?_
  let φ : κ.out → Set (FortCard κ) := fun x ↦ {some x}
  have hopen : ∀ u ∈ range φ, IsOpen u ∧ u.Nonempty := by
    rintro _ ⟨x, rfl⟩
    exact ⟨isOpen_iff.mpr (fun h ↦ by cases mem_singleton_iff.mp h), ⟨some x, rfl⟩⟩
  have hdisj : (range φ).PairwiseDisjoint id := by
    rintro _ ⟨x, rfl⟩ _ ⟨y, rfl⟩ hne
    exact Set.disjoint_singleton.mpr (fun h ↦ hne (congrArg φ (Option.some_injective _ h)))
  have hinj : Injective φ := fun _ _ h ↦ Option.some_injective _ (singleton_injective h)
  calc
    κ = #κ.out := (Cardinal.mk_out κ).symm
    _ = #(range φ) := (Cardinal.mk_range_eq φ hinj).symm
    _ ≤ cellularity (FortCard κ) := mk_le_cellularity hopen hdisj

theorem density_eq {κ : Cardinal.{u}} (hκ : (ℵ₀ : Cardinal.{u}) ≤ κ) :
    density (FortCard κ) = κ :=
  le_antisymm ((density_le_card _).trans (card_eq hκ).le)
    ((cellularity_eq hκ).ge.trans (cellularity_le_density _))

theorem lindelofDegree_eq (κ : Cardinal.{u}) :
    lindelofDegree (FortCard κ) = (ℵ₀ : Cardinal.{u}) :=
  lindelofDegree_compact (FortCard κ)

theorem character_eq {κ : Cardinal.{u}} (hκ : (ℵ₀ : Cardinal.{u}) ≤ κ) :
    character (FortCard κ) = κ := by
  refine le_antisymm ?_ ?_
  · rw [character_le_iff hκ]
    rintro (x | x)
    · let B : Set (Set (FortCard κ)) :=
        range fun F : Finset κ.out ↦ ((Option.some : κ.out → FortCard κ) '' (F : Set κ.out))ᶜ
      have hfin : #(Finset κ.out) = κ := by
        have : Infinite κ.out := by rw [← Cardinal.aleph0_le_mk_iff, Cardinal.mk_out]; exact hκ
        rw [Cardinal.mk_finset_of_infinite, Cardinal.mk_out]
      refine ⟨B, ?_, ?_, Cardinal.mk_range_le.trans hfin.le⟩
      · rintro _ ⟨F, rfl⟩
        refine ⟨isOpen_iff.mpr (fun _ ↦ by
          rw [compl_compl]; exact F.finite_toSet.image (Option.some : κ.out → FortCard κ)), ?_⟩
        rintro ⟨a, _, ha⟩
        cases ha
      · intro U hU hnone
        have hUfin : Uᶜ.Finite := (isOpen_iff.mp hU) hnone
        have hpre : ((Option.some : κ.out → FortCard κ) ⁻¹' Uᶜ).Finite :=
          hUfin.preimage (Option.some_injective _).injOn
        let F : Finset κ.out := hpre.toFinset
        refine ⟨((Option.some : κ.out → FortCard κ) '' (F : Set κ.out))ᶜ, ⟨F, rfl⟩, fun p hp ↦ ?_⟩
        by_contra hpU
        rcases p with _ | a
        · exact hpU hnone
        · apply hp
          exact ⟨a, hpre.mem_toFinset.mpr hpU, rfl⟩
    · refine ⟨{ {some x} }, ?_, ?_, by
        simp only [mk_fintype, Fintype.card_unique, Nat.cast_one]
        exact Cardinal.one_le_aleph0.trans hκ⟩
      · rintro _ rfl; exact ⟨isOpen_iff.mpr (fun h ↦ by cases mem_singleton_iff.mp h), rfl⟩
      · intro U _ hxU; exact ⟨{some x}, rfl, singleton_subset_iff.mpr hxU⟩
  · -- Lower bound: `localCharacter (FortCard κ) none ≥ κ`.
    obtain ⟨B, hopen, hbase, hcard⟩ :=
      exists_nhds_basis_mk_eq_localCharacter (X := FortCard κ) (none : FortCard κ)
    have hcov : (Set.univ : Set κ.out) ⊆
        ⋃ b : B, (Option.some : κ.out → FortCard κ) ⁻¹' b.valᶜ := by
      intro x _
      have hUopen : IsOpen (({some x} : Set (FortCard κ))ᶜ) :=
        isOpen_iff.mpr (fun _ ↦ by rw [compl_compl]; exact finite_singleton _)
      obtain ⟨b, hbB, hbsub⟩ := hbase ({some x} : Set (FortCard κ))ᶜ hUopen
        (fun h ↦ by cases mem_singleton_iff.mp h)
      refine mem_iUnion.mpr ⟨⟨b, hbB⟩, ?_⟩
      intro hmem
      exact hbsub hmem rfl
    have hfinB : ∀ b : B, #((Option.some : κ.out → FortCard κ) ⁻¹' b.valᶜ : Set κ.out) ≤
        (ℵ₀ : Cardinal.{u}) := by
      intro b
      have hb : (b.valᶜ).Finite :=
        (isOpen_iff.mp (hopen b.val b.property).1) (hopen b.val b.property).2
      have hpre : ((Option.some : κ.out → FortCard κ) ⁻¹' b.valᶜ).Finite :=
        hb.preimage (Option.some_injective _).injOn
      have : Finite ((Option.some : κ.out → FortCard κ) ⁻¹' b.valᶜ : Set κ.out) := hpre.to_subtype
      exact (Cardinal.lt_aleph0_of_finite _).le
    have hle : κ ≤ #B * (ℵ₀ : Cardinal.{u}) := by
      calc
        κ = #(Set.univ : Set κ.out) := by rw [Cardinal.mk_univ, Cardinal.mk_out]
        _ ≤ #(⋃ b : B, ((Option.some : κ.out → FortCard κ) ⁻¹' b.valᶜ : Set κ.out)) :=
          Cardinal.mk_le_mk_of_subset hcov
        _ ≤ #B * (ℵ₀ : Cardinal.{u}) := by
          let g : (Σ b : B, ((Option.some : κ.out → FortCard κ) ⁻¹' b.valᶜ : Set κ.out)) →
              (⋃ b : B, ((Option.some : κ.out → FortCard κ) ⁻¹' b.valᶜ : Set κ.out)) :=
            fun p ↦ ⟨p.2.val, mem_iUnion.mpr ⟨p.1, p.2.property⟩⟩
          have hsurj : Surjective g := by
            rintro ⟨a, ha⟩
            rcases mem_iUnion.mp ha with ⟨b, hb⟩
            exact ⟨⟨b, ⟨a, hb⟩⟩, rfl⟩
          calc
            #(⋃ b : B, ((Option.some : κ.out → FortCard κ) ⁻¹' b.valᶜ : Set κ.out)) ≤ _ :=
              Cardinal.mk_le_of_surjective hsurj
            _ = Cardinal.sum (fun b : B ↦
                #((Option.some : κ.out → FortCard κ) ⁻¹' b.valᶜ : Set κ.out)) :=
              Cardinal.mk_sigma _
            _ ≤ Cardinal.sum (fun _ : B ↦ (ℵ₀ : Cardinal.{u})) := Cardinal.sum_le_sum _ _ hfinB
            _ = #B * (ℵ₀ : Cardinal.{u}) := by
              rw [Cardinal.sum_const, Cardinal.lift_id, Cardinal.lift_id]
    calc
      κ ≤ #B * (ℵ₀ : Cardinal.{u}) := hle
      _ ≤ character (FortCard κ) * (ℵ₀ : Cardinal.{u}) :=
        mul_le_mul' (hcard.symm ▸ localCharacter_le_character (X := FortCard κ) (none : FortCard κ))
          le_rfl
      _ = character (FortCard κ) :=
        (Cardinal.mul_eq_max (aleph0_le_character _) le_rfl).trans
          (max_eq_left (aleph0_le_character _))

theorem weight_eq {κ : Cardinal.{u}} (hκ : (ℵ₀ : Cardinal.{u}) ≤ κ) :
    weight (FortCard κ) = κ := by
  refine le_antisymm ?_ ((density_eq hκ).ge.trans (density_le_weight _))
  exact (weight_le_max_card_character _).trans (max_le (card_eq hκ).le (character_eq hκ).le)

end FortCard

/-! ### Family 3: Cantor cube `CantorCube κ` -/

/-- The Cantor cube `{0, 1} ^ κ` with the product topology. -/
def CantorCube (κ : Cardinal.{u}) : Type u := κ.out → Bool

namespace CantorCube

instance (κ : Cardinal.{u}) : TopologicalSpace (CantorCube κ) :=
  inferInstanceAs (TopologicalSpace (κ.out → Bool))

instance (κ : Cardinal.{u}) : CompactSpace (CantorCube κ) :=
  inferInstanceAs (CompactSpace (κ.out → Bool))

instance (κ : Cardinal.{u}) : T2Space (CantorCube κ) :=
  inferInstanceAs (T2Space (κ.out → Bool))

instance (κ : Cardinal.{u}) : RegularSpace (CantorCube κ) :=
  inferInstanceAs (RegularSpace (κ.out → Bool))

theorem infinite {κ : Cardinal.{u}} (hκ : (ℵ₀ : Cardinal.{u}) ≤ κ) : Infinite (CantorCube κ) := by
  rw [← Cardinal.aleph0_le_mk_iff]
  change ℵ₀ ≤ #(κ.out → Bool)
  rw [Cardinal.mk_arrow, Cardinal.mk_out, Cardinal.mk_bool, Cardinal.lift_ofNat,
    Cardinal.lift_uzero]
  exact hκ.trans (Cardinal.cantor κ).le

theorem card_eq {κ : Cardinal.{u}} (hκ : (ℵ₀ : Cardinal.{u}) ≤ κ) :
    card (CantorCube κ) = (2 : Cardinal.{u}) ^ κ := by
  have : Infinite (CantorCube κ) := infinite hκ
  rw [card_eq_mk]
  change #(κ.out → Bool) = 2 ^ κ
  rw [Cardinal.mk_arrow, Cardinal.mk_out, Cardinal.mk_bool, Cardinal.lift_ofNat,
    Cardinal.lift_uzero]

theorem lindelofDegree_eq (κ : Cardinal.{u}) :
    lindelofDegree (CantorCube κ) = (ℵ₀ : Cardinal.{u}) :=
  lindelofDegree_compact (CantorCube κ)

/-- **Marczewski's theorem**: every Cantor cube `{0, 1} ^ κ` satisfies the countable chain
condition (`c({0, 1} ^ κ) = ℵ₀`). -/
theorem cellularity_eq (κ : Cardinal.{u}) :
    cellularity (CantorCube κ) = (ℵ₀ : Cardinal.{u}) := by
  rw [cellularity_eq_aleph0_iff]
  intro S hopen hdisj
  by_contra hSunc
  -- Inside each nonempty open `u ∈ S`, pick a finite cylinder `{f | ∀ i ∈ F u, f i = g u i}`.
  have hcyl : ∀ u : S, ∃ (F : Finset κ.out) (g : κ.out → Bool),
      {f : CantorCube κ | ∀ i ∈ F, f i = g i} ⊆ u.val := by
    intro u
    rcases (hopen u.val u.property).2 with ⟨f₀, hf₀⟩
    obtain ⟨I, t, ht, hsub⟩ := isOpen_pi_iff.mp (hopen u.val u.property).1 f₀ hf₀
    refine ⟨I, f₀, fun f hf ↦ hsub fun i hi ↦ ?_⟩
    rw [hf i hi]
    exact (ht i hi).2
  choose F g hFg using hcyl
  -- Distinct members of `S` cannot share the same `F` and the same restriction of `g` to `F`.
  -- Group by `F`: if some `F₀` occurs uncountably often, since `F₀ → Bool` is finite, two
  -- distinct `u₁, u₂` agree on `F₀`, contradicting disjointness!
  have hFfin_fib : ∀ F₀ : Finset κ.out, {u : S | F u = F₀}.Countable := by
    intro F₀
    let restrict : {u : S | F u = F₀} → (F₀ → Bool) := fun u i ↦ g u.val i.val
    have hinj : Injective restrict := by
      intro u₁ u₂ h
      by_contra hne
      have hne' : u₁.val.val ≠ u₂.val.val := fun heq ↦ hne (Subtype.ext (Subtype.ext heq))
      have hd := hdisj u₁.val.property u₂.val.property hne'
      have h1 : g u₁.val ∈ u₁.val.val := hFg u₁.val (fun _ _ ↦ rfl)
      have h2 : g u₁.val ∈ u₂.val.val := hFg u₂.val fun i hi ↦ by
        have hi' : i ∈ F₀ := u₂.property ▸ hi
        exact congrFun h ⟨i, hi'⟩
      exact Set.disjoint_left.mp hd h1 h2
    have : Finite (F₀ → Bool) := inferInstance
    have : Finite {u : S | F u = F₀} := Finite.of_injective restrict hinj
    exact Set.to_countable _
  have hrange_unc : ¬ (range F).Countable := by
    intro hcnt
    have hcov : (Set.univ : Set S) ⊆ ⋃ F₀ ∈ range F, {u : S | F u = F₀} :=
      fun u _ ↦ mem_biUnion ⟨u, rfl⟩ rfl
    have huniv_cnt : (Set.univ : Set S).Countable :=
      (hcnt.biUnion fun F₀ _ ↦ hFfin_fib F₀).mono hcov
    have hScnt : S.Countable := by
      rw [Set.countable_univ_iff] at huniv_cnt
      exact Set.countable_coe_iff.mp huniv_cnt
    exact hSunc hScnt
  classical
  obtain ⟨R, T, hTsub, hTunc, hTdelta⟩ := exists_uncountable_delta_system hrange_unc
  choose u hu using fun t : T ↦ hTsub t.property
  -- Pigeonhole on the finite type `R → Bool`!
  let resR : T → (R → Bool) := fun t i ↦ g (u t) i.val
  have hnot_inj : ¬ Injective resR := by
    intro hinj
    have : Finite (R → Bool) := inferInstance
    have : Finite T := Finite.of_injective resR hinj
    exact hTunc (Set.to_countable T)
  rw [Injective] at hnot_inj
  push Not at hnot_inj
  obtain ⟨t₁, t₂, heqR, hneT⟩ := hnot_inj
  have hneF : t₁.val ≠ t₂.val := fun h ↦ hneT (Subtype.ext h)
  have hneU : (u t₁).val ≠ (u t₂).val := fun h ↦
    hneF (by rw [← hu t₁, ← hu t₂, Subtype.ext h])
  have hdelta := hTdelta t₁.val t₁.property t₂.val t₂.property hneF
  -- Build a common point `f` agreeing with `g (u t₁)` on `t₁` and `g (u t₂)` on `t₂`.
  classical
  let f : CantorCube κ := fun i ↦ if i ∈ t₁.val then g (u t₁) i else g (u t₂) i
  have hf1 : f ∈ (u t₁).val := hFg (u t₁) fun i hi ↦ by
    have hi' : i ∈ t₁.val := hu t₁ ▸ hi
    simp [f, hi']
  have hf2 : f ∈ (u t₂).val := hFg (u t₂) fun i hi ↦ by
    have hi' : i ∈ t₂.val := hu t₂ ▸ hi
    by_cases hi1 : i ∈ t₁.val
    · have hiR : i ∈ R := by rw [← hdelta]; exact Finset.mem_inter.mpr ⟨hi1, hi'⟩
      simpa [f, hi1] using congrFun heqR ⟨i, hiR⟩
    · simp [f, hi1]
  exact Set.disjoint_left.mp (hdisj (u t₁).property (u t₂).property hneU) hf1 hf2

/-- **Hewitt–Marczewski–Pondiczery theorem** for Cantor cubes: if `ℵ₀ ≤ μ` and `κ ≤ 2 ^ μ`,
then `density (CantorCube κ) ≤ μ`. -/
theorem density_le_of_le_two_pow {κ μ : Cardinal.{u}} (hμ : (ℵ₀ : Cardinal.{u}) ≤ μ)
    (hκ : κ ≤ (2 : Cardinal.{u}) ^ μ) :
    density (CantorCube κ) ≤ μ := by
  rw [density_le_iff hμ]
  have hle : #κ.out ≤ #(Set μ.out) := by
    rw [Cardinal.mk_out, Cardinal.mk_set, Cardinal.mk_out]; exact hκ
  obtain ⟨e⟩ := Cardinal.lift_mk_le.{u, u}.mp (Cardinal.lift_le.mpr hle)
  have : Infinite μ.out := by rw [← Cardinal.aleph0_le_mk_iff, Cardinal.mk_out]; exact hμ
  classical
  let φ : IndepCarrier μ.out → CantorCube κ := fun p i ↦ decide (p ∈ indepSet (e i))
  refine ⟨range φ, ?_, Cardinal.mk_range_le.trans (by rw [mk_indepCarrier, Cardinal.mk_out])⟩
  rw [dense_iff_inter_open]
  intro U hU ⟨f₀, hf₀⟩
  obtain ⟨I, t, ht, hsub⟩ := isOpen_pi_iff.mp hU f₀ hf₀
  let P : Finset (Set μ.out) := (I.filter fun i ↦ f₀ i = true).image e
  let N : Finset (Set μ.out) := (I.filter fun i ↦ f₀ i = false).image e
  have hPN : Disjoint P N := by
    rw [Finset.disjoint_left]
    intro s hsP hsN
    rcases Finset.mem_image.mp hsP with ⟨i, hi, rfl⟩
    rcases Finset.mem_image.mp hsN with ⟨j, hj, hij⟩
    have heq : i = j := e.injective hij.symm
    subst heq
    have h1 := (Finset.mem_filter.mp hi).2
    have h2 := (Finset.mem_filter.mp hj).2
    rw [h1] at h2; cases h2
  obtain ⟨p, hpP, hpN⟩ := (indepSet_bool_comb_infinite P N hPN).nonempty
  refine ⟨φ p, hsub fun i hi ↦ ?_, ⟨p, rfl⟩⟩
  have hval : φ p i = f₀ i := by
    cases hfi : f₀ i
    · have hiN : e i ∈ N := Finset.mem_image.mpr ⟨i, Finset.mem_filter.mpr ⟨hi, hfi⟩, rfl⟩
      have hnot : p ∉ indepSet (e i) := mem_iInter₂.mp hpN (e i) hiN
      simp [φ, hnot]
    · have hiP : e i ∈ P := Finset.mem_image.mpr ⟨i, Finset.mem_filter.mpr ⟨hi, hfi⟩, rfl⟩
      have hmem : p ∈ indepSet (e i) := mem_iInter₂.mp hpP (e i) hiP
      simp [φ, hmem]
  rw [hval]
  exact (ht i hi).2

theorem weight_le {κ : Cardinal.{u}} (hκ : (ℵ₀ : Cardinal.{u}) ≤ κ) :
    weight (CantorCube κ) ≤ κ := by
  rw [weight_le_iff hκ]
  let cyl : (Σ F : Finset κ.out, (F → Bool)) → Set (CantorCube κ) :=
    fun p ↦ {f | ∀ i : p.1, f i.val = p.2 i}
  refine ⟨range cyl, ?_, ?_⟩
  · refine isTopologicalBasis_of_isOpen_of_nhds ?_ ?_
    · rintro _ ⟨⟨F, g⟩, rfl⟩
      have heq : cyl ⟨F, g⟩ =
          ⋂ i ∈ F, (fun f : CantorCube κ ↦ f i) ⁻¹' {b | ∀ h : i ∈ F, b = g ⟨i, h⟩} := by
        ext f; simp [cyl]
      rw [heq]
      exact isOpen_biInter_finset fun i _ ↦ (isOpen_discrete _).preimage (continuous_apply i)
    · intro f₀ U hf₀ hU
      obtain ⟨I, t, ht, hsub⟩ := isOpen_pi_iff.mp hU f₀ hf₀
      refine ⟨cyl ⟨I, fun i ↦ f₀ i.val⟩, ⟨⟨I, fun i ↦ f₀ i.val⟩, rfl⟩, fun _ ↦ rfl,
        fun f hf ↦ hsub fun i hi ↦ ?_⟩
      rw [hf ⟨i, hi⟩]
      exact (ht i hi).2
  · have : Infinite κ.out := by rw [← Cardinal.aleph0_le_mk_iff, Cardinal.mk_out]; exact hκ
    calc
      #(range cyl) ≤ #(Σ F : Finset κ.out, (F → Bool)) := Cardinal.mk_range_le
      _ = Cardinal.sum (fun F : Finset κ.out ↦ #(F → Bool)) := Cardinal.mk_sigma _
      _ ≤ Cardinal.sum (fun _ : Finset κ.out ↦ (ℵ₀ : Cardinal.{u})) :=
        Cardinal.sum_le_sum _ _ fun F ↦ (Cardinal.lt_aleph0_of_finite _).le
      _ = #(Finset κ.out) * (ℵ₀ : Cardinal.{u}) := by
        rw [Cardinal.sum_const, Cardinal.lift_id, Cardinal.lift_id]
      _ = κ * (ℵ₀ : Cardinal.{u}) := by rw [Cardinal.mk_finset_of_infinite, Cardinal.mk_out]
      _ = κ := (Cardinal.mul_eq_max hκ le_rfl).trans (max_eq_left hκ)

theorem localCharacter_eq {κ : Cardinal.{u}} (hκ : (ℵ₀ : Cardinal.{u}) ≤ κ)
    (f₀ : CantorCube κ) : localCharacter (CantorCube κ) f₀ = κ := by
  refine le_antisymm ((localCharacter_le_character f₀).trans
    ((character_le_weight _).trans (weight_le hκ))) ?_
  obtain ⟨B, hopen, hbase, hcard⟩ := exists_nhds_basis_mk_eq_localCharacter f₀
  -- Each `b ∈ B` contains a finite cylinder around `f₀` on some `F b : Finset κ.out`.
  have hcyl : ∀ b : B, ∃ F : Finset κ.out,
      {f : CantorCube κ | ∀ i ∈ F, f i = f₀ i} ⊆ b.val := by
    intro b
    obtain ⟨I, t, ht, hsub⟩ :=
      isOpen_pi_iff.mp (hopen b.val b.property).1 f₀ (hopen b.val b.property).2
    exact ⟨I, fun f hf ↦ hsub fun i hi ↦ hf i hi ▸ (ht i hi).2⟩
  choose F hF using hcyl
  have hcov : (Set.univ : Set κ.out) ⊆ ⋃ b : B, (F b : Set κ.out) := by
    intro i _
    have hUopen : IsOpen ({f : CantorCube κ | f i = f₀ i}) :=
      IsOpen.preimage (continuous_apply i : Continuous fun f : CantorCube κ ↦ f i)
        (isOpen_discrete ({f₀ i} : Set Bool))
    obtain ⟨b, hbB, hbsub⟩ := hbase _ hUopen rfl
    refine mem_iUnion.mpr ⟨⟨b, hbB⟩, ?_⟩
    by_contra hiF
    classical
    let f₁ : CantorCube κ := Function.update f₀ i (!f₀ i)
    have hf₁ : f₁ ∈ b := hF ⟨b, hbB⟩ fun j hj ↦ by
      have hji : j ≠ i := fun h ↦ hiF (h ▸ hj)
      exact Function.update_of_ne hji (!f₀ i) f₀
    have hbad : f₁ i = f₀ i := hbsub hf₁
    rw [show f₁ i = !f₀ i from Function.update_self i (!f₀ i) f₀] at hbad
    cases h : f₀ i <;> rw [h] at hbad <;> cases hbad
  have hfinF : ∀ b : B, #(F b : Set κ.out) ≤ (ℵ₀ : Cardinal.{u}) :=
    fun b ↦ (Cardinal.lt_aleph0_of_finite _).le
  have hle : κ ≤ #B * (ℵ₀ : Cardinal.{u}) := by
    calc
      κ = #(Set.univ : Set κ.out) := by rw [Cardinal.mk_univ, Cardinal.mk_out]
      _ ≤ #(⋃ b : B, (F b : Set κ.out)) := Cardinal.mk_le_mk_of_subset hcov
      _ ≤ #B * (ℵ₀ : Cardinal.{u}) := by
        let g : (Σ b : B, (F b : Set κ.out)) → (⋃ b : B, (F b : Set κ.out)) :=
          fun p ↦ ⟨p.2.val, mem_iUnion.mpr ⟨p.1, p.2.property⟩⟩
        have hsurj : Surjective g := by
          rintro ⟨a, ha⟩
          rcases mem_iUnion.mp ha with ⟨b, hb⟩
          exact ⟨⟨b, ⟨a, hb⟩⟩, rfl⟩
        calc
          #(⋃ b : B, (F b : Set κ.out)) ≤ _ := Cardinal.mk_le_of_surjective hsurj
          _ = Cardinal.sum (fun b : B ↦ #(F b : Set κ.out)) := Cardinal.mk_sigma _
          _ ≤ Cardinal.sum (fun _ : B ↦ (ℵ₀ : Cardinal.{u})) := Cardinal.sum_le_sum _ _ hfinF
          _ = #B * (ℵ₀ : Cardinal.{u}) := by
            rw [Cardinal.sum_const, Cardinal.lift_id, Cardinal.lift_id]
  by_cases hBinf : (ℵ₀ : Cardinal.{u}) ≤ #B
  · rw [← hcard]
    exact hle.trans ((Cardinal.mul_eq_max hBinf le_rfl).trans (max_eq_left hBinf)).le
  · push Not at hBinf
    exfalso
    have : Finite B := Cardinal.lt_aleph0_iff_finite.mp hBinf
    have : Finite (⋃ b : B, (F b : Set κ.out)) := Set.finite_iUnion fun b ↦ (F b).finite_toSet
    have hfinK : Finite κ.out :=
      Finite.of_injective (fun x : κ.out ↦ (⟨x, hcov (mem_univ x)⟩ : ⋃ b : B, (F b : Set κ.out)))
        fun _ _ h ↦ congrArg Subtype.val h
    have hlt : #κ.out < (ℵ₀ : Cardinal.{u}) := Cardinal.lt_aleph0_of_finite _
    rw [Cardinal.mk_out] at hlt
    exact not_lt.mpr hκ hlt

theorem character_eq {κ : Cardinal.{u}} (hκ : (ℵ₀ : Cardinal.{u}) ≤ κ) :
    character (CantorCube κ) = κ := by
  refine le_antisymm ((character_le_weight _).trans (weight_le hκ)) ?_
  have hloc := localCharacter_eq hκ (fun _ ↦ false)
  exact hloc.ge.trans (localCharacter_le_character (X := CantorCube κ) (fun _ ↦ false))

theorem weight_eq {κ : Cardinal.{u}} (hκ : (ℵ₀ : Cardinal.{u}) ≤ κ) :
    weight (CantorCube κ) = κ :=
  le_antisymm (weight_le hκ) ((character_eq hκ).ge.trans (character_le_weight _))

end CantorCube

/-! ### Family 4: Finite-support subspace `SigmaZero κ` -/

/-- The finite-support subspace `Σ₀(κ) = {f ∈ {0, 1} ^ κ | {i | f i = true}.Finite}` of the
Cantor cube `CantorCube κ`. It is `σ`-compact, ccc, and has `d = w = χ = |X| = κ` in ZFC! -/
def SigmaZero (κ : Cardinal.{u}) : Type u :=
  {f : CantorCube κ // ({i : κ.out | f i = true}).Finite}

namespace SigmaZero

instance (κ : Cardinal.{u}) : TopologicalSpace (SigmaZero κ) :=
  inferInstanceAs (TopologicalSpace {f : CantorCube κ // ({i : κ.out | f i = true}).Finite})

instance (κ : Cardinal.{u}) : T2Space (SigmaZero κ) :=
  inferInstanceAs (T2Space {f : CantorCube κ // ({i : κ.out | f i = true}).Finite})

/-- `SigmaZero κ` is dense in `CantorCube κ`. -/
theorem dense (κ : Cardinal.{u}) :
    Dense ({f : CantorCube κ | ({i : κ.out | f i = true}).Finite}) := by
  rw [dense_iff_inter_open]
  intro U hU ⟨f₀, hf₀⟩
  obtain ⟨I, t, ht, hsub⟩ := isOpen_pi_iff.mp hU f₀ hf₀
  classical
  let f : CantorCube κ := fun i ↦ if i ∈ I then f₀ i else false
  refine ⟨f, hsub fun i hi ↦ ?_, ?_⟩
  · have hfi : f i = f₀ i := ite_eq_left hi
    rw [hfi]; exact (ht i hi).2
  · refine I.finite_toSet.subset fun i hi ↦ ?_
    by_contra hiI
    have hfi : f i = false := ite_eq_right hiI
    have htrue : f i = true := hi
    rw [hfi] at htrue; cases htrue

theorem infinite {κ : Cardinal.{u}} (hκ : (ℵ₀ : Cardinal.{u}) ≤ κ) : Infinite (SigmaZero κ) := by
  classical
  have : Infinite κ.out := by rw [← Cardinal.aleph0_le_mk_iff, Cardinal.mk_out]; exact hκ
  let φ : κ.out → SigmaZero κ := fun i ↦
    ⟨fun j ↦ decide (j = i), by
      have : {j : κ.out | decide (j = i) = true} = {i} := by ext j; simp
      rw [this]; exact finite_singleton i⟩
  refine Infinite.of_injective φ fun i j h ↦ ?_
  have heq := congrFun (congrArg Subtype.val h) i
  simpa [φ] using heq

theorem card_eq {κ : Cardinal.{u}} (hκ : (ℵ₀ : Cardinal.{u}) ≤ κ) :
    card (SigmaZero κ) = κ := by
  have : Infinite (SigmaZero κ) := infinite hκ
  rw [card_eq_mk]
  classical
  let e : SigmaZero κ ≃ Finset κ.out :=
    { toFun := fun f ↦ f.property.toFinset
      invFun := fun F ↦ ⟨fun i ↦ decide (i ∈ F), by
        have : {i : κ.out | decide (i ∈ F) = true} = (F : Set κ.out) := by ext i; simp
        rw [this]; exact F.finite_toSet⟩
      left_inv := fun f ↦ by
        apply Subtype.ext; funext i
        cases h : f.val i <;> simp [h]
      right_inv := fun F ↦ by ext i; simp }
  have : Infinite κ.out := by rw [← Cardinal.aleph0_le_mk_iff, Cardinal.mk_out]; exact hκ
  rw [Cardinal.mk_congr e, Cardinal.mk_finset_of_infinite, Cardinal.mk_out]

theorem cellularity_eq (κ : Cardinal.{u}) :
    cellularity (SigmaZero κ) = (ℵ₀ : Cardinal.{u}) := by
  change cellularity {f : CantorCube κ | ({i : κ.out | f i = true}).Finite} = ℵ₀
  rw [cellularity_dense_subtype (dense κ), CantorCube.cellularity_eq κ]

/-- `SigmaZero κ` is `σ`-compact, hence Lindelöf (`L = ℵ₀`). -/
instance (κ : Cardinal.{u}) : SigmaCompactSpace (SigmaZero κ) := by
  classical
  let K : ℕ → Set (SigmaZero κ) := fun n ↦ {f | f.property.toFinset.card ≤ n}
  refine ⟨⟨K, ?_, ?_⟩⟩
  · intro n
    -- `Subtype.val '' K n` is closed in compact `CantorCube κ`, hence compact.
    let L : Set (CantorCube κ) :=
      {f | ∀ F : Finset κ.out, F.card = n + 1 → ∃ i ∈ F, f i = false}
    have hLclosed : IsClosed L := by
      have hEq : L = ⋂ (F : Finset κ.out) (_ : F.card = n + 1),
          ⋃ i ∈ F, (fun f : CantorCube κ ↦ f i) ⁻¹' {false} := by
        ext f; simp [L]
      rw [hEq]
      exact isClosed_iInter fun F ↦ isClosed_iInter fun _ ↦
        isClosed_biUnion_finset fun i _ ↦ (isClosed_discrete {false}).preimage (continuous_apply i)
    have himg : Subtype.val '' K n = L := by
      ext f
      constructor
      · rintro ⟨⟨f, hf⟩, hcard, rfl⟩ F hFcard
        by_contra hall
        push Not at hall
        have hsub : F ⊆ hf.toFinset := fun i hiF ↦ by
          rw [Set.Finite.mem_toFinset]
          change f i = true
          cases hfi : f i
          · exact absurd hfi (hall i hiF)
          · rfl
        have hle := Finset.card_le_card hsub
        have hcard' : hf.toFinset.card ≤ n := hcard
        omega
      · intro hfL
        have hfin : ({i : κ.out | f i = true}).Finite := by
          by_contra hinf
          obtain ⟨F, hFsub, hFcard⟩ := Set.Infinite.exists_subset_card_eq hinf (n + 1)
          obtain ⟨i, hiF, hfi⟩ := hfL F hFcard
          have htrue : f i = true := hFsub hiF
          rw [htrue] at hfi; cases hfi
        refine ⟨⟨f, hfin⟩, ?_, rfl⟩
        change hfin.toFinset.card ≤ n
        by_contra hgt
        push Not at hgt
        obtain ⟨F, hFsub, hFcard⟩ := Finset.exists_subset_card_eq (Nat.succ_le_of_lt hgt)
        obtain ⟨i, hiF, hfi⟩ := hfL F hFcard
        have htrue : f i = true := hfin.mem_toFinset.mp (hFsub hiF)
        rw [htrue] at hfi; cases hfi
    have hKcomp : IsCompact (Subtype.val '' K n) := himg ▸ hLclosed.isCompact
    exact (⟨rfl⟩ : Topology.IsInducing (Subtype.val : SigmaZero κ → CantorCube κ)).isCompact_iff.mpr
      hKcomp
  · ext f
    simp only [mem_iUnion, mem_univ, iff_true]
    exact ⟨f.property.toFinset.card,
      show f.property.toFinset.card ≤ f.property.toFinset.card from le_rfl⟩

theorem lindelofDegree_eq (κ : Cardinal.{u}) :
    lindelofDegree (SigmaZero κ) = (ℵ₀ : Cardinal.{u}) :=
  lindelofDegree_sigmaCompact (SigmaZero κ)

theorem density_eq {κ : Cardinal.{u}} (hκ : (ℵ₀ : Cardinal.{u}) ≤ κ) :
    density (SigmaZero κ) = κ := by
  refine le_antisymm ((density_le_card _).trans (card_eq hκ).le) ?_
  obtain ⟨D, hD, hDcard⟩ := exists_dense_mk_le_density (SigmaZero κ)
  -- Every coordinate `i : κ.out` must lie in the support of some `f ∈ D`.
  have hcov : (Set.univ : Set κ.out) ⊆ ⋃ f : D, {i : κ.out | f.val.val i = true} := by
    intro i _
    have hopen : IsOpen ({f : SigmaZero κ | f.val i = true}) :=
      (IsOpen.preimage (continuous_apply i : Continuous fun f : CantorCube κ ↦ f i)
        (isOpen_discrete ({true} : Set Bool))).preimage
          (continuous_subtypeVal : Continuous (Subtype.val : SigmaZero κ → CantorCube κ))
    classical
    let f₀ : SigmaZero κ := ⟨fun j ↦ decide (j = i), by
      have : {j : κ.out | decide (j = i) = true} = {i} := by ext j; simp
      rw [this]; exact finite_singleton i⟩
    obtain ⟨f, hfopen, hfD⟩ :=
      hD.inter_open_nonempty _ hopen ⟨f₀, show f₀.val i = true by simp [f₀]⟩
    exact mem_iUnion.mpr ⟨⟨f, hfD⟩, hfopen⟩
  have hfinS : ∀ f : D, #({i : κ.out | f.val.val i = true}) ≤ (ℵ₀ : Cardinal.{u}) := by
    intro f
    have : Finite {i : κ.out | f.val.val i = true} := f.val.property.to_subtype
    exact (Cardinal.lt_aleph0_of_finite _).le
  have hle : κ ≤ #D * (ℵ₀ : Cardinal.{u}) := by
    calc
      κ = #(Set.univ : Set κ.out) := by rw [Cardinal.mk_univ, Cardinal.mk_out]
      _ ≤ #(⋃ f : D, {i : κ.out | f.val.val i = true}) := Cardinal.mk_le_mk_of_subset hcov
      _ ≤ #D * (ℵ₀ : Cardinal.{u}) := by
        let g : (Σ f : D, ({i : κ.out | f.val.val i = true})) →
            (⋃ f : D, {i : κ.out | f.val.val i = true}) :=
          fun p ↦ ⟨p.2.val, mem_iUnion.mpr ⟨p.1, p.2.property⟩⟩
        have hsurj : Surjective g := by
          rintro ⟨a, ha⟩
          rcases mem_iUnion.mp ha with ⟨f, hf⟩
          exact ⟨⟨f, ⟨a, hf⟩⟩, rfl⟩
        calc
          #(⋃ f : D, {i : κ.out | f.val.val i = true}) ≤ _ := Cardinal.mk_le_of_surjective hsurj
          _ = Cardinal.sum (fun f : D ↦ #({i : κ.out | f.val.val i = true})) := Cardinal.mk_sigma _
          _ ≤ Cardinal.sum (fun _ : D ↦ (ℵ₀ : Cardinal.{u})) := Cardinal.sum_le_sum _ _ hfinS
          _ = #D * (ℵ₀ : Cardinal.{u}) := by
            rw [Cardinal.sum_const, Cardinal.lift_id, Cardinal.lift_id]
  calc
    κ ≤ #D * (ℵ₀ : Cardinal.{u}) := hle
    _ ≤ density (SigmaZero κ) * (ℵ₀ : Cardinal.{u}) := mul_le_mul' hDcard le_rfl
    _ = density (SigmaZero κ) :=
      (Cardinal.mul_eq_max (aleph0_le_density _) le_rfl).trans
        (max_eq_left (aleph0_le_density _))

theorem character_eq {κ : Cardinal.{u}} (hκ : (ℵ₀ : Cardinal.{u}) ≤ κ) :
    character (SigmaZero κ) = κ := by
  refine le_antisymm ?_ ?_
  · change character {f : CantorCube κ | ({i : κ.out | f i = true}).Finite} ≤ κ
    exact (character_subtype_le _).trans (CantorCube.character_eq hκ).le
  · let z : SigmaZero κ := ⟨fun _ ↦ false, by simp⟩
    have hloc : localCharacter (SigmaZero κ) z = κ := by
      change localCharacter {f : CantorCube κ | ({i : κ.out | f i = true}).Finite} z = κ
      rw [localCharacter_dense_subtype (dense κ) z, CantorCube.localCharacter_eq hκ]
    exact hloc.ge.trans (localCharacter_le_character z)

theorem weight_eq {κ : Cardinal.{u}} (hκ : (ℵ₀ : Cardinal.{u}) ≤ κ) :
    weight (SigmaZero κ) = κ := by
  refine le_antisymm ?_ ((density_eq hκ).ge.trans (density_le_weight _))
  change weight {f : CantorCube κ | ({i : κ.out | f i = true}).Finite} ≤ κ
  exact (weight_subtype_le _).trans (CantorCube.weight_eq hκ).le

end SigmaZero

/-! ### Family 5: Subspace of the Cantor set of cardinality `κ` (`ℵ₀ ≤ κ ≤ 𝔠`) -/

/-- Helper: `κ ≤ #(CantorCube ℵ₀)` whenever `κ ≤ 𝔠`. -/
theorem le_mk_cantorCube_aleph0 {κ : Cardinal.{u}} (hκ : κ ≤ (𝔠 : Cardinal.{u})) :
    κ ≤ #(CantorCube (ℵ₀ : Cardinal.{u})) := by
  have : Infinite (CantorCube (ℵ₀ : Cardinal.{u})) := CantorCube.infinite le_rfl
  rw [← card_eq_mk, CantorCube.card_eq le_rfl, Cardinal.two_power_aleph0]
  exact hκ

/-- Underlying subset of `CantorCube ℵ₀` of cardinality `κ` (for `κ ≤ 𝔠`). -/
noncomputable def subspaceCantorSet (κ : Cardinal.{u}) (hκ : κ ≤ (𝔠 : Cardinal.{u})) :
    Set (CantorCube (ℵ₀ : Cardinal.{u})) :=
  (Cardinal.le_mk_iff_exists_set.mp (le_mk_cantorCube_aleph0 hκ)).choose

/-- A subspace of the Cantor set `{0, 1} ^ ℵ₀` of cardinality `κ` (for `ℵ₀ ≤ κ ≤ 𝔠`).
It is second countable, hence `c = d = w = L = χ = ℵ₀` and `|X| = κ`. -/
abbrev SubspaceCantor (κ : Cardinal.{u}) (hκ : κ ≤ (𝔠 : Cardinal.{u})) : Type u :=
  subspaceCantorSet κ hκ

namespace SubspaceCantor

theorem card_eq {κ : Cardinal.{u}} (hinf : (ℵ₀ : Cardinal.{u}) ≤ κ)
    (hκ : κ ≤ (𝔠 : Cardinal.{u})) :
    card (SubspaceCantor κ hκ) = κ := by
  have hmk : #(subspaceCantorSet κ hκ) = κ :=
    (Cardinal.le_mk_iff_exists_set.mp (le_mk_cantorCube_aleph0 hκ)).choose_spec
  simp [card, hmk, hinf]

theorem infinite {κ : Cardinal.{u}} (hinf : (ℵ₀ : Cardinal.{u}) ≤ κ)
    (hκ : κ ≤ (𝔠 : Cardinal.{u})) : Infinite (SubspaceCantor κ hκ) := by
  rw [← Cardinal.aleph0_le_mk_iff]
  have hmk : #(subspaceCantorSet κ hκ) = κ :=
    (Cardinal.le_mk_iff_exists_set.mp (le_mk_cantorCube_aleph0 hκ)).choose_spec
  rwa [hmk]

theorem weight_eq {κ : Cardinal.{u}} (hκ : κ ≤ (𝔠 : Cardinal.{u})) :
    weight (SubspaceCantor κ hκ) = (ℵ₀ : Cardinal.{u}) :=
  le_antisymm ((weight_subtype_le (subspaceCantorSet κ hκ)).trans (CantorCube.weight_eq le_rfl).le)
    (aleph0_le_weight _)

theorem cellularity_eq {κ : Cardinal.{u}} (hκ : κ ≤ (𝔠 : Cardinal.{u})) :
    cellularity (SubspaceCantor κ hκ) = (ℵ₀ : Cardinal.{u}) :=
  le_antisymm ((cellularity_le_density _).trans ((density_le_weight _).trans (weight_eq hκ).le))
    (aleph0_le_cellularity _)

theorem density_eq {κ : Cardinal.{u}} (hκ : κ ≤ (𝔠 : Cardinal.{u})) :
    density (SubspaceCantor κ hκ) = (ℵ₀ : Cardinal.{u}) :=
  le_antisymm ((density_le_weight _).trans (weight_eq hκ).le) (aleph0_le_density _)

theorem lindelofDegree_eq {κ : Cardinal.{u}} (hκ : κ ≤ (𝔠 : Cardinal.{u})) :
    lindelofDegree (SubspaceCantor κ hκ) = (ℵ₀ : Cardinal.{u}) :=
  le_antisymm ((lindelofDegree_le_weight _).trans (weight_eq hκ).le) (aleph0_le_lindelofDegree _)

theorem character_eq {κ : Cardinal.{u}} (hκ : κ ≤ (𝔠 : Cardinal.{u})) :
    character (SubspaceCantor κ hκ) = (ℵ₀ : Cardinal.{u}) :=
  le_antisymm ((character_le_weight _).trans (weight_eq hκ).le) (aleph0_le_character _)

end SubspaceCantor

/-! ### Family 6: Countable dense subspace of `CantorCube κ` (`ℵ₀ ≤ κ ≤ 𝔠`) -/

/-- Underlying countable dense subset of `CantorCube κ` (for `κ ≤ 𝔠`). -/
noncomputable def countableDenseCubeSet (κ : Cardinal.{u}) (hκ : κ ≤ (𝔠 : Cardinal.{u})) :
    Set (CantorCube κ) :=
  ((density_le_iff le_rfl).mp (CantorCube.density_le_of_le_two_pow le_rfl
    (Cardinal.two_power_aleph0.symm ▸ hκ))).choose

/-- A countably infinite dense subspace of `CantorCube κ` (for `ℵ₀ ≤ κ ≤ 𝔠`), obtained from
Hewitt–Marczewski–Pondiczery. Its exact Classic Six vector is `(ℵ₀, ℵ₀, κ, ℵ₀, κ, ℵ₀)`. -/
abbrev CountableDenseCube (κ : Cardinal.{u}) (hκ : κ ≤ (𝔠 : Cardinal.{u})) : Type u :=
  countableDenseCubeSet κ hκ

namespace CountableDenseCube

theorem dense_spec (κ : Cardinal.{u}) (hκ : κ ≤ (𝔠 : Cardinal.{u})) :
    Dense (countableDenseCubeSet κ hκ) ∧ #(countableDenseCubeSet κ hκ) ≤ (ℵ₀ : Cardinal.{u}) :=
  ((density_le_iff le_rfl).mp (CantorCube.density_le_of_le_two_pow le_rfl
    (Cardinal.two_power_aleph0.symm ▸ hκ))).choose_spec

theorem infinite {κ : Cardinal.{u}} (hinf : (ℵ₀ : Cardinal.{u}) ≤ κ)
    (hκ : κ ≤ (𝔠 : Cardinal.{u})) : Infinite (CountableDenseCube κ hκ) := by
  by_contra hfin
  rw [not_infinite_iff_finite] at hfin
  have hD := (dense_spec κ hκ).1
  have hcl : IsClosed (countableDenseCubeSet κ hκ) := (Set.toFinite _).isClosed
  have huniv : countableDenseCubeSet κ hκ = Set.univ := by
    rw [← hcl.closure_eq, hD.closure_eq]
  have hcube_fin : Finite (CantorCube κ) := by
    have : Finite (Set.univ : Set (CantorCube κ)) := huniv ▸ hfin
    exact Finite.of_equiv _ (Equiv.Set.univ (CantorCube κ))
  exact not_finite_iff_infinite.mpr (CantorCube.infinite hinf) hcube_fin

theorem card_eq {κ : Cardinal.{u}} (hκ : κ ≤ (𝔠 : Cardinal.{u})) :
    card (CountableDenseCube κ hκ) = (ℵ₀ : Cardinal.{u}) :=
  le_antisymm (max_le le_rfl (dense_spec κ hκ).2) (aleph0_le_card _)

theorem cellularity_eq {κ : Cardinal.{u}} (hκ : κ ≤ (𝔠 : Cardinal.{u})) :
    cellularity (CountableDenseCube κ hκ) = (ℵ₀ : Cardinal.{u}) :=
  le_antisymm ((cellularity_le_card _).trans (card_eq hκ).le) (aleph0_le_cellularity _)

theorem density_eq {κ : Cardinal.{u}} (hκ : κ ≤ (𝔠 : Cardinal.{u})) :
    density (CountableDenseCube κ hκ) = (ℵ₀ : Cardinal.{u}) :=
  le_antisymm ((density_le_card _).trans (card_eq hκ).le) (aleph0_le_density _)

theorem lindelofDegree_eq {κ : Cardinal.{u}} (hκ : κ ≤ (𝔠 : Cardinal.{u})) :
    lindelofDegree (CountableDenseCube κ hκ) = (ℵ₀ : Cardinal.{u}) :=
  le_antisymm ((lindelofDegree_le_card _).trans (card_eq hκ).le) (aleph0_le_lindelofDegree _)

theorem character_eq {κ : Cardinal.{u}} (hinf : (ℵ₀ : Cardinal.{u}) ≤ κ)
    (hκ : κ ≤ (𝔠 : Cardinal.{u})) :
    character (CountableDenseCube κ hκ) = κ := by
  refine le_antisymm
    ((character_subtype_le (countableDenseCubeSet κ hκ)).trans (CantorCube.character_eq hinf).le)
    ?_
  have : Infinite (CountableDenseCube κ hκ) := infinite hinf hκ
  obtain ⟨x⟩ := (inferInstance : Nonempty (CountableDenseCube κ hκ))
  have hloc : localCharacter (CountableDenseCube κ hκ) x = κ := by
    rw [localCharacter_dense_subtype (dense_spec κ hκ).1 x, CantorCube.localCharacter_eq hinf]
  exact hloc.ge.trans (localCharacter_le_character x)

theorem weight_eq {κ : Cardinal.{u}} (hinf : (ℵ₀ : Cardinal.{u}) ≤ κ)
    (hκ : κ ≤ (𝔠 : Cardinal.{u})) :
    weight (CountableDenseCube κ hκ) = κ :=
  le_antisymm
    ((weight_subtype_le (countableDenseCubeSet κ hκ)).trans (CantorCube.weight_eq hinf).le)
    ((character_eq hinf hκ).ge.trans (character_le_weight _))

end CountableDenseCube

end TopologyByExample.Cardinals

end

end _Consolidated_018

-- Source: TopologyByExample.Cardinals.LargePowerClosure
section _Consolidated_019

/-!
# Closures of independent subsets of a Cantor cube

When every subset of an infinite set of points is cut out by a coordinate,
project onto coordinates that code all finite subsets of the index set.
The projected closure is compact and contains the dense finite-support set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Cardinal Set

namespace TopologyByExample.Cardinals

/-- If coordinate projections on `S` realise every Boolean function, the
closure of `S` in its cube is strictly larger than `S`. -/
theorem large_closure_of_independent {κ : Cardinal.{0}} (hk : ℵ₀ ≤ κ) {J : Type}
    {S : Set (J → Bool)} (hs : #S = κ)
    (h : ∀ f : S → Bool, ∃ j : J, ∀ s : S, s.val j = f s) :
    κ < #(closure S : Set (J → Bool)) := by
  have : Infinite (SigmaZero κ) := SigmaZero.infinite hk
  have he : #S = #(SigmaZero κ) := by
    rw [hs, ← card_eq_mk, SigmaZero.card_eq hk]
  obtain ⟨e⟩ := Cardinal.eq.mp he
  choose j hj using fun i : κ.out ↦ h (fun s ↦ (e s).val i)
  let p : (J → Bool) → CantorCube κ := fun x i ↦ x (j i)
  have hp : Continuous p := continuous_pi fun i ↦ continuous_apply (j i)
  have hc : IsClosed (p '' closure S) := (isClosed_closure.isCompact.image hp).isClosed
  have hd : Dense (p '' closure S) := by
    refine (SigmaZero.dense κ).mono ?_
    intro x hx
    obtain ⟨s, hs'⟩ := e.surjective (⟨x, hx⟩ : SigmaZero κ)
    refine ⟨s.val, subset_closure s.property, ?_⟩
    exact (funext fun i ↦ hj i s).trans (congrArg Subtype.val hs')
  have hall := hd.closure_eq
  rw [hc.closure_eq] at hall
  calc
    κ < 2 ^ κ := Cardinal.cantor _
    _ = #(CantorCube κ) := by simp [CantorCube]
    _ = #(p '' closure S) := by rw [hall, mk_univ]
    _ ≤ #(closure S : Set (J → Bool)) := mk_image_le

end TopologyByExample.Cardinals

end

end _Consolidated_019

-- Source: TopologyByExample.Cardinals.LargePowerIndependent
section _Consolidated_020

/-!
# Independent sets in cubes of power-set width

In the binary cube on 2^κ coordinates, choose a set of the same size as the
whole cube on which every assignment of bits to at most κ points is read
off by one coordinate. For any κ indices, at most κ pairwise comparisons
suffice to distinguish all their traces.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Cardinal Function

namespace TopologyByExample.Cardinals

namespace IndependentCube

/-- A coordinate specifies a list of tests and a labelled list of possible traces. -/
private abbrev Code (I J : Type) :=
  (I × I → J) × (I → I × I → Bool) × (I → Bool)

private theorem mk_code {κ : Cardinal.{0}} (hκ : ℵ₀ ≤ κ) {J : Type} (hJ : #J = 2 ^ κ) :
    #(Code κ.out J) = #J := by
  have hμ := hκ.trans (Cardinal.cantor κ).le
  simp only [Code, mk_prod, mk_arrow, lift_id, mk_bool, mk_out, hJ, ← Cardinal.power_mul,
    Cardinal.mul_eq_self hκ, Cardinal.mul_eq_self hμ]

variable {I J : Type}

/-- Test membership of the given trace in the list of positively labelled traces. -/
private def row (e : J ≃ Code I J) (b : J → Bool) (j : J) : Bool := by
  classical
  exact decide (∃ i : I, (e j).2.2 i = true ∧ b ∘ (e j).1 = (e j).2.1 i)

/-- A single coordinate reads any assignment on at most `#I` rows. -/
private theorem prescribe [Nonempty J] (e : J ≃ Code I J) {S : Set (J → Bool)}
    (hS : #S ≤ #I) (f : S → Bool) :
    ∃ j : J, ∀ b : S, row e b.val j = f b := by
  classical
  by_cases h : Nonempty S
  · obtain ⟨a⟩ := Cardinal.lift_mk_le.{0, 0}.mp (Cardinal.lift_le.mpr hS)
    let d := invFun a
    have hd : Surjective d := invFun_surjective a.injective
    have test (p : I × I) : ∃ j : J, (d p.1).val j = (d p.2).val j → d p.1 = d p.2 := by
      by_cases hne : d p.1 = d p.2
      · exact ⟨Classical.arbitrary _, fun _ ↦ hne⟩
      have hne' : (d p.1).val ≠ (d p.2).val := fun h ↦ hne (Subtype.ext h)
      obtain ⟨j, hj⟩ := Function.ne_iff.mp hne'
      exact ⟨j, fun he ↦ (hj he).elim⟩
    choose g hg using test
    let u (i : I) := (d i).val ∘ g
    obtain ⟨j, hj⟩ := e.surjective (g, u, f ∘ d)
    refine ⟨j, fun b ↦ ?_⟩
    obtain ⟨i, rfl⟩ := hd b
    apply Bool.eq_iff_iff.mpr
    simp only [row, hj, decide_eq_true_eq, Function.comp_apply]
    constructor
    · rintro ⟨k, hk, he⟩
      rwa [hg (i, k) (congrFun he (i, k))]
    · exact fun hi ↦ ⟨i, hi, rfl⟩
  · exact ⟨Classical.arbitrary _, fun b ↦ (h ⟨b⟩).elim⟩

/-- Every assignment of bits on at most κ points of this full-size family is a
coordinate projection. -/
theorem exists_set {κ : Cardinal.{0}} (hκ : ℵ₀ ≤ κ) {J : Type} (hJ : #J = 2 ^ κ) :
    ∃ A : Set (J → Bool), #A = 2 ^ #J ∧
      ∀ S ⊆ A, #S ≤ κ → ∀ f : S → Bool, ∃ j : J, ∀ s : S, s.val j = f s := by
  classical
  have : Infinite J := Cardinal.aleph0_le_mk_iff.mp (hJ.symm ▸ hκ.trans (Cardinal.cantor κ).le)
  obtain ⟨e⟩ := Cardinal.eq.mp (mk_code hκ hJ).symm
  have hinj : Injective (row e) := by
    intro b c he
    let S : Set (J → Bool) := {b, c}
    have hS : #S ≤ #κ.out := by
      rw [mk_out]
      exact (lt_aleph0_of_finite S).le.trans hκ
    obtain ⟨j, hj⟩ := prescribe e hS (fun a ↦ decide (a.val = b))
    have hb := hj ⟨b, by simp [S]⟩
    have hc := hj ⟨c, by simp [S]⟩
    rw [he] at hb
    exact (show c = b from by simpa using hc.symm.trans hb).symm
  refine ⟨range (row e), ?_, ?_⟩
  · rw [mk_range_eq _ hinj, mk_arrow, lift_id, lift_id, mk_bool]
  · intro S hS hs f
    let B := row e ⁻¹' S
    have hB : #B ≤ #κ.out := by
      rw [mk_out]
      exact (mk_preimage_of_injective _ _ hinj).trans hs
    obtain ⟨j, hj⟩ := prescribe e hB (fun b ↦ f ⟨_, b.property⟩)
    refine ⟨j, ?_⟩
    rintro ⟨s, hs⟩
    obtain ⟨b, rfl⟩ := hS hs
    exact hj ⟨b, hs⟩

assert_standard_axioms exists_set

end IndependentCube

end TopologyByExample.Cardinals

end

end _Consolidated_020
