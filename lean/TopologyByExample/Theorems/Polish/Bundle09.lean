/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Real.Cardinality
public import Mathlib.Topology.Algebra.Group.ContinuousDiv
public import Mathlib.Topology.Algebra.Group.Pointwise
public import Mathlib.Topology.Baire.Lemmas
public import Mathlib.Topology.GDelta.Basic
public import Mathlib.Topology.GDelta.MetrizableSpace
public import Mathlib.Topology.Instances.Int
public import Mathlib.Topology.Instances.Rat
public import Mathlib.Topology.Instances.Real.Lemmas
public import Mathlib.Topology.MetricSpace.Perfect
public import Mathlib.Topology.MetricSpace.Polish
public import TopologyByExample.Theorems.Connectedness
public import TopologyByExample.Theorems.HomeomorphInvariance
public import TopologyByExample.Theorems.OrderAndOrdinal.Bundle05
public import TopologyByExample.Theorems.SetTheoretic.Bundle01
public import TopologyByExample.Theorems.SetTheoretic.Bundle05

/-!
# `TopologyByExample.Theorems.Polish.Bundle09`

Consolidated from 2 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Theorems.LuzinSets
section _Consolidated_001

/-!
# Luzin sets and related constructions

Consolidated module combining the following components:
- `LuzinSets`: Shared facts about Luzin subsets
- `LuzinCH`: The CH avoidance construction for Luzin subsets
- `LuzinGeneric`: Finite-subset covers for the generic Luzin recursion
- `LuzinGenericRecursion`: The persistent-cover recursion for the generic Luzin set
- `LuzinRealSubsets`: Compact subsets of real Luzin sets
- `LuzinSpecial`: The paired construction of a special Luzin set
- `LuzinIntegerPower`: The integer-sequence ambient space for the special Luzin set

This file was written by Codex (OpenAI's AI model) and Gemini (Google's AI model)
working under the direction of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

universe u

/-! ## Shared facts about Luzin subsets -/

section
open Set Topology Cardinal
namespace TopologyByExample

/-- An uncountable subset meeting each ambient meagre set countably. -/
structure IsLuzinSet {X : Type*} [TopologicalSpace X] (L : Set X) : Prop where
  /-- The subset is uncountable. -/
  not_countable : ¬L.Countable
  /-- Intersections with ambient meagre subsets are countable. -/
  countable_inter : ∀ M : Set X, IsMeagre M → (L ∩ M).Countable

namespace IsLuzinSet
variable {X : Type u} [TopologicalSpace X] {L : Set X} (hL : IsLuzinSet L)
include hL

/-- A Luzin subspace has uncountable underlying type. -/
theorem not_countable_type : ¬Countable L := fun _ ↦ hL.not_countable (to_countable L)

/-- Every meagre subset of the Luzin subspace is countable. -/
theorem countable_of_isMeagre {M : Set L} (hM : IsMeagre M) : M.Countable := by
  have hc := hL.countable_inter (Subtype.val '' M) hM.image_val
  have hs : Subtype.val '' M ⊆ L := by rintro _ ⟨x, _, rfl⟩; exact x.property
  rw [inter_eq_right.mpr hs] at hc
  exact countable_of_injective_of_countable_image Subtype.val_injective.injOn hc

/-- Every Luzin subspace is of second category in itself. -/
theorem not_isMeagre_univ : ¬IsMeagre (univ : Set L) := by
  intro h
  have hc := hL.countable_of_isMeagre h
  exact hL.not_countable_type (countable_univ_iff.mp hc)

/-- Intersecting a Luzin set with an uncountable subset preserves the Luzin property. -/
theorem mono {S : Set X} (hSL : S ⊆ L) (hS : ¬S.Countable) : IsLuzinSet S :=
  ⟨hS, fun M hM ↦ (hL.countable_inter M hM).mono (inter_subset_inter_left M hSL)⟩

/-- A finite union of Luzin subsets is again Luzin. -/
theorem union {S : Set X} (hS : IsLuzinSet S) : IsLuzinSet (L ∪ S) := by
  constructor
  · intro hc
    exact hL.not_countable (hc.mono subset_union_left)
  · intro M hM
    rw [union_inter_distrib_right]
    exact (hL.countable_inter M hM).union (hS.countable_inter M hM)

/-- Under CH every Luzin subset of a second-countable Hausdorff space has continuum size. -/
theorem cardinalityContinuum_of_ch [SecondCountableTopology X] [T0Space X]
    (hCH : continuum.{u} = aleph 1) : CardinalityContinuum L := by
  apply le_antisymm cardinal_mk_le_continuum_of_secondCountable_t0
  rw [hCH, aleph_one_le_iff]
  apply lt_of_not_ge
  intro hc
  exact hL.not_countable_type (Cardinal.mk_le_aleph0_iff.mp hc)

end IsLuzinSet
end TopologyByExample
end

/-! ## The CH avoidance construction for Luzin subsets -/

noncomputable section
open Set Filter Topology TopologicalSpace Cardinal
namespace TopologyByExample

