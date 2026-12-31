/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Axioms.Diamond
public import TopologyByExample.Spaces.PsiDiscreteCovers
public import TopologyByExample.Spaces.PsiProfiles
public import TopologyByExample.Theorems.Collectionwise
public import TopologyByExample.Theorems.FunctionallyCountable
import TopologyByExample.Theorems.CountableChainCondition

/-!
# Ψ-spaces of countably separated Luzin families

The initial segments can be separated from the remaining traces. Large
intersections with almost all earlier traces preclude a separation of two
uncountable subfamilies.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.LuzinTraces

/-- Labels in the first uncountable ordinal. -/
abbrev I := OrdinalCombinatorics.OmegaOne

/-- An almost disjoint family with separable initial segments and the Luzin
intersection condition. -/
structure Family where
  /-- The underlying almost disjoint family of infinite subsets of the naturals. -/
  data : PsiPartitions.Data I
  /-- Each initial segment admits a separator modulo finite sets. -/
  initial : ∀ i : I, ∃ S : Set ℕ, data.Partitions (Set.Iic i) S
  /-- Outside any finite set a trace meets all but finitely many earlier traces. -/
  overlap : ∀ i : I, ∀ F : Finset ℕ, ∀ᶠ j : Set.Iio i in Filter.cofinite,
    ∃ n ∈ data.trace j.val ∩ data.trace i, n ∉ F

namespace Family

variable (F : Family)

private theorem countable_initial (i : I) : (Iic i).Countable := by
  refine ((to_countable (Iio i)).insert i).mono fun j hj ↦ ?_
  exact (le_iff_eq_or_lt.mp hj).imp_right fun h ↦ h

/-- Disjointify the traces in an initial segment by deleting the traces of
the finitely many earlier labels in a fixed enumeration of that segment. -/
private theorem disjoint_traces (i : I) :
    ∃ T : Iic i → Set ℕ, (∀ j, T j ⊆ F.data.trace j.val) ∧
      (∀ j, (F.data.trace j.val \ T j).Finite) ∧ Pairwise fun j k ↦ Disjoint (T j) (T k) := by
  have : Countable (Iic i) := (countable_initial i).to_subtype
  obtain ⟨e, he⟩ := Countable.exists_injective_nat (Iic i)
  let P (j : Iic i) := e ⁻¹' Iio (e j)
  have hp (j) : (P j).Finite := (finite_Iio _).preimage he.injOn
  let T (j : Iic i) := F.data.trace j.val \ ⋃ k ∈ P j, F.data.trace k.val
  refine ⟨T, fun _ ↦ sdiff_subset, fun j ↦ ?_, ?_⟩
  · have h (k) (hk : k ∈ P j) : (F.data.trace j.val ∩ F.data.trace k.val).Finite :=
      F.data.finite fun h ↦ (show e k < e j from hk).ne (congrArg e (Subtype.ext h.symm))
    refine ((hp j).biUnion h).subset fun n hn ↦ ?_
    have hu : n ∈ ⋃ k ∈ P j, F.data.trace k.val :=
      by_contra fun h ↦ hn.2 ⟨hn.1, h⟩
    obtain ⟨k, hk, hkn⟩ := mem_iUnion₂.mp hu
    exact mem_iUnion₂.mpr ⟨k, hk, hn.1, hkn⟩
  intro j k hjk
  apply disjoint_left.mpr
  intro n hn hk
  rcases (he.ne hjk).lt_or_gt with h | h
  · exact hk.2 (mem_iUnion₂.mpr ⟨j, h, hn.1⟩)
  exact hn.2 (mem_iUnion₂.mpr ⟨k, h, hk.1⟩)

