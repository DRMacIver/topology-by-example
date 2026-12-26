/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.CardinalInvariantsAndPartitions

/-!
# Lindelöf subbases of discrete spaces: complements and sums

A discrete space has an open subbase such that every cover by its members has a countable
subcover if and only if there is a family of sets with two properties: a subfamily whose
countable subfamilies have common points has a common point, and the complement of each point is
a finite union of members. Countable sets may be added to such a family. The class of these spaces
is closed under disjoint sums indexed by a space of the class.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Function Cardinal
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Resolved.LindelofSubbase

variable {X ι : Type}

/-- A subfamily has a common point as soon as its countable subfamilies have common points. -/
def Good (c : ι → Set X) : Prop :=
  ∀ J : Set ι, (∀ K ⊆ J, K.Countable → ∃ x, ∀ i ∈ K, x ∈ c i) → ∃ x, ∀ i ∈ J, x ∈ c i

/-- The complement of each point is a finite union of members. -/
def Splits (c : ι → Set X) : Prop :=
  ∀ x, ∃ F : Set ι, F.Finite ∧ ∀ y, y ≠ x ↔ ∃ i ∈ F, y ∈ c i

/-- The set is nonempty and has a family in which countably intersecting subfamilies have common
points and the complement of each point is a finite union of members. -/
def HasFamily (X : Type) : Prop :=
  Nonempty X ∧ ∃ (ι : Type) (c : ι → Set X), Good c ∧ Splits c

