/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.StoneCechNaturals

/-!
# The Stone–Čech remainder of the natural numbers

The remainder is the subspace of nonprincipal ultrafilters. Its basic clopen sets are indexed
by subsets of the naturals.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

/-- The free ultrafilters on the natural numbers, as a subspace of their compactification. -/
def StoneCechRemainder := {u : Ultrafilter ℕ // u ∉ range (pure : ℕ → Ultrafilter ℕ)}

namespace StoneCechRemainder

instance : TopologicalSpace StoneCechRemainder := inferInstanceAs (TopologicalSpace (Subtype _))

/-- The principal points form an open subset of the compactification. -/
theorem isOpen_range_pure : IsOpen (range (pure : ℕ → Ultrafilter ℕ)) := by
  have h : range (pure : ℕ → Ultrafilter ℕ) =
      ⋃ n : ℕ, {u : Ultrafilter ℕ | {n} ∈ u} := by
    ext u
    simp only [mem_range, mem_iUnion, mem_ofPred_eq]
    constructor
    · rintro ⟨n, rfl⟩
      exact ⟨n, by simp⟩
    · rintro ⟨n, hn⟩
      obtain ⟨m, _, hm⟩ := Ultrafilter.eq_pure_of_finite_mem (finite_singleton n) hn
      exact ⟨m, hm.symm⟩
  rw [h]
  exact isOpen_iUnion fun n ↦ ultrafilter_isOpen_basic {n}

instance : CompactSpace StoneCechRemainder :=
  isCompact_iff_compactSpace.1 isOpen_range_pure.isClosed_compl.isCompact

instance : T2Space StoneCechRemainder := inferInstanceAs (T2Space (Subtype _))

/-- A free ultrafilter contains no finite set. -/
theorem notMem_of_finite (u : StoneCechRemainder) {A : Set ℕ} (hA : A.Finite) :
    A ∉ u.val := by
  intro h
  obtain ⟨n, _, hn⟩ := Ultrafilter.eq_pure_of_finite_mem hA h
  exact u.property ⟨n, hn.symm⟩

/-- The basic clopen set determined by a subset of the naturals. -/
def basic (A : Set ℕ) : Set StoneCechRemainder := {u | A ∈ u.val}

/-- Basic subsets of the remainder are clopen. -/
theorem isClopen_basic (A : Set ℕ) : IsClopen (basic A) :=
  ⟨(ultrafilter_isClosed_basic A).preimage continuous_subtypeVal,
    (ultrafilter_isOpen_basic A).preimage continuous_subtypeVal⟩

/-- The subsets determined by ultrafilter membership form a topological basis. -/
theorem isTopologicalBasis_basic : IsTopologicalBasis (range basic) := by
  have heq : range basic =
      (Set.preimage (Subtype.val : StoneCechRemainder → Ultrafilter ℕ)) ''
        ultrafilterBasis ℕ := by
    ext U
    constructor
    · rintro ⟨A, rfl⟩
      exact ⟨{u : Ultrafilter ℕ | A ∈ u}, ⟨A, rfl⟩, rfl⟩
    · rintro ⟨V, ⟨A, rfl⟩, rfl⟩
      exact ⟨A, rfl⟩
  rw [heq]
  exact ultrafilterBasis_is_basis.induced
    (Subtype.val : StoneCechRemainder → Ultrafilter ℕ)

instance : ZeroDimensionalSpace StoneCechRemainder :=
  ZeroDimensionalSpace.of_isTopologicalBasis
    (by rintro U ⟨A, rfl⟩; exact isClopen_basic A) isTopologicalBasis_basic

/-- Finite sets determine the empty basic set. -/
theorem basic_eq_empty_of_finite {A : Set ℕ} (hA : A.Finite) : basic A = ∅ := by
  ext u
  simp [basic, notMem_of_finite u hA]

/-- Every infinite set belongs to a free ultrafilter. -/
theorem basic_nonempty_of_infinite {A : Set ℕ} (hA : A.Infinite) : (basic A).Nonempty := by
  have := hA.cofinite_inf_principal_neBot
  let u := Ultrafilter.of (cofinite ⊓ 𝓟 A)
  have hu : (u : Filter ℕ) ≤ cofinite := (Ultrafilter.of_le _).trans inf_le_left
  refine ⟨⟨u, ?_⟩, Ultrafilter.of_le _ (mem_inf_of_right (mem_principal_self A))⟩
  rintro ⟨n, hn⟩
  have h := hu (finite_singleton n).compl_mem_cofinite
  rw [← hn] at h
  simp at h

/-- A basic clopen set is nonempty exactly when its indexing set is infinite. -/
theorem basic_nonempty_iff (A : Set ℕ) : (basic A).Nonempty ↔ A.Infinite := by
  refine ⟨?_, basic_nonempty_of_infinite⟩
  rintro ⟨u, hu⟩ hA
  exact notMem_of_finite u hA hu

/-- Inclusion between basic clopen sets is inclusion modulo a finite set. -/
theorem basic_subset_iff (A B : Set ℕ) : basic A ⊆ basic B ↔ (A \ B).Finite := by
  constructor
  · intro h
    by_contra hinf
    obtain ⟨u, hu⟩ := basic_nonempty_of_infinite hinf
    obtain ⟨hA, hB⟩ := (u.val.sdiff_mem_iff).1 hu
    exact hB (h hA)
  · intro h u hA
    by_contra hB
    exact notMem_of_finite u h ((u.val.sdiff_mem_iff).2 ⟨hA, hB⟩)

/-- Basic clopen sets are equal precisely when both one-sided differences are finite. -/
theorem basic_eq_iff (A B : Set ℕ) :
    basic A = basic B ↔ (A \ B).Finite ∧ (B \ A).Finite := by
  rw [Subset.antisymm_iff, basic_subset_iff, basic_subset_iff]

/-- Almost-disjoint sets determine disjoint clopen subsets of the remainder. -/
theorem disjoint_basic_of_finite_inter {A B : Set ℕ} (h : (A ∩ B).Finite) :
    Disjoint (basic A) (basic B) := by
  refine disjoint_left.2 fun u hA hB ↦ ?_
  exact notMem_of_finite u h (inter_mem hA hB)

/-- The ultrafilter associated to a binary branch is free. -/
noncomputable def branchPoint (f : ℕ → Bool) : StoneCechRemainder :=
  ⟨StoneCechNaturals.branchUltrafilter f, by
    rintro ⟨n, hn⟩
    have h := StoneCechNaturals.notMem_branchUltrafilter_of_finite f (finite_singleton n)
    rw [← hn] at h
    exact h (by simp)⟩

/-- Distinct binary branches give distinct points of the remainder. -/
theorem injective_branchPoint : Function.Injective branchPoint := by
  intro f g h
  exact StoneCechNaturals.branchUltrafilter_injective (congrArg Subtype.val h)

instance : Infinite StoneCechRemainder := Infinite.of_injective _ injective_branchPoint

instance : Nonempty StoneCechRemainder := ⟨branchPoint fun _ ↦ false⟩

/-- The branch sets determine pairwise disjoint nonempty clopen subsets. -/
theorem pairwise_disjoint_branch_basic : Pairwise fun f g : ℕ → Bool ↦
    Disjoint (basic (range (StoneCechNaturals.branchCode f)))
      (basic (range (StoneCechNaturals.branchCode g))) :=
  fun _ _ h ↦ disjoint_basic_of_finite_inter
    (StoneCechNaturals.finite_range_branchCode_inter h)

/-- The remainder does not satisfy the countable chain condition. -/
theorem not_countableChainCondition :
    ¬∀ S : Set (Set StoneCechRemainder), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable := by
  let U := fun f : ℕ → Bool ↦ basic (range (StoneCechNaturals.branchCode f))
  have hne (f : ℕ → Bool) : (U f).Nonempty :=
    ⟨branchPoint f, StoneCechNaturals.range_branchCode_mem f⟩
  have hinj : Function.Injective U := by
    intro f g h
    by_contra hfg
    have hd := pairwise_disjoint_branch_basic hfg
    change Disjoint (U f) (U g) at hd
    rw [h] at hd
    exact (hne g).ne_empty (disjoint_self.1 hd)
  intro h
  have hc : (range U).Countable := h _ (by
    rintro s ⟨f, rfl⟩
    exact ⟨(isClopen_basic _).2, hne f⟩) (by
    rintro s ⟨f, rfl⟩ t ⟨g, rfl⟩ hfg
    exact pairwise_disjoint_branch_basic (fun h ↦ hfg (congrArg U h)))
  have hc' : (Set.univ : Set (ℕ → Bool)).Countable :=
    countable_of_injective_of_countable_image hinj.injOn (by simpa using hc)
  have hcard := Cardinal.mk_le_aleph0_iff.2 (countable_univ_iff.1 hc')
  have heq : Cardinal.mk (ℕ → Bool) = Cardinal.continuum := by simp
  rw [heq] at hcard
  exact Cardinal.aleph0_lt_continuum.not_ge hcard

/-- The remainder is not separable. -/
theorem not_separableSpace : ¬SeparableSpace StoneCechRemainder := by
  intro h
  let := h
  exact not_countableChainCondition countableChainCondition_of_separableSpace

/-- Every convergent sequence in the remainder is eventually equal to its limit. -/
instance : SequentiallyDiscreteSpace StoneCechRemainder where
  eventually_eq_of_tendsto u x hu := by
    let := extremallyDisconnected_ultrafilter ℕ
    let := SequentiallyDiscreteSpace.of_extremallyDisconnected (X := Ultrafilter ℕ)
    have h := SequentiallyDiscreteSpace.eventually_eq_of_tendsto
      (fun n ↦ (u n).val) x.val (continuous_subtypeVal.tendsto x |>.comp hu)
    exact h.mono fun _ hn ↦ Subtype.ext hn

/-- Compactness of the remainder does not imply sequential compactness. -/
theorem not_seqCompactSpace : ¬SeqCompactSpace StoneCechRemainder := by
  intro h
  let := h
  let := SequentiallyDiscreteSpace.finite (X := StoneCechRemainder)
  exact not_finite StoneCechRemainder

end StoneCechRemainder
end TopologyByExample
