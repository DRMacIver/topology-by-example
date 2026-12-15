/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Analysis.Real.Cardinality
public import TopologyByExample.Theorems.HereditaryCovering
public import TopologyByExample.Theorems.UniqueSequentialLimits

/-!
# A hereditarily separable space with unique sequential limits of cardinality above `2 ^ 𝔠`

Fix a maximal almost disjoint family `𝒜` of countably infinite subsets of a set `α` (Zorn's lemma):
any two members meet in a finite set, and every countably infinite subset of `α` meets some member
in an infinite set. Call a set *small* if it is covered by finitely many members of `𝒜` together
with finitely many points. The closed sets are the whole space and the small sets.

* Singletons are closed. A sequence with finite range takes some value infinitely often, and so can
  only converge to that value. A sequence with infinite range has a range meeting some member `A`
  of `𝒜` in an infinite set; then `A \ {a}` is closed and contains infinitely many terms, so the
  sequence does not converge to `a`. Hence limits of sequences are unique.
* A countable subspace is separable. If `S` is uncountable, infinitely many members of `𝒜` meet `S`
  in infinite sets (otherwise a countably infinite subset of `S` outside their union meets no
  member infinitely). The traces on `S` of countably many of them form a countable set that is not
  small, by almost disjointness, so its closure is the whole space.

On `α = Set (Set ℝ)`, of cardinality `2 ^ 2 ^ 𝔠`, this gives such a space of cardinality
above `2 ^ 𝔠`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology Cardinal

namespace TopologyByExample.MadFamilySpace

universe u

variable {α : Type u}

/-- An almost disjoint family of countably infinite sets. -/
def IsAD (𝒜 : Set (Set α)) : Prop :=
  (∀ A ∈ 𝒜, A.Countable ∧ A.Infinite) ∧ 𝒜.Pairwise fun A B ↦ (A ∩ B).Finite

/-- There is a maximal almost disjoint family. -/
theorem exists_maximal_isAD : ∃ 𝒜 : Set (Set α), Maximal (fun 𝒜 ↦ 𝒜 ∈ {𝒜 | IsAD 𝒜}) 𝒜 := by
  refine zorn_subset _ fun c hc hchain ↦ ⟨⋃₀ c, ⟨?_, ?_⟩, fun s hs ↦ subset_sUnion_of_mem hs⟩
  · rintro A ⟨𝒜, h𝒜, hA⟩
    exact (hc h𝒜).1 A hA
  · rintro A ⟨𝒜, h𝒜, hA⟩ B ⟨ℬ, hℬ, hB⟩ hAB
    rcases hchain.total h𝒜 hℬ with h | h
    · exact (hc hℬ).2 (h hA) hB hAB
    · exact (hc h𝒜).2 hA (h hB) hAB

/-- A fixed maximal almost disjoint family. -/
noncomputable def mad (α : Type u) : Set (Set α) := (exists_maximal_isAD (α := α)).choose

theorem mad_maximal : Maximal (fun 𝒜 ↦ 𝒜 ∈ {𝒜 | IsAD 𝒜}) (mad α) :=
  (exists_maximal_isAD (α := α)).choose_spec

theorem isAD_mad : IsAD (mad α) := mad_maximal.1

/-- Every countably infinite set meets a member of the maximal family in an infinite set. -/
theorem exists_mem_mad_inter_infinite {T : Set α} (hTc : T.Countable) (hTi : T.Infinite) :
    ∃ A ∈ mad α, (A ∩ T).Infinite := by
  by_contra h
  push Not at h
  have hT : T ∈ mad α := by
    have hAD : IsAD (insert T (mad α)) := by
      refine ⟨?_, ?_⟩
      · rintro A (rfl | hA)
        · exact ⟨hTc, hTi⟩
        · exact isAD_mad.1 A hA
      · refine (isAD_mad.2.insert fun B hB _ ↦ ⟨?_, ?_⟩)
        · rw [inter_comm]
          exact h B hB
        · exact h B hB
    exact mad_maximal.2 hAD (subset_insert _ _) (mem_insert _ _)
  exact hTi (by simpa using h T hT)

/-- A set is small if it is covered by finitely many members of the maximal family and finitely
many points. -/
def IsSmall (C : Set α) : Prop :=
  ∃ ℱ : Set (Set α), ℱ.Finite ∧ ℱ ⊆ mad α ∧ ∃ G : Set α, G.Finite ∧ C ⊆ ⋃₀ ℱ ∪ G

theorem IsSmall.mono {C D : Set α} (hD : IsSmall D) (hCD : C ⊆ D) : IsSmall C := by
  obtain ⟨ℱ, hℱ, hℱm, G, hG, hDG⟩ := hD
  exact ⟨ℱ, hℱ, hℱm, G, hG, hCD.trans hDG⟩

theorem IsSmall.union {C D : Set α} (hC : IsSmall C) (hD : IsSmall D) : IsSmall (C ∪ D) := by
  obtain ⟨ℱ, hℱ, hℱm, G, hG, hCG⟩ := hC
  obtain ⟨ℱ', hℱ', hℱm', G', hG', hDG⟩ := hD
  refine ⟨ℱ ∪ ℱ', hℱ.union hℱ', union_subset hℱm hℱm', G ∪ G', hG.union hG', ?_⟩
  rw [sUnion_union]
  exact union_subset (hCG.trans (union_subset_union subset_union_left subset_union_left))
    (hDG.trans (union_subset_union subset_union_right subset_union_right))

theorem isSmall_empty : IsSmall (∅ : Set α) := ⟨∅, finite_empty, empty_subset _, ∅, finite_empty,
  empty_subset _⟩

theorem isSmall_singleton (a : α) : IsSmall ({a} : Set α) :=
  ⟨∅, finite_empty, empty_subset _, {a}, finite_singleton a, subset_union_right⟩

theorem isSmall_of_mem {A : Set α} (hA : A ∈ mad α) : IsSmall A :=
  ⟨{A}, finite_singleton A, singleton_subset_iff.2 hA, ∅, finite_empty, by simp⟩

/-- The space: `α` with the whole space and the small sets as closed sets. -/
def MadSpace (α : Type u) : Type u := α

/-- The topology whose closed sets are the whole space and the small sets. -/
instance : TopologicalSpace (MadSpace α) where
  IsOpen U := U = ∅ ∨ IsSmall (α := α) Uᶜ
  isOpen_univ := Or.inr (isSmall_empty.mono fun x hx ↦ (hx (mem_univ x)).elim)
  isOpen_inter s t hs ht := by
    rcases hs with rfl | hs
    · exact Or.inl (empty_inter t)
    rcases ht with rfl | ht
    · exact Or.inl (inter_empty s)
    exact Or.inr ((hs.union ht).mono fun x hx ↦ not_and_or.1 hx)
  isOpen_sUnion F hF := by
    by_cases h : ∃ U ∈ F, IsSmall (α := α) Uᶜ
    · obtain ⟨U, hU, hs⟩ := h
      exact Or.inr (hs.mono (compl_subset_compl.2 (subset_sUnion_of_mem hU)))
    · push Not at h
      exact Or.inl (sUnion_eq_empty.2 fun U hU ↦ (hF U hU).resolve_right (h U hU))

/-- Small sets are closed. -/
theorem isClosed_of_isSmall {C : Set (MadSpace α)} (hC : IsSmall (α := α) C) : IsClosed C :=
  ⟨Or.inr (hC.mono fun _ hx ↦ not_not.1 hx)⟩

instance : T1Space (MadSpace α) := ⟨fun a ↦ isClosed_of_isSmall (isSmall_singleton (α := α) a)⟩

/-- The closure of a set that is not small is the whole space. -/
theorem closure_eq_univ {D : Set (MadSpace α)} (hD : ¬ IsSmall (α := α) D) :
    closure D = Set.univ := by
  rcases (isClosed_closure (s := D)).isOpen_compl with h | h
  · exact compl_empty_iff.1 h
  · exact (hD (h.mono fun _ hx hc ↦ hc (subset_closure hx))).elim

/-- Limits of sequences are unique. -/
theorem uniqueSequentialLimitsSpace : UniqueSequentialLimitsSpace (MadSpace α) := by
  refine ⟨fun {u a b} ha hb ↦ ?_⟩
  by_cases hfin : (range u).Finite
  · have : Finite (range u) := hfin.to_subtype
    obtain ⟨⟨y, hy0⟩, hy⟩ := Finite.exists_infinite_fiber (rangeFactorization u)
    have hfreq : ∃ᶠ n in atTop, u n = y := by
      rw [Nat.frequently_atTop_iff_infinite]
      convert (infinite_coe_iff.1 hy) using 1
      ext n
      simp [rangeFactorization, Subtype.ext_iff]
    obtain ⟨φ, hφ, hφy⟩ := extraction_of_frequently_atTop hfreq
    have hconst : u ∘ φ = fun _ ↦ y := funext hφy
    have h1 := ha.comp hφ.tendsto_atTop
    have h2 := hb.comp hφ.tendsto_atTop
    rw [hconst, tendsto_const_nhds_iff] at h1 h2
    exact h1.symm.trans h2
  · exfalso
    obtain ⟨A, hA, hAi⟩ := exists_mem_mad_inter_infinite (countable_range u) hfin
    have hopen : IsOpen ((A \ {a})ᶜ : Set (MadSpace α)) :=
      (isClosed_of_isSmall ((isSmall_of_mem hA).mono sdiff_subset)).isOpen_compl
    have hev := ha (hopen.mem_nhds (by simp))
    obtain ⟨N, hN⟩ := eventually_atTop.1 hev
    have hsub : A ∩ range u ⊆ insert a (u '' Iio N) := by
      rintro _ ⟨hA', n, rfl⟩
      by_cases hna : u n = a
      · exact Or.inl hna
      · refine Or.inr ⟨n, ?_, rfl⟩
        by_contra hn
        exact hN n (not_lt.1 hn) ⟨hA', hna⟩
    exact hAi (((finite_Iio N).image u).insert a |>.subset hsub)

/-- An uncountable set meets infinitely many members of the maximal family in infinite sets. -/
theorem infinite_blocks {S : Set α} (hS : ¬ S.Countable) :
    {A | A ∈ mad α ∧ (A ∩ S).Infinite}.Infinite := by
  intro hfin
  have hU : (⋃₀ {A | A ∈ mad α ∧ (A ∩ S).Infinite}).Countable :=
    hfin.countable.sUnion fun A hA ↦ (isAD_mad.1 A hA.1).1
  have hS' : (S \ ⋃₀ {A | A ∈ mad α ∧ (A ∩ S).Infinite}).Infinite := by
    intro h
    exact hS ((h.countable.union hU).mono fun x hx ↦ by
      by_cases h' : x ∈ ⋃₀ {A | A ∈ mad α ∧ (A ∩ S).Infinite}
      · exact Or.inr h'
      · exact Or.inl ⟨hx, h'⟩)
  let e := hS'.natEmbedding
  let T : Set α := range fun n ↦ (e n : α)
  have hTi : T.Infinite := infinite_range_of_injective (Subtype.val_injective.comp e.injective)
  obtain ⟨A, hA, hAT⟩ := exists_mem_mad_inter_infinite (countable_range _) hTi
  have hAS : (A ∩ S).Infinite := hAT.mono (inter_subset_inter_right _ (by
    rintro _ ⟨n, rfl⟩
    exact (e n).property.1))
  obtain ⟨x, hxA, n, rfl⟩ := hAT.nonempty
  exact (e n).property.2 ⟨A, ⟨hA, hAS⟩, hxA⟩

/-- The space is hereditarily separable. -/
theorem hereditarilySeparableSpace : HereditarilySeparableSpace (MadSpace α) := by
  refine hereditarilySeparableSpace_of_forall_subset_closure fun S ↦ ?_
  by_cases hS : S.Countable
  · exact ⟨S, subset_rfl, hS, subset_closure⟩
  · have hB := infinite_blocks (α := α) hS
    let e := hB.natEmbedding
    let D : Set (MadSpace α) := ⋃ k, ((e k : Set α) ∩ S)
    refine ⟨D, iUnion_subset fun k ↦ inter_subset_right, countable_iUnion fun k ↦
      (isAD_mad.1 _ (e k).property.1).1.mono inter_subset_left, fun x _ ↦ ?_⟩
    rw [closure_eq_univ]
    · trivial
    rintro ⟨ℱ, hℱ, hℱm, G, hG, hDG⟩
    obtain ⟨k, hk⟩ : ∃ k, (e k : Set α) ∉ ℱ := by
      by_contra h
      push Not at h
      have : Finite ℱ := hℱ.to_subtype
      exact not_injective_infinite_finite (fun k ↦ (⟨e k, h k⟩ : ℱ))
        fun i j hij ↦ e.injective (Subtype.ext (congrArg (Subtype.val : ℱ → Set α) hij))
    have hfin : ((e k : Set α) ∩ S).Finite := by
      refine ((hℱ.biUnion fun B hB ↦ isAD_mad.2 (e k).property.1 (hℱm hB) fun h ↦ hk (h ▸ hB)).union
        hG).subset fun y hy ↦ ?_
      rcases hDG (mem_iUnion.2 ⟨k, hy⟩) with ⟨B, hB, hyB⟩ | hyG
      · exact Or.inl (mem_iUnion₂.2 ⟨B, hB, hy.1, hyB⟩)
      · exact Or.inr hyG
    exact (e k).property.2 hfin

/-- The witness has cardinality `2 ^ 2 ^ 𝔠`, which exceeds `2 ^ 𝔠`. -/
theorem not_mk_le : ¬ #(MadSpace (Set (Set ℝ))) ≤ 2 ^ 𝔠 := by
  intro h
  have : #(MadSpace (Set (Set ℝ))) = (2 : Cardinal) ^ (2 : Cardinal) ^ 𝔠 := by
    change #(Set (Set ℝ)) = _
    rw [mk_set, mk_set, mk_real]
  rw [this] at h
  exact (cantor _).not_ge h

end TopologyByExample.MadFamilySpace
