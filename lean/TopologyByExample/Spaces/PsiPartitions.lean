/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TinyBundle007
public import TopologyByExample.Theorems.SeparationMore

/-!
# Partitions and separation in Ψ-spaces

An indexed almost disjoint family determines a Ψ-space. A partition of the
indices can be separated topologically precisely when one set of natural
numbers separates their traces modulo finite sets. This gives the normality
and pseudonormality criteria of Rodrigues, Ronchim and Szeptycki,
*Special sets of reals and weak forms of normality on Isbell–Mrówka spaces*,
Sections 2 and 3.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace Function

namespace TopologyByExample.PsiPartitions

/-- An indexed almost disjoint family of infinite sets of natural numbers. -/
structure Data (I : Type) where
  /-- The set of natural numbers supporting each added point. -/
  trace : I → Set ℕ
  /-- Each trace is infinite. -/
  infinite : ∀ i, (trace i).Infinite
  /-- Distinct traces have finite intersection. -/
  finite : ∀ ⦃i j⦄, i ≠ j → (trace i ∩ trace j).Finite

namespace Data

variable {I : Type} (A : Data I)

/-- Each member has a unique label. -/
theorem injective : Injective A.trace := by
  intro i j he
  by_contra hn
  have h := A.finite hn
  rw [he, inter_self] at h
  exact A.infinite j h

/-- The Ψ-space on the range of the family. -/
abbrev Space := PsiSpace (range A.trace)

/-- A natural point. -/
abbrev pt (n : ℕ) : A.Space := PsiSpace.nat n

/-- The added point with a given label. -/
def tip (i : I) : A.Space := PsiSpace.point ⟨A.trace i, mem_range_self i⟩

/-- Different labels give different added points. -/
theorem injective_tip : Injective A.tip :=
  fun _ _ h ↦ A.injective (congrArg Subtype.val (PsiSpace.point.inj h))

/-- Every point is either a natural point or an added point. -/
theorem cases_space (x : A.Space) : (∃ n, x = A.pt n) ∨ ∃ i, x = A.tip i := by
  rcases x with n | ⟨_, i, rfl⟩
  · exact .inl ⟨n, rfl⟩
  exact .inr ⟨i, rfl⟩