/-- The separator of a countable initial segment can be restricted to
separate any subfamily of that segment from all the other traces. -/
theorem countablySeparated : F.data.CountablySeparated := by
  intro A ha
  obtain ⟨i, hi⟩ := OrdinalCombinatorics.exists_bound_of_countable ha
  obtain ⟨S, hs, ht⟩ := F.initial i
  obtain ⟨T, -, he, hd⟩ := F.disjoint_traces i
  let B := ⋃ j : Iic i, ⋃ _ : j.val ∈ A, T j
  refine ⟨S ∩ B, fun j hj ↦ ?_, fun j hj ↦ ?_⟩
  · have hji : j ∈ Iic i := (show j < i from hi hj).le
    refine ((hs j hji).union (he ⟨j, hji⟩)).subset fun n hn ↦ ?_
    by_cases h : n ∈ S
    · exact Or.inr ⟨hn.1, fun h' ↦ hn.2 ⟨h, mem_iUnion₂.mpr ⟨⟨j, hji⟩, hj, h'⟩⟩⟩
    exact Or.inl ⟨hn.1, h⟩
  by_cases hji : j ∈ Iic i
  · refine (he ⟨j, hji⟩).subset fun n hn ↦ ⟨hn.1, fun h ↦ ?_⟩
    obtain ⟨k, hk, hnk⟩ := mem_iUnion₂.mp hn.2.2
    exact disjoint_left.mp (hd (show (⟨j, hji⟩ : Iic i) ≠ k from
      fun e ↦ hj (by simpa only [← e] using hk))) h hnk
  exact (ht j hji).subset (inter_subset_inter_right _ inter_subset_left)

/-- Every countable subfamily admits a partitioner, giving pseudonormality. -/
theorem pseudonormal : PseudonormalSpace F.data.Space :=
  F.data.pseudonormalSpace_iff.mpr F.countablySeparated

private theorem uncountable : Uncountable I := by
  apply not_countable_univ_iff.mp
  intro h
  obtain ⟨i, hi⟩ := OrdinalCombinatorics.exists_bound_of_countable h
  exact lt_irrefl i (hi (mem_univ i))

/-- The tips form an uncountable closed discrete subspace. -/
theorem not_countableExtent :
    ¬ ∀ S : Set F.data.Space, ¬ S.Countable → ∃ x, AccPt x (𝓟 S) := by
  have := uncountable
  exact F.data.not_countableExtent

/-- Pairwise disjoint open neighbourhoods of all tips would violate separability. -/
theorem not_collectionwiseHausdorff : ¬CollectionwiseHausdorffSpace F.data.Space := by
  intro h
  have := F.data.separableSpace
  exact F.not_countableExtent
    (countableExtent_of_collectionwiseHausdorff countableChainCondition_of_separableSpace)

/-- The almost disjoint family cannot be maximal because it admits partitioners
for countably infinite subfamilies. -/
theorem not_pseudocompact : ¬PseudocompactSpace F.data.Space := by
  have := uncountable
  exact F.data.not_pseudocompactSpace_of_pseudonormal F.pseudonormal