/-- Countable sets may be added to the family. -/
theorem hasFamily_of_weak [Nonempty X] {c : ι → Set X} (hc : Good c)
    (hs : ∀ x, ∃ F : Set ι, F.Finite ∧ ∃ A : Set X, A.Countable ∧
      ∀ y, y ≠ x ↔ y ∈ A ∨ ∃ i ∈ F, y ∈ c i) : HasFamily X := by
  classical
  refine ⟨‹_›, ι ⊕ {A : Set X // A.Countable}, Sum.elim c Subtype.val, fun J hJ ↦ ?_, fun x ↦ ?_⟩
  · by_cases hA : ∃ A, Sum.inr A ∈ J
    · obtain ⟨A, hA⟩ := hA
      by_contra! hn
      choose f hfJ hf using hn
      obtain ⟨x, hx⟩ := hJ (insert (Sum.inr A) (f '' A.val))
        (insert_subset hA (image_subset_iff.mpr fun x _ ↦ hfJ x))
        ((A.property.image f).insert _)
      exact hf x (hx _ (mem_insert_of_mem _ ⟨x, hx _ (mem_insert _ _), rfl⟩))
    · obtain ⟨x, hx⟩ := hc (Sum.inl ⁻¹' J) fun K hK hKc ↦ by
        obtain ⟨x, hx⟩ := hJ (Sum.inl '' K) (image_subset_iff.mpr hK) (hKc.image _)
        exact ⟨x, fun i hi ↦ hx _ ⟨i, hi, rfl⟩⟩
      refine ⟨x, ?_⟩
      rintro (i | A) hi
      · exact hx i hi
      · exact (hA ⟨A, hi⟩).elim
  · obtain ⟨F, hF, A, hA, h⟩ := hs x
    refine ⟨insert (Sum.inr ⟨A, hA⟩) (Sum.inl '' F), (hF.image _).insert _, fun y ↦ ?_⟩
    rw [h y]
    simp only [mem_insert_iff, mem_image, exists_eq_or_imp, Sum.elim_inr, exists_exists_and_eq_and,
      Sum.elim_inl]

/-- Every nonempty countable set has such a family. -/
theorem hasFamily_of_countable [Nonempty X] [Countable X] : HasFamily X := by
  refine hasFamily_of_weak (ι := Empty) (c := fun i ↦ i.elim)
    (fun J _ ↦ ⟨Classical.arbitrary X, fun i ↦ i.elim⟩) fun x ↦
      ⟨∅, finite_empty, {x}ᶜ, to_countable _, fun y ↦ by simp⟩

/-- The property depends only on the cardinality. -/
theorem HasFamily.congr {Y : Type} (e : X ≃ Y) (h : HasFamily X) : HasFamily Y := by
  obtain ⟨⟨x₀⟩, ι, c, hc, hs⟩ := h
  refine ⟨⟨e x₀⟩, ι, fun i ↦ e.symm ⁻¹' c i, fun J hJ ↦ ?_, fun y ↦ ?_⟩
  · obtain ⟨x, hx⟩ := hc J fun K hK hKc ↦ by
      obtain ⟨y, hy⟩ := hJ K hK hKc
      exact ⟨_, hy⟩
    exact ⟨e x, fun i hi ↦ by rw [mem_preimage, e.symm_apply_apply]; exact hx i hi⟩
  · obtain ⟨F, hF, h⟩ := hs (e.symm y)
    exact ⟨F, hF, fun z ↦ by rw [← e.symm.injective.ne_iff]; exact h _⟩

/-- Disjoint sums over an index set with such a family. -/
theorem HasFamily.sigma {I : Type} {Y : I → Type} (hI : HasFamily I)
    (hY : ∀ i, HasFamily (Y i)) : HasFamily (Σ i, Y i) := by
  obtain ⟨⟨i₀⟩, ι, c, hc, hs⟩ := hI
  choose hne κ d hd ht using hY
  refine ⟨⟨i₀, (hne i₀).some⟩, ι ⊕ Σ i, κ i, Sum.elim (fun j ↦ {p | p.1 ∈ c j})
    (fun j ↦ {p | ∃ y ∈ d j.1 j.2, p = ⟨j.1, y⟩}), fun J hJ ↦ ?_, ?_⟩
  · by_cases h : ∃ j, Sum.inr j ∈ J
    · obtain ⟨⟨i, j⟩, hj⟩ := h
      obtain ⟨y, hy⟩ := hd i {k | Sum.inr ⟨i, k⟩ ∈ J} fun K hK hKc ↦ by
        obtain ⟨p, hp⟩ := hJ (insert (Sum.inr ⟨i, j⟩) ((fun k ↦ Sum.inr ⟨i, k⟩) '' K))
          (insert_subset hj (image_subset_iff.mpr hK)) ((hKc.image _).insert _)
        obtain ⟨y, _, rfl⟩ := hp _ (mem_insert _ _)
        refine ⟨y, fun k hk ↦ ?_⟩
        obtain ⟨z, hz, he⟩ := hp _ (mem_insert_of_mem _ ⟨k, hk, rfl⟩)
        exact eq_of_heq (Sigma.mk.inj he).2 ▸ hz
      refine ⟨⟨i, y⟩, fun k hk ↦ ?_⟩
      obtain ⟨p, hp⟩ := hJ {Sum.inr ⟨i, j⟩, k} (insert_subset hj (singleton_subset_iff.mpr hk))
        ((countable_singleton _).insert _)
      obtain ⟨z, _, rfl⟩ := hp _ (mem_insert _ _)
      have h1 := hp k (mem_insert_of_mem _ rfl)
      rcases k with k | ⟨i', k⟩
      · exact h1
      · obtain ⟨w, _, he⟩ := h1
        cases (Sigma.mk.inj he).1
        exact ⟨y, hy k hk, rfl⟩
    · obtain ⟨i, hi⟩ := hc (Sum.inl ⁻¹' J) fun K hK hKc ↦ by
        obtain ⟨p, hp⟩ := hJ (Sum.inl '' K) (image_subset_iff.mpr hK) (hKc.image _)
        exact ⟨p.1, fun i hi ↦ hp _ ⟨i, hi, rfl⟩⟩
      obtain ⟨y⟩ := hne i
      refine ⟨⟨i, y⟩, ?_⟩
      rintro (j | j) hj
      · exact hi j hj
      · exact (h ⟨j, hj⟩).elim
  · rintro ⟨i, y⟩
    obtain ⟨F, hF, h1⟩ := hs i
    obtain ⟨E, hE, h2⟩ := ht i y
    refine ⟨Sum.inl '' F ∪ (fun k ↦ Sum.inr ⟨i, k⟩) '' E, (hF.image _).union (hE.image _), ?_⟩
    rintro ⟨i', y'⟩
    constructor
    · intro h
      by_cases hi : i' = i
      · subst hi
        obtain ⟨k, hk, hy⟩ := (h2 y').mp fun he ↦ h (he ▸ rfl)
        exact ⟨_, .inr ⟨k, hk, rfl⟩, y', hy, rfl⟩
      · obtain ⟨j, hj, hi⟩ := (h1 i').mp hi
        exact ⟨_, .inl ⟨j, hj, rfl⟩, hi⟩
    · rintro ⟨_, ⟨j, hj, rfl⟩ | ⟨k, hk, rfl⟩, hp⟩ he
      · exact (h1 i').mpr ⟨j, hj, hp⟩ (congrArg Sigma.fst he)
      · obtain ⟨z, hz, hp⟩ := hp
        have := eq_of_heq (Sigma.mk.inj (hp.symm.trans he)).2
        exact (h2 z).mpr ⟨k, hk, hz⟩ this

/-- The family of complements is a subbase of the discrete topology in which every cover has a
countable subcover. -/
theorem HasFamily.exists_subbase (h : HasFamily X) : ∃ 𝒮 : Set (Set X),
    (∀ U : Set X, ∀ x ∈ U, ∃ F : Finset (Set X),
      (↑F : Set (Set X)) ⊆ 𝒮 ∧ x ∈ ⋂ S ∈ F, S ∧ (⋂ S ∈ F, S) ⊆ U) ∧
    ∀ 𝒰 ⊆ 𝒮, ⋃₀ 𝒰 = Set.univ → ∃ 𝒱 ⊆ 𝒰, 𝒱.Countable ∧ ⋃₀ 𝒱 = Set.univ := by
  classical
  obtain ⟨_, ι, c, hc, hs⟩ := h
  refine ⟨range fun i ↦ (c i)ᶜ, fun U x hx ↦ ?_, fun 𝒰 hU hcov ↦ ?_⟩
  · obtain ⟨F, hF, h⟩ := hs x
    refine ⟨(hF.image fun i ↦ (c i)ᶜ).toFinset, ?_, ?_, fun y hy ↦ ?_⟩
    · rw [Finite.coe_toFinset]
      exact image_subset_range _ _
    · refine mem_iInter₂.mpr fun S hS ↦ ?_
      obtain ⟨i, hi, rfl⟩ := (Finite.mem_toFinset _).mp hS
      exact fun hxi ↦ (h x).mpr ⟨i, hi, hxi⟩ rfl
    · by_contra hyU
      obtain ⟨i, hi, hyi⟩ := (h y).mp fun he ↦ hyU (he ▸ hx)
      exact mem_iInter₂.mp hy _ ((Finite.mem_toFinset _).mpr ⟨i, hi, rfl⟩) hyi
  · by_contra! hn
    obtain ⟨x, hx⟩ := hc {i | (c i)ᶜ ∈ 𝒰} fun K hK hKc ↦ by
      have h1 := hn ((fun i ↦ (c i)ᶜ) '' K) (image_subset_iff.mpr hK) (hKc.image _)
      obtain ⟨x, hx⟩ := (ne_univ_iff_exists_notMem _).mp h1
      exact ⟨x, fun i hi ↦ not_not.mp fun h ↦ hx ⟨_, ⟨i, hi, rfl⟩, h⟩⟩
    obtain ⟨S, hS, hxS⟩ := mem_sUnion.mp (hcov.symm ▸ mem_univ x)
    obtain ⟨i, rfl⟩ := hU hS
    exact hxS (hx i hS)

end TopologyByExample.OpenProblems.Resolved.LindelofSubbase