/-- The defining condition for openness using labels. -/
theorem isOpen_iff {U : Set A.Space} :
    IsOpen U ↔ ∀ i, A.tip i ∈ U → (A.trace i \ A.pt ⁻¹' U).Finite := by
  refine ⟨fun h i ↦ h ⟨_, mem_range_self i⟩, ?_⟩
  rintro h ⟨_, i, rfl⟩
  exact h i

/-- Each subset of tips is closed. -/
theorem isClosed_tips (S : Set I) : IsClosed (A.tip '' S) := by
  let t (i : I) : range A.trace := ⟨_, mem_range_self i⟩
  change IsClosed ((fun i ↦ PsiSpace.point (t i)) '' S)
  rw [← image_image]
  exact PsiSpace.isClosed_image_point _

/-- A partitioner retains almost all of each chosen trace and meets each
remaining trace in only finitely many points. -/
def Partitions (S : Set I) (Z : Set ℕ) : Prop :=
  (∀ i ∈ S, (A.trace i \ Z).Finite) ∧ ∀ i ∉ S, (A.trace i ∩ Z).Finite

/-- Every countable subfamily can be separated from all other members. -/
def CountablySeparated : Prop := ∀ S : Set I, S.Countable → ∃ Z, A.Partitions S Z

/-- Disjoint open neighbourhoods of the two sets of tips give a partitioner. -/
theorem exists_partitioner_of_separatedNhds {S : Set I}
    (h : SeparatedNhds (A.tip '' S) (A.tip '' Sᶜ)) : ∃ Z, A.Partitions S Z := by
  obtain ⟨U, V, hu, hv, hs, ht, hd⟩ := h
  refine ⟨A.pt ⁻¹' U, fun i hi ↦ A.isOpen_iff.mp hu i (hs (mem_image_of_mem _ hi)), ?_⟩
  intro i hi
  apply (A.isOpen_iff.mp hv i (ht (mem_image_of_mem _ hi))).subset
  exact fun _ hn ↦ ⟨hn.1, disjoint_left.mp hd hn.2⟩

/-- Adjusting a partitioner at natural points separates arbitrary disjoint
closed sets with the same prescribed labels on one side. -/
theorem exists_clopen {F G : Set A.Space} (hf : IsClosed F) (hg : IsClosed G)
    (hd : Disjoint F G) {Z : Set ℕ} (hz : A.Partitions (A.tip ⁻¹' F) Z) :
    ∃ H : Set A.Space, IsClopen H ∧ F ⊆ H ∧ G ⊆ Hᶜ ∧ A.tip ⁻¹' H = A.tip ⁻¹' F := by
  let H := F ∪ (A.pt '' Z \ G)
  have hm (i : I) : A.tip i ∈ H ↔ A.tip i ∈ F := by
    refine ⟨?_, Or.inl⟩
    rintro (h | ⟨⟨_, _, he⟩, _⟩)
    · exact h
    cases he
  refine ⟨H, ⟨isOpen_compl_iff.mp (A.isOpen_iff.mpr ?_), A.isOpen_iff.mpr ?_⟩,
    subset_union_left, ?_, Set.ext hm⟩
  · intro i hi
    have hn := mt (hm i).mpr hi
    apply ((hz.2 i hn).union (A.isOpen_iff.mp hf.isOpen_compl i hn)).subset
    rintro n ⟨hn, hx⟩
    have h : A.pt n ∈ H := not_not.mp hx
    rcases h with h | ⟨⟨m, hm, he⟩, _⟩
    · exact .inr ⟨hn, not_not.mpr h⟩
    obtain rfl : m = n := PsiSpace.nat.inj he
    exact .inl ⟨hn, hm⟩
  · intro i hi
    have hx := (hm i).mp hi
    apply ((hz.1 i hx).union
      (A.isOpen_iff.mp hg.isOpen_compl i (disjoint_left.mp hd hx))).subset
    rintro n ⟨hn, hy⟩
    by_cases h : n ∈ Z
    · exact .inr ⟨hn, fun h' ↦ hy (.inr ⟨mem_image_of_mem _ h, h'⟩)⟩
    exact .inl ⟨hn, h⟩
  rintro x hx (h | h)
  · exact disjoint_left.mp hd h hx
  exact h.2 hx

/-- A partitioner provides disjoint open neighbourhoods of the closed sets. -/
theorem separatedNhds {F G : Set A.Space} (hf : IsClosed F) (hg : IsClosed G)
    (hd : Disjoint F G) (h : ∃ Z, A.Partitions (A.tip ⁻¹' F) Z) :
    SeparatedNhds F G := by
  obtain ⟨_, hz⟩ := h
  obtain ⟨H, hh, hs, ht, _⟩ := A.exists_clopen hf hg hd hz
  exact ⟨H, Hᶜ, hh.isOpen, hh.isClosed.isOpen_compl, hs, ht, disjoint_compl_right⟩

/-- Pseudonormality is exactly the partitioner property for countable subfamilies. -/
theorem pseudonormalSpace_iff : PseudonormalSpace A.Space ↔ A.CountablySeparated := by
  constructor
  · intro h S hc
    exact A.exists_partitioner_of_separatedNhds (h.out (hc.image A.tip) (A.isClosed_tips S)
      (A.isClosed_tips Sᶜ) (disjoint_image_of_injective A.injective_tip disjoint_compl_right))
  intro h
  exact ⟨fun {_ _} hc hf hg hd ↦ A.separatedNhds hf hg hd
    (h _ (hc.preimage A.injective_tip))⟩

/-- Normality is exactly the partitioner property for arbitrary subfamilies. -/
theorem normalSpace_iff : NormalSpace A.Space ↔ ∀ S, ∃ Z, A.Partitions S Z := by
  constructor
  · intro h S
    exact A.exists_partitioner_of_separatedNhds (h.normal _ _ (A.isClosed_tips S)
      (A.isClosed_tips Sᶜ) (disjoint_image_of_injective A.injective_tip disjoint_compl_right))
  intro h
  exact ⟨fun _ _ hf hg hd ↦ A.separatedNhds hf hg hd (h _)⟩

end Data

end TopologyByExample.PsiPartitions