private theorem uniform_exception {U : Set F.data.Space} (ho : IsOpen U)
    (h : ¬(F.data.tip ⁻¹' U).Countable) :
    ∃ E : Finset ℕ, ¬{i : I | F.data.trace i \ (E : Set ℕ) ⊆ F.data.pt ⁻¹' U}.Countable := by
  by_contra! hc
  apply h
  refine (countable_iUnion hc).mono fun i hi ↦ ?_
  have he := F.data.isOpen_iff.mp ho i hi
  refine mem_iUnion.mpr ⟨he.toFinset, fun n hn ↦ ?_⟩
  exact by_contra fun h' ↦ hn.2 (he.mem_toFinset.mpr ⟨hn.1, h'⟩)

/-- Of two disjoint open sets, at least one contains only countably many tips. -/
theorem countable_of_disjoint {U V : Set F.data.Space} (hu : IsOpen U) (hv : IsOpen V)
    (hd : Disjoint U V) : (F.data.tip ⁻¹' U).Countable ∨ (F.data.tip ⁻¹' V).Countable := by
  refine or_iff_not_imp_left.mpr fun h ↦ ?_
  obtain ⟨E, he⟩ := F.uniform_exception hu h
  let S := {i : I | F.data.trace i \ (E : Set ℕ) ⊆ F.data.pt ⁻¹' U}
  have hs : S.Infinite := fun hf ↦ he hf.countable
  let e := hs.natEmbedding S
  obtain ⟨b, hb⟩ := OrdinalCombinatorics.exists_bound_of_countable
    (countable_range fun n ↦ (e n).val)
  refine (to_countable (Iio b)).mono fun i hi ↦ ?_
  by_contra hbi
  let g (n : ℕ) : Iio i :=
    ⟨(e n).val, (show (e n).val < b from hb (mem_range_self n)).trans_le (le_of_not_gt hbi)⟩
  have hg : Function.Injective g := fun _ _ h' ↦
    e.injective (Subtype.ext (congrArg (fun z : Iio i ↦ z.val) h'))
  have ht := F.data.isOpen_iff.mp hv i hi
  obtain ⟨n, k, hk, hmiss⟩ := (hg.tendsto_cofinite.eventually
    (F.overlap i (E ∪ ht.toFinset))).exists
  have hkU : F.data.pt k ∈ U :=
    (e n).property ⟨hk.1, fun h' ↦ hmiss (Finset.mem_union_left _ h')⟩
  exact hmiss (Finset.mem_union_right _ (ht.mem_toFinset.mpr
    ⟨hk.2, fun h' ↦ disjoint_left.mp hd hkU h'⟩))

/-- In a second countable Hausdorff image, all but countably many tips have
the same value. -/
theorem constant_off_countable {Y : Type*} [TopologicalSpace Y] [SecondCountableTopology Y]
    [T2Space Y] {f : F.data.Space → Y} (hf : Continuous f) :
    ∃ E : Set I, E.Countable ∧ ((f ∘ F.data.tip) '' Eᶜ).Subsingleton := by
  let g := f ∘ F.data.tip
  let B := {U ∈ countableBasis Y | (g ⁻¹' U).Countable}
  let E := ⋃ U ∈ B, g ⁻¹' U
  have hc : B.Countable := (countable_countableBasis Y).mono fun _ h ↦ h.1
  have large {i} (hi : i ∈ Eᶜ) {V : Set Y} (hv : IsOpen V) (h : g i ∈ V) :
      ¬(g ⁻¹' V).Countable := by
    obtain ⟨U, hu, hx, hs⟩ := (isBasis_countableBasis Y).exists_subset_of_mem_open h hv
    exact fun h' ↦ hi (mem_iUnion₂.mpr ⟨U, ⟨hu, h'.mono (preimage_mono hs)⟩, hx⟩)
  refine ⟨E, hc.biUnion (fun _ h ↦ h.2), ?_⟩
  rintro _ ⟨i, hi, rfl⟩ _ ⟨j, hj, rfl⟩
  by_contra h
  obtain ⟨U, V, hu, hv, hx, hy, hd⟩ := t2_separation h
  exact (F.countable_of_disjoint (hu.preimage hf) (hv.preimage hf)
    (hd.preimage f)).elim (large hi hu hx) (large hj hv hy)

/-- Every continuous real image is countable. -/
theorem functionallyCountable : FunctionallyCountable F.data.Space := by
  intro f hf
  obtain ⟨E, hc, hs⟩ := F.constant_off_countable hf
  refine ((countable_range (f ∘ F.data.pt)).union
    ((hc.image (f ∘ F.data.tip)).union hs.countable)).mono ?_
  rintro _ ⟨x, rfl⟩
  rcases F.data.cases_space x with ⟨n, rfl⟩ | ⟨i, rfl⟩
  · exact Or.inl (mem_range_self n)
  by_cases hi : i ∈ E
  · exact Or.inr (Or.inl (mem_image_of_mem _ hi))
  exact Or.inr (Or.inr (mem_image_of_mem _ hi))

end Family

end TopologyByExample.LuzinTraces