/-- Closed nowhere-dense subsets, used in the CH recursion. -/
def ClosedNowhereDense (X : Type*) [TopologicalSpace X] :=
  {F : Set X // IsClosed F ∧ IsNowhereDense F}

namespace LuzinCH
variable {X : Type} [TopologicalSpace X]

/-- A second-countable topology has at most continuum many closed nowhere-dense sets. -/
theorem cardinal_closedNowhereDense [SecondCountableTopology X] :
    #(ClosedNowhereDense X) ≤ 𝔠 := by
  obtain ⟨B, hBc, _, hB⟩ := exists_countable_basis X
  let : Countable B := hBc.to_subtype
  let code : ClosedNowhereDense X → Set B := fun F ↦ {b | (b : Set X) ⊆ F.valᶜ}
  have hi : Function.Injective code := by
    intro F G he
    apply Subtype.ext
    apply compl_injective
    apply hB.eq_of_forall_subset_iff F.property.1.isOpen_compl G.property.1.isOpen_compl
    intro U hU
    exact Set.ext_iff.mp he ⟨U, hU⟩
  calc
    #(ClosedNowhereDense X) ≤ #(Set B) := Cardinal.mk_le_of_injective hi
    _ = 2 ^ #B := Cardinal.mk_set
    _ ≤ 2 ^ ℵ₀ := Cardinal.power_le_power_left two_ne_zero Cardinal.mk_le_aleph0
    _ = 𝔠 := Cardinal.two_power_aleph0

/-- CH supplies an omega-one-indexed enumeration of the closed nowhere-dense sets. -/
theorem exists_enumeration [SecondCountableTopology X] (hCH : continuum.{0} = aleph 1) :
    ∃ F : OmegaOne → ClosedNowhereDense X, Function.Surjective F := by
  have hn : Nonempty (ClosedNowhereDense X) := ⟨⟨∅, isClosed_empty, by simp [IsNowhereDense]⟩⟩
  let := hn
  have hc : #(ClosedNowhereDense X) ≤ #OmegaOne := by
    rw [OrdinalCardinalities.omegaOne, ← hCH]
    exact cardinal_closedNowhereDense
  obtain ⟨e⟩ := hc
  exact ⟨Function.invFun e, (Function.leftInverse_invFun e.injective).surjective⟩

/-- Countable subsets of a perfect T1 space are meagre. -/
theorem isMeagre_of_countable [T1Space X] [PerfectSpace X] {S : Set X}
    (hS : S.Countable) : IsMeagre S := by
  have he : S = ⋃ x ∈ S, ({x} : Set X) := by simp
  rw [he]
  apply isMeagre_biUnion hS
  intro x _
  apply IsNowhereDense.isMeagre
  change interior (closure {x}) = ∅
  rw [closure_singleton, interior_singleton]

/-- Each countable stage can avoid all forbidden closed sets and all earlier points. -/
theorem exists_avoiding [T1Space X] [PerfectSpace X] [BaireSpace X] [Nonempty X]
    (F : OmegaOne → ClosedNowhereDense X) (a : OmegaOne)
    (old : ∀ b, b < a → X) :
    ∃ x : X, (∀ b ≤ a, x ∉ (F b).val) ∧ ∀ b (hb : b < a), x ≠ old b hb := by
  let : Countable (Iic a) := (OmegaOne.countable_Iic a).to_subtype
  let : Countable (Iio a) := (OmegaOne.countable_Iio a).to_subtype
  let M : Set X := (⋃ b : Iic a, (F b).val) ∪ range (fun b : Iio a ↦ old b b.property)
  have hM : IsMeagre M :=
    (isMeagre_iUnion fun b : Iic a ↦ (F b).property.2.isMeagre).union
      (isMeagre_of_countable (countable_range _))
  have hne : Mᶜ.Nonempty := by
    by_contra h
    have he : M = Set.univ := eq_univ_iff_forall.mpr fun x ↦ by
      by_contra hx
      exact h ⟨x, hx⟩
    exact not_isMeagre_of_isOpen isOpen_univ univ_nonempty (he ▸ hM)
  obtain ⟨x, hx⟩ := hne
  refine ⟨x, ?_, ?_⟩
  · intro b hb hf
    exact hx (Or.inl (mem_iUnion.mpr ⟨⟨b, hb⟩, hf⟩))
  · intro b hb he
    exact hx (Or.inr ⟨⟨b, hb⟩, he.symm⟩)

/-- The transfinite choice sequence for a fixed enumeration. -/
def sequence [T1Space X] [PerfectSpace X] [BaireSpace X] [Nonempty X]
    (F : OmegaOne → ClosedNowhereDense X) : OmegaOne → X :=
  wellFounded_lt.fix fun a old ↦ (exists_avoiding F a old).choose

/-- At each stage the recursion avoids the preceding closed sets and points. -/
theorem sequence_spec [T1Space X] [PerfectSpace X] [BaireSpace X] [Nonempty X]
    (F : OmegaOne → ClosedNowhereDense X) (a : OmegaOne) :
    (∀ b ≤ a, sequence F a ∉ (F b).val) ∧ ∀ b < a, sequence F a ≠ sequence F b := by
  rw [sequence, WellFounded.fix_eq]
  exact (exists_avoiding F a (fun b _ ↦ sequence F b)).choose_spec

/-- The avoidance sequence has distinct values. -/
theorem sequence_injective [T1Space X] [PerfectSpace X] [BaireSpace X] [Nonempty X]
    (F : OmegaOne → ClosedNowhereDense X) : Function.Injective (sequence F) := by
  intro a b he
  rcases lt_trichotomy a b with h | h | h
  · exact False.elim ((sequence_spec F b).2 a h he.symm)
  · exact h
  · exact False.elim ((sequence_spec F a).2 b h he)

/-- An injective sequence eventually avoiding every closed nowhere-dense set has Luzin range. -/
theorem isLuzinSet_range_of_avoidance
    (F : OmegaOne → ClosedNowhereDense X) (hF : Function.Surjective F)
    (x : OmegaOne → X) (hx : Function.Injective x)
    (ha : ∀ a b, b ≤ a → x a ∉ (F b).val) :
    IsLuzinSet (range x) := by
  have hc : ∀ N : ClosedNowhereDense X, (range x ∩ N.val).Countable := by
    intro N
    obtain ⟨b, rfl⟩ := hF N
    apply ((OmegaOne.countable_Iio b).image x).mono
    rintro y ⟨⟨a, rfl⟩, hmem⟩
    refine ⟨a, ?_, rfl⟩
    exact lt_of_not_ge fun hba ↦ ha a b hba hmem
  constructor
  · intro h
    apply not_countable_univ (α := OmegaOne)
    apply countable_of_injective_of_countable_image hx.injOn
    simpa only [image_univ] using h
  · intro M hM
    obtain ⟨S, hS, hSc, hcover⟩ := isMeagre_iff_countable_union_isNowhereDense.mp hM
    have hcount : (⋃ N ∈ S, range x ∩ closure N).Countable := by
      apply hSc.biUnion
      intro N hN
      exact hc ⟨closure N, isClosed_closure, (hS N hN).closure⟩
    apply hcount.mono
    rintro x ⟨hx, hxM⟩
    obtain ⟨N, hNS, hxN⟩ := hcover hxM
    exact mem_iUnion.mpr ⟨N, mem_iUnion.mpr ⟨hNS, hx, subset_closure hxN⟩⟩

/-- A surjective enumeration produces a Luzin subset. -/
theorem isLuzinSet_range [T1Space X] [PerfectSpace X] [BaireSpace X] [Nonempty X]
    (F : OmegaOne → ClosedNowhereDense X) (hF : Function.Surjective F) :
    IsLuzinSet (range (sequence F)) :=
  isLuzinSet_range_of_avoidance F hF (sequence F) (sequence_injective F)
    (fun a b hba ↦ (sequence_spec F a).1 b hba)

/-- CH implies existence of a Luzin subset in every nonempty perfect second-countable
T1 Baire space. -/
theorem exists_isLuzinSet [T1Space X] [PerfectSpace X] [BaireSpace X] [Nonempty X]
    [SecondCountableTopology X] (hCH : continuum.{0} = aleph 1) :
    ∃ L : Set X, IsLuzinSet L := by
  obtain ⟨F, hF⟩ := exists_enumeration (X := X) hCH
  exact ⟨range (sequence F), isLuzinSet_range F hF⟩

end LuzinCH
end TopologyByExample
end

/-! ## Finite-subset covers for the generic Luzin recursion -/

section
open Set Topology TopologicalSpace
namespace TopologyByExample.LuzinGeneric

variable {X : Type*} [TopologicalSpace X]

/-- A sequence of sets covers every finite subset of the given set. -/
def OmegaCovers (U : ℕ → Set X) (S : Set X) : Prop :=
  ∀ A : Finset X, (↑A : Set X) ⊆ S → ∃ n, (↑A : Set X) ⊆ U n

/-- Points that extend a fixed finite set into some member of the cover. -/
def extensionSet (U : ℕ → Set X) (A : Finset X) : Set X :=
  ⋃ n, ⋃ (_h : (↑A : Set X) ⊆ U n), U n

/-- The admissible extension set is open for an open cover. -/
theorem isOpen_extensionSet {U : ℕ → Set X} (hU : ∀ n, IsOpen (U n))
    (A : Finset X) : IsOpen (extensionSet U A) :=
  isOpen_iUnion fun n ↦ isOpen_iUnion fun _ ↦ hU n

/-- The dense seed makes every admissible finite extension set dense. -/
theorem dense_extensionSet {U : ℕ → Set X} {S : Set X}
    (hS : Dense S) (hU : OmegaCovers U S) {A : Finset X} (hA : (↑A : Set X) ⊆ S) :
    Dense (extensionSet U A) := by
  classical
  apply hS.mono
  intro x hx
  obtain ⟨n, hn⟩ := hU (insert x A) (by simpa using Set.insert_subset hx hA)
  apply mem_iUnion.mpr ⟨n, ?_⟩
  apply mem_iUnion.mpr ⟨fun a ha ↦ hn (by simp [ha]), ?_⟩
  exact hn (by simp)

omit [TopologicalSpace X] in
/-- Membership in all extension sets preserves the finite-subset cover after adding a point. -/
theorem omegaCovers_insert {U : ℕ → Set X} {S : Set X} {x : X}
    (hx : ∀ A : Finset X, (↑A : Set X) ⊆ S → x ∈ extensionSet U A) :
    OmegaCovers U (insert x S) := by
  classical
  intro A hA
  have he : (↑(A.erase x) : Set X) ⊆ S := by
    intro y hy
    have hy' := Finset.mem_erase.mp hy
    exact (hA (Finset.mem_coe.mpr hy'.2)).resolve_left hy'.1
  obtain ⟨n, hn⟩ := mem_iUnion.mp (hx (A.erase x) he)
  obtain ⟨hsub, hxn⟩ := mem_iUnion.mp hn
  exact ⟨n, fun y hy ↦ by
    by_cases hyx : y = x
    · simpa [hyx] using hxn
    · exact hsub (Finset.mem_erase.mpr ⟨hyx, hy⟩)⟩

omit [TopologicalSpace X] in
/-- Every sequence of countable finite-subset covers of a countable set has a selection. -/
theorem exists_selection {S : Set X} (hS : S.Countable) (V : ℕ → ℕ → Set X)
    (hV : ∀ n, OmegaCovers (V n) S) :
    ∃ k : ℕ → ℕ, OmegaCovers (fun n ↦ V n (k n)) S := by
  classical
  let : Countable S := hS.to_subtype
  obtain ⟨e, he⟩ := exists_surjective_nat (Finset S)
  have hc : ∀ n, ∃ k, (↑((e n).image Subtype.val) : Set X) ⊆ V n k := by
    intro n
    apply hV n
    intro x hx
    obtain ⟨y, _, rfl⟩ := Finset.mem_image.mp hx
    exact y.property
  choose k hk using hc
  refine ⟨k, ?_⟩
  intro A hA
  let B : Finset S := A.attach.image fun a ↦ ⟨a.val, hA a.property⟩
  obtain ⟨n, hn⟩ := he B
  refine ⟨n, ?_⟩
  have hB : B.image Subtype.val = A := by
    ext a
    simpa [B] using (fun ha : a ∈ A ↦ hA ha)
  simpa only [hn, hB] using hk n

/-- Countably many finite-subset covers can be preserved while avoiding a meagre set. -/
theorem exists_extension [BaireSpace X] [Nonempty X] {ι : Type*} [Countable ι]
    {S : Set X} (hSc : S.Countable) (hSd : Dense S) (U : ι → ℕ → Set X)
    (hUo : ∀ i n, IsOpen (U i n)) (hUc : ∀ i, OmegaCovers (U i) S)
    {M : Set X} (hM : IsMeagre M) :
    ∃ x ∉ M, ∀ i, OmegaCovers (U i) (insert x S) := by
  classical
  let : Countable S := hSc.to_subtype
  let E : ι × Finset S → Set X := fun j ↦
    extensionSet (U j.1) (j.2.image Subtype.val)
  have heo : ∀ j, IsOpen (E j) := fun j ↦ isOpen_extensionSet (hUo j.1) _
  have hed : ∀ j, Dense (E j) := by
    intro j
    apply dense_extensionSet hSd (hUc j.1)
    intro x hx
    obtain ⟨y, _, rfl⟩ := Finset.mem_image.mp hx
    exact y.property
  have hem : IsMeagre (⋃ j, (E j)ᶜ) := isMeagre_iUnion fun j ↦
    (isClosed_compl_and_isNowhereDense_compl.mpr ⟨heo j, hed j⟩).2.isMeagre
  have hbad := hM.union hem
  have hn : (M ∪ ⋃ j, (E j)ᶜ)ᶜ.Nonempty := by
    by_contra h
    have he : M ∪ ⋃ j, (E j)ᶜ = Set.univ := eq_univ_iff_forall.mpr fun x ↦ by
      by_contra hx
      exact h ⟨x, hx⟩
    exact not_isMeagre_of_isOpen isOpen_univ univ_nonempty (he ▸ hbad)
  obtain ⟨x, hx⟩ := hn
  refine ⟨x, fun hm ↦ hx (Or.inl hm), ?_⟩
  intro i
  apply omegaCovers_insert
  intro A hA
  let B : Finset S := A.attach.image fun a ↦ ⟨a.val, hA a.property⟩
  have hB : B.image Subtype.val = A := by
    ext a
    simpa [B] using (fun ha : a ∈ A ↦ hA ha)
  have hxe : x ∈ E (i, B) := by
    by_contra h
    exact hx (Or.inr (mem_iUnion.mpr ⟨(i, B), h⟩))
  simpa only [E, hB] using hxe

omit [TopologicalSpace X] in
/-- Finite-subset covers pass to directed unions of sets they cover. -/
theorem omegaCovers_iUnion {ι : Type*} [Nonempty ι] {U : ℕ → Set X}
    (S : ι → Set X) (hS : Directed (· ⊆ ·) S) (hU : ∀ i, OmegaCovers U (S i)) :
    OmegaCovers U (⋃ i, S i) := by
  intro A hA
  obtain ⟨i, hi⟩ := hS.exists_mem_subset_of_finset_subset_biUnion hA
  exact hU i A hi

/-- The countable open-family sequences that are considered by the recursion. -/
abbrev OpenSequences (Y : Type*) [TopologicalSpace Y] := ℕ → ℕ → TopologicalSpace.Opens Y

/-- A second-countable space has at most continuum many countable open-family sequences. -/
theorem cardinal_openSequences {Y : Type} [TopologicalSpace Y] [SecondCountableTopology Y] :
    Cardinal.mk (OpenSequences Y) ≤ Cardinal.continuum := by
  open Cardinal in
  have ho : #(TopologicalSpace.Opens Y) ≤ continuum := by
    obtain ⟨B, hBc, _, hB⟩ := exists_countable_basis Y
    let : Countable B := hBc.to_subtype
    let code : TopologicalSpace.Opens Y → Set B := fun U ↦ {b | (b : Set Y) ⊆ U}
    have hi : Function.Injective code := by
      intro U V he
      apply SetLike.coe_injective
      apply hB.eq_of_forall_subset_iff U.isOpen V.isOpen
      intro W hW
      exact Set.ext_iff.mp he ⟨W, hW⟩
    calc
      #(TopologicalSpace.Opens Y) ≤ #(Set B) := mk_le_of_injective hi
      _ = 2 ^ #B := mk_set
      _ ≤ 2 ^ aleph0 := power_le_power_left two_ne_zero mk_le_aleph0
      _ = continuum := two_power_aleph0
  open Cardinal in
  calc
    #(OpenSequences Y) = (#(TopologicalSpace.Opens Y) ^ aleph0) ^ aleph0 := by
      simp [OpenSequences]
    _ ≤ (continuum ^ aleph0) ^ aleph0 := power_le_power_right
      (power_le_power_right ho)
    _ = continuum := by rw [continuum_power_aleph0, continuum_power_aleph0]

/-- CH enumerates all countable sequences of countable open families. -/
theorem exists_openSequences_enumeration {Y : Type} [TopologicalSpace Y]
    [SecondCountableTopology Y] (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    ∃ V : OmegaOne → OpenSequences Y, Function.Surjective V := by
  have hc : Cardinal.mk (OpenSequences Y) ≤ Cardinal.mk OmegaOne := by
    rw [OrdinalCardinalities.omegaOne, ← hCH]
    exact cardinal_openSequences
  obtain ⟨e⟩ := hc
  exact ⟨Function.invFun e, (Function.leftInverse_invFun e.injective).surjective⟩

end TopologyByExample.LuzinGeneric
end

/-! ## The persistent-cover recursion for the generic Luzin set -/

noncomputable section
open Set Topology TopologicalSpace
namespace TopologyByExample.LuzinGeneric
variable {X : Type} [TopologicalSpace X]

/-- A recursion stage stores a new point and an open family selected at that stage. -/
structure Stage (X : Type) [TopologicalSpace X] where
  /-- The newly adjoined point. -/
  point : X
  /-- The selected countable family. -/
  cover : ℕ → Opens X

/-- The seed and all points selected strictly before a stage. -/
def initialSet (S : Set X) (a : OmegaOne) (old : ∀ b, b < a → Stage X) : Set X :=
  S ∪ range (fun b : Iio a ↦ (old b b.property).point)

/-- The initial set at every stage is countable. -/
theorem countable_initialSet {S : Set X} (hS : S.Countable) (a : OmegaOne)
    (old : ∀ b, b < a → Stage X) : (initialSet S a old).Countable := by
  let : Countable (Iio a) := (OmegaOne.countable_Iio a).to_subtype
  exact hS.union (countable_range _)

/-- A dense seed makes every initial set dense. -/
theorem dense_initialSet {S : Set X} (hS : Dense S) (a : OmegaOne)
    (old : ∀ b, b < a → Stage X) : Dense (initialSet S a old) :=
  hS.mono subset_union_left

/-- Choose an open selection if the input covers the initial set; otherwise use the whole space. -/
def selectedCover (S : Set X) (hS : S.Countable) (V : OpenSequences X) : ℕ → Opens X := by
  classical
  exact if h : ∀ n, OmegaCovers (fun k ↦ (V n k : Set X)) S then
    fun n ↦ V n ((exists_selection hS (fun n k ↦ (V n k : Set X)) h).choose n)
  else fun _ ↦ ⊤

/-- The selected family always covers every finite subset of the initial set. -/
theorem selectedCover_covers (S : Set X) (hS : S.Countable) (V : OpenSequences X) :
    OmegaCovers (fun n ↦ (selectedCover S hS V n : Set X)) S := by
  unfold selectedCover
  split
  · rename_i h
    exact (exists_selection hS (fun n k ↦ (V n k : Set X)) h).choose_spec
  · intro A _
    exact ⟨0, subset_univ _⟩

/-- For a genuine input sequence the selected family chooses one member at each index. -/
theorem selectedCover_selection (S : Set X) (hS : S.Countable) (V : OpenSequences X)
    (hV : ∀ n, OmegaCovers (fun k ↦ (V n k : Set X)) S) :
    ∃ k : ℕ → ℕ, ∀ n, selectedCover S hS V n = V n (k n) := by
  simp only [selectedCover, dite_eq_left hV]
  exact ⟨_, fun _ ↦ rfl⟩

/-- One stage preserves earlier selections, makes a new selection, and avoids old constraints. -/
theorem exists_stage [T1Space X] [PerfectSpace X] [BaireSpace X] [Nonempty X]
    (S : Set X) (hSc : S.Countable) (hSd : Dense S)
    (F : OmegaOne → ClosedNowhereDense X) (V : OmegaOne → OpenSequences X)
    (a : OmegaOne) (old : ∀ b, b < a → Stage X)
    (hold : ∀ b (hb : b < a), OmegaCovers
      (fun n ↦ ((old b hb).cover n : Set X)) (initialSet S a old)) :
    ∃ p : Stage X,
      p.cover = selectedCover (initialSet S a old) (countable_initialSet hSc a old) (V a) ∧
      (∀ b ≤ a, p.point ∉ (F b).val) ∧ p.point ∉ initialSet S a old ∧
      OmegaCovers (fun n ↦ (p.cover n : Set X)) (insert p.point (initialSet S a old)) ∧
      ∀ b (hb : b < a), OmegaCovers (fun n ↦ ((old b hb).cover n : Set X))
        (insert p.point (initialSet S a old)) := by
  let : Countable (Iic a) := (OmegaOne.countable_Iic a).to_subtype
  let : Countable (Iio a) := (OmegaOne.countable_Iio a).to_subtype
  let T := initialSet S a old
  have hTc : T.Countable := countable_initialSet hSc a old
  let W := selectedCover T hTc (V a)
  let U : Option (Iio a) → ℕ → Set X := fun i n ↦ match i with
    | none => W n
    | some b => (old b b.property).cover n
  have hUo : ∀ i n, IsOpen (U i n) := by
    intro i n
    cases i with
    | none => exact (W n).isOpen
    | some b => exact ((old b b.property).cover n).isOpen
  have hUc : ∀ i, OmegaCovers (U i) T := by
    intro i
    cases i with
    | none => exact selectedCover_covers T hTc (V a)
    | some b => exact hold b b.property
  let M : Set X := (⋃ b : Iic a, (F b).val) ∪ T
  have hM : IsMeagre M :=
    (isMeagre_iUnion fun b : Iic a ↦ (F b).property.2.isMeagre).union
      (LuzinCH.isMeagre_of_countable hTc)
  obtain ⟨x, hx, hpres⟩ := exists_extension hTc (dense_initialSet hSd a old) U hUo hUc hM
  refine ⟨⟨x, W⟩, rfl, ?_, ?_, hpres none, ?_⟩
  · intro b hb hf
    exact hx (Or.inl (mem_iUnion.mpr ⟨⟨b, hb⟩, hf⟩))
  · exact fun h ↦ hx (Or.inr h)
  · intro b hb
    exact hpres (some ⟨b, hb⟩)

/-- A persistent finite-subset cover also covers the union at a limit stage. -/
theorem covers_past {S : Set X} (p : OmegaOne → Stage X) {a b : OmegaOne} (hba : b < a)
    (U : ℕ → Set X)
    (hU : ∀ c, b ≤ c → c < a → OmegaCovers U (S ∪ (fun d ↦ (p d).point) '' Iic c)) :
    OmegaCovers U (initialSet S a (fun c _ ↦ p c)) := by
  let T : Ico b a → Set X := fun c ↦ S ∪ (fun d ↦ (p d).point) '' Iic c
  let : Nonempty (Ico b a) := ⟨⟨b, le_rfl, hba⟩⟩
  have hT : Directed (· ⊆ ·) T := by
    intro c d
    refine ⟨⟨max c.val d.val, le_trans c.property.1 (le_max_left _ _),
      max_lt c.property.2 d.property.2⟩, ?_, ?_⟩
    · exact union_subset_union_right _ (image_mono (Iic_subset_Iic.mpr (le_max_left _ _)))
    · exact union_subset_union_right _ (image_mono (Iic_subset_Iic.mpr (le_max_right _ _)))
  have he : initialSet S a (fun c _ ↦ p c) = ⋃ c, T c := by
    ext x
    constructor
    · rintro (hx | ⟨c, rfl⟩)
      · exact mem_iUnion.mpr ⟨⟨b, le_rfl, hba⟩, Or.inl hx⟩
      · exact mem_iUnion.mpr ⟨⟨max b c.val, le_max_left _ _, max_lt hba c.property⟩,
          Or.inr ⟨c.val, by change c.val ≤ max b c.val; exact le_max_right _ _, rfl⟩⟩
    · intro hx
      obtain ⟨c, hc⟩ := mem_iUnion.mp hx
      rcases hc with hx | ⟨d, hd, rfl⟩
      · exact Or.inl hx
      · exact Or.inr ⟨⟨d, lt_of_le_of_lt hd c.property.2⟩, rfl⟩
  rw [he]
  exact omegaCovers_iUnion T hT fun c ↦ hU c c.property.1 c.property.2

/-- The set through a stage is obtained by adjoining that stage to its initial set. -/
theorem through_eq_insert (S : Set X) (p : OmegaOne → Stage X) (a : OmegaOne) :
    S ∪ (fun b ↦ (p b).point) '' Iic a =
      insert (p a).point (initialSet S a (fun b _ ↦ p b)) := by
  have he : (fun b ↦ (p b).point) '' Iio a =
      range (fun b : Iio a ↦ (p b).point) := by
    ext x
    simp
  rw [← insert_Iio, image_insert_eq, union_insert, he]
  rfl

/-- The transfinite point-and-cover recursion. -/
def stages [T1Space X] [PerfectSpace X] [BaireSpace X] [Nonempty X]
    (S : Set X) (hSc : S.Countable) (hSd : Dense S)
    (F : OmegaOne → ClosedNowhereDense X) (V : OmegaOne → OpenSequences X) :
    OmegaOne → Stage X := by
  classical
  exact wellFounded_lt.fix fun a old ↦
    if hold : ∀ b (hb : b < a), OmegaCovers
        (fun n ↦ ((old b hb).cover n : Set X)) (initialSet S a old) then
      (exists_stage S hSc hSd F V a old hold).choose
    else ⟨Classical.choice inferInstance, fun _ ↦ ⊤⟩

/-- Every selected cover persists on the whole set of points through every later stage. -/
theorem stages_covers [T1Space X] [PerfectSpace X] [BaireSpace X] [Nonempty X]
    (S : Set X) (hSc : S.Countable) (hSd : Dense S)
    (F : OmegaOne → ClosedNowhereDense X) (V : OmegaOne → OpenSequences X)
    (a : OmegaOne) : ∀ b ≤ a,
    OmegaCovers (fun n ↦ ((stages S hSc hSd F V b).cover n : Set X))
      (S ∪ (fun c ↦ (stages S hSc hSd F V c).point) '' Iic a) := by
  classical
  induction a using (wellFounded_lt (α := OmegaOne)).induction with
  | h a ih =>
    let p := stages S hSc hSd F V
    have hold : ∀ b (hb : b < a), OmegaCovers (fun n ↦ ((p b).cover n : Set X))
        (initialSet S a (fun c _ ↦ p c)) := by
      intro b hb
      apply covers_past p hb
      intro c hbc hca
      exact ih c hca b hbc
    have he : p a = (exists_stage S hSc hSd F V a (fun b _ ↦ p b) hold).choose := by
      change stages S hSc hSd F V a = _
      rw [stages, WellFounded.fix_eq]
      change (if h : ∀ b (hb : b < a), OmegaCovers
        (fun n ↦ ((p b).cover n : Set X)) (initialSet S a (fun c _ ↦ p c))
        then (exists_stage S hSc hSd F V a (fun b _ ↦ p b) h).choose
        else _) = _
      rw [dite_eq_left hold]
    have hs := (exists_stage S hSc hSd F V a (fun b _ ↦ p b) hold).choose_spec
    rw [← he] at hs
    intro b hb
    rw [through_eq_insert]
    rcases eq_or_lt_of_le hb with rfl | hba
    · exact hs.2.2.2.1
    · exact hs.2.2.2.2 b hba

/-- Each stage makes the prescribed selection and avoids all earlier forbidden sets and points. -/
theorem stages_spec [T1Space X] [PerfectSpace X] [BaireSpace X] [Nonempty X]
    (S : Set X) (hSc : S.Countable) (hSd : Dense S)
    (F : OmegaOne → ClosedNowhereDense X) (V : OmegaOne → OpenSequences X)
    (a : OmegaOne) :
    let p := stages S hSc hSd F V
    (p a).cover = selectedCover (initialSet S a (fun b _ ↦ p b))
      (countable_initialSet hSc a (fun b _ ↦ p b)) (V a) ∧
    (∀ b ≤ a, (p a).point ∉ (F b).val) ∧
    (p a).point ∉ initialSet S a (fun b _ ↦ p b) := by
  classical
  let p := stages S hSc hSd F V
  have hold : ∀ b (hb : b < a), OmegaCovers (fun n ↦ ((p b).cover n : Set X))
      (initialSet S a (fun c _ ↦ p c)) := by
    intro b hb
    apply covers_past p hb
    intro c hbc hca
    exact stages_covers S hSc hSd F V c b hbc
  have he : p a = (exists_stage S hSc hSd F V a (fun b _ ↦ p b) hold).choose := by
    change stages S hSc hSd F V a = _
    rw [stages, WellFounded.fix_eq]
    change (if h : ∀ b (hb : b < a), OmegaCovers
      (fun n ↦ ((p b).cover n : Set X)) (initialSet S a (fun c _ ↦ p c))
      then (exists_stage S hSc hSd F V a (fun b _ ↦ p b) h).choose
      else _) = _
    rw [dite_eq_left hold]
  have hs := (exists_stage S hSc hSd F V a (fun b _ ↦ p b) hold).choose_spec
  rw [← he] at hs
  exact ⟨hs.1, hs.2.1, hs.2.2.1⟩

/-- Distinct stages choose distinct points. -/
theorem stages_point_injective [T1Space X] [PerfectSpace X] [BaireSpace X] [Nonempty X]
    (S : Set X) (hSc : S.Countable) (hSd : Dense S)
    (F : OmegaOne → ClosedNowhereDense X) (V : OmegaOne → OpenSequences X) :
    Function.Injective (fun a ↦ (stages S hSc hSd F V a).point) := by
  have hn : ∀ a b, b < a →
      (stages S hSc hSd F V a).point ≠ (stages S hSc hSd F V b).point := by
    intro a b hb he
    apply (stages_spec S hSc hSd F V a).2.2
    exact Or.inr ⟨⟨b, hb⟩, he.symm⟩
  intro a b he
  rcases lt_trichotomy a b with h | h | h
  · exact False.elim (hn b a h he.symm)
  · exact h
  · exact False.elim (hn a b h he)

/-- The resulting set, including the countable seed, is Luzin. -/
theorem stages_isLuzinSet [T1Space X] [PerfectSpace X] [BaireSpace X] [Nonempty X]
    (S : Set X) (hSc : S.Countable) (hSd : Dense S)
    (F : OmegaOne → ClosedNowhereDense X) (hF : Function.Surjective F)
    (V : OmegaOne → OpenSequences X) :
    IsLuzinSet (S ∪ range (fun a ↦ (stages S hSc hSd F V a).point)) := by
  have hL := LuzinCH.isLuzinSet_range_of_avoidance F hF _
    (stages_point_injective S hSc hSd F V)
    (fun a b hb ↦ (stages_spec S hSc hSd F V a).2.1 b hb)
  constructor
  · intro hc
    exact hL.not_countable (hc.mono subset_union_right)
  · intro M hM
    rw [union_inter_distrib_right]
    exact (hSc.mono inter_subset_left).union (hL.countable_inter M hM)

/-- Every selected family covers every finite subset of the final set. -/
theorem stages_covers_total [T1Space X] [PerfectSpace X] [BaireSpace X] [Nonempty X]
    (S : Set X) (hSc : S.Countable) (hSd : Dense S)
    (F : OmegaOne → ClosedNowhereDense X) (V : OmegaOne → OpenSequences X)
    (b : OmegaOne) :
    OmegaCovers (fun n ↦ ((stages S hSc hSd F V b).cover n : Set X))
      (S ∪ range (fun c ↦ (stages S hSc hSd F V c).point)) := by
  let p := stages S hSc hSd F V
  let T : Ici b → Set X := fun c ↦ S ∪ (fun d ↦ (p d).point) '' Iic c
  let : Nonempty (Ici b) := ⟨⟨b, by change b ≤ b; exact le_rfl⟩⟩
  have hT : Directed (· ⊆ ·) T := by
    intro c d
    refine ⟨⟨max c.val d.val, by
      change b ≤ max c.val d.val
      exact le_trans c.property (le_max_left _ _)⟩, ?_, ?_⟩
    · exact union_subset_union_right _ (image_mono (Iic_subset_Iic.mpr (le_max_left _ _)))
    · exact union_subset_union_right _ (image_mono (Iic_subset_Iic.mpr (le_max_right _ _)))
  have he : S ∪ range (fun c ↦ (p c).point) = ⋃ c, T c := by
    ext x
    constructor
    · rintro (hx | ⟨c, rfl⟩)
      · exact mem_iUnion.mpr ⟨⟨b, by change b ≤ b; exact le_rfl⟩, Or.inl hx⟩
      · exact mem_iUnion.mpr ⟨⟨max b c, by change b ≤ max b c; exact le_max_left _ _⟩,
          Or.inr ⟨c, by change c ≤ max b c; exact le_max_right _ _, rfl⟩⟩
    · intro hx
      obtain ⟨c, hc⟩ := mem_iUnion.mp hx
      rcases hc with hx | ⟨d, _, rfl⟩
      · exact Or.inl hx
      · exact Or.inr ⟨d, rfl⟩
  change OmegaCovers _ (S ∪ range (fun c ↦ (p c).point))
  rw [he]
  exact omegaCovers_iUnion T hT fun c ↦ stages_covers S hSc hSd F V c b c.property

/-- Surjective bookkeeping gives the selection principle for every ambient open sequence. -/
theorem stages_selection [T1Space X] [PerfectSpace X] [BaireSpace X] [Nonempty X]
    (S : Set X) (hSc : S.Countable) (hSd : Dense S)
    (F : OmegaOne → ClosedNowhereDense X) (V : OmegaOne → OpenSequences X)
    (hV : Function.Surjective V) (W : OpenSequences X)
    (hW : ∀ n, OmegaCovers (fun k ↦ (W n k : Set X))
      (S ∪ range (fun c ↦ (stages S hSc hSd F V c).point))) :
    ∃ k : ℕ → ℕ, OmegaCovers (fun n ↦ (W n (k n) : Set X))
      (S ∪ range (fun c ↦ (stages S hSc hSd F V c).point)) := by
  obtain ⟨a, rfl⟩ := hV W
  let p := stages S hSc hSd F V
  have hi : initialSet S a (fun b _ ↦ p b) ⊆ S ∪ range (fun b ↦ (p b).point) := by
    rintro x (hx | ⟨b, rfl⟩)
    · exact Or.inl hx
    · exact Or.inr ⟨b.val, rfl⟩
  have hWa : ∀ n, OmegaCovers (fun k ↦ (V a n k : Set X))
      (initialSet S a (fun b _ ↦ p b)) := fun n A hA ↦ hW n A (hA.trans hi)
  obtain ⟨k, hk⟩ := selectedCover_selection _ (countable_initialSet hSc a _) (V a) hWa
  have hc := stages_covers_total S hSc hSd F V a
  have he : ∀ n, (p a).cover n = V a n (k n) := by
    intro n
    rw [(stages_spec S hSc hSd F V a).1]
    exact hk n
  refine ⟨k, ?_⟩
  simpa only [← he] using hc

end TopologyByExample.LuzinGeneric
end

/-! ## Compact subsets of real Luzin sets -/

noncomputable section
open Set Topology TopologicalSpace Cardinal
namespace TopologyByExample.LuzinRealSubsets

/-- The Cantor space is uncountable. -/
theorem not_countable_cantor : ¬(Set.univ : Set (ℕ → Bool)).Countable := by
  intro hu
  have hb := Cardinal.mk_le_aleph0_iff.mpr (countable_univ_iff.mp hu)
  have hc : continuum ≤ aleph0 := by simpa [Cardinal.mk_arrow] using hb
  exact Cardinal.aleph0_lt_continuum.not_ge hc

/-- Every compact subset of a real Luzin set is countable. -/
theorem compact_countable {L : Set ℝ} (hL : IsLuzinSet L)
    {K : Set L} (hK : IsCompact K) : K.Countable := by
  by_contra hKc
  let A : Set ℝ := Subtype.val '' K
  have hAc : IsCompact A := hK.image continuous_subtypeVal
  have hAu : ¬A.Countable := fun hc ↦ hKc
    (countable_of_injective_of_countable_image Subtype.val_injective.injOn hc)
  let D : Set ℝ := range (fun q : ℚ ↦ (q : ℝ))
  let B := A \ D
  have hBu : ¬B.Countable := fun hc ↦ hAu (hc.of_sdiff (countable_range _))
  have hBg : IsGδ B := by
    have he : B = A ∩ ⋂ q : ℚ, ({(q : ℝ)} : Set ℝ)ᶜ := by
      ext x
      simp [B, D, eq_comm]
    rw [he]
    exact hAc.isClosed.isGδ.inter (IsGδ.iInter fun q ↦ (isClosed_singleton.isOpen_compl).isGδ)
  let : PolishSpace B := hBg.polishSpace
  obtain ⟨f, _, hf, hfi⟩ := isClosed_univ.exists_nat_bool_injection_of_not_countable
    (α := B) (by
      intro hc
      exact hBu (by simpa only [countable_univ_iff, countable_coe_iff] using hc))
  let g : (ℕ → Bool) → ℝ := fun t ↦ (f t).val
  have hg : Continuous g := continuous_subtypeVal.comp hf
  have hgi : Function.Injective g := Subtype.val_injective.comp hfi
  have hgc : IsCompact (range g) := isCompact_range hg
  have hgL : range g ⊆ L := by
    rintro _ ⟨t, rfl⟩
    obtain ⟨x, _, hx⟩ := (f t).property.1
    change (f t).val ∈ L
    rw [← hx]
    exact x.property
  have hgd : D ⊆ (range g)ᶜ := by
    intro x hx hgx
    obtain ⟨t, rfl⟩ := hgx
    exact (f t).property.2 hx
  have hgn : IsNowhereDense (range g) := hgc.isClosed.isNowhereDense_iff.mpr
    (interior_eq_empty_iff_dense_compl.mpr (Rat.denseRange_cast.mono hgd))
  have hc := hL.countable_inter (range g) hgn.isMeagre
  rw [inter_eq_right.mpr hgL] at hc
  apply not_countable_cantor
  exact countable_of_injective_of_countable_image hgi.injOn
    (by simpa only [image_univ] using hc)

/-- No nondegenerate compact interval can lie in a real Luzin set. -/
theorem interval_degenerate {L : Set ℝ} (hL : IsLuzinSet L) {a b : ℝ}
    (hab : Icc a b ⊆ L) : b ≤ a := by
  let K : Set L := Subtype.val ⁻¹' Icc a b
  have he : Subtype.val '' K = Icc a b := by
    ext x
    constructor
    · rintro ⟨y, hy, rfl⟩
      exact hy
    · intro hx
      exact ⟨⟨x, hab hx⟩, hx, rfl⟩
  have hK : IsCompact K := Topology.IsInducing.subtypeVal.isCompact_iff.mpr
    (he.symm ▸ isCompact_Icc)
  have hc := (compact_countable hL hK).image Subtype.val
  rw [he] at hc
  exact Real.Icc_countable_iff.mp hc

/-- The complement of a real Luzin set is dense. -/
theorem dense_compl {L : Set ℝ} (hL : IsLuzinSet L) : Dense Lᶜ := by
  apply interior_eq_empty_iff_dense_compl.mp
  apply eq_empty_iff_forall_notMem.mpr
  intro x hx
  obtain ⟨ε, hε, hsub⟩ := Metric.mem_nhds_iff.mp (mem_interior_iff_mem_nhds.mp hx)
  have hi : Icc (x - ε / 2) (x + ε / 2) ⊆ L := by
    intro y hy
    apply hsub
    rw [Metric.mem_ball, Real.dist_eq]
    rw [abs_lt]
    constructor <;> linarith [hy.1, hy.2]
  have := interval_degenerate hL hi
  linarith

/-- Clopen intervals with endpoints outside the set give a zero-dimensional topology. -/
theorem zeroDimensionalSpace {L : Set ℝ} (hL : IsLuzinSet L) : ZeroDimensionalSpace L := by
  rw [zeroDimensionalSpace_iff_nhds_hasBasis_isClopen]
  intro x
  apply (Metric.nhds_basis_ball).to_hasBasis
  · intro ε hε
    obtain ⟨a, ha, haL⟩ := (dense_compl hL).inter_open_nonempty
      (Ioo (x.val - ε) x.val) isOpen_Ioo (nonempty_Ioo.mpr (by linarith))
    obtain ⟨b, hb, hbL⟩ := (dense_compl hL).inter_open_nonempty
      (Ioo x.val (x.val + ε)) isOpen_Ioo (nonempty_Ioo.mpr (by linarith))
    let C : Set L := Subtype.val ⁻¹' Ioo a b
    have he : C = Subtype.val ⁻¹' Icc a b := by
      ext y
      constructor
      · exact fun hy ↦ ⟨hy.1.le, hy.2.le⟩
      · intro hy
        exact ⟨lt_of_le_of_ne hy.1 (fun he ↦ haL (he ▸ y.property)),
          lt_of_le_of_ne hy.2 (fun he ↦ hbL (he.symm ▸ y.property))⟩
    have hcl : IsClopen C := ⟨he ▸ isClosed_Icc.preimage continuous_subtypeVal,
      isOpen_Ioo.preimage continuous_subtypeVal⟩
    refine ⟨C, ⟨hcl, ha.2, hb.1⟩, ?_⟩
    intro y hy
    change dist y.val x.val < ε
    rw [Real.dist_eq, abs_lt]
    constructor <;> linarith [hy.1, hy.2, ha.1, hb.2]
  · intro C hC
    exact Metric.mem_nhds_iff.mp (hC.1.isOpen.mem_nhds hC.2)

end TopologyByExample.LuzinRealSubsets
end

/-! ## The paired construction of a special Luzin set -/

noncomputable section
open Set Filter Topology TopologicalSpace Cardinal
namespace TopologyByExample.LuzinSpecial
variable {X : Type} [AddCommGroup X] [TopologicalSpace X] [IsTopologicalAddGroup X]
  [T1Space X] [PerfectSpace X] [BaireSpace X]

omit [T1Space X] [PerfectSpace X] in
/-- Every point is a sum of two points outside a prescribed meagre set. -/
theorem exists_pair_outside (M : Set X) (hM : IsMeagre M) (r : X) :
    ∃ x y : X, x + y = r ∧ x ∉ M ∧ y ∉ M := by
  let e : X ≃ₜ X := Homeomorph.subLeft r
  have he : IsMeagre (e '' M) := e.isEmbedding.isInducing.isMeagre_image hM
  have hne : (M ∪ e '' M)ᶜ.Nonempty := by
    by_contra h
    have hu : M ∪ e '' M = Set.univ := eq_univ_iff_forall.mpr fun x ↦ by
      by_contra hx
      exact h ⟨x, hx⟩
    exact not_isMeagre_of_isOpen isOpen_univ univ_nonempty (hu ▸ hM.union he)
  obtain ⟨x, hx⟩ := hne
  refine ⟨x, r - x, by abel, fun hm ↦ hx (Or.inl hm), ?_⟩
  intro hy
  apply hx
  right
  exact ⟨r - x, hy, by dsimp [e]; abel⟩

/-- The paired recursion can avoid all earlier forbidden sets and points. -/
theorem exists_pair_avoiding (F : OmegaOne → ClosedNowhereDense X)
    (r : OmegaOne → X) (a : OmegaOne) (old : ∀ b, b < a → X × X) :
    ∃ p : X × X, p.1 + p.2 = r a ∧
      (∀ b ≤ a, p.1 ∉ (F b).val ∧ p.2 ∉ (F b).val) ∧
      ∀ b (hb : b < a), p.1 ≠ (old b hb).1 ∧ p.1 ≠ (old b hb).2 ∧
        p.2 ≠ (old b hb).1 ∧ p.2 ≠ (old b hb).2 := by
  let : Countable (Iic a) := (OmegaOne.countable_Iic a).to_subtype
  let : Countable (Iio a) := (OmegaOne.countable_Iio a).to_subtype
  let M : Set X := (⋃ b : Iic a, (F b).val) ∪
    (range (fun b : Iio a ↦ (old b b.property).1) ∪
      range (fun b : Iio a ↦ (old b b.property).2))
  have hM : IsMeagre M :=
    (isMeagre_iUnion fun b : Iic a ↦ (F b).property.2.isMeagre).union
      ((LuzinCH.isMeagre_of_countable (countable_range _)).union
        (LuzinCH.isMeagre_of_countable (countable_range _)))
  obtain ⟨x, y, hxy, hx, hy⟩ := exists_pair_outside M hM (r a)
  refine ⟨(x, y), hxy, ?_, ?_⟩
  · intro b hb
    exact ⟨fun hf ↦ hx (Or.inl (mem_iUnion.mpr ⟨⟨b, hb⟩, hf⟩)),
      fun hf ↦ hy (Or.inl (mem_iUnion.mpr ⟨⟨b, hb⟩, hf⟩))⟩
  · intro b hb
    exact ⟨fun he ↦ hx (Or.inr (Or.inl ⟨⟨b, hb⟩, he.symm⟩)),
      fun he ↦ hx (Or.inr (Or.inr ⟨⟨b, hb⟩, he.symm⟩)),
      fun he ↦ hy (Or.inr (Or.inl ⟨⟨b, hb⟩, he.symm⟩)),
      fun he ↦ hy (Or.inr (Or.inr ⟨⟨b, hb⟩, he.symm⟩))⟩

/-- The transfinite sequence of pairs with prescribed sums. -/
def pairs (F : OmegaOne → ClosedNowhereDense X) (r : OmegaOne → X) : OmegaOne → X × X :=
  wellFounded_lt.fix fun a old ↦ (exists_pair_avoiding F r a old).choose

/-- Each pair has the prescribed sum and avoids the preceding forbidden sets and points. -/
theorem pairs_spec (F : OmegaOne → ClosedNowhereDense X) (r : OmegaOne → X)
    (a : OmegaOne) :
    (pairs F r a).1 + (pairs F r a).2 = r a ∧
      (∀ b ≤ a, (pairs F r a).1 ∉ (F b).val ∧ (pairs F r a).2 ∉ (F b).val) ∧
      ∀ b < a, (pairs F r a).1 ≠ (pairs F r b).1 ∧
        (pairs F r a).1 ≠ (pairs F r b).2 ∧
        (pairs F r a).2 ≠ (pairs F r b).1 ∧
        (pairs F r a).2 ≠ (pairs F r b).2 := by
  rw [pairs, WellFounded.fix_eq]
  exact (exists_pair_avoiding F r a (fun b _ ↦ pairs F r b)).choose_spec

/-- The first entries in the paired recursion are distinct. -/
theorem first_injective (F : OmegaOne → ClosedNowhereDense X) (r : OmegaOne → X) :
    Function.Injective (fun a ↦ (pairs F r a).1) := by
  intro a b he
  rcases lt_trichotomy a b with h | h | h
  · exact False.elim (((pairs_spec F r b).2.2 a h).1 he.symm)
  · exact h
  · exact False.elim (((pairs_spec F r a).2.2 b h).1 he)

/-- The second entries in the paired recursion are distinct. -/
theorem second_injective (F : OmegaOne → ClosedNowhereDense X) (r : OmegaOne → X) :
    Function.Injective (fun a ↦ (pairs F r a).2) := by
  intro a b he
  rcases lt_trichotomy a b with h | h | h
  · exact False.elim (((pairs_spec F r b).2.2 a h).2.2.2 he.symm)
  · exact h
  · exact False.elim (((pairs_spec F r a).2.2 b h).2.2.2 he)

/-- Both coordinate ranges together form a Luzin set. -/
theorem isLuzinSet_union (F : OmegaOne → ClosedNowhereDense X)
    (hF : Function.Surjective F) (r : OmegaOne → X) :
    IsLuzinSet (range (fun a ↦ (pairs F r a).1) ∪ range (fun a ↦ (pairs F r a).2)) :=
  (LuzinCH.isLuzinSet_range_of_avoidance F hF _ (first_injective F r)
    (fun a b hba ↦ ((pairs_spec F r a).2.1 b hba).1)).union
  (LuzinCH.isLuzinSet_range_of_avoidance F hF _ (second_injective F r)
    (fun a b hba ↦ ((pairs_spec F r a).2.1 b hba).2))

omit [PerfectSpace X] [BaireSpace X] in
/-- Under CH the ambient points admit an omega-one enumeration. -/
theorem exists_pointEnumeration [SecondCountableTopology X]
    (hCH : continuum.{0} = aleph 1) :
    ∃ r : OmegaOne → X, Function.Surjective r := by
  have hc : #X ≤ #OmegaOne := by
    rw [OrdinalCardinalities.omegaOne, ← hCH]
    exact cardinal_mk_le_continuum_of_secondCountable_t0
  obtain ⟨e⟩ := hc
  exact ⟨Function.invFun e, (Function.leftInverse_invFun e.injective).surjective⟩

/-- The union of the two ranges in the paired recursion with chosen enumerations. -/
def constructedSet [SecondCountableTopology X] (hCH : continuum.{0} = aleph 1) : Set X :=
  let F := (LuzinCH.exists_enumeration (X := X) hCH).choose
  let r := (exists_pointEnumeration (X := X) hCH).choose
  range (fun a ↦ (pairs F r a).1) ∪ range (fun a ↦ (pairs F r a).2)

/-- The directly constructed subset is Luzin and its sumset is the whole group. -/
theorem constructedSet_spec [SecondCountableTopology X] (hCH : continuum.{0} = aleph 1) :
    IsLuzinSet (constructedSet (X := X) hCH) ∧
      ∀ z : X, ∃ x ∈ constructedSet hCH, ∃ y ∈ constructedSet hCH, x + y = z := by
  let F := (LuzinCH.exists_enumeration (X := X) hCH).choose
  let r := (exists_pointEnumeration (X := X) hCH).choose
  have hF : Function.Surjective F := (LuzinCH.exists_enumeration hCH).choose_spec
  have hr : Function.Surjective r := (exists_pointEnumeration hCH).choose_spec
  refine ⟨isLuzinSet_union F hF r, ?_⟩
  intro z
  obtain ⟨a, rfl⟩ := hr z
  exact ⟨(pairs F r a).1, Or.inl (mem_range_self a),
    (pairs F r a).2, Or.inr (mem_range_self a), (pairs_spec F r a).1⟩

/-- CH gives a Luzin subset whose sum with itself is the entire ambient group. -/
theorem exists_sum_surjective [SecondCountableTopology X]
    (hCH : continuum.{0} = aleph 1) :
    ∃ L : Set X, IsLuzinSet L ∧ ∀ z : X, ∃ x ∈ L, ∃ y ∈ L, x + y = z :=
  ⟨constructedSet hCH, constructedSet_spec hCH⟩

end TopologyByExample.LuzinSpecial
end

/-! ## The integer-sequence ambient space for the special Luzin set -/

noncomputable section
open Set Filter Topology TopologicalSpace Cardinal
namespace TopologyByExample.LuzinIntegerPower

/-- Relabelling the discrete alphabet identifies integer sequences with natural sequences. -/
def homeomorphNaturals : (ℕ → ℤ) ≃ₜ (ℕ → ℕ) :=
  Homeomorph.piCongrRight fun _ ↦ Homeomorph.ofDiscrete (Denumerable.eqv ℤ)

/-- The integer sequence space is Baire. -/
instance : BaireSpace (ℕ → ℤ) :=
  (TopologyByExample.Homeomorph.baireSpace_iff homeomorphNaturals).mpr
    DiscreteNaturalsPower.baireSpace

/-- Integer sequences have no isolated points. -/
instance : PerfectSpace (ℕ → ℤ) := by
  by_contra hn
  have h := (TopologyByExample.Homeomorph.hasIsolatedPoint_iff homeomorphNaturals).mp
    (hasIsolatedPoint_iff_not_perfectSpace.mpr hn)
  exact DiscreteNaturalsPower.no_isolated_point h.exists_isOpen_singleton

/-- The sequence space has no compact neighbourhoods. -/
theorem not_weaklyLocallyCompactSpace : ¬WeaklyLocallyCompactSpace (ℕ → ℤ) :=
  fun h ↦ DiscreteNaturalsPower.not_weaklyLocallyCompactSpace
    ((TopologyByExample.Homeomorph.weaklyLocallyCompactSpace_iff homeomorphNaturals).mp h)

/-- Compact subsets of integer sequence space are nowhere dense. -/
theorem compact_isNowhereDense {K : Set (ℕ → ℤ)} (hK : IsCompact K) :
    IsNowhereDense K := by
  apply hK.isClosed.isNowhereDense_iff.mpr
  apply eq_empty_iff_forall_notMem.mpr
  intro x hx
  let : LocallyCompactSpace (ℕ → ℤ) :=
    hK.locallyCompactSpace_of_mem_nhds_of_addGroup (mem_interior_iff_mem_nhds.mp hx)
  exact not_weaklyLocallyCompactSpace inferInstance

/-- Compact subsets of any Luzin subset of integer sequences are countable. -/
theorem compact_countable {L : Set (ℕ → ℤ)} (hL : IsLuzinSet L)
    {K : Set L} (hK : IsCompact K) : K.Countable := by
  have hc := hK.image continuous_subtypeVal
  have hm := (compact_isNowhereDense hc).isMeagre
  have hcount := hL.countable_inter (Subtype.val '' K) hm
  have hs : Subtype.val '' K ⊆ L := by rintro _ ⟨x, _, rfl⟩; exact x.property
  rw [inter_eq_right.mpr hs] at hcount
  exact countable_of_injective_of_countable_image Subtype.val_injective.injOn hcount

/-- A Luzin subset of integer sequences is not sigma-compact. -/
theorem not_sigmaCompactSpace {L : Set (ℕ → ℤ)} (hL : IsLuzinSet L) :
    ¬SigmaCompactSpace L := by
  intro h
  obtain ⟨K, hK, hcover⟩ := SigmaCompactSpace.exists_compact_covering (X := L)
  have hc := countable_iUnion fun n ↦ compact_countable hL (hK n)
  rw [hcover] at hc
  exact hL.not_countable_type (countable_univ_iff.mp hc)

/-- CH supplies the special Luzin subset of integer sequences with full sumset. -/
theorem exists_special (hCH : continuum.{0} = aleph 1) :
    ∃ L : Set (ℕ → ℤ), IsLuzinSet L ∧
      ∀ z : ℕ → ℤ, ∃ x ∈ L, ∃ y ∈ L, x + y = z :=
  LuzinSpecial.exists_sum_surjective hCH

end TopologyByExample.LuzinIntegerPower
end

end

end _Consolidated_001

-- Source: TopologyByExample.Theorems.PolishLineSums
section _Consolidated_002

/-!
# Disjoint sums of noncompact linearly orderable spaces

Give the first summand an order without a greatest element and the second an
order without a least element. Concatenation then leaves both summands open.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.PolishSpaces

/-- A disjoint sum of two noncompact linearly orderable spaces is linearly orderable. -/
theorem sum_linearlyOrderable_of_noncompact {X Y : Type*} [TopologicalSpace X]
    [TopologicalSpace Y] (hnX : ¬ CompactSpace X) (hnY : ¬ CompactSpace Y)
    (hX : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder)
    (hY : ∃ o : LinearOrder Y, @OrderTopology Y _ o.toPreorder) :
    ∃ o : LinearOrder (X ⊕ Y), @OrderTopology (X ⊕ Y) _ o.toPreorder := by
  obtain ⟨oX, htX, hmX⟩ := exists_order_noMax_of_noncompact hnX hX
  obtain ⟨oY, htY, hmY⟩ := exists_order_noMax_of_noncompact hnY hY
  obtain ⟨o, ho, _⟩ := sum_lex_orderTopology (A := X) (B := Yᵒᵈ) (Or.inr ⟨hmX, hmY⟩)
  exact ⟨o, ho⟩

end TopologyByExample.PolishSpaces

end

end _Consolidated_002
