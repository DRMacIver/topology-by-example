/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactnessVariants
public import Mathlib.Topology.Bases

/-!
# Spaces associated to almost disjoint families

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample

/-- The naturals together with one additional point for each member of a family of subsets. -/
inductive PsiSpace (𝒜 : Set (Set ℕ))
  /-- An isolated natural-number point. -/
  | nat (n : ℕ)
  /-- The point attached to a member of the family. -/
  | point (A : 𝒜)

namespace PsiSpace

variable {𝒜 : Set (Set ℕ)}

/-- Open sets contain a cofinite tail of every family member whose added point they contain. -/
instance : TopologicalSpace (PsiSpace 𝒜) where
  IsOpen U := ∀ A : 𝒜, point A ∈ U → (A.val \ nat ⁻¹' U).Finite
  isOpen_univ := by simp
  isOpen_inter U V hU hV := by
    intro A hA
    simpa only [preimage_inter, sdiff_inter] using (hU A hA.1).union (hV A hA.2)
  isOpen_sUnion S hS := by
    intro A hA
    obtain ⟨U, hUS, hAU⟩ := hA
    apply (hS U hUS A hAU).subset
    intro n hn
    exact ⟨hn.1, fun h => hn.2 ⟨U, hUS, h⟩⟩

/-- The defining criterion for openness. -/
theorem isOpen_iff {U : Set (PsiSpace 𝒜)} :
    IsOpen U ↔ ∀ A : 𝒜, point A ∈ U → (A.val \ nat ⁻¹' U).Finite := Iff.rfl

/-- Natural-number points are isolated. -/
theorem isOpen_singleton_nat (n : ℕ) : IsOpen ({nat n} : Set (PsiSpace 𝒜)) := by
  intro A hA
  simp at hA

/-- A basic neighbourhood of an added point, after omitting finitely many natural points. -/
def basic (A : 𝒜) (F : Finset ℕ) : Set (PsiSpace 𝒜) :=
  {point A} ∪ nat '' (A.val \ (F : Set ℕ))

/-- The added point belongs to each of its basic neighbourhoods. -/
theorem mem_basic (A : 𝒜) (F : Finset ℕ) : point A ∈ basic A F :=
  Or.inl rfl

/-- No other added point belongs to a basic neighbourhood. -/
theorem inr_mem_basic_iff {A B : 𝒜} {F : Finset ℕ} :
    point B ∈ basic A F ↔ B = A := by
  simp [basic]

/-- The natural points in a basic neighbourhood are precisely the specified tail. -/
theorem inl_mem_basic_iff {A : 𝒜} {F : Finset ℕ} {n : ℕ} :
    nat n ∈ basic A F ↔ n ∈ A.val ∧ n ∉ F := by
  simp [basic]

/-- Basic neighbourhoods are open, without any almost-disjointness assumption. -/
theorem isOpen_basic (A : 𝒜) (F : Finset ℕ) : IsOpen (basic A F) := by
  intro B hB
  have hBA := inr_mem_basic_iff.mp hB
  subst B
  apply F.finite_toSet.subset
  intro n hn
  by_contra hnF
  exact hn.2 (inl_mem_basic_iff.mpr ⟨hn.1, hnF⟩)

/-- Every open neighbourhood of an added point contains a basic neighbourhood. -/
theorem exists_basic_subset {A : 𝒜} {U : Set (PsiSpace 𝒜)}
    (hU : IsOpen U) (hA : point A ∈ U) : ∃ F : Finset ℕ, basic A F ⊆ U := by
  classical
  let F := (hU A hA).toFinset
  refine ⟨F, ?_⟩
  intro x hx
  rcases hx with hx | ⟨n, hn, rfl⟩
  · simpa only [mem_singleton_iff.mp hx] using hA
  · by_contra hnu
    exact hn.2 (by simpa [F] using (show n ∈ A.val \ nat ⁻¹' U from ⟨hn.1, hnu⟩))

/-- Every singleton is closed in the family space. -/
instance t1Space : T1Space (PsiSpace 𝒜) := by
  constructor
  intro x
  apply isOpen_compl_iff.mp
  cases x with
  | nat n =>
    intro A hA
    apply (finite_singleton n).subset
    intro m hm
    simpa using not_not.mp hm.2
  | point B =>
    intro A hA
    convert finite_empty (α := ℕ) using 1
    ext n
    simp

/-- If every family member is infinite, the natural-number points are dense. -/
theorem denseRange_nat (h𝒜 : ∀ A ∈ 𝒜, A.Infinite) :
    DenseRange (nat : ℕ → PsiSpace 𝒜) := by
  apply dense_iff_inter_open.mpr
  intro U hU hne
  obtain ⟨x, hx⟩ := hne
  cases x with
  | nat n => exact ⟨nat n, hx, ⟨n, rfl⟩⟩
  | point A =>
    obtain ⟨n, hnA, hn⟩ := (h𝒜 A.val A.property).exists_notMem_finite (hU A hx)
    have hnu : nat n ∈ U := by
      by_contra h
      exact hn ⟨hnA, h⟩
    exact ⟨nat n, hnu, ⟨n, rfl⟩⟩

/-- An infinite-member family space is separable. -/
theorem separableSpace (h𝒜 : ∀ A ∈ 𝒜, A.Infinite) : SeparableSpace (PsiSpace 𝒜) :=
  SeparableSpace.of_denseRange nat (denseRange_nat h𝒜)

/-- Almost-disjoint family members have disjoint basic neighbourhoods. -/
theorem disjoint_basic_of_finite_inter {A B : 𝒜} (hAB : A ≠ B)
    (hfin : (A.val ∩ B.val).Finite) :
    Disjoint (basic A hfin.toFinset) (basic B ∅) := by
  classical
  apply Set.disjoint_left.mpr
  intro x hx hy
  cases x with
  | nat n =>
    have hnA := inl_mem_basic_iff.mp hx
    have hnB := inl_mem_basic_iff.mp hy
    exact hnA.2 (by simpa using (show n ∈ A.val ∩ B.val from ⟨hnA.1, hnB.1⟩))
  | point C =>
    exact hAB ((inr_mem_basic_iff.mp hx).symm.trans (inr_mem_basic_iff.mp hy))

/-- An almost-disjoint family produces a Hausdorff space. -/
theorem t2Space (h𝒜 : 𝒜.Pairwise fun A B => (A ∩ B).Finite) : T2Space (PsiSpace 𝒜) := by
  classical
  constructor
  intro x y hxy
  cases x with
  | nat n =>
    cases y with
    | nat m =>
      exact ⟨{nat n}, {nat m}, isOpen_singleton_nat n, isOpen_singleton_nat m,
        rfl, rfl, disjoint_singleton.mpr hxy⟩
    | point A =>
      refine ⟨{nat n}, basic A {n}, isOpen_singleton_nat n, isOpen_basic A {n},
        rfl, mem_basic A {n}, ?_⟩
      exact disjoint_singleton_left.mpr (by simp [inl_mem_basic_iff])
  | point A =>
    cases y with
    | nat n =>
      refine ⟨basic A {n}, {nat n}, isOpen_basic A {n}, isOpen_singleton_nat n,
        mem_basic A {n}, rfl, ?_⟩
      exact disjoint_singleton_right.mpr (by simp [inl_mem_basic_iff])
    | point B =>
      have hAB : A ≠ B := fun h => hxy (congrArg point h)
      have hfin := h𝒜 A.property B.property (fun h => hAB (Subtype.ext h))
      exact ⟨basic A hfin.toFinset, basic B ∅, isOpen_basic A _, isOpen_basic B _,
        mem_basic A _, mem_basic B _, disjoint_basic_of_finite_inter hAB hfin⟩

end PsiSpace
end TopologyByExample
