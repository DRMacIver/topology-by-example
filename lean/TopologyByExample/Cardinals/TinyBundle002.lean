/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Separation.AlexandrovDiscrete
public import TopologyByExample.Cardinals.Finite
public import TopologyByExample.Cardinals.TinyBundle001
public import TopologyByExample.Theorems.Sapirovskii.Basic
import TopologyByExample.Crosswalk.AssertDecl

/-!
# `TopologyByExample.Cardinals.TinyBundle002`

Antichain bundle of 3 small modules to reduce per-file Lean startup overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Cardinals.FiniteLindelof
section _Consolidated_001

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

end _Consolidated_001

-- Source: TopologyByExample.Cardinals.FiniteBases
section _Consolidated_002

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

end _Consolidated_002

-- Source: TopologyByExample.Cardinals.StandardFanModels
section _Consolidated_003

/-!
# Varying the enumerations in the ordinal fan

Leave the enumerations of the countable initial segments as parameters.
The recursion uses the first term reaching the target ordinal, with a
zero boundary value when the target has already been reached. This gives
a statement about possible cofinalities without fixing a choice function.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Cardinal Order

namespace TopologyByExample.Cardinals.Standard

namespace OrdinalFanOrder

open OmegaOne

/-- The conditions on an enumeration and the corresponding walk function.
For each nonzero μ the enumeration may repeat terms. -/
def Presentation (e : OmegaOne → ℕ → OmegaOne) (f : OmegaOne → OmegaOne → ℕ) : Prop :=
  (∀ n, e ⊥ n = ⊥) ∧
  (∀ μ, ⊥ < μ → range (e μ) = Iio μ) ∧
  (∀ μ a, μ ≤ a → f μ a = 0) ∧
  (∀ μ a, a < μ → ∃ j : ℕ, a ≤ e μ j ∧ (∀ i < j, e μ i < a) ∧
    f μ a = max j (f (e μ j) a))

/-- The pointwise order on thresholds for the specified walk function. -/
abbrev PosetFor (f : OmegaOne → OmegaOne → ℕ) :=
  {g : Column → ℕ // ∀ μ : OmegaOne, {j : Column | j.val < μ ∧ f μ j.val < g j}.Finite}

/-- The enumerations in the definition of the space satisfy the presentation. -/
theorem presentation_enumIio : Presentation enumIio coherentSeq := by
  classical
  refine ⟨?_, ?_, ?_, ?_⟩
  · intro n
    simp [enumIio]
  · intro μ hμ
    exact Subset.antisymm (range_subset_iff.mpr fun n ↦ enumIio_lt ⟨⊥, hμ⟩ n)
      (fun _ h ↦ exists_enumIio_eq h)
  · intro μ a h
    rw [coherentSeq, WellFounded.fix_eq, dite_eq_right h.not_gt]
  · intro μ a ha
    refine ⟨enumIdx μ a, le_enumIio_enumIdx ha, ?_, coherentSeq_of_lt ha⟩
    exact fun _ h ↦ lt_of_not_ge fun he ↦ h.not_ge (enumIdx_le he)

end OrdinalFanOrder

open OrdinalFanOrder OmegaOne

/-- Some enumeration of each countable initial segment gives this cofinality. -/
def AdmitsOrdinalFanCof (κ : Cardinal.{0}) : Prop :=
  ∃ (e : OmegaOne → ℕ → OmegaOne) (f : OmegaOne → OmegaOne → ℕ),
    Presentation e f ∧ Order.cof (PosetFor f) = κ

/-- The particular choices defining the ordinal fan give its threshold cofinality. -/
theorem admits_ordinalFanCof : AdmitsOrdinalFanCof ordinalFanCof :=
  ⟨enumIio, coherentSeq, presentation_enumIio, ordinalFanCof_eq.symm⟩

assert_standard_axioms admits_ordinalFanCof

end TopologyByExample.Cardinals.Standard
end

end _Consolidated_003
