/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LuzinCH

/-!
# Finite-subset covers for the generic Luzin recursion

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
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
