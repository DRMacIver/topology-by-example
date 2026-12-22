/-
Copyright (c) 2026 David R. MacIver, contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov, David R. MacIver, Lucas Wiman, Deklan Webster
-/
module

import Mathlib.Analysis.Normed.Group.Uniform
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.SetTheory.Cardinal.Continuum
import Mathlib.Topology.Algebra.InfiniteSum.Order
public import Mathlib.Topology.Algebra.InfiniteSum.Real
import Mathlib.Topology.Compactification.OnePoint.Basic
import Mathlib.Topology.ContinuousMap.Algebra
import Mathlib.Topology.ContinuousMap.Compact
public import TopologyByExample.OpenProblems.RecentProgress3Part2
public import TopologyByExample.Theorems.Consolidated.GeneralLayer012
public import TopologyByExample.Theorems.Consolidated.GeneralLayer014
public import TopologyByExample.Theorems.Consolidated.GeneralLayer029
public import TopologyByExample.Theorems.Consolidated.GeneralLayer033
public import TopologyByExample.OpenProblems.Resolved.Helpers.GeneralLayer006

/-!
# Consolidated module `TopologyByExample.OpenProblems.Resolved.RecentProgress3Part2`

Consolidated from 17 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: MeagreGroups.lean
section _Consolidated_001

/-!
# Countably many translates of one nowhere dense set

The two catalogue statements follow from the shift-meagreness theorems for groups with
continuous translations in `TopologyByExample.Theorems.DenseTranslates`. Compare Banakh,
Guran and Ravsky, *Characterizing meager paratopological groups*, Theorem 2.1(2). We follow
the catalogue's naming of the two sides.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

namespace TopologyByExample.OpenProblems.Solutions.MeagreGroups

open RecentProgress3Part2

/-- TBE-OP-4432. A meagre Hausdorff semitopological group is left meagre. -/
public theorem op4432 : BanakhMeagerSemitopGroupIsLeftMeager := by
  intro G _ _ ht _ hm
  exact DenseTranslates.exists_isNowhereDense_countable_mul_eq ht.2 hm

/-- TBE-OP-4584 follows from TBE-OP-4432 by reversing multiplication. -/
public theorem op4584 :
    BanakhLeftMeagerSemitopGroupIsRightMeager := by
  rintro G _ _ hG _ ⟨A, C, hA, hC, cover⟩
  exact DenseTranslates.exists_countable_isNowhereDense_mul_eq hG.1
    (DenseTranslates.isMeagre_univ_of_mul_eq hG.2 hA hC cover)

end TopologyByExample.OpenProblems.Solutions.MeagreGroups

end _Consolidated_001

-- Source: TbeOp1724.lean
section _Consolidated_002

/-!
# TBE-OP-1724: ZFC equal-cardinality AD families with non-isomorphic Banach spaces `C(F(𝒜))`

Formalizes the ZFC counting proof (Marciszewski--Pol / Cabello Sánchez--Castillo--Marciszewski--
Plebanek--Salguero-Alarcón) that there exist two almost disjoint families `𝒜` and `𝒜'` on `ℕ` of
equal cardinality (`𝔠`) whose Mrówka--Isbell compactifications `F(𝒜)` and `F(𝒜')` have
non-isomorphic Banach spaces `C(F(𝒜), ℝ)` and `C(F(𝒜'), ℝ)`.

Starting from a continuum-sized almost disjoint family `𝒜₀ = 𝒜₁ ⊔ 𝒜₂` split into two disjoint
halves of size `𝔠`, we obtain `2 ^ 𝔠` almost disjoint families `𝒜₁ ∪ S` (`S ⊆ 𝒜₂`) of size `𝔠`.
If every `C(F(𝒜₁ ∪ S), ℝ)` were Banach-isomorphic to `C(F(𝒜₀), ℝ)`, composing with restriction to
`ℕ` would inject `𝒫(𝒜₂)` into sequences of bounded linear functionals on `C(F(𝒜₀), ℝ)`.
An elementary clopen-indicator analysis shows that the dual of `C(F(𝒜₀), ℝ)` has cardinality at
most `𝔠`, so there are at most `𝔠 ^ ℵ₀ = 𝔠` such sequences, contradicting Cantor's theorem
`𝔠 < 2 ^ 𝔠`.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1724

open Set Filter Topology TopologicalSpace _root_.OnePoint
open scoped Cardinal
open TopologyByExample.CardinalCharacteristics
open TopologyByExample.OpenProblems.RecentProgress3Part2

/-! ### Section 1: The Mrówka--Isbell space `Psi A` -/

/-- Wrapper type for `ℕ ⊕ A` carrying the Mrówka--Isbell topology `psiTopology A`. -/
structure Psi (A : Set (Set ℕ)) : Type where
  toSum : ℕ ⊕ A

namespace Psi

/-- Embed a natural number into `Psi A`. -/
def inl {A : Set (Set ℕ)} (n : ℕ) : Psi A := ⟨Sum.inl n⟩

/-- Embed a family element into `Psi A`. -/
def inr {A : Set (Set ℕ)} (a : A) : Psi A := ⟨Sum.inr a⟩

lemma inl_injective {A : Set (Set ℕ)} : Function.Injective (inl (A := A)) :=
  fun _ _ h => Sum.inl.inj (congrArg Psi.toSum h)

lemma inr_injective {A : Set (Set ℕ)} : Function.Injective (inr (A := A)) :=
  fun _ _ h => Sum.inr.inj (congrArg Psi.toSum h)

lemma inl_ne_inr {A : Set (Set ℕ)} (n : ℕ) (a : A) : inl n ≠ inr a :=
  fun h => Sum.inl_ne_inr (congrArg Psi.toSum h)

lemma inr_ne_inl {A : Set (Set ℕ)} (a : A) (n : ℕ) : inr a ≠ inl n :=
  (inl_ne_inr n a).symm

end Psi

instance instTopologicalSpacePsi (A : Set (Set ℕ)) : TopologicalSpace (Psi A) :=
  TopologicalSpace.induced Psi.toSum (psiTopology A)

/-- Basic open neighborhood of `Psi.inr a` in `Psi A`, omitting finitely many naturals `F`. -/
def basicAd {A : Set (Set ℕ)} (a : A) (F : Finset ℕ) : Set (Psi A) :=
  insert (Psi.inr a) (Psi.inl '' (a.val \ (F : Set ℕ)))

lemma isOpen_psiTopology_iff {A : Set (Set ℕ)} {U : Set (ℕ ⊕ A)} :
    @IsOpen (ℕ ⊕ A) (psiTopology A) U ↔
      ∀ a : A, Sum.inr a ∈ U → ∃ F : Finset ℕ, Sum.inl '' (a.val \ (F : Set ℕ)) ⊆ U := by
  let _ : TopologicalSpace (ℕ ⊕ A) := psiTopology A
  constructor
  · intro hU
    induction hU with
    | basic s hs =>
      rcases hs with ⟨n, rfl⟩ | ⟨b, F, rfl⟩
      · intro a ha
        exact (Sum.inr_ne_inl ha).elim
      · intro a ha
        rcases ha with h | ⟨n, -, hn⟩
        · obtain rfl : a = b := Sum.inr.inj h
          exact ⟨F, fun x hx => Or.inr hx⟩
        · exact (Sum.inl_ne_inr hn).elim
    | univ =>
      intro a _
      exact ⟨∅, subset_univ _⟩
    | inter s t _ _ ihs iht =>
      intro a ⟨has, hat⟩
      obtain ⟨Fs, hFs⟩ := ihs a has
      obtain ⟨Ft, hFt⟩ := iht a hat
      refine ⟨Fs ∪ Ft, ?_⟩
      rintro _ ⟨n, ⟨hna, hnF⟩, rfl⟩
      have hns : n ∉ (Fs : Set ℕ) := fun h => hnF (Finset.mem_union_left _ h)
      have hnt : n ∉ (Ft : Set ℕ) := fun h => hnF (Finset.mem_union_right _ h)
      exact ⟨hFs ⟨n, ⟨hna, hns⟩, rfl⟩, hFt ⟨n, ⟨hna, hnt⟩, rfl⟩⟩
    | sUnion S _ ih =>
      intro a ⟨s, hsS, has⟩
      obtain ⟨F, hF⟩ := ih s hsS a has
      exact ⟨F, hF.trans (subset_sUnion_of_mem hsS)⟩
  · intro h
    have hgen_inl : ∀ n : ℕ, IsOpen ({Sum.inl n} : Set (ℕ ⊕ A)) := fun n =>
      TopologicalSpace.isOpen_generateFrom_of_mem (Or.inl ⟨n, rfl⟩)
    have hgen_ad : ∀ (a : A) (F : Finset ℕ),
        IsOpen (insert (Sum.inr a) (Sum.inl '' (a.val \ (F : Set ℕ)))) := fun a F =>
      TopologicalSpace.isOpen_generateFrom_of_mem (Or.inr ⟨a, F, rfl⟩)
    have hEq : U = (⋃ n ∈ {n : ℕ | Sum.inl n ∈ U}, ({Sum.inl n} : Set (ℕ ⊕ A))) ∪
        (⋃ a : {a : A // Sum.inr a ∈ U},
          insert (Sum.inr a.val) (Sum.inl '' (a.val.val \
            ((Classical.choose (h a.val a.property) : Finset ℕ) : Set ℕ)))) := by
      ext x
      constructor
      · intro hx
        cases x with
        | inl n => exact Or.inl (mem_biUnion hx (mem_singleton _))
        | inr a => exact Or.inr (mem_iUnion.mpr ⟨⟨a, hx⟩, mem_insert _ _⟩)
      · rintro (hx | hx)
        · rcases mem_iUnion₂.mp hx with ⟨n, hn, rfl⟩
          exact hn
        · rcases mem_iUnion.mp hx with ⟨⟨a, ha⟩, hxa⟩
          rcases hxa with rfl | hmem
          · exact ha
          · exact Classical.choose_spec (h a ha) hmem
    rw [hEq]
    exact (isOpen_biUnion fun n _ => hgen_inl n).union
      (isOpen_iUnion fun a => hgen_ad a.val _)

lemma isOpen_psi_iff {A : Set (Set ℕ)} {U : Set (Psi A)} :
    IsOpen U ↔ ∀ a : A, Psi.inr a ∈ U → ∃ F : Finset ℕ, Psi.inl '' (a.val \ (F : Set ℕ)) ⊆ U := by
  have hiff : IsOpen U ↔ @IsOpen (ℕ ⊕ A) (psiTopology A) (Psi.mk ⁻¹' U) := by
    change (∃ V, @IsOpen (ℕ ⊕ A) (psiTopology A) V ∧ Psi.toSum ⁻¹' V = U) ↔ _
    constructor
    · rintro ⟨V, hVo, rfl⟩
      exact hVo
    · intro hUo
      exact ⟨Psi.mk ⁻¹' U, hUo, rfl⟩
  rw [hiff, isOpen_psiTopology_iff]
  constructor
  · intro h a ha
    obtain ⟨F, hF⟩ := h a ha
    refine ⟨F, ?_⟩
    rintro _ ⟨n, hn, rfl⟩
    exact hF ⟨n, hn, rfl⟩
  · intro h a ha
    obtain ⟨F, hF⟩ := h a ha
    refine ⟨F, ?_⟩
    rintro _ ⟨n, hn, rfl⟩
    exact hF ⟨n, hn, rfl⟩

lemma isOpen_singleton_inl {A : Set (Set ℕ)} (n : ℕ) :
    IsOpen ({Psi.inl n} : Set (Psi A)) :=
  isOpen_psi_iff.mpr fun a ha => (Psi.inr_ne_inl a n ha).elim

lemma isClosed_singleton_inl {A : Set (Set ℕ)} (n : ℕ) :
    IsClosed ({Psi.inl n} : Set (Psi A)) := by
  rw [← isOpen_compl_iff, isOpen_psi_iff]
  intro a _
  refine ⟨{n}, ?_⟩
  rintro _ ⟨m, ⟨_, hm⟩, rfl⟩ hEq
  exact hm (Finset.mem_singleton.mpr (Psi.inl_injective hEq))

lemma isOpen_basicAd {A : Set (Set ℕ)} (a : A) (F : Finset ℕ) :
    IsOpen (basicAd a F) := by
  rw [isOpen_psi_iff]
  intro b hb
  rcases hb with h | ⟨n, -, hn⟩
  · obtain rfl : b = a := Psi.inr_injective h
    exact ⟨F, fun x hx => Or.inr hx⟩
  · exact (Psi.inl_ne_inr n b hn).elim

lemma isClosed_basicAd {A : Set (Set ℕ)}
    (hA : CardinalCharacteristics.IsAlmostDisjointFamily A) (a : A) (F : Finset ℕ) :
    IsClosed (basicAd a F) := by
  rw [← isOpen_compl_iff, isOpen_psi_iff]
  intro b hb
  have hba : b ≠ a := fun h => hb (h ▸ mem_insert _ _)
  have hfin : (b.val ∩ a.val).Finite :=
    hA.2 b.val b.property a.val a.property (Subtype.coe_ne_coe.mpr hba)
  refine ⟨hfin.toFinset, ?_⟩
  rintro _ ⟨n, ⟨hnb, hnG⟩, rfl⟩ hmem
  rcases hmem with h | ⟨m, ⟨hma, _⟩, hEq⟩
  · exact Psi.inl_ne_inr n a h
  · have hmn : m = n := Psi.inl_injective hEq
    subst hmn
    exact hnG (hfin.mem_toFinset.mpr ⟨hnb, hma⟩)

lemma isCompact_basicAd {A : Set (Set ℕ)} (a : A) (F : Finset ℕ) :
    IsCompact (basicAd a F) := by
  rw [isCompact_iff_finite_subcover]
  intro ι U hUo hcov
  have ha : Psi.inr a ∈ ⋃ i, U i := hcov (mem_insert _ _)
  obtain ⟨i₀, hi₀⟩ := mem_iUnion.mp ha
  obtain ⟨G, hG⟩ := isOpen_psi_iff.mp (hUo i₀) a hi₀
  have hcover_pt : ∀ n : ℕ, n ∈ G → n ∈ a.val \ (F : Set ℕ) → ∃ i : ι, Psi.inl n ∈ U i := by
    intro n _ hna
    exact mem_iUnion.mp (hcov (Or.inr ⟨n, hna, rfl⟩))
  classical
  let f : ℕ → Finset ι := fun n =>
    if h : n ∈ G ∧ n ∈ a.val \ (F : Set ℕ) then {Classical.choose (hcover_pt n h.1 h.2)} else ∅
  refine ⟨insert i₀ (G.biUnion f), ?_⟩
  intro x hx
  rcases hx with rfl | ⟨n, hn, rfl⟩
  · exact mem_iUnion₂.mpr ⟨i₀, Finset.mem_insert_self _ _, hi₀⟩
  · by_cases hnG : n ∈ G
    · refine mem_iUnion₂.mpr ⟨Classical.choose (hcover_pt n hnG hn), ?_,
        Classical.choose_spec (hcover_pt n hnG hn)⟩
      refine Finset.mem_insert_of_mem (Finset.mem_biUnion.mpr ⟨n, hnG, ?_⟩)
      dsimp only [f]
      simp only [hnG, hn, and_self, ↓reduceDIte, Finset.mem_singleton]
    · exact mem_iUnion₂.mpr ⟨i₀, Finset.mem_insert_self _ _, hG ⟨n, ⟨hn.1, hnG⟩, rfl⟩⟩

lemma t2Space_psi {A : Set (Set ℕ)}
    (hA : CardinalCharacteristics.IsAlmostDisjointFamily A) : T2Space (Psi A) := by
  refine ⟨fun x y hxy => ?_⟩
  rcases x with ⟨n | a⟩
  · exact ⟨{Psi.inl n}, ({Psi.inl n})ᶜ, isOpen_singleton_inl n,
      (isClosed_singleton_inl n).isOpen_compl, mem_singleton _, hxy.symm, disjoint_compl_right⟩
  · rcases y with ⟨n | b⟩
    · exact ⟨({Psi.inl n})ᶜ, {Psi.inl n}, (isClosed_singleton_inl n).isOpen_compl,
        isOpen_singleton_inl n, hxy, mem_singleton _, disjoint_compl_left⟩
    · refine ⟨basicAd a ∅, (basicAd a ∅)ᶜ, isOpen_basicAd a ∅,
        (isClosed_basicAd hA a ∅).isOpen_compl, mem_insert _ _, ?_, disjoint_compl_right⟩
      rintro (h | ⟨n, -, h⟩)
      · exact hxy h.symm
      · exact Psi.inl_ne_inr n b h

lemma weaklyLocallyCompactSpace_psi {A : Set (Set ℕ)} : WeaklyLocallyCompactSpace (Psi A) := by
  refine ⟨fun x => ?_⟩
  rcases x with ⟨n | a⟩
  · exact ⟨{Psi.inl n}, isCompact_singleton, (isOpen_singleton_inl n).mem_nhds (mem_singleton _)⟩
  · exact ⟨basicAd a ∅, isCompact_basicAd a ∅, (isOpen_basicAd a ∅).mem_nhds (mem_insert _ _)⟩

lemma finite_inr_of_isCompact {A : Set (Set ℕ)} {C : Set (Psi A)} (hC : IsCompact C) :
    {a : A | Psi.inr a ∈ C}.Finite := by
  let U : Option A → Set (Psi A)
    | Option.none => range Psi.inl
    | Option.some a => basicAd a ∅
  have hUo : ∀ o : Option A, IsOpen (U o) := by
    rintro (_ | a)
    · exact isOpen_psi_iff.mpr fun a ha => by
        rcases ha with ⟨n, hn⟩; exact (Psi.inl_ne_inr n a hn).elim
    · exact isOpen_basicAd a ∅
  have hcov : C ⊆ ⋃ o : Option A, U o := by
    intro x _
    rcases x with ⟨n | a⟩
    · exact mem_iUnion.mpr ⟨Option.none, ⟨n, rfl⟩⟩
    · exact mem_iUnion.mpr ⟨Option.some a, mem_insert _ _⟩
  obtain ⟨t, ht⟩ := hC.elim_finite_subcover U hUo hcov
  refine (t.finite_toSet.preimage (Option.some_injective A).injOn).subset ?_
  intro a ha
  obtain ⟨o, ho, hxa⟩ := mem_iUnion₂.mp (ht ha)
  cases o with
  | none =>
    rcases hxa with ⟨n, hn⟩
    exact (Psi.inl_ne_inr n a hn).elim
  | some b =>
    rcases hxa with h | ⟨n, -, hn⟩
    · obtain rfl : a = b := Psi.inr_injective h
      exact ho
    · exact (Psi.inl_ne_inr n a hn).elim

lemma finite_inl_outside_of_isCompact {A : Set (Set ℕ)} {C : Set (Psi A)} (hC : IsCompact C)
    (S : Finset A) (hS : ∀ a : A, Psi.inr a ∈ C → a ∈ S) :
    {n : ℕ | Psi.inl n ∈ C ∧ ∀ a ∈ S, n ∉ a.val}.Finite := by
  let U : S ⊕ ℕ → Set (Psi A)
    | Sum.inl a => basicAd a.val ∅
    | Sum.inr n => {Psi.inl n}
  have hUo : ∀ i, IsOpen (U i) := by
    rintro (a | n)
    · exact isOpen_basicAd a.val ∅
    · exact isOpen_singleton_inl n
  have hcov : C ⊆ ⋃ i, U i := by
    intro x hx
    rcases x with ⟨n | a⟩
    · exact mem_iUnion.mpr ⟨Sum.inr n, mem_singleton _⟩
    · exact mem_iUnion.mpr ⟨Sum.inl ⟨a, hS a hx⟩, mem_insert _ _⟩
  obtain ⟨t, ht⟩ := hC.elim_finite_subcover U hUo hcov
  refine (t.finite_toSet.preimage Sum.inr_injective.injOn).subset ?_
  rintro n ⟨hnC, hna⟩
  obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp (ht hnC)
  cases i with
  | inl a =>
    rcases hxi with h | ⟨m, ⟨hma, _⟩, hEq⟩
    · exact (Psi.inl_ne_inr n a.val h).elim
    · have hmn : m = n := Psi.inl_injective hEq
      exact (hna a.val a.property (hmn ▸ hma)).elim
  | inr m =>
    have hnm : n = m := Psi.inl_injective hxi
    exact hnm ▸ hi

/-- Every compact open subset of `Psi A` splits into finitely many pairwise disjoint basic sets
`basicAd a (F a)` plus finitely many isolated points `Psi.inl n`. -/
lemma compact_open_decomp {A : Set (Set ℕ)} (hA : CardinalCharacteristics.IsAlmostDisjointFamily A)
    {U : Set (Psi A)} (hUc : IsCompact U) (hUo : IsOpen U) :
    ∃ (S : Finset A) (F : A → Finset ℕ) (E : Finset ℕ),
      (S : Set A).PairwiseDisjoint (fun a => basicAd a (F a)) ∧
      Disjoint (⋃ a ∈ S, basicAd a (F a)) (Psi.inl '' (E : Set ℕ)) ∧
      U = (⋃ a ∈ S, basicAd a (F a)) ∪ (Psi.inl '' (E : Set ℕ)) := by
  classical
  have hSfin := finite_inr_of_isCompact hUc
  let S : Finset A := hSfin.toFinset
  have hSmem : ∀ a : A, a ∈ S ↔ Psi.inr a ∈ U := fun a => hSfin.mem_toFinset
  have hG : ∀ a : A, ∃ G : Finset ℕ, Psi.inr a ∈ U → Psi.inl '' (a.val \ (G : Set ℕ)) ⊆ U := by
    intro a
    by_cases ha : Psi.inr a ∈ U
    · obtain ⟨G, hG⟩ := isOpen_psi_iff.mp hUo a ha
      exact ⟨G, fun _ => hG⟩
    · exact ⟨∅, fun h => (ha h).elim⟩
  choose G hGspec using hG
  let interFin : A → A → Finset ℕ := fun a b =>
    if h : a = b then ∅
    else (hA.2 a.val a.property b.val b.property (Subtype.coe_ne_coe.mpr h)).toFinset
  let F : A → Finset ℕ := fun a => G a ∪ S.biUnion (interFin a)
  have hsub : ∀ a ∈ S, basicAd a (F a) ⊆ U := by
    intro a haS x hx
    have haU : Psi.inr a ∈ U := (hSmem a).mp haS
    rcases hx with rfl | ⟨n, ⟨hna, hnF⟩, rfl⟩
    · exact haU
    · exact hGspec a haU ⟨n, ⟨hna, fun hnG => hnF (Finset.mem_union_left _ hnG)⟩, rfl⟩
  have hpd : (S : Set A).PairwiseDisjoint (fun a => basicAd a (F a)) := by
    intro a haS b hbS hab
    change Disjoint (basicAd a (F a)) (basicAd b (F b))
    rw [disjoint_left]
    intro x hxa hxb
    rcases hxa with rfl | ⟨n, ⟨hna, hnFa⟩, rfl⟩
    · rcases hxb with h | ⟨m, -, h⟩
      · exact hab (Psi.inr_injective h)
      · exact Psi.inl_ne_inr m a h
    · rcases hxb with h | ⟨m, ⟨hmb, _⟩, hEq⟩
      · exact Psi.inl_ne_inr n b h
      · have hmn : m = n := Psi.inl_injective hEq
        subst hmn
        have hmem : m ∈ interFin a b := by
          simp only [interFin, hab, ↓reduceDIte]
          exact (Set.Finite.mem_toFinset
            (hA.2 a.val a.property b.val b.property (Subtype.coe_ne_coe.mpr hab))).mpr ⟨hna, hmb⟩
        exact hnFa (Finset.mem_union_right _ (Finset.mem_biUnion.mpr ⟨b, hbS, hmem⟩))
  have hEfin : {n : ℕ | Psi.inl n ∈ U ∧ Psi.inl n ∉ ⋃ a ∈ S, basicAd a (F a)}.Finite := by
    have hOut := finite_inl_outside_of_isCompact hUc S (fun a ha => (hSmem a).mpr ha)
    refine (hOut.union (S.biUnion F).finite_toSet).subset ?_
    rintro n ⟨hnU, hnNot⟩
    by_cases hIn : ∃ a ∈ S, n ∈ a.val
    · rcases hIn with ⟨a, haS, hna⟩
      right
      refine Finset.mem_coe.mpr (Finset.mem_biUnion.mpr ⟨a, haS, ?_⟩)
      by_contra hnFa
      exact hnNot (mem_iUnion₂.mpr ⟨a, haS, Or.inr ⟨n, ⟨hna, hnFa⟩, rfl⟩⟩)
    · push Not at hIn
      exact Or.inl ⟨hnU, hIn⟩
  let E : Finset ℕ := hEfin.toFinset
  have hEmem : ∀ n : ℕ, n ∈ E ↔ Psi.inl n ∈ U ∧ Psi.inl n ∉ ⋃ a ∈ S, basicAd a (F a) :=
    fun n => hEfin.mem_toFinset
  refine ⟨S, F, E, hpd, ?_, ?_⟩
  · rw [disjoint_left]
    rintro _ hx ⟨n, hnE, rfl⟩
    exact ((hEmem n).mp hnE).2 hx
  · ext x
    constructor
    · intro hxU
      by_cases hxV : x ∈ ⋃ a ∈ S, basicAd a (F a)
      · exact Or.inl hxV
      · right
        rcases x with ⟨n | a⟩
        · exact ⟨n, (hEmem n).mpr ⟨hxU, hxV⟩, rfl⟩
        · exact (hxV (mem_iUnion₂.mpr ⟨a, (hSmem a).mpr hxU, mem_insert _ _⟩)).elim
    · rintro (hx | ⟨n, hnE, rfl⟩)
      · rcases mem_iUnion₂.mp hx with ⟨a, haS, hxa⟩
        exact hsub a haS hxa
      · exact ((hEmem n).mp hnE).1

/-! ### Section 2: The one-point compactification `OnePoint (Psi A)` -/

/-- The natural number `n` embedded into `OnePoint (Psi A)`. -/
def natPt (A : Set (Set ℕ)) (n : ℕ) : OnePoint (Psi A) :=
  OnePoint.some (Psi.inl n)

/-- The basic clopen set in `OnePoint (Psi A)` corresponding to `basicAd a F`. -/
def clopenAd {A : Set (Set ℕ)} (a : A) (F : Finset ℕ) : Set (OnePoint (Psi A)) :=
  ((↑) : Psi A → OnePoint (Psi A)) '' basicAd a F

lemma t2Space_onePoint_psi {A : Set (Set ℕ)}
    (hA : CardinalCharacteristics.IsAlmostDisjointFamily A) :
    T2Space (OnePoint (Psi A)) := by
  have _ : T2Space (Psi A) := t2Space_psi hA
  have _ : WeaklyLocallyCompactSpace (Psi A) := weaklyLocallyCompactSpace_psi
  have _ : T1Space (OnePoint (Psi A)) := inferInstance
  have _ : NormalSpace (OnePoint (Psi A)) := inferInstance
  exact inferInstance

lemma nonempty_homeomorph_onePoint_psi (A : Set (Set ℕ)) :
    Nonempty (@Homeomorph (ℕ ⊕ A) {x : OnePoint (Psi A) // x ≠ ∞} (psiTopology A) _) := by
  let _ : TopologicalSpace (ℕ ⊕ A) := psiTopology A
  have hrange : range ((↑) : Psi A → OnePoint (Psi A)) = {x : OnePoint (Psi A) | x ≠ ∞} := by
    ext x
    cases x with
    | infty => simp only [mem_range, coe_ne_infty, exists_false, ne_eq, mem_ofPred_eq,
        not_true_eq_false]
    | coe y => simp only [mem_range, some_eq_iff, exists_eq, ne_eq, mem_ofPred_eq, coe_ne_infty,
        not_false_eq_true]
  let e0 : (ℕ ⊕ A) ≃ₜ Psi A :=
    { toFun := Psi.mk
      invFun := Psi.toSum
      left_inv := fun _ => rfl
      right_inv := fun _ => rfl
      continuous_toFun := continuous_induced_rng.mpr continuous_id
      continuous_invFun := continuous_induced_dom }
  let e1 : Psi A ≃ₜ range ((↑) : Psi A → OnePoint (Psi A)) :=
    OnePoint.isOpenEmbedding_coe.isEmbedding.toHomeomorph
  let e2 : range ((↑) : Psi A → OnePoint (Psi A)) ≃ₜ {x : OnePoint (Psi A) // x ≠ ∞} :=
    Homeomorph.setCongr hrange
  exact ⟨(e0.trans e1).trans e2⟩

lemma isClopen_singleton_natPt {A : Set (Set ℕ)} (n : ℕ) :
    IsClopen ({natPt A n} : Set (OnePoint (Psi A))) := by
  have hEq : ({natPt A n} : Set (OnePoint (Psi A))) =
      ((↑) : Psi A → OnePoint (Psi A)) '' ({Psi.inl n} : Set (Psi A)) := by
    simp only [natPt, image_singleton]
  rw [hEq]
  exact ⟨OnePoint.isClosed_image_coe.mpr ⟨isClosed_singleton_inl n, isCompact_singleton⟩,
    OnePoint.isOpen_image_coe.mpr (isOpen_singleton_inl n)⟩

lemma isClopen_clopenAd {A : Set (Set ℕ)} (hA : CardinalCharacteristics.IsAlmostDisjointFamily A)
    (a : A) (F : Finset ℕ) : IsClopen (clopenAd a F) :=
  ⟨OnePoint.isClosed_image_coe.mpr ⟨isClosed_basicAd hA a F, isCompact_basicAd a F⟩,
    OnePoint.isOpen_image_coe.mpr (isOpen_basicAd a F)⟩

/-- Every open neighborhood of every point in `OnePoint (Psi A)` contains a clopen neighborhood. -/
lemma exists_clopen_subset_of_mem_open {A : Set (Set ℕ)}
    (hA : CardinalCharacteristics.IsAlmostDisjointFamily A)
    {x : OnePoint (Psi A)} {U : Set (OnePoint (Psi A))} (hxU : x ∈ U) (hUo : IsOpen U) :
    ∃ W : Set (OnePoint (Psi A)), IsClopen W ∧ x ∈ W ∧ W ⊆ U := by
  cases x with
  | coe y =>
    rcases y with ⟨n | a⟩
    · exact ⟨{natPt A n}, isClopen_singleton_natPt n, mem_singleton _, singleton_subset_iff.mpr hxU⟩
    · have hpre : IsOpen (((↑) : Psi A → OnePoint (Psi A)) ⁻¹' U) :=
        hUo.preimage OnePoint.continuous_coe
      obtain ⟨F, hF⟩ := isOpen_psi_iff.mp hpre a hxU
      refine ⟨clopenAd a F, isClopen_clopenAd hA a F, ⟨Psi.inr a, mem_insert _ _, rfl⟩, ?_⟩
      rintro _ ⟨z, hz, rfl⟩
      rcases hz with rfl | hmem
      · exact hxU
      · exact hF hmem
  | infty =>
    have hcomp : IsCompact (((↑) : Psi A → OnePoint (Psi A)) ⁻¹' U)ᶜ :=
      (OnePoint.isOpen_iff_of_mem hxU).mp hUo |>.2
    let C : Set (Psi A) := (((↑) : Psi A → OnePoint (Psi A)) ⁻¹' U)ᶜ
    have hSfin := finite_inr_of_isCompact hcomp
    let S : Finset A := hSfin.toFinset
    have hSmem : ∀ a : A, Psi.inr a ∈ C → a ∈ S := fun a ha => hSfin.mem_toFinset.mpr ha
    have hEfin := finite_inl_outside_of_isCompact hcomp S hSmem
    let E : Finset ℕ := hEfin.toFinset
    let V : Set (Psi A) := (⋃ a ∈ S, basicAd a ∅) ∪ (⋃ n ∈ E, ({Psi.inl n} : Set (Psi A)))
    have hVo : IsOpen V :=
      (isOpen_biUnion fun a _ => isOpen_basicAd a ∅).union
        (isOpen_biUnion fun n _ => isOpen_singleton_inl n)
    have hVc : IsClosed V :=
      (S.finite_toSet.isClosed_biUnion fun a _ => isClosed_basicAd hA a ∅).union
        (E.finite_toSet.isClosed_biUnion fun n _ => isClosed_singleton_inl n)
    have hVk : IsCompact V :=
      (S.finite_toSet.isCompact_biUnion fun a _ => isCompact_basicAd a ∅).union
        (E.finite_toSet.isCompact_biUnion fun _ _ => isCompact_singleton)
    have hCV : C ⊆ V := by
      intro z hz
      rcases z with ⟨n | a⟩
      · by_cases hIn : ∃ a ∈ S, n ∈ a.val
        · rcases hIn with ⟨a, haS, hna⟩
          exact Or.inl (mem_iUnion₂.mpr ⟨a, haS, Or.inr ⟨n, ⟨hna, by simp⟩, rfl⟩⟩)
        · push Not at hIn
          exact Or.inr (mem_iUnion₂.mpr ⟨n, hEfin.mem_toFinset.mpr ⟨hz, hIn⟩, mem_singleton _⟩)
      · exact Or.inl (mem_iUnion₂.mpr ⟨a, hSmem a hz, mem_insert _ _⟩)
    let W : Set (OnePoint (Psi A)) := (((↑) : Psi A → OnePoint (Psi A)) '' V)ᶜ
    have hWcl : IsClopen W :=
      ⟨(OnePoint.isOpen_image_coe.mpr hVo).isClosed_compl,
        (OnePoint.isClosed_image_coe.mpr ⟨hVc, hVk⟩).isOpen_compl⟩
    refine ⟨W, hWcl, OnePoint.infty_notMem_image_coe, ?_⟩
    intro z hzW
    cases z with
    | infty => exact hxU
    | coe y =>
      by_contra hyU
      exact hzW ⟨y, hCV hyU, rfl⟩

/-! ### Section 3: Restriction to `ℕ` and indicator distinguishability -/

/-- The indicator function of a clopen set, as a continuous real-valued map. -/
noncomputable def clopenInd {K : Type} [TopologicalSpace K]
    (U : Set K) (hU : IsClopen U) : C(K, ℝ) :=
  ⟨U.indicator (fun _ => (1 : ℝ)), by
    refine IsLocallyConstant.continuous ?_
    rw [IsLocallyConstant.iff_eventually_eq]
    intro x
    by_cases hx : x ∈ U
    · filter_upwards [hU.2.mem_nhds hx] with y hy
      simp only [hy, indicator_of_mem, hx]
    · filter_upwards [hU.1.isOpen_compl.mem_nhds hx] with y hy
      have hy' : y ∉ U := hy
      simp only [hy', not_false_eq_true, indicator_of_notMem, hx]⟩

@[simp]
lemma clopenInd_apply {K : Type} [TopologicalSpace K]
    (U : Set K) (hU : IsClopen U) (x : K) :
    clopenInd U hU x = U.indicator (fun _ => (1 : ℝ)) x := rfl

/-- Restriction of `C(OnePoint (Psi A), ℝ)` to the embedded copy of `ℕ`. -/
def restrictNat (A : Set (Set ℕ)) (g : C(OnePoint (Psi A), ℝ)) : ℕ → ℝ :=
  fun n => g (natPt A n)

lemma indicator_mem_range_restrictNat {A : Set (Set ℕ)}
    (hA : CardinalCharacteristics.IsAlmostDisjointFamily A)
    {B : Set ℕ} (hBA : B ∈ A) :
    B.indicator (fun _ => (1 : ℝ)) ∈ range (restrictNat A) := by
  let b : A := ⟨B, hBA⟩
  refine ⟨clopenInd (clopenAd b ∅) (isClopen_clopenAd hA b ∅), ?_⟩
  funext n
  have hmem : natPt A n ∈ clopenAd b ∅ ↔ n ∈ B := by
    constructor
    · rintro ⟨z, hz, hEq⟩
      have hz' : z = Psi.inl n := OnePoint.coe_injective hEq
      subst hz'
      rcases hz with h | ⟨m, ⟨hmB, _⟩, hmn⟩
      · exact (Psi.inl_ne_inr n b h).elim
      · exact (Psi.inl_injective hmn) ▸ hmB
    · intro hnB
      exact ⟨Psi.inl n, Or.inr ⟨n, ⟨hnB, by simp⟩, rfl⟩, rfl⟩
  by_cases hn : n ∈ B
  · simp only [restrictNat, clopenInd_apply, hmem.mpr hn, indicator_of_mem, hn]
  · simp only [restrictNat, clopenInd_apply, show natPt A n ∉ clopenAd b ∅ from mt hmem.mp hn,
      not_false_eq_true, indicator_of_notMem, hn]

lemma indicator_notMem_range_restrictNat {A₀ X : Set (Set ℕ)}
    (hA₀ : CardinalCharacteristics.IsAlmostDisjointFamily A₀) (hXA₀ : X ⊆ A₀) (hXinf : X.Infinite)
    {B : Set ℕ} (hBA₀ : B ∈ A₀) (hBX : B ∉ X) :
    B.indicator (fun _ => (1 : ℝ)) ∉ range (restrictNat X) := by
  classical
  rintro ⟨g, hg⟩
  have hgn : ∀ n : ℕ, g (natPt X n) = B.indicator (fun _ => (1 : ℝ)) n := congrFun hg
  have hginf : g ∞ = 1 := by
    by_contra hne
    let U : Set (OnePoint (Psi X)) := g ⁻¹' ({1}ᶜ)
    have hUo : IsOpen U := isClosed_singleton.isOpen_compl.preimage g.continuous
    have hcomp : IsCompact (((↑) : Psi X → OnePoint (Psi X)) ⁻¹' U)ᶜ :=
      (OnePoint.isOpen_iff_of_mem hne).mp hUo |>.2
    let C : Set (Psi X) := (((↑) : Psi X → OnePoint (Psi X)) ⁻¹' U)ᶜ
    have hSfin := finite_inr_of_isCompact hcomp
    let S : Finset X := hSfin.toFinset
    have hSmem : ∀ a : X, Psi.inr a ∈ C → a ∈ S := fun a ha => hSfin.mem_toFinset.mpr ha
    have hEfin := finite_inl_outside_of_isCompact hcomp S hSmem
    let E : Finset ℕ := hEfin.toFinset
    let bad : Finset ℕ := E ∪ S.biUnion fun a =>
      (hA₀.2 B hBA₀ a.val (hXA₀ a.property) (fun h => hBX (h ▸ a.property))).toFinset
    obtain ⟨n, hnB, hnBad⟩ := ((hA₀.1 B hBA₀).sdiff bad.finite_toSet).nonempty
    have hnE : n ∉ E := fun h => hnBad (Finset.mem_union_left _ h)
    have hna : ∀ a ∈ S, n ∉ a.val := by
      intro a haS hna
      have hmem : n ∈ (hA₀.2 B hBA₀ a.val (hXA₀ a.property)
          (fun h => hBX (h ▸ a.property))).toFinset :=
        (Finite.mem_toFinset _).mpr ⟨hnB, hna⟩
      exact hnBad (Finset.mem_union_right _ (Finset.mem_biUnion.mpr ⟨a, haS, hmem⟩))
    have hnNotC : Psi.inl n ∉ C := fun hnC => hnE (hEfin.mem_toFinset.mpr ⟨hnC, hna⟩)
    have hnU : natPt X n ∈ U := by
      simpa [C, natPt] using hnNotC
    have hval : g (natPt X n) = 1 := by simp [hgn n, hnB]
    exact hnU hval
  let V : Set (OnePoint (Psi X)) := g ⁻¹' Ioi (1 / 2 : ℝ)
  have hVo : IsOpen V := isOpen_Ioi.preimage g.continuous
  have hinfV : ∞ ∈ V := by change (1 / 2 : ℝ) < g ∞; rw [hginf]; norm_num
  have hcompV : IsCompact (((↑) : Psi X → OnePoint (Psi X)) ⁻¹' V)ᶜ :=
    (OnePoint.isOpen_iff_of_mem hinfV).mp hVo |>.2
  have hfinD := finite_inr_of_isCompact hcompV
  have _ : Infinite X := Set.infinite_coe_iff.mpr hXinf
  obtain ⟨a, -, haNotD⟩ := (Set.infinite_univ.sdiff hfinD).nonempty
  have haV : ((Psi.inr a : Psi X) : OnePoint (Psi X)) ∈ V := by
    simpa only [mem_compl_iff, mem_preimage, mem_ofPred_eq, Decidable.not_not] using haNotD
  have hpreV : IsOpen (((↑) : Psi X → OnePoint (Psi X)) ⁻¹' V) :=
    hVo.preimage OnePoint.continuous_coe
  obtain ⟨F, hF⟩ := isOpen_psi_iff.mp hpreV a haV
  have hsubB : a.val \ (F : Set ℕ) ⊆ B := by
    intro n hn
    have hgt : (1 / 2 : ℝ) < g (natPt X n) := hF ⟨n, hn, rfl⟩
    by_contra hnB
    rw [hgn n, Set.indicator_of_notMem hnB] at hgt
    norm_num at hgt
  have hinfInter : (a.val ∩ B).Infinite :=
    ((hA₀.1 a.val (hXA₀ a.property)).sdiff F.finite_toSet).mono
      (fun n (hn : n ∈ a.val \ (F : Set ℕ)) => ⟨hn.1, hsubB hn⟩)
  exact hinfInter (hA₀.2 a.val (hXA₀ a.property) B hBA₀ (fun h => hBX (h ▸ a.property)))

/-! ### Section 4: Bounded linear functionals on `C(OnePoint (Psi A₀), ℝ)` and their cardinality -/

/-- A bounded linear functional on `C(K, ℝ)` matching the convention of `IsBoundedLinearCK`. -/
structure BoundedFunctional (K : Type) [TopologicalSpace K] where
  toFun : C(K, ℝ) → ℝ
  map_add : ∀ f g : C(K, ℝ),
    toFun ⟨fun x => f x + g x, f.continuous.add g.continuous⟩ = toFun f + toFun g
  map_smul : ∀ (c : ℝ) (f : C(K, ℝ)),
    toFun ⟨fun x => c * f x, (continuous_const : Continuous fun _ : K => c).mul f.continuous⟩ =
      c * toFun f
  bound : ∃ M : ℝ, 0 ≤ M ∧ ∀ (f : C(K, ℝ)) (r : ℝ), 0 ≤ r →
    (∀ x : K, |f x| ≤ r) → |toFun f| ≤ M * r

namespace BoundedFunctional

variable {K : Type} [TopologicalSpace K]

@[ext]
lemma ext {φ₁ φ₂ : BoundedFunctional K} (h : ∀ f, φ₁.toFun f = φ₂.toFun f) : φ₁ = φ₂ := by
  cases φ₁; cases φ₂; congr; funext f; exact h f

lemma map_add' (φ : BoundedFunctional K) (f g : C(K, ℝ)) :
    φ.toFun (f + g) = φ.toFun f + φ.toFun g :=
  φ.map_add f g

lemma map_smul' (φ : BoundedFunctional K) (c : ℝ) (f : C(K, ℝ)) :
    φ.toFun (c • f) = c * φ.toFun f :=
  φ.map_smul c f

lemma map_zero (φ : BoundedFunctional K) : φ.toFun 0 = 0 := by
  have h : (0 : ℝ) • (0 : C(K, ℝ)) = 0 := zero_smul ℝ _
  have := φ.map_smul' 0 0
  rw [h, zero_mul] at this
  exact this

lemma map_sub (φ : BoundedFunctional K) (f g : C(K, ℝ)) :
    φ.toFun (f - g) = φ.toFun f - φ.toFun g := by
  have h : f - g = f + (-1 : ℝ) • g := by
    ext x; simp only [sub_eq_add_neg, ContinuousMap.add_apply, ContinuousMap.neg_apply, neg_smul,
        one_smul]
  rw [h, φ.map_add', φ.map_smul']
  ring

lemma map_finset_sum {ι : Type*} (φ : BoundedFunctional K) (s : Finset ι) (f : ι → C(K, ℝ)) :
    φ.toFun (∑ i ∈ s, f i) = ∑ i ∈ s, φ.toFun (f i) := by
  classical
  induction s using Finset.induction_on with
  | empty => simp only [Finset.sum_empty, φ.map_zero]
  | insert a s ha ih =>
    rw [Finset.sum_insert ha, φ.map_add', ih, Finset.sum_insert ha]

/-- Value of `φ` on the indicator of a clopen set `U`. -/
noncomputable def mu (φ : BoundedFunctional K) (U : Set K) (hU : IsClopen U) : ℝ :=
  φ.toFun (clopenInd U hU)

lemma isClopen_finset_biUnion {ι : Type*} (s : Finset ι) {U : ι → Set K}
    (hU : ∀ i, IsClopen (U i)) : IsClopen (⋃ i ∈ s, U i) :=
  ⟨s.finite_toSet.isClosed_biUnion fun i _ => (hU i).1, isOpen_biUnion fun i _ => (hU i).2⟩

lemma clopenInd_union_of_disjoint {U V : Set K} (hU : IsClopen U) (hV : IsClopen V)
    (hdisj : Disjoint U V) :
    clopenInd (U ∪ V) (hU.union hV) = clopenInd U hU + clopenInd V hV := by
  ext x
  simp only [clopenInd_apply, ContinuousMap.coe_add, Pi.add_apply]
  by_cases hxU : x ∈ U
  · have hxV : x ∉ V := disjoint_left.mp hdisj hxU
    simp only [mem_union, hxU, hxV, or_false, indicator_of_mem, not_false_eq_true,
        indicator_of_notMem, add_zero]
  · by_cases hxV : x ∈ V
    · simp only [mem_union, hxU, hxV, or_true, indicator_of_mem, not_false_eq_true,
        indicator_of_notMem, zero_add]
    · simp only [mem_union, hxU, hxV, or_self, not_false_eq_true, indicator_of_notMem, add_zero]

lemma mu_union_of_disjoint (φ : BoundedFunctional K) {U V : Set K}
    (hU : IsClopen U) (hV : IsClopen V) (hdisj : Disjoint U V) :
    φ.mu (U ∪ V) (hU.union hV) = φ.mu U hU + φ.mu V hV := by
  unfold mu
  rw [clopenInd_union_of_disjoint hU hV hdisj, φ.map_add']

lemma mu_compl (φ : BoundedFunctional K) {U : Set K} (hU : IsClopen U) :
    φ.mu U hU + φ.mu Uᶜ hU.compl = φ.mu univ isClopen_univ := by
  have h := φ.mu_union_of_disjoint hU hU.compl disjoint_compl_right
  have hu : U ∪ Uᶜ = univ := union_compl_self U
  simpa only [mu, hu] using h.symm

lemma clopenInd_biUnion_eq_sum {ι : Type*} (s : Finset ι) {U : ι → Set K}
    (hU : ∀ i, IsClopen (U i)) (hpd : (s : Set ι).PairwiseDisjoint U) :
    clopenInd (⋃ i ∈ s, U i) (isClopen_finset_biUnion s hU) =
      ∑ i ∈ s, clopenInd (U i) (hU i) := by
  classical
  ext x
  simp only [clopenInd_apply, ContinuousMap.coe_sum, Finset.sum_apply]
  by_cases hx : ∃ i ∈ s, x ∈ U i
  · obtain ⟨i₀, hi₀s, hxi₀⟩ := hx
    have hmem : x ∈ ⋃ i ∈ s, U i := mem_iUnion₂.mpr ⟨i₀, hi₀s, hxi₀⟩
    rw [Set.indicator_of_mem hmem (fun _ => (1 : ℝ))]
    rw [Finset.sum_eq_single i₀]
    · exact (Set.indicator_of_mem hxi₀ (fun _ => (1 : ℝ))).symm
    · intro j hjs hji₀
      have hxj : x ∉ U j := disjoint_left.mp (hpd hi₀s hjs hji₀.symm) hxi₀
      exact Set.indicator_of_notMem hxj (fun _ => (1 : ℝ))
    · intro h; exact (h hi₀s).elim
  · have hmem : x ∉ ⋃ i ∈ s, U i := by
      simpa only [mem_iUnion, exists_prop, not_exists, not_and] using hx
    rw [Set.indicator_of_notMem hmem (fun _ => (1 : ℝ))]
    push Not at hx
    symm
    exact Finset.sum_eq_zero fun i hi => Set.indicator_of_notMem (hx i hi) (fun _ => (1 : ℝ))

lemma mu_biUnion_of_pairwiseDisjoint {ι : Type*} (φ : BoundedFunctional K) (s : Finset ι)
    {U : ι → Set K} (hU : ∀ i, IsClopen (U i)) (hpd : (s : Set ι).PairwiseDisjoint U) :
    φ.mu (⋃ i ∈ s, U i) (isClopen_finset_biUnion s hU) = ∑ i ∈ s, φ.mu (U i) (hU i) := by
  unfold mu
  rw [clopenInd_biUnion_eq_sum s hU hpd, φ.map_finset_sum]

lemma sum_abs_mu_le {ι : Type*} (φ : BoundedFunctional K) {M : ℝ}
    (hM : ∀ (f : C(K, ℝ)) (r : ℝ), 0 ≤ r → (∀ x : K, |f x| ≤ r) → |φ.toFun f| ≤ M * r)
    (s : Finset ι) {U : ι → Set K} (hU : ∀ i, IsClopen (U i))
    (hpd : (s : Set ι).PairwiseDisjoint U) :
    ∑ i ∈ s, |φ.mu (U i) (hU i)| ≤ M := by
  classical
  let ε : ι → ℝ := fun i => if 0 ≤ φ.mu (U i) (hU i) then 1 else -1
  let f : C(K, ℝ) := ∑ i ∈ s, (ε i) • clopenInd (U i) (hU i)
  have hf_val : φ.toFun f = ∑ i ∈ s, |φ.mu (U i) (hU i)| := by
    rw [φ.map_finset_sum]
    refine Finset.sum_congr rfl fun i _ => ?_
    rw [φ.map_smul']
    change ε i * φ.mu (U i) (hU i) = |φ.mu (U i) (hU i)|
    dsimp only [ε]
    split_ifs with h
    · rw [one_mul, abs_of_nonneg h]
    · push Not at h
      rw [neg_one_mul, abs_of_neg h]
  have hf_bound : ∀ x : K, |f x| ≤ 1 := by
    intro x
    simp only [f, ContinuousMap.coe_sum, ContinuousMap.coe_smul, Finset.sum_apply,
      Pi.smul_apply, smul_eq_mul, clopenInd_apply]
    by_cases hx : ∃ i ∈ s, x ∈ U i
    · obtain ⟨i₀, hi₀s, hxi₀⟩ := hx
      rw [Finset.sum_eq_single i₀]
      · rw [Set.indicator_of_mem hxi₀, mul_one]
        dsimp only [ε]
        split_ifs <;> norm_num
      · intro j hjs hji₀
        have hxj : x ∉ U j := disjoint_left.mp (hpd hi₀s hjs hji₀.symm) hxi₀
        rw [Set.indicator_of_notMem hxj, mul_zero]
      · intro h; exact (h hi₀s).elim
    · push Not at hx
      rw [Finset.sum_eq_zero fun i hi => by rw [Set.indicator_of_notMem (hx i hi), mul_zero]]
      norm_num
  have hle := hM f 1 zero_le_one hf_bound
  rw [hf_val, mul_one, abs_of_nonneg (Finset.sum_nonneg fun i _ => abs_nonneg _)] at hle
  exact hle

/-! #### Specialization to `K = OnePoint (Psi A)` -/

section OnPsi

variable {A : Set (Set ℕ)}

/-- Point mass of `φ` at the isolated point `natPt A n`. -/
noncomputable def atom (φ : BoundedFunctional (OnePoint (Psi A))) (n : ℕ) : ℝ :=
  φ.mu {natPt A n} (isClopen_singleton_natPt n)

lemma summable_abs_atom (φ : BoundedFunctional (OnePoint (Psi A))) :
    Summable (fun n : ℕ => |φ.atom n|) := by
  obtain ⟨M, _, hM⟩ := φ.bound
  refine summable_of_sum_le (c := M) (fun _ => abs_nonneg _) (fun s => ?_)
  refine φ.sum_abs_mu_le hM s (fun n => isClopen_singleton_natPt n) ?_
  intro n _ m _ hnm
  change Disjoint ({natPt A n} : Set (OnePoint (Psi A))) {natPt A m}
  rw [disjoint_singleton]
  intro hEq
  exact hnm (Psi.inl_injective (OnePoint.coe_injective hEq))

lemma summable_indicator_abs_atom (φ : BoundedFunctional (OnePoint (Psi A))) (S : Set ℕ) :
    Summable (S.indicator (fun n : ℕ => |φ.atom n|)) :=
  (summable_abs_atom φ).of_nonneg_of_le
    (fun n => Set.indicator_nonneg (fun _ _ => abs_nonneg _) n)
    (fun n => Set.indicator_le_self' (fun _ _ => abs_nonneg _) n)

lemma summable_indicator_atom (φ : BoundedFunctional (OnePoint (Psi A))) (S : Set ℕ) :
    Summable (S.indicator φ.atom) := by
  refine Summable.of_norm_bounded (summable_indicator_abs_atom φ S) (fun n => ?_)
  by_cases hn : n ∈ S
  · simp only [hn, indicator_of_mem, Real.norm_eq_abs, Std.le_refl]
  · simp only [hn, not_false_eq_true, indicator_of_notMem, norm_zero, Std.le_refl]

/-- Residual mass of `φ` at the point `Psi.inr a` after subtracting the `ℕ`-atoms in `a`. -/
noncomputable def weight (hA : CardinalCharacteristics.IsAlmostDisjointFamily A)
    (φ : BoundedFunctional (OnePoint (Psi A))) (a : A) : ℝ :=
  φ.mu (clopenAd a ∅) (isClopen_clopenAd hA a ∅) - ∑' n : ℕ, a.val.indicator φ.atom n

lemma mu_clopenAd_eq (hA : CardinalCharacteristics.IsAlmostDisjointFamily A)
    (φ : BoundedFunctional (OnePoint (Psi A))) (a : A) (F : Finset ℕ) :
    φ.mu (clopenAd a F) (isClopen_clopenAd hA a F) =
      φ.weight hA a + ∑' n : ℕ, (a.val \ (F : Set ℕ)).indicator φ.atom n := by
  classical
  let F' : Finset ℕ := F.filter (· ∈ a.val)
  have hpd_nat : (F' : Set ℕ).PairwiseDisjoint
      (fun n => ({natPt A n} : Set (OnePoint (Psi A)))) := by
    intro n _ m _ hnm
    change Disjoint ({natPt A n} : Set (OnePoint (Psi A))) {natPt A m}
    rw [disjoint_singleton]
    intro hEq
    exact hnm (Psi.inl_injective (OnePoint.coe_injective hEq))
  have hdisj : Disjoint (clopenAd a F) (⋃ n ∈ F', ({natPt A n} : Set (OnePoint (Psi A)))) := by
    rw [disjoint_left]
    rintro x ⟨z, hz, rfl⟩ hx2
    rcases mem_iUnion₂.mp hx2 with ⟨n, hnF', hEq⟩
    have hz' : z = Psi.inl n := OnePoint.coe_injective hEq
    subst hz'
    rcases hz with h | ⟨m, ⟨_, hmF⟩, hmn⟩
    · exact Psi.inl_ne_inr n a h
    · have hEqm : m = n := Psi.inl_injective hmn
      subst hEqm
      exact hmF (Finset.mem_filter.mp hnF').1
  have hunion : clopenAd a ∅ = clopenAd a F ∪ ⋃ n ∈ F', ({natPt A n} : Set (OnePoint (Psi A))) := by
    ext x
    constructor
    · rintro ⟨z, hz, rfl⟩
      rcases hz with rfl | ⟨n, ⟨hna, _⟩, rfl⟩
      · exact Or.inl ⟨Psi.inr a, mem_insert _ _, rfl⟩
      · by_cases hnF : n ∈ F
        · exact Or.inr (mem_iUnion₂.mpr ⟨n, Finset.mem_filter.mpr ⟨hnF, hna⟩, mem_singleton _⟩)
        · exact Or.inl ⟨Psi.inl n, Or.inr ⟨n, ⟨hna, hnF⟩, rfl⟩, rfl⟩
    · rintro (⟨z, hz, rfl⟩ | hx)
      · rcases hz with rfl | ⟨n, ⟨hna, _⟩, rfl⟩
        · exact ⟨Psi.inr a, mem_insert _ _, rfl⟩
        · exact ⟨Psi.inl n, Or.inr ⟨n, ⟨hna, by simp⟩, rfl⟩, rfl⟩
      · rcases mem_iUnion₂.mp hx with ⟨n, hnF', rfl⟩
        exact ⟨Psi.inl n, Or.inr ⟨n, ⟨(Finset.mem_filter.mp hnF').2, by simp⟩, rfl⟩, rfl⟩
  have hmu_split : φ.mu (clopenAd a ∅) (isClopen_clopenAd hA a ∅) =
      φ.mu (clopenAd a F) (isClopen_clopenAd hA a F) + ∑ n ∈ F', φ.atom n := by
    have h1 := φ.mu_union_of_disjoint (isClopen_clopenAd hA a F)
      (isClopen_finset_biUnion F' (fun n => isClopen_singleton_natPt n)) hdisj
    have h2 := φ.mu_biUnion_of_pairwiseDisjoint F' (fun n => isClopen_singleton_natPt n) hpd_nat
    rw [h2] at h1
    simpa only [mu, hunion, atom] using h1
  have hind_split : ∀ n : ℕ, a.val.indicator φ.atom n =
      (a.val \ (F : Set ℕ)).indicator φ.atom n + (F' : Set ℕ).indicator φ.atom n := by
    intro n
    by_cases hna : n ∈ a.val
    · by_cases hnF : n ∈ F
      · have hnF' : n ∈ F' := Finset.mem_filter.mpr ⟨hnF, hna⟩
        simp only [hna, indicator_of_mem, Set.mem_sdiff, SetLike.mem_coe, hnF, not_true_eq_false,
            and_false, not_false_eq_true, indicator_of_notMem, hnF', zero_add]
      · have hnF' : n ∉ F' := fun h => hnF (Finset.mem_filter.mp h).1
        simp only [hna, indicator_of_mem, Set.mem_sdiff, SetLike.mem_coe, hnF, not_false_eq_true,
            and_self, hnF', indicator_of_notMem, add_zero]
    · have hnF' : n ∉ F' := fun h => hna (Finset.mem_filter.mp h).2
      simp only [hna, not_false_eq_true, indicator_of_notMem, Set.mem_sdiff, SetLike.mem_coe,
          false_and, hnF', add_zero]
  have htsum_F' : ∑' n : ℕ, (F' : Set ℕ).indicator φ.atom n = ∑ n ∈ F', φ.atom n := by
    rw [tsum_eq_sum (s := F')]
    · refine Finset.sum_congr rfl fun n hn => Set.indicator_of_mem hn _
    · intro n hn
      exact Set.indicator_of_notMem hn _
  have htsum_split : ∑' n : ℕ, a.val.indicator φ.atom n =
      (∑' n : ℕ, (a.val \ (F : Set ℕ)).indicator φ.atom n) + ∑ n ∈ F', φ.atom n := by
    rw [tsum_congr hind_split,
      Summable.tsum_add (summable_indicator_atom φ _) (summable_indicator_atom φ _),
      htsum_F']
  unfold weight
  linarith

lemma exists_finset_tail_lt (φ : BoundedFunctional (OnePoint (Psi A))) {ε : ℝ} (hε : 0 < ε) :
    ∃ G : Finset ℕ, ∑' n : ℕ, ((G : Set ℕ)ᶜ).indicator (fun k => |φ.atom k|) n < ε := by
  have hs := summable_abs_atom φ
  have htend := hs.hasSum.tendsto_sum_nat
  rw [Metric.tendsto_atTop] at htend
  obtain ⟨N, hN⟩ := htend ε hε
  let G : Finset ℕ := Finset.range N
  refine ⟨G, ?_⟩
  have hdist := hN N le_rfl
  rw [Real.dist_eq] at hdist
  have hsplit : ∀ k : ℕ, |φ.atom k| =
      (G : Set ℕ).indicator (fun k => |φ.atom k|) k +
        ((G : Set ℕ)ᶜ).indicator (fun k => |φ.atom k|) k := by
    intro k
    by_cases hk : k ∈ G <;> simp [hk]
  have htsum_G : ∑' n : ℕ, (G : Set ℕ).indicator (fun k => |φ.atom k|) n = ∑ n ∈ G, |φ.atom n| := by
    rw [tsum_eq_sum (s := G)]
    · exact Finset.sum_congr rfl fun n hn => Set.indicator_of_mem hn _
    · intro n hn; exact Set.indicator_of_notMem hn _
  have hsum_eq : ∑' n : ℕ, |φ.atom n| =
      (∑ n ∈ G, |φ.atom n|) + ∑' n : ℕ, ((G : Set ℕ)ᶜ).indicator (fun k => |φ.atom k|) n := by
    rw [tsum_congr hsplit,
      Summable.tsum_add (summable_indicator_abs_atom φ _) (summable_indicator_abs_atom φ _),
      htsum_G]
  have hnonneg : 0 ≤ ∑' n : ℕ, ((G : Set ℕ)ᶜ).indicator (fun k => |φ.atom k|) n :=
    tsum_nonneg fun n => Set.indicator_nonneg (fun _ _ => abs_nonneg _) n
  have hdiff : ∑ n ∈ G, |φ.atom n| - ∑' n : ℕ, |φ.atom n| =
      -(∑' n : ℕ, ((G : Set ℕ)ᶜ).indicator (fun k => |φ.atom k|) n) := by linarith
  rw [hdiff, abs_neg, abs_of_nonneg hnonneg] at hdist
  exact hdist

lemma countable_support_weight (hA : CardinalCharacteristics.IsAlmostDisjointFamily A)
    (φ : BoundedFunctional (OnePoint (Psi A))) :
    {a : A | φ.weight hA a ≠ 0}.Countable := by
  classical
  have hsub : {a : A | φ.weight hA a ≠ 0} ⊆
      ⋃ m : ℕ, {a : A | (1 : ℝ) / ((m : ℝ) + 1) < |φ.weight hA a|} := by
    intro a ha
    have hpos : 0 < |φ.weight hA a| := abs_pos.mpr ha
    obtain ⟨m, hm⟩ := exists_nat_one_div_lt hpos
    exact mem_iUnion.mpr ⟨m, hm⟩
  refine (countable_iUnion fun m => ?_).mono hsub
  refine Set.Finite.countable ?_
  by_contra hinf
  set ε : ℝ := (1 : ℝ) / ((m : ℝ) + 1)
  have hε : 0 < ε := by positivity
  obtain ⟨M, _, hM⟩ := φ.bound
  obtain ⟨k, hk⟩ := exists_nat_gt (M / (ε / 2))
  have hk_mul : M < (k : ℝ) * (ε / 2) := (div_lt_iff₀ (by positivity)).mp hk
  obtain ⟨t, htsub, htcard⟩ := Set.Infinite.exists_subset_card_eq hinf k
  obtain ⟨G, hG⟩ := exists_finset_tail_lt φ (half_pos hε)
  let interFin : A → A → Finset ℕ := fun a b =>
    if h : a = b then ∅
    else (hA.2 a.val a.property b.val b.property (Subtype.coe_ne_coe.mpr h)).toFinset
  let F : A → Finset ℕ := fun a => G ∪ t.biUnion (interFin a)
  have hpd : (t : Set A).PairwiseDisjoint (fun a => clopenAd a (F a)) := by
    intro a hat b hbt hab
    change Disjoint (clopenAd a (F a)) (clopenAd b (F b))
    rw [disjoint_left]
    rintro x ⟨z, hz, rfl⟩ ⟨w, hw, hEq⟩
    have hzw : z = w := OnePoint.coe_injective hEq.symm
    subst hzw
    rcases hz with rfl | ⟨n, ⟨hna, hnFa⟩, rfl⟩
    · rcases hw with h | ⟨m', -, h⟩
      · exact hab (Psi.inr_injective h)
      · exact Psi.inl_ne_inr m' a h
    · rcases hw with h | ⟨m', ⟨hmb, _⟩, hmn⟩
      · exact Psi.inl_ne_inr n b h
      · have hEqm : m' = n := Psi.inl_injective hmn
        subst hEqm
        have hmem : m' ∈ interFin a b := by
          simp only [interFin, hab, ↓reduceDIte]
          exact (Set.Finite.mem_toFinset
            (hA.2 a.val a.property b.val b.property (Subtype.coe_ne_coe.mpr hab))).mpr ⟨hna, hmb⟩
        exact hnFa (Finset.mem_union_right _ (Finset.mem_biUnion.mpr ⟨b, hbt, hmem⟩))
  have hterm : ∀ a ∈ t, ε / 2 < |φ.mu (clopenAd a (F a)) (isClopen_clopenAd hA a (F a))| := by
    intro a hat
    have hwa : ε < |φ.weight hA a| := htsub hat
    have hmu := φ.mu_clopenAd_eq hA a (F a)
    have htail_le : |∑' n : ℕ, (a.val \ (F a : Set ℕ)).indicator φ.atom n| ≤
        ∑' n : ℕ, ((G : Set ℕ)ᶜ).indicator (fun n => |φ.atom n|) n := by
      calc |∑' n : ℕ, (a.val \ (F a : Set ℕ)).indicator φ.atom n|
          ≤ ∑' n : ℕ, |(a.val \ (F a : Set ℕ)).indicator φ.atom n| := by
            simpa only [Real.norm_eq_abs] using
              norm_tsum_le_tsum_norm (f := (a.val \ (F a : Set ℕ)).indicator φ.atom) (by
                refine (summable_indicator_abs_atom φ (a.val \ (F a : Set ℕ))).congr fun n => ?_
                by_cases hn : n ∈ a.val \ (F a : Set ℕ) <;> simp [hn])
        _ = ∑' n : ℕ, (a.val \ (F a : Set ℕ)).indicator (fun n => |φ.atom n|) n := by
            congr 1; funext n; by_cases hn : n ∈ a.val \ (F a : Set ℕ) <;> simp [hn]
        _ ≤ ∑' n : ℕ, ((G : Set ℕ)ᶜ).indicator (fun n => |φ.atom n|) n := by
            refine Summable.tsum_le_tsum (fun n => ?_)
              (summable_indicator_abs_atom φ _) (summable_indicator_abs_atom φ _)
            by_cases hn : n ∈ a.val \ (F a : Set ℕ)
            · have hnG : n ∉ (G : Set ℕ) := fun h => hn.2 (Finset.mem_union_left _ h)
              simp only [hn, indicator_of_mem, mem_compl_iff, hnG, not_false_eq_true, Std.le_refl]
            · simp only [Set.indicator_of_notMem hn]
              exact Set.indicator_nonneg (fun _ _ => abs_nonneg _) n
    have htail_lt : |∑' n : ℕ, (a.val \ (F a : Set ℕ)).indicator φ.atom n| < ε / 2 :=
      lt_of_le_of_lt htail_le hG
    have htri : |φ.weight hA a| ≤
        |φ.mu (clopenAd a (F a)) (isClopen_clopenAd hA a (F a))| +
          |∑' n : ℕ, (a.val \ (F a : Set ℕ)).indicator φ.atom n| := by
      have : φ.weight hA a =
          φ.mu (clopenAd a (F a)) (isClopen_clopenAd hA a (F a)) -
            ∑' n : ℕ, (a.val \ (F a : Set ℕ)).indicator φ.atom n := by linarith
      rw [this]
      exact abs_sub _ _
    linarith
  have hsum_le : ∑ a ∈ t, |φ.mu (clopenAd a (F a)) (isClopen_clopenAd hA a (F a))| ≤ M :=
    φ.sum_abs_mu_le hM t (fun a => isClopen_clopenAd hA a (F a)) hpd
  have hsum_gt : (k : ℝ) * (ε / 2) ≤
      ∑ a ∈ t, |φ.mu (clopenAd a (F a)) (isClopen_clopenAd hA a (F a))| := by
    calc (k : ℝ) * (ε / 2) = ∑ _a ∈ t, (ε / 2) := by rw [Finset.sum_const, htcard, nsmul_eq_mul]
      _ ≤ ∑ a ∈ t, |φ.mu (clopenAd a (F a)) (isClopen_clopenAd hA a (F a))| :=
        Finset.sum_le_sum fun a hat => le_of_lt (hterm a hat)
  linarith

lemma mu_eq_of_data_eq (hA : CardinalCharacteristics.IsAlmostDisjointFamily A)
    {φ₁ φ₂ : BoundedFunctional (OnePoint (Psi A))}
    (hatom : φ₁.atom = φ₂.atom)
    (hweight : φ₁.weight hA = φ₂.weight hA)
    (huniv : φ₁.mu univ isClopen_univ = φ₂.mu univ isClopen_univ)
    (U : Set (OnePoint (Psi A))) (hU : IsClopen U) :
    φ₁.mu U hU = φ₂.mu U hU := by
  have hnotMem : ∀ (V : Set (OnePoint (Psi A))) (hV : IsClopen V), ∞ ∉ V →
      φ₁.mu V hV = φ₂.mu V hV := by
    intro V hV hinf
    let V' : Set (Psi A) := ((↑) : Psi A → OnePoint (Psi A)) ⁻¹' V
    have hV'o : IsOpen V' := (OnePoint.isOpen_iff_of_notMem hinf).mp hV.2
    have hV'c : IsCompact V' := ((OnePoint.isClosed_iff_of_notMem hinf).mp hV.1).2
    obtain ⟨S, F, E, hpd_psi, hdisj_psi, hV'eq⟩ := compact_open_decomp hA hV'c hV'o
    have hVeq_img : V = ((↑) : Psi A → OnePoint (Psi A)) '' V' := by
      ext x
      cases x with
      | infty => simp only [hinf, mem_image, coe_ne_infty, and_false, exists_false]
      | coe y => simp only [mem_image, mem_preimage, some_eq_iff, exists_eq_right, V']
    have hVeq : V = (⋃ a ∈ S, clopenAd a (F a)) ∪
        (⋃ n ∈ E, ({natPt A n} : Set (OnePoint (Psi A)))) := by
      rw [hVeq_img, hV'eq, image_union, image_iUnion₂]
      congr 1
      ext x
      simp only [mem_image, SetLike.mem_coe, eq_comm, ↓existsAndEq, and_true, natPt, mem_iUnion,
          mem_singleton_iff, exists_prop]
    have hpd_ad : (S : Set A).PairwiseDisjoint (fun a => clopenAd a (F a)) := by
      intro a ha b hb hab
      exact (hpd_psi ha hb hab).image OnePoint.coe_injective.injOn (subset_univ _) (subset_univ _)
    have hpd_nat : (E : Set ℕ).PairwiseDisjoint
        (fun n => ({natPt A n} : Set (OnePoint (Psi A)))) := by
      intro n _ m _ hnm
      change Disjoint ({natPt A n} : Set (OnePoint (Psi A))) {natPt A m}
      rw [disjoint_singleton]
      intro hEq
      exact hnm (Psi.inl_injective (OnePoint.coe_injective hEq))
    have hdisj : Disjoint (⋃ a ∈ S, clopenAd a (F a))
        (⋃ n ∈ E, ({natPt A n} : Set (OnePoint (Psi A)))) := by
      have h1 : (⋃ a ∈ S, clopenAd a (F a)) =
          ((↑) : Psi A → OnePoint (Psi A)) '' (⋃ a ∈ S, basicAd a (F a)) := by
        rw [image_iUnion₂]; rfl
      have h2 : (⋃ n ∈ E, ({natPt A n} : Set (OnePoint (Psi A)))) =
          ((↑) : Psi A → OnePoint (Psi A)) '' (Psi.inl '' (E : Set ℕ)) := by
        ext x; simp only [natPt, mem_iUnion, mem_singleton_iff, exists_prop, mem_image,
            SetLike.mem_coe, eq_comm, ↓existsAndEq, and_true]
      rw [h1, h2]
      exact hdisj_psi.image OnePoint.coe_injective.injOn (subset_univ _) (subset_univ _)
    have hformula : ∀ φ : BoundedFunctional (OnePoint (Psi A)),
        φ.mu V hV =
          (∑ a ∈ S, (φ.weight hA a + ∑' n : ℕ, (a.val \ (F a : Set ℕ)).indicator φ.atom n)) +
          ∑ n ∈ E, φ.atom n := by
      intro φ
      have h1 := φ.mu_union_of_disjoint
        (isClopen_finset_biUnion S (fun a => isClopen_clopenAd hA a (F a)))
        (isClopen_finset_biUnion E (fun n => isClopen_singleton_natPt n)) hdisj
      have h2 := φ.mu_biUnion_of_pairwiseDisjoint S (fun a => isClopen_clopenAd hA a (F a)) hpd_ad
      have h3 := φ.mu_biUnion_of_pairwiseDisjoint E (fun n => isClopen_singleton_natPt n) hpd_nat
      rw [h2, h3] at h1
      have hVmu : φ.mu V hV =
          (∑ a ∈ S, φ.mu (clopenAd a (F a)) (isClopen_clopenAd hA a (F a))) +
            ∑ n ∈ E, φ.atom n := by
        simpa only [mu, hVeq, iUnion_coe_set, atom] using h1
      rw [hVmu]
      congr 1
      exact Finset.sum_congr rfl fun a _ => φ.mu_clopenAd_eq hA a (F a)
    rw [hformula φ₁, hformula φ₂, hatom, hweight]
  by_cases hinf : ∞ ∈ U
  · have hcompl : φ₁.mu Uᶜ hU.compl = φ₂.mu Uᶜ hU.compl :=
      hnotMem Uᶜ hU.compl (by simp only [mem_compl_iff, hinf, not_true_eq_false, not_false_eq_true])
    have h1 := φ₁.mu_compl hU
    have h2 := φ₂.mu_compl hU
    linarith
  · exact hnotMem U hU hinf

lemma eq_of_mu_eq (hA : CardinalCharacteristics.IsAlmostDisjointFamily A)
    {φ₁ φ₂ : BoundedFunctional (OnePoint (Psi A))}
    (hmu : ∀ (U : Set (OnePoint (Psi A))) (hU : IsClopen U), φ₁.mu U hU = φ₂.mu U hU) :
    φ₁ = φ₂ := by
  classical
  ext f
  obtain ⟨M₁, hM₁0, hM₁⟩ := φ₁.bound
  obtain ⟨M₂, hM₂0, hM₂⟩ := φ₂.bound
  suffices hdiff : ∀ ε : ℝ, 0 < ε → |φ₁.toFun f - φ₂.toFun f| ≤ (M₁ + M₂) * ε by
    by_contra hne
    have hpos : 0 < |φ₁.toFun f - φ₂.toFun f| := abs_pos.mpr (sub_ne_zero.mpr hne)
    set C : ℝ := M₁ + M₂ + 1
    have hC : 0 < C := by linarith
    have hle := hdiff (|φ₁.toFun f - φ₂.toFun f| / (2 * C)) (by positivity)
    have hlt : (M₁ + M₂) * (|φ₁.toFun f - φ₂.toFun f| / (2 * C)) < |φ₁.toFun f - φ₂.toFun f| := by
      have h1 : M₁ + M₂ < 2 * C := by linarith
      have h2 : (M₁ + M₂) / (2 * C) < 1 := (div_lt_one (by positivity)).mpr h1
      calc (M₁ + M₂) * (|φ₁.toFun f - φ₂.toFun f| / (2 * C))
          = ((M₁ + M₂) / (2 * C)) * |φ₁.toFun f - φ₂.toFun f| := by ring
        _ < 1 * |φ₁.toFun f - φ₂.toFun f| := mul_lt_mul_of_pos_right h2 hpos
        _ = |φ₁.toFun f - φ₂.toFun f| := one_mul _
    linarith
  intro ε hε
  have hnbhd : ∀ x : OnePoint (Psi A), ∃ W : Set (OnePoint (Psi A)),
      IsClopen W ∧ x ∈ W ∧ ∀ y ∈ W, |f y - f x| < ε := by
    intro x
    let U : Set (OnePoint (Psi A)) := {y | |f y - f x| < ε}
    have hUo : IsOpen U := by
      have hcont : Continuous (fun y : OnePoint (Psi A) => |f y - f x|) :=
        (f.continuous.sub continuous_const).abs
      exact isOpen_Iio.preimage hcont
    have hxU : x ∈ U := by simp only [mem_ofPred_eq, sub_self, abs_zero, hε, U]
    exact exists_clopen_subset_of_mem_open hA hxU hUo
  choose W hWcl hxW hWosc using hnbhd
  obtain ⟨s, hs⟩ := isCompact_univ.elim_finite_subcover W (fun x => (hWcl x).2)
    (fun x _ => mem_iUnion.mpr ⟨x, hxW x⟩)
  let m : ℕ := s.card
  let e : Fin m ≃ s := (s.equivFin).symm
  let p : Fin m → OnePoint (Psi A) := fun i => (e i).val
  let D : Fin m → Set (OnePoint (Psi A)) := fun i =>
    W (p i) \ ⋃ j ∈ Finset.univ.filter (· < i), W (p j)
  have hDcl : ∀ i : Fin m, IsClopen (D i) := fun i =>
    (hWcl (p i)).diff (isClopen_finset_biUnion _ fun j => hWcl (p j))
  have hDpd : (univ : Set (Fin m)).PairwiseDisjoint D := by
    intro i _ j _ hij
    change Disjoint (D i) (D j)
    rw [disjoint_left]
    intro y hyi hyj
    rcases lt_or_gt_of_ne hij with hlt | hgt
    · exact hyj.2 (mem_iUnion₂.mpr ⟨i, Finset.mem_filter.mpr ⟨Finset.mem_univ _, hlt⟩, hyi.1⟩)
    · exact hyi.2 (mem_iUnion₂.mpr ⟨j, Finset.mem_filter.mpr ⟨Finset.mem_univ _, hgt⟩, hyj.1⟩)
  have hDcov : ∀ y : OnePoint (Psi A), ∃ i : Fin m, y ∈ D i := by
    intro y
    have hmem : y ∈ ⋃ x ∈ s, W x := hs (mem_univ y)
    rcases mem_iUnion₂.mp hmem with ⟨x, hxs, hyx⟩
    let S : Finset (Fin m) := Finset.univ.filter (fun i => y ∈ W (p i))
    have hSne : S.Nonempty := ⟨e.symm ⟨x, hxs⟩,
      Finset.mem_filter.mpr ⟨Finset.mem_univ _, by simpa [p] using hyx⟩⟩
    let i₀ : Fin m := S.min' hSne
    have hi₀S : i₀ ∈ S := Finset.min'_mem S hSne
    refine ⟨i₀, (Finset.mem_filter.mp hi₀S).2, ?_⟩
    intro hPrev
    rcases mem_iUnion₂.mp hPrev with ⟨j, hj, hyj⟩
    have hjlt : j < i₀ := (Finset.mem_filter.mp hj).2
    have hjS : j ∈ S := Finset.mem_filter.mpr ⟨Finset.mem_univ _, hyj⟩
    have hle : i₀ ≤ j := Finset.min'_le S j hjS
    exact not_lt_of_ge hle hjlt
  let g : C(OnePoint (Psi A), ℝ) := ∑ i : Fin m, (f (p i)) • clopenInd (D i) (hDcl i)
  have hfg : ∀ y : OnePoint (Psi A), |f y - g y| ≤ ε := by
    intro y
    obtain ⟨i₀, hyi₀⟩ := hDcov y
    have hgy : g y = f (p i₀) := by
      simp only [g, ContinuousMap.coe_sum, ContinuousMap.coe_smul, Finset.sum_apply,
        Pi.smul_apply, smul_eq_mul, clopenInd_apply]
      rw [Finset.sum_eq_single i₀]
      · rw [Set.indicator_of_mem hyi₀, mul_one]
      · intro j _ hji₀
        have hyj : y ∉ D j := disjoint_left.mp (hDpd (mem_univ i₀) (mem_univ j) hji₀.symm) hyi₀
        rw [Set.indicator_of_notMem hyj, mul_zero]
      · intro h; exact (h (Finset.mem_univ _)).elim
    rw [hgy]
    exact le_of_lt (hWosc (p i₀) y hyi₀.1)
  have hge : φ₁.toFun g = φ₂.toFun g := by
    simp only [g, BoundedFunctional.map_finset_sum, BoundedFunctional.map_smul']
    refine Finset.sum_congr rfl fun i _ => ?_
    congr 1
    exact hmu (D i) (hDcl i)
  have h1 : |φ₁.toFun (f - g)| ≤ M₁ * ε :=
    hM₁ (f - g) ε (le_of_lt hε) (fun y => by simpa only [ContinuousMap.sub_apply] using hfg y)
  have h2 : |φ₂.toFun (f - g)| ≤ M₂ * ε :=
    hM₂ (f - g) ε (le_of_lt hε) (fun y => by simpa only [ContinuousMap.sub_apply] using hfg y)
  have heq : φ₁.toFun f - φ₂.toFun f = φ₁.toFun (f - g) - φ₂.toFun (f - g) := by
    rw [φ₁.map_sub, φ₂.map_sub, hge]
    ring
  rw [heq]
  calc |φ₁.toFun (f - g) - φ₂.toFun (f - g)|
      ≤ |φ₁.toFun (f - g)| + |φ₂.toFun (f - g)| := abs_sub _ _
    _ ≤ M₁ * ε + M₂ * ε := add_le_add h1 h2
    _ = (M₁ + M₂) * ε := by ring

/-- Cardinality bound: for an AD family `A` of size `𝔠`, there are at most `𝔠` bounded linear
functionals on `C(OnePoint (Psi A), ℝ)`. -/
lemma mk_boundedFunctional_le_continuum
    (hA : CardinalCharacteristics.IsAlmostDisjointFamily A) (hAcard : #A = 𝔠) :
    #(BoundedFunctional (OnePoint (Psi A))) ≤ 𝔠 := by
  classical
  let SuppType := {g : A → ℝ // {a : A | g a ≠ 0}.Countable}
  have hex_surj : ∀ (g : SuppType), {a : A | g.val a ≠ 0}.Nonempty →
      ∃ e : ℕ → {a : A // g.val a ≠ 0}, Function.Surjective e := by
    intro g hne
    have _ : Countable {a : A // g.val a ≠ 0} := g.property.to_subtype
    have _ : Nonempty {a : A // g.val a ≠ 0} := hne.to_subtype
    exact exists_surjective_nat _
  let encSupp : SuppType → (ℕ → Option (A × ℝ)) := fun g =>
    if hne : {a : A | g.val a ≠ 0}.Nonempty then
      let e := Classical.choose (hex_surj g hne)
      fun n => Option.some ((e n).val, g.val (e n).val)
    else
      fun _ => Option.none
  have henc_mem : ∀ (g : SuppType) (a : A) (r : ℝ),
      (∃ n : ℕ, encSupp g n = Option.some (a, r)) ↔ (g.val a ≠ 0 ∧ g.val a = r) := by
    intro g a r
    dsimp only [encSupp]
    split_ifs with hne
    · have hsurj := Classical.choose_spec (hex_surj g hne)
      constructor
      · rintro ⟨n, hn⟩
        have hpair := Option.some.inj hn
        have ha : (Classical.choose (hex_surj g hne) n).val = a := congrArg Prod.fst hpair
        have hr : g.val (Classical.choose (hex_surj g hne) n).val = r := congrArg Prod.snd hpair
        have hne0 := (Classical.choose (hex_surj g hne) n).property
        rw [ha] at hne0 hr
        exact ⟨hne0, hr⟩
      · rintro ⟨hne0, hr⟩
        obtain ⟨n, hn⟩ := hsurj ⟨a, hne0⟩
        refine ⟨n, ?_⟩
        dsimp only
        rw [hn, hr]
    · constructor
      · rintro ⟨_, hn⟩; exact hn.elim
      · rintro ⟨hne0, _⟩; exact (hne ⟨a, hne0⟩).elim
  have henc_inj : Function.Injective encSupp := by
    intro g₁ g₂ hEq
    apply Subtype.ext
    funext a
    by_cases h1 : g₁.val a = 0
    · by_cases h2 : g₂.val a = 0
      · rw [h1, h2]
      · have hmem2 : ∃ n, encSupp g₂ n = Option.some (a, g₂.val a) :=
          (henc_mem g₂ a (g₂.val a)).mpr ⟨h2, rfl⟩
        rw [← hEq] at hmem2
        exact (((henc_mem g₁ a (g₂.val a)).mp hmem2).1 h1).elim
    · have hmem1 : ∃ n, encSupp g₁ n = Option.some (a, g₁.val a) :=
        (henc_mem g₁ a (g₁.val a)).mpr ⟨h1, rfl⟩
      rw [hEq] at hmem1
      exact ((henc_mem g₂ a (g₁.val a)).mp hmem1).2.symm
  let Φ : BoundedFunctional (OnePoint (Psi A)) → (ℕ → ℝ) × (ℕ → Option (A × ℝ)) × ℝ :=
    fun φ => (φ.atom, encSupp ⟨φ.weight hA, φ.countable_support_weight hA⟩, φ.mu univ isClopen_univ)
  have hΦ_inj : Function.Injective Φ := by
    intro φ₁ φ₂ hEq
    have hatom : φ₁.atom = φ₂.atom := congrArg Prod.fst hEq
    have hrest := congrArg Prod.snd hEq
    have hsupp : encSupp ⟨φ₁.weight hA, φ₁.countable_support_weight hA⟩ =
        encSupp ⟨φ₂.weight hA, φ₂.countable_support_weight hA⟩ := congrArg Prod.fst hrest
    have hweight : φ₁.weight hA = φ₂.weight hA :=
      congrArg Subtype.val (henc_inj hsupp)
    have huniv : φ₁.mu univ isClopen_univ = φ₂.mu univ isClopen_univ := congrArg Prod.snd hrest
    exact eq_of_mu_eq hA (mu_eq_of_data_eq hA hatom hweight huniv)
  have hle : #(BoundedFunctional (OnePoint (Psi A))) ≤
      #((ℕ → ℝ) × (ℕ → Option (A × ℝ)) × ℝ) := Cardinal.mk_le_of_injective hΦ_inj
  have hR : #ℝ = 𝔠 := Cardinal.mk_real
  have hAR : #(A × ℝ) = 𝔠 := by
    rw [Cardinal.mk_prod, Cardinal.lift_id, Cardinal.lift_id, hAcard, hR,
      Cardinal.continuum_mul_self]
  have hOpt : #(Option (A × ℝ)) = 𝔠 := by
    rw [Cardinal.mk_option, hAR, Cardinal.add_one_eq Cardinal.aleph0_le_continuum]
  have hSeqOpt : #(ℕ → Option (A × ℝ)) = 𝔠 := by
    rw [Cardinal.mk_pi, Cardinal.prod_const, Cardinal.lift_id, Cardinal.lift_id,
      hOpt, Cardinal.mk_nat, Cardinal.continuum_power_aleph0]
  have hSeqR : #(ℕ → ℝ) = 𝔠 := by
    rw [Cardinal.mk_pi, Cardinal.prod_const, Cardinal.lift_id, Cardinal.lift_id,
      hR, Cardinal.mk_nat, Cardinal.continuum_power_aleph0]
  calc #(BoundedFunctional (OnePoint (Psi A)))
      ≤ #((ℕ → ℝ) × (ℕ → Option (A × ℝ)) × ℝ) := hle
    _ = #(ℕ → ℝ) * (#(ℕ → Option (A × ℝ)) * #ℝ) := by
        simp only [Cardinal.mk_prod, Cardinal.lift_id]
    _ = 𝔠 * (𝔠 * 𝔠) := by rw [hSeqR, hSeqOpt, hR]
    _ = 𝔠 := by rw [Cardinal.continuum_mul_self, Cardinal.continuum_mul_self]

end OnPsi

end BoundedFunctional

/-! ### Section 5: Main theorem -/

/-- Verified resolution of TBE-OP-1724: in ZFC there exist two almost disjoint families `𝒜` and
`𝒜'` on `ℕ` of equal cardinality (`𝔠`) whose Mrówka--Isbell compactifications have non-isomorphic
Banach spaces `C(F(𝒜), ℝ)` and `C(F(𝒜'), ℝ)`. -/
public theorem proved : KoszmiderZfcEqualCardAdNonisomorphicCf := by
  classical
  obtain ⟨A₀, hMAD, hA₀card⟩ := exists_mad_family_card_continuum
  have hA₀ : CardinalCharacteristics.IsAlmostDisjointFamily A₀ := hMAD.2.1
  have hsum : #(A₀ ⊕ A₀) = #A₀ := by
    simp only [Cardinal.mk_sum, Cardinal.lift_id, hA₀card, Cardinal.continuum_add_self]
  obtain ⟨e⟩ := Cardinal.eq.mp hsum
  let A₁ : Set (Set ℕ) := {B | ∃ x : A₀, (e (Sum.inl x)).val = B}
  let A₂ : Set (Set ℕ) := {B | ∃ x : A₀, (e (Sum.inr x)).val = B}
  have hA₁sub : A₁ ⊆ A₀ := by rintro _ ⟨x, rfl⟩; exact (e (Sum.inl x)).property
  have hA₂sub : A₂ ⊆ A₀ := by rintro _ ⟨x, rfl⟩; exact (e (Sum.inr x)).property
  have hdisj12 : Disjoint A₁ A₂ := by
    rw [disjoint_left]
    rintro _ ⟨x, rfl⟩ ⟨y, hy⟩
    have hEq := e.injective (Subtype.ext hy)
    exact Sum.inr_ne_inl hEq
  have hA₁card : #A₁ = 𝔠 := by
    have hinj : Function.Injective (fun x : A₀ => (e (Sum.inl x)).val) :=
      fun x y h => Sum.inl.inj (e.injective (Subtype.ext h))
    have hrange : range (fun x : A₀ => (e (Sum.inl x)).val) = A₁ := rfl
    have hmk := Cardinal.mk_range_eq_of_injective hinj
    rw [Cardinal.lift_id, Cardinal.lift_id] at hmk
    rw [← hrange, hmk, hA₀card]
  have hA₂card : #A₂ = 𝔠 := by
    have hinj : Function.Injective (fun x : A₀ => (e (Sum.inr x)).val) :=
      fun x y h => Sum.inr.inj (e.injective (Subtype.ext h))
    have hrange : range (fun x : A₀ => (e (Sum.inr x)).val) = A₂ := rfl
    have hmk := Cardinal.mk_range_eq_of_injective hinj
    rw [Cardinal.lift_id, Cardinal.lift_id] at hmk
    rw [← hrange, hmk, hA₀card]
  let fam : Set A₂ → Set (Set ℕ) := fun S => A₁ ∪ (Subtype.val '' S)
  have hfam_sub : ∀ S : Set A₂, fam S ⊆ A₀ := fun S =>
    union_subset hA₁sub (by rintro _ ⟨a, _, rfl⟩; exact hA₂sub a.property)
  have hfam_ad : ∀ S : Set A₂, CardinalCharacteristics.IsAlmostDisjointFamily (fam S) := fun S =>
    ⟨fun x hx => hA₀.1 x (hfam_sub S hx),
     fun x hx y hy hne => hA₀.2 x (hfam_sub S hx) y (hfam_sub S hy) hne⟩
  have hfam_card : ∀ S : Set A₂, #(fam S) = 𝔠 := fun S => by
    apply le_antisymm
    · exact (Cardinal.mk_le_mk_of_subset (hfam_sub S)).trans_eq hA₀card
    · rw [← hA₁card]
      exact Cardinal.mk_le_mk_of_subset subset_union_left
  have hfam_inf : ∀ S : Set A₂, (fam S).Infinite := fun S => by
    have : Infinite (fam S) :=
      Cardinal.infinite_iff.mpr (by rw [hfam_card S]; exact Cardinal.aleph0_le_continuum)
    exact Set.infinite_coe_iff.mp this
  have hfam_inj : Function.Injective fam := by
    intro S₁ S₂ hEq
    ext a
    constructor
    · intro ha₁
      have hmem : a.val ∈ fam S₂ := hEq ▸ Or.inr ⟨a, ha₁, rfl⟩
      rcases hmem with h1 | ⟨b, hb₂, hba⟩
      · exact (disjoint_left.mp hdisj12 h1 a.property).elim
      · exact Subtype.ext hba ▸ hb₂
    · intro ha₂
      have hmem : a.val ∈ fam S₁ := hEq.symm ▸ Or.inr ⟨a, ha₂, rfl⟩
      rcases hmem with h1 | ⟨b, hb₁, hba⟩
      · exact (disjoint_left.mp hdisj12 h1 a.property).elim
      · exact Subtype.ext hba ▸ hb₁
  by_contra hnot
  have hiso : ∀ S : Set A₂, AreBanachIsomorphicCK (OnePoint (Psi A₀)) (OnePoint (Psi (fam S))) := by
    intro S
    by_contra hnoiso
    exact hnot ⟨A₀, fam S, OnePoint (Psi A₀), OnePoint (Psi (fam S)),
      inferInstance, inferInstance, ∞, ∞,
      hA₀, hfam_ad S, hA₀card.trans (hfam_card S).symm,
      inferInstance, t2Space_onePoint_psi hA₀,
      inferInstance, t2Space_onePoint_psi (hfam_ad S),
      nonempty_homeomorph_onePoint_psi A₀, nonempty_homeomorph_onePoint_psi (fam S),
      hnoiso⟩
  choose T U hT hU hUT hTU using hiso
  let seqMap : Set A₂ → (ℕ → BoundedFunctional (OnePoint (Psi A₀))) := fun S n =>
    { toFun := fun f => T S f (natPt (fam S) n)
      map_add := fun f g => (hT S).1 f g (natPt (fam S) n)
      map_smul := fun c f => (hT S).2.1 c f (natPt (fam S) n)
      bound := by
        obtain ⟨M, hM0, hM⟩ := (hT S).2.2
        exact ⟨M, hM0, fun f r hr hfr => hM f r hr hfr (natPt (fam S) n)⟩ }
  have hseq_inj : Function.Injective seqMap := by
    intro S₁ S₂ hEq
    by_contra hne
    have hfam_ne : fam S₁ ≠ fam S₂ := fun h => hne (hfam_inj h)
    have hrange_eq : ∀ S : Set A₂,
        range (fun f : C(OnePoint (Psi A₀), ℝ) => fun n => (seqMap S n).toFun f) =
          range (restrictNat (fam S)) := by
      intro S
      ext v
      constructor
      · rintro ⟨f, rfl⟩
        exact ⟨T S f, rfl⟩
      · rintro ⟨g, rfl⟩
        refine ⟨U S g, ?_⟩
        funext n
        change T S (U S g) (natPt (fam S) n) = g (natPt (fam S) n)
        rw [hTU S g]
    have hR_eq : range (restrictNat (fam S₁)) = range (restrictNat (fam S₂)) := by
      rw [← hrange_eq S₁, ← hrange_eq S₂, hEq]
    have hdiff : (∃ B ∈ fam S₁, B ∉ fam S₂) ∨ (∃ B ∈ fam S₂, B ∉ fam S₁) := by
      by_contra h
      push Not at h
      exact hfam_ne (Subset.antisymm h.1 h.2)
    rcases hdiff with ⟨B, hB1, hB2⟩ | ⟨B, hB2, hB1⟩
    · have h1 := indicator_mem_range_restrictNat (hfam_ad S₁) hB1
      rw [hR_eq] at h1
      exact indicator_notMem_range_restrictNat hA₀ (hfam_sub S₂) (hfam_inf S₂)
        (hfam_sub S₁ hB1) hB2 h1
    · have h2 := indicator_mem_range_restrictNat (hfam_ad S₂) hB2
      rw [← hR_eq] at h2
      exact indicator_notMem_range_restrictNat hA₀ (hfam_sub S₁) (hfam_inf S₁)
        (hfam_sub S₂ hB2) hB1 h2
  have hcard_dom : #(Set A₂) = (2 : Cardinal.{0}) ^ 𝔠 := by
    rw [Cardinal.mk_set, hA₂card]
  have hcard_cod : #(ℕ → BoundedFunctional (OnePoint (Psi A₀))) ≤ 𝔠 := by
    rw [Cardinal.mk_pi, Cardinal.prod_const, Cardinal.lift_id, Cardinal.lift_id, Cardinal.mk_nat]
    calc (#(BoundedFunctional (OnePoint (Psi A₀)))) ^ ℵ₀
        ≤ 𝔠 ^ ℵ₀ := Cardinal.power_le_power_right
          (BoundedFunctional.mk_boundedFunctional_le_continuum hA₀ hA₀card)
      _ = 𝔠 := Cardinal.continuum_power_aleph0
  have hle : (2 : Cardinal.{0}) ^ 𝔠 ≤ 𝔠 := by
    rw [← hcard_dom]
    exact (Cardinal.mk_le_of_injective hseq_inj).trans hcard_cod
  exact not_lt_of_ge hle (Cardinal.cantor 𝔠)

end TopologyByExample.OpenProblems.Solutions.TbeOp1724

end _Consolidated_002

-- Source: TbeOp4281.lean
section _Consolidated_003

/-!
# A complete totally `d`-disconnected space with no proximal selector

Problem TBE-OP-4281 (C. Costantini and V. Gutev, Question 1 of *Recognizing special metrics by
topological properties of the "metric"-proximal hyperspace*, Tsukuba J. Math. 26 (2002), in the
case without strong zero-dimensionality) asks whether `ℱ(X)` has a `τ_{Δ(d)}`-continuous
selection whenever `X` is completely metrizable and `(X, d)` is totally `d`-disconnected. It does
not always. Consider the convergent real sequences whose `n`-th term belongs to the lattice
`(n+1)⁻¹ ℤ`, with the supremum metric; this is a closed subgroup of `C(ℕ∞, ℝ)`, hence complete.
Two distinct points differ in some coordinate `n`, and the set where that coordinate takes a
given value has distance at least `1 / (n + 1)` from its complement. Limit evaluation maps the
space onto `ℝ`; its fibers move continuously (even in the Hausdorff metric) with the limit, so a
proximal selection would give a continuous section `ℝ → X`, whose two values at `0` and `1` a
`d`-clopen set would separate, contradicting connectedness of `ℝ`.

The strongly zero-dimensional case of the question (TBE-OP-4282) is not addressed here.

The construction and proof were written by an AI model (OpenAI's Codex, GPT-6.2 Astra) and
checked by Claude agents and by Lean.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

public section

noncomputable section

open Set Filter Topology TopologicalSpace
open scoped OnePoint
open TopologyByExample.OpenProblems.RecentProgress3Part2

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4281

private abbrev Seq := C(OnePoint ℕ, ℝ)

private def scale (n : ℕ) : ℝ := n + 1

private theorem scale_pos (n : ℕ) : 0 < scale n := by unfold scale; positivity

private def grid : AddSubgroup Seq where
  carrier := {f | ∀ n : ℕ, scale n * f n ∈ range ((↑) : ℤ → ℝ)}
  zero_mem' n := ⟨0, by simp only [Int.cast_zero, ContinuousMap.zero_apply, mul_zero]⟩
  add_mem' {f g} hf hg n := by
    obtain ⟨k, hk⟩ := hf n
    obtain ⟨l, hl⟩ := hg n
    exact ⟨k + l, by simp only [Int.cast_add, hk, hl, ContinuousMap.add_apply, mul_add]⟩
  neg_mem' {f} hf n := by
    obtain ⟨k, hk⟩ := hf n
    exact ⟨-k, by simp only [Int.cast_neg, hk, ContinuousMap.neg_apply, mul_neg]⟩

private abbrev X := ↥grid

private theorem closed_grid : IsClosed (grid : Set Seq) := by
  change IsClosed {f : Seq | ∀ n : ℕ, scale n * f n ∈ range ((↑) : ℤ → ℝ)}
  simp only [ofPred_forall]
  exact isClosed_iInter fun n ↦ Real.isClosed_range_intCast.preimage
    (continuous_const.mul (continuous_eval_const (n : OnePoint ℕ)))

private def value (x : X) : ℝ := x.val ∞

private theorem continuous_value : Continuous value :=
  (continuous_eval_const (∞ : OnePoint ℕ)).comp continuous_subtypeVal

private theorem exists_coord_ne {x y : X} (hne : x ≠ y) : ∃ n : ℕ, x.val n ≠ y.val n := by
  by_contra! h
  apply hne
  apply Subtype.ext
  apply ContinuousMap.ext
  exact congr_fun (OnePoint.denseRange_coe.equalizer x.val.continuous y.val.continuous (funext h))

private theorem coord_gap (x y : X) (n : ℕ) (h : x.val n ≠ y.val n) :
    1 / scale n ≤ dist x y := by
  obtain ⟨i, hi⟩ := x.property n
  obtain ⟨j, hj⟩ := y.property n
  have hij : i ≠ j := by
    intro e
    apply h
    exact mul_left_cancel₀ (scale_pos n).ne' (hi.symm.trans (e ▸ hj))
  have habs : (1 : ℤ) ≤ |i - j| := by
    have := abs_pos.mpr (sub_ne_zero.mpr hij)
    omega
  have hreal : (1 : ℝ) ≤ |(i : ℝ) - (j : ℝ)| := by exact_mod_cast habs
  rw [hi, hj, ← mul_sub, abs_mul, abs_of_pos (scale_pos n)] at hreal
  exact ((div_le_iff₀ (scale_pos n)).mpr (by simpa only [Real.dist_eq, mul_comm] using hreal)).trans
    (ContinuousMap.dist_apply_le_dist (n : OnePoint ℕ) (f := x.val) (g := y.val))

private theorem separated : IsTotallyDDisconnected X := by
  intro x y hxy
  obtain ⟨n, hn⟩ := exists_coord_ne hxy
  let A := {z : X | z.val n = x.val n}
  refine ⟨A, ⟨1 / scale n, one_div_pos.mpr (scale_pos n), ?_⟩, rfl, Ne.symm hn⟩
  intro a ha b hb
  exact coord_gap a b n (fun e ↦ hb (e.symm.trans ha))

private def approx (t : ℝ) (n : ℕ) : ℝ := ⌊scale n * t⌋₊ / scale n

private theorem approx_bounds {t : ℝ} (ht : 0 ≤ t) (n : ℕ) :
    0 ≤ approx t n ∧ approx t n ≤ t ∧ t - 1 / scale n ≤ approx t n := by
  have hp := scale_pos n
  refine ⟨div_nonneg (Nat.cast_nonneg _) hp.le, (div_le_iff₀ hp).mpr ?_,
    (le_div_iff₀ hp).mpr ?_⟩
  · simpa only [mul_comm t] using Nat.floor_le (mul_nonneg hp.le ht)
  · have h := Nat.lt_floor_add_one (scale n * t)
    rw [sub_mul, div_mul_cancel₀ _ hp.ne']
    linarith [mul_comm t (scale n)]

private theorem approx_tendsto {t : ℝ} (ht : 0 ≤ t) : Tendsto (approx t) atTop (𝓝 t) := by
  have hlo : Tendsto (fun n ↦ t - 1 / scale n) atTop (𝓝 t) := by
    simpa [scale] using (tendsto_const_nhds (x := t)).sub
      (tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ))
  exact tendsto_of_tendsto_of_tendsto_of_le_of_le hlo tendsto_const_nhds
    (fun n ↦ (approx_bounds ht n).2.2) (fun n ↦ (approx_bounds ht n).2.1)

private theorem nonneg_lift {t : ℝ} (ht : 0 ≤ t) : ∃ x : X, value x = t ∧ ‖x.val‖ ≤ t := by
  let f := OnePoint.continuousMapMkNat (approx t) t (approx_tendsto ht)
  have hf : f ∈ grid := by
    intro n
    refine ⟨Int.ofNat ⌊scale n * t⌋₊, ?_⟩
    change _ = scale n * approx t n
    rw [approx, mul_comm (scale n) (_ / _), div_mul_cancel₀ _ (scale_pos n).ne']
    simp only [Int.ofNat_eq_natCast, Int.cast_natCast]
  refine ⟨⟨f, hf⟩, rfl, (ContinuousMap.norm_le _ ht).mpr ?_⟩
  intro p
  induction p using OnePoint.rec with
  | infty => exact (abs_of_nonneg ht).le
  | coe n =>
    change |approx t n| ≤ t
    rw [abs_of_nonneg (approx_bounds ht n).1]
    exact (approx_bounds ht n).2.1

private theorem exists_lift (t : ℝ) : ∃ x : X, value x = t ∧ ‖x.val‖ ≤ |t| := by
  rcases le_or_gt 0 t with ht | ht
  · simpa only [abs_of_nonneg ht] using nonneg_lift ht
  · obtain ⟨x, hx, hn⟩ := nonneg_lift (neg_nonneg.mpr ht.le)
    refine ⟨-x, ?_, ?_⟩
    · change -value x = t
      rw [hx, neg_neg]
    · simpa only [AddSubgroup.coe_neg, norm_neg, abs_of_neg ht] using hn

private def fiber (t : ℝ) : VietorisHyperspace X :=
  ⟨{x | value x = t}, isClosed_eq continuous_value continuous_const,
    (exists_lift t).imp fun _ h ↦ h.1⟩

private theorem move {s : ℝ} (x : X) (hx : x ∈ (fiber s).val) (t : ℝ) :
    ∃ y ∈ (fiber t).val, dist y x ≤ dist t s := by
  obtain ⟨z, hz, hn⟩ := exists_lift (t - s)
  refine ⟨z + x, ?_, ?_⟩
  · change value z + value x = t
    change value x = s at hx
    rw [hz, hx, sub_add_cancel]
  · change dist (z.val + x.val) x.val ≤ _
    simpa only [dist_add_self_left, Real.dist_eq] using hn

private theorem continuous_fiber :
    @Continuous ℝ (VietorisHyperspace X) _ (proximalHyperTopology X) fiber := by
  apply continuous_generateFrom_iff.mpr
  rintro _ (⟨U, hU, rfl⟩ | ⟨U, _, rfl⟩)
  · apply Metric.isOpen_iff.mpr
    rintro s ⟨x, hx, hxU⟩
    obtain ⟨ε, he, hball⟩ := Metric.isOpen_iff.mp hU x hxU
    refine ⟨ε, he, fun t ht ↦ ?_⟩
    obtain ⟨y, hy, hd⟩ := move x hx t
    exact ⟨y, hy, hball (hd.trans_lt ht)⟩
  · apply Metric.isOpen_iff.mpr
    rintro s ⟨ε, he, hs⟩
    refine ⟨ε / 2, half_pos he, fun t ht ↦ ⟨ε / 2, half_pos he, ?_⟩⟩
    intro y hy b hb
    obtain ⟨x, hx, hd⟩ := move y hy s
    have h := hs x hx b hb
    have htri := dist_triangle x y b
    rw [dist_comm s t] at hd
    change dist t s < ε / 2 at ht
    linarith

private theorem clopen_of_gap {A : Set X} (h : IsMetricDClopen A) : IsClopen A := by
  obtain ⟨r, hr, h⟩ := h
  constructor
  · apply isOpen_compl_iff.mp (Metric.isOpen_iff.mpr ?_)
    exact fun x hx ↦ ⟨r, hr, fun y hy hyA ↦ (h y hyA x hx).not_gt hy⟩
  · apply Metric.isOpen_iff.mpr
    intro x hx
    refine ⟨r, hr, fun y hy ↦ ?_⟩
    by_contra hn
    exact (h x hx y hn).not_gt (by rwa [dist_comm])

/-- The limit fibers in the complete group of grid-valued sequences rule out a proximal selector. -/
theorem disproved : ¬ CostantiniGutevCompleteMetricTotallyDDisconnectedProximalSelection := by
  intro hp
  let : CompleteSpace X := closed_grid.completeSpace_coe
  obtain ⟨s, hs, hmem⟩ := hp X inferInstance separated
  let f : ℝ → X := s ∘ fiber
  have hf : Continuous f := @Continuous.comp _ _ _ _ (proximalHyperTopology X) _ _ _ hs
    continuous_fiber
  have hval (t : ℝ) : value (f t) = t := hmem (fiber t)
  have hne : f 0 ≠ f 1 := by
    intro e
    exact zero_ne_one ((hval 0).symm.trans ((congrArg value e).trans (hval 1)))
  obtain ⟨A, hA, h₀, h₁⟩ := separated _ _ hne
  have heq := ((clopen_of_gap hA).preimage hf).eq_univ ⟨0, h₀⟩
  exact h₁ (show 1 ∈ f ⁻¹' A from heq ▸ mem_univ _)

end TopologyByExample.OpenProblems.Solutions.TbeOp4281

end
end
end _Consolidated_003

-- Source: TbeOp4517/Levels.lean
section _Consolidated_004

/-!
# Two metrics on discrete levels converging to a point

Points are a tip and, for each `n : ℕ` and each label `a` (a subset of `ℕ`, under a fixed
well-order), an isolated point `node n a` at height `2⁻ⁿ` above the tip. Between distinct points
the distance lies between the maximum and the sum of the heights. In the plain metric it is the
sum. In the ordered metric the distance from `node n c` to `node (n + 1) a` is shortened to `2⁻ⁿ`
when `c < a`, so that the points preferred to `node n a` form the closed ball of radius `2⁻ⁿ`
about `node (n + 1) a` (`earlier_eq_ball`). Both metrics give the same topology, which is
strongly zero-dimensional and not separable. This space is used for TBE-OP-4517 and TBE-OP-4513.

The construction and proof were written by an AI model (OpenAI's Codex, GPT-6.2 Astra) and
checked by Claude agents and by Lean.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

noncomputable section

open Set Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4517

/-- Labels for the points on a level, equipped with a fixed well-order. -/
def Label := Set ℕ

open scoped Classical in
noncomputable instance : LinearOrder Label := linearOrderOfSTO WellOrderingRel
instance : WellFoundedLT Label := WellOrderingRel.isWellOrder.wf

instance : Uncountable Label := by
  rw [← Cardinal.aleph0_lt_mk_iff]
  change Cardinal.aleph0 < Cardinal.mk (Set ℕ)
  simpa only [Cardinal.mk_set, Cardinal.mk_eq_aleph0,
      Cardinal.two_power_aleph0] using Cardinal.cantor Cardinal.aleph0

/-- Countably many labelled levels and a tip. The parameter chooses the metric. -/
inductive Point (ordered : Bool) where
  /-- The common limit of the levels. -/
  | tip
  /-- An isolated point on level `n`. -/
  | node (n : ℕ) (a : Label)

open Point

/-- Distance from level `n` to the tip. -/
def weight (n : ℕ) : ℝ := (1 / 2 : ℝ) ^ n

/-- All levels have positive height. -/
theorem weight_pos (n : ℕ) : 0 < weight n := by unfold weight; positivity

/-- Higher numbered levels are strictly nearer the tip. -/
theorem weight_anti : StrictAnti weight :=
  pow_right_strictAnti₀ (by norm_num) (by norm_num)

/-- The height of a point above the tip. -/
def height {b : Bool} : Point b → ℝ
  | tip => 0
  | node n _ => weight n

private theorem height_nonneg {b : Bool} (x : Point b) : 0 ≤ height x := by
  cases x with
  | tip => exact le_rfl
  | node n => exact (weight_pos n).le

/-- A shortened edge in the direction of increasing level number. -/
def link {b : Bool} : Point b → Point b → Prop
  | node n a, node m c => b = true ∧ m = n + 1 ∧ a < c
  | _, _ => False

/-- The distance, with shortcuts in the ordered version. -/
noncomputable def distance {b : Bool} (x y : Point b) : ℝ := by
  classical
  exact if x = y then 0 else if link x y ∨ link y x then max (height x) (height y)
    else height x + height y

/-- The shortcut condition is symmetric in the distance formula. -/
theorem distance_comm {b : Bool} (x y : Point b) : distance x y = distance y x := by
  classical
  simp only [distance, eq_comm (a := x) (b := y), or_comm (a := link x y), max_comm (height x),
    add_comm (height x)]

/-- The distance to a different point dominates the height. -/
theorem height_le_distance {b : Bool} {x y : Point b} (hne : x ≠ y) :
    height x ≤ distance x y := by
  classical
  simp only [distance, hne, ↓reduceIte]
  split
  · exact le_max_left ..
  · exact le_add_of_nonneg_right (height_nonneg y)

/-- The route through the tip bounds the distance from above. -/
theorem distance_le_sum {b : Bool} (x y : Point b) :
    distance x y ≤ height x + height y := by
  classical
  unfold distance
  split
  · exact add_nonneg (height_nonneg x) (height_nonneg y)
  split
  · exact max_le (le_add_of_nonneg_right (height_nonneg y))
      (le_add_of_nonneg_left (height_nonneg x))
  · exact le_rfl

noncomputable instance (b : Bool) : MetricSpace (Point b) where
  dist := distance
  dist_self x := by simp only [distance, ↓reduceIte]
  dist_comm := distance_comm
  dist_triangle x z y := by
    by_cases hx : x = z
    · subst z; simp only [distance, ↓reduceIte, zero_add, Std.le_refl]
    by_cases hy : y = z
    · subst z; simp only [distance, ↓reduceIte, add_zero, Std.le_refl]
    exact (distance_le_sum x y).trans (add_le_add (height_le_distance hx)
      ((height_le_distance hy).trans_eq (distance_comm y z)))
  eq_of_dist_eq_zero {x y} h := by
    by_contra hne
    have hx := (height_le_distance hne).trans_eq h
    have hy := (height_le_distance (Ne.symm hne)).trans_eq ((distance_comm y x).trans h)
    cases x <;> cases y <;>
      first | exact hne rfl | exact (weight_pos _).not_ge hx | exact (weight_pos _).not_ge hy

/-- Distinct points are at least the height of either endpoint apart. -/
theorem height_le_dist {b : Bool} {x y : Point b} (h : x ≠ y) : height x ≤ dist x y :=
  height_le_distance h

/-- The height gives the exact distance to the tip. -/
@[simp] theorem dist_tip {b : Bool} (x : Point b) : dist x tip = height x := by
  change distance x tip = height x
  cases x <;> simp [distance, height, link]

/-- Every point on a numbered level is isolated. -/
theorem isOpen_node {b : Bool} (n : ℕ) (a : Label) : IsOpen ({node n a} : Set (Point b)) := by
  rw [Metric.isOpen_iff]
  rintro _ rfl
  refine ⟨weight n, weight_pos n, fun z hz ↦ ?_⟩
  by_contra h
  exact (not_lt_of_ge (height_le_dist (Ne.symm h))) (by
    simpa only [Metric.mem_ball, height, dist_comm z] using hz)

/-- Openness imposes only a neighborhood condition at the tip. -/
theorem open_iff_tip {b : Bool} {S : Set (Point b)} :
    IsOpen S ↔ (tip ∈ S → ∃ r > 0, ∀ x, height x < r → x ∈ S) := by
  constructor
  · intro h ht
    simpa only [Metric.ball, dist_tip, subset_def, mem_ofPred_eq] using
      Metric.isOpen_iff.mp h tip ht
  · intro h
    apply isOpen_iff_mem_nhds.mpr
    intro x hx
    cases x with
    | tip =>
      obtain ⟨r, hr, hs⟩ := h hx
      exact Filter.mem_of_superset (Metric.ball_mem_nhds _ hr) (fun y hy ↦ hs y (by simpa using hy))
    | node n a =>
      exact Filter.mem_of_superset ((isOpen_node n a).mem_nhds rfl) (singleton_subset_iff.mpr hx)

/-- The common topology admits a finite clopen refinement of each finite cozero cover. -/
theorem stronglyZeroDimensional (b : Bool) : StronglyZeroDimensional (Point b) := by
  intro k f hcov
  have hmem (x : Point b) : ∃ i, f i x ≠ 0 :=
    mem_iUnion.mp (hcov.symm ▸ mem_univ x)
  choose i hi using hmem
  let S := {x : Point b | f (i tip) x ≠ 0}
  have hopen : IsOpen S := isOpen_ne_fun (f (i tip)).continuous continuous_const
  classical
  let V (j : Fin k) := {x : Point b | (if x ∈ S then i tip else i x) = j}
  refine ⟨k, V, fun j ↦ ⟨?_, j, ?_⟩, ?_⟩
  · have htip : tip ∈ S := hi tip
    have ht : tip ∈ V j ↔ i tip = j := by simp only [mem_ofPred_eq, htip, ↓reduceIte, V]
    obtain ⟨r, hr, hS⟩ := open_iff_tip.mp hopen htip
    constructor
    · apply isOpen_compl_iff.mp (open_iff_tip.mpr ?_)
      intro h
      exact ⟨r, hr, fun x hx ↦ by simpa [V, hS x hx] using mt ht.mpr h⟩
    · apply open_iff_tip.mpr
      intro h
      exact ⟨r, hr, fun x hx ↦ by simpa only [mem_ofPred_eq, hS x hx, ↓reduceIte, V] using ht.mp h⟩
  · intro x hx
    change (if x ∈ S then i tip else i x) = j at hx
    split at hx
    · next h => exact hx ▸ h
    · exact hx ▸ hi x
  · exact eq_univ_of_forall fun x ↦ mem_iUnion.mpr ⟨_, rfl⟩

/-- A countable dense set cannot contain the isolated points of even one level. -/
theorem not_separableSpace (b : Bool) : ¬ TopologicalSpace.SeparableSpace (Point b) := by
  intro hs
  obtain ⟨D, hc, hd⟩ := hs.exists_countable_dense
  have h (a : Label) : node 0 a ∈ D := by
    obtain ⟨x, rfl, hx⟩ := hd.inter_open_nonempty _ (isOpen_node 0 a) (singleton_nonempty _)
    exact hx
  have : Countable D := hc.to_subtype
  exact (not_countable (α := Label)) (Function.Injective.countable
    (f := fun a : Label ↦ (⟨node 0 a, h a⟩ : D)) (by
      intro a c e
      simpa only [node.injEq, true_and] using congrArg Subtype.val e))

/-- Points preferred over the specified node, including the tip and every deeper level. -/
def earlier {b : Bool} (n : ℕ) (a : Label) : Set (Point b) :=
  {x | match x with
    | tip => True
    | node m c => n < m ∨ m = n ∧ c < a}

/-- A single closed ball in the ordered metric tests all strictly preferred points. -/
theorem earlier_eq_ball (n : ℕ) (a : Label) :
    earlier (b := true) n a = Metric.closedBall (node (n + 1) a) (weight n) := by
  ext x
  rw [Metric.mem_closedBall]
  have hw : weight (n + 1) + weight (n + 1) = weight n := by
    simp only [weight, pow_succ]
    ring
  have hlt := weight_anti (Nat.lt_succ_self n)
  cases x with
  | tip =>
    rw [dist_comm, dist_tip]
    exact iff_of_true trivial hlt.le
  | node m c =>
    change (n < m ∨ m = n ∧ c < a) ↔ _
    rcases lt_trichotomy m n with hm | rfl | hm
    · have hne : (node m c : Point true) ≠ node (n + 1) a := by
        intro e
        have := (Point.node.inj e).1
        omega
      have h := (weight_anti hm).trans_le (height_le_dist hne)
      exact iff_of_false (by omega) h.not_ge
    · have hne : (node m c : Point true) ≠ node (m + 1) a := by simp
      change _ ↔ distance _ _ ≤ _
      by_cases hca : c < a
      · simp [distance, hne, link, hca, height, max_eq_left hlt.le]
      · have hback : m ≠ m + 1 + 1 := by omega
        simp [distance, hne, link, hca, height, hback, weight_pos]
    · refine iff_of_true (Or.inl hm) ?_
      exact (distance_le_sum _ _).trans ((add_le_add
        (weight_anti.antitone (Nat.succ_le_of_lt hm)) (le_refl (weight (n + 1)))).trans_eq hw)

/-- With shortcuts disabled, distances between distinct points are sums of heights. -/
theorem dist_plain {x y : Point false} (hne : x ≠ y) :
    dist x y = height x + height y := by
  change distance x y = _
  have h (p q : Point false) : ¬ link p q := by cases p <;> cases q <;> simp [link]
  simp only [distance, hne, ↓reduceIte, h, or_self]

end TopologyByExample.OpenProblems.Solutions.TbeOp4517

end
end
end _Consolidated_004

-- Source: TbeOp4669.lean
section _Consolidated_005

/-!
# TBE-OP-4669: A meager `T₁` paratopological group need not be shift-meager

We disprove `RecentProgress3Part2.BanakhMeagerT1ParatopGroupIsShiftMeager`
(Banakh–Guran–Ravsky–Tkachenko, Problem 5.2, in *Recent Progress in General Topology III*,
Tkachenko, Sec. 4.3, p. 847): there exists a meager `T₁` abelian paratopological group `G` that is
not left meager (hence not shift-meager).

## Counterexample

Let `H := ℕ → ℤ` under pointwise addition, with the positive cone
`P := {h : ℕ → ℤ | ∃ N, ∀ k ≥ N, 0 < h k}`. Let `G` be the direct sum `ℕ →₀ H` (written
multiplicatively). For each finite `F ⊆ ℕ` and `a : ℕ → H` with `a n ∈ P` for all `n ∈ F`, define
the submonoid
`U(F, a) := {g ∈ G | ∀ n ∈ F, g n = 0 ∨ g n - a n ∈ P}`.
These sets form a filter base of submonoids generating a `T₁` abelian paratopological group
topology on `G`.

1. **Hyperconnectedness:** Every two nonempty open sets intersect, so a closed set with nonempty
   complement has empty interior (hence is nowhere dense).
2. **Meagerness:** For `e ≡ 1 ∈ P` and `x_n := single n e`, the complements `K_n` of the nonempty
   open sets `x_n · U({n}, const e)` are closed nowhere dense sets covering `G` (by finite support).
3. **Not shift-meager:** Any nowhere dense `A` misses some `x₀ · U(F, a)`. For any countable
   `C ⊆ G`, diagonalizing on each coordinate `n ∈ F` produces `z ∈ G` supported on `F` such that
   `z · c⁻¹ ∈ x₀ · U(F, a)` for every `c ∈ C`, so `z ∉ A · C`.

This formalization was generated with Gemini 4 Neon in Antigravity and submitted by
Evgenii Pavlov. Codex prepared the submission.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4669

open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.RecentProgress3Part2
open Set Topology

/-- The underlying abelian group `ℕ →₀ (ℕ → ℤ)`, wrapped multiplicatively so it carries a custom
paratopological group topology without typeclass conflicts. -/
@[ext]
structure CounterGroup where
  /-- The finitely supported coordinate family in `ℕ →₀ (ℕ → ℤ)`. -/
  toFinsupp : ℕ →₀ (ℕ → ℤ)

instance : CommGroup CounterGroup where
  one := ⟨0⟩
  mul x y := ⟨x.toFinsupp + y.toFinsupp⟩
  inv x := ⟨-x.toFinsupp⟩
  mul_assoc x y z := CounterGroup.ext (add_assoc _ _ _)
  one_mul x := CounterGroup.ext (zero_add _)
  mul_one x := CounterGroup.ext (add_zero _)
  inv_mul_cancel x := CounterGroup.ext (neg_add_cancel _)
  mul_comm x y := CounterGroup.ext (add_comm _ _)

@[simp]
private lemma toFinsupp_one : (1 : CounterGroup).toFinsupp = 0 := rfl

@[simp]
private lemma toFinsupp_mul (x y : CounterGroup) :
    (x * y).toFinsupp = x.toFinsupp + y.toFinsupp := rfl

@[simp]
private lemma toFinsupp_inv (x : CounterGroup) :
    x⁻¹.toFinsupp = -x.toFinsupp := rfl

/-- The eventually-positive cone in `ℕ → ℤ`. -/
def PosCone (h : ℕ → ℤ) : Prop :=
  ∃ N : ℕ, ∀ k ≥ N, 0 < h k

private lemma posCone_add {h₁ h₂ : ℕ → ℤ} (h1 : PosCone h₁) (h2 : PosCone h₂) :
    PosCone (h₁ + h₂) := by
  rcases h1 with ⟨N₁, hN₁⟩
  rcases h2 with ⟨N₂, hN₂⟩
  exact ⟨max N₁ N₂, fun k hk => add_pos (hN₁ k (le_of_max_le_left hk))
    (hN₂ k (le_of_max_le_right hk))⟩

private lemma posCone_const_one : PosCone (fun _ : ℕ => (1 : ℤ)) :=
  ⟨0, fun _ _ => Int.zero_lt_one⟩

private lemma exists_posCone_dominating_countable (S : Set (ℕ → ℤ)) (hS : S.Countable) :
    ∃ b : ℕ → ℤ, PosCone b ∧ ∀ s ∈ S, PosCone (b - s) := by
  by_cases hne : S.Nonempty
  · obtain ⟨f, hf⟩ := hS.exists_eq_range hne
    let b : ℕ → ℤ := fun k =>
      1 + max 0 ((Finset.range (k + 1)).sup' ⟨0, by simp⟩ (fun m => f m k))
    refine ⟨b, ⟨0, fun k _ => ?_⟩, fun s hs => ?_⟩
    · dsimp only [b]
      have h0 : (0 : ℤ) ≤ max 0 ((Finset.range (k + 1)).sup' ⟨0, by simp⟩ (fun m => f m k)) :=
        le_max_left _ _
      omega
    · rw [hf] at hs
      rcases hs with ⟨m, rfl⟩
      refine ⟨m, fun k hk => ?_⟩
      change 0 < b k - f m k
      have hm : m ∈ Finset.range (k + 1) := Finset.mem_range.mpr (Nat.lt_succ_of_le hk)
      have hle : f m k ≤ (Finset.range (k + 1)).sup' ⟨0, by simp⟩ (fun i => f i k) :=
        Finset.le_sup' (fun i => f i k) hm
      have hmax : f m k ≤ max 0 ((Finset.range (k + 1)).sup' ⟨0, by simp⟩ (fun i => f i k)) :=
        le_trans hle (le_max_right _ _)
      dsimp only [b]
      omega
  · rw [not_nonempty_iff_eq_empty] at hne
    subst hne
    exact ⟨fun _ => 1, posCone_const_one, fun _ hs => hs.elim⟩

private lemma exists_posCone_not_dominated (h : ℕ → ℤ) :
    ∃ a : ℕ → ℤ, PosCone a ∧ ¬ PosCone (h - a) := by
  refine ⟨fun k => max (h k) 0 + 1, ⟨0, fun k _ => ?_⟩, ?_⟩
  · dsimp only
    have : (0 : ℤ) ≤ max (h k) 0 := le_max_right _ _
    omega
  · rintro ⟨N, hN⟩
    have hlt := hN N le_rfl
    change 0 < h N - (max (h N) 0 + 1) at hlt
    have : h N ≤ max (h N) 0 := le_max_left _ _
    omega

/-- Basic submonoid neighborhood of `1` indexed by a finite set `F ⊆ ℕ` and thresholds `a`. -/
def basicNhd (F : Finset ℕ) (a : ℕ → ℕ → ℤ) : Set CounterGroup :=
  {g | ∀ n ∈ F, g.toFinsupp n = 0 ∨ PosCone (g.toFinsupp n - a n)}

private lemma one_mem_basicNhd (F : Finset ℕ) (a : ℕ → ℕ → ℤ) :
    (1 : CounterGroup) ∈ basicNhd F a := by
  intro n _
  left
  simp only [toFinsupp_one, Finsupp.coe_zero, Pi.zero_apply]

private lemma mul_mem_basicNhd {F : Finset ℕ} {a : ℕ → ℕ → ℤ}
    (ha : ∀ n ∈ F, PosCone (a n)) {g₁ g₂ : CounterGroup}
    (hg₁ : g₁ ∈ basicNhd F a) (hg₂ : g₂ ∈ basicNhd F a) :
    g₁ * g₂ ∈ basicNhd F a := by
  intro n hn
  rcases hg₁ n hn with h1 | h1 <;> rcases hg₂ n hn with h2 | h2
  · left; simp only [toFinsupp_mul, Finsupp.coe_add, Pi.add_apply, h1, h2, add_zero]
  · right; simpa only [toFinsupp_mul, Finsupp.coe_add, Pi.add_apply, h1, zero_add] using h2
  · right; simpa only [toFinsupp_mul, Finsupp.coe_add, Pi.add_apply, h2, add_zero] using h1
  · right
    have hsum := posCone_add (posCone_add h1 h2) (ha n hn)
    convert hsum using 1
    ext k
    simp only [toFinsupp_mul, Finsupp.coe_add, Pi.add_apply, Pi.sub_apply]
    ring

private lemma exists_basicNhd_inter (F₁ F₂ : Finset ℕ) (a₁ a₂ : ℕ → ℕ → ℤ) :
    ∃ a : ℕ → ℕ → ℤ, (∀ n ∈ F₁ ∪ F₂, PosCone (a n)) ∧
      basicNhd (F₁ ∪ F₂) a ⊆ basicNhd F₁ a₁ ∩ basicNhd F₂ a₂ := by
  classical
  let a : ℕ → ℕ → ℤ := fun n k => 1 + max 0 (max (a₁ n k) (a₂ n k))
  have ha : ∀ n, PosCone (a n) := fun n =>
    ⟨0, fun k _ => by
      dsimp only [a]
      have : (0 : ℤ) ≤ max 0 (max (a₁ n k) (a₂ n k)) := le_max_left _ _
      omega⟩
  have hd₁ : ∀ n, PosCone (a n - a₁ n) := fun n =>
    ⟨0, fun k _ => by
      change 0 < a n k - a₁ n k
      dsimp only [a]
      have h1 : a₁ n k ≤ max (a₁ n k) (a₂ n k) := le_max_left _ _
      have h2 : max (a₁ n k) (a₂ n k) ≤ max 0 (max (a₁ n k) (a₂ n k)) := le_max_right _ _
      omega⟩
  have hd₂ : ∀ n, PosCone (a n - a₂ n) := fun n =>
    ⟨0, fun k _ => by
      change 0 < a n k - a₂ n k
      dsimp only [a]
      have h1 : a₂ n k ≤ max (a₁ n k) (a₂ n k) := le_max_right _ _
      have h2 : max (a₁ n k) (a₂ n k) ≤ max 0 (max (a₁ n k) (a₂ n k)) := le_max_right _ _
      omega⟩
  refine ⟨a, fun n _ => ha n, fun g hg => ⟨fun n hn => ?_, fun n hn => ?_⟩⟩
  · rcases hg n (Finset.mem_union_left F₂ hn) with h0 | hpos
    · exact Or.inl h0
    · right
      have hsum := posCone_add hpos (hd₁ n)
      convert hsum using 1; ext k; simp only [Pi.add_apply, Pi.sub_apply]; ring
  · rcases hg n (Finset.mem_union_right F₁ hn) with h0 | hpos
    · exact Or.inl h0
    · right
      have hsum := posCone_add hpos (hd₂ n)
      convert hsum using 1; ext k; simp only [Pi.add_apply, Pi.sub_apply]; ring

/-- The `T₁` hyperconnected paratopological group topology on `CounterGroup`. -/
instance : TopologicalSpace CounterGroup where
  IsOpen W := ∀ x ∈ W, ∃ (F : Finset ℕ) (a : ℕ → ℕ → ℤ),
    (∀ n ∈ F, PosCone (a n)) ∧ ∀ u ∈ basicNhd F a, x * u ∈ W
  isOpen_univ _ _ :=
    ⟨∅, fun _ _ => 1, fun _ h => (Finset.notMem_empty _ h).elim, fun _ _ => trivial⟩
  isOpen_inter W₁ W₂ h₁ h₂ x hx := by
    classical
    obtain ⟨F₁, a₁, _, hsub₁⟩ := h₁ x hx.1
    obtain ⟨F₂, a₂, _, hsub₂⟩ := h₂ x hx.2
    obtain ⟨a, ha, hsub⟩ := exists_basicNhd_inter F₁ F₂ a₁ a₂
    exact ⟨F₁ ∪ F₂, a, ha, fun u hu => ⟨hsub₁ u (hsub hu).1, hsub₂ u (hsub hu).2⟩⟩
  isOpen_sUnion 𝒮 h𝒮 x hx := by
    rcases hx with ⟨W, hW, hxW⟩
    obtain ⟨F, a, ha, hsub⟩ := h𝒮 W hW x hxW
    exact ⟨F, a, ha, fun u hu => ⟨W, hW, hsub u hu⟩⟩

private lemma isOpen_translate_basicNhd (x : CounterGroup) (F : Finset ℕ) (a : ℕ → ℕ → ℤ)
    (ha : ∀ n ∈ F, PosCone (a n)) :
    IsOpen {y : CounterGroup | x⁻¹ * y ∈ basicNhd F a} := by
  intro y hy
  refine ⟨F, a, ha, fun u hu => ?_⟩
  change x⁻¹ * (y * u) ∈ basicNhd F a
  rw [← mul_assoc]
  exact mul_mem_basicNhd ha hy hu

private lemma isParatopologicalGroup_counterGroup : IsParatopologicalGroup CounterGroup := by
  rw [IsParatopologicalGroup, continuous_def]
  intro W hW
  rw [isOpen_prod_iff]
  rintro x y hxy
  obtain ⟨F, a, ha, hsub⟩ := hW (x * y) hxy
  refine ⟨{g | x⁻¹ * g ∈ basicNhd F a}, {g | y⁻¹ * g ∈ basicNhd F a},
    isOpen_translate_basicNhd x F a ha, isOpen_translate_basicNhd y F a ha,
    by simpa using one_mem_basicNhd F a, by simpa using one_mem_basicNhd F a, ?_⟩
  rintro ⟨g₁, g₂⟩ ⟨hg₁, hg₂⟩
  change g₁ * g₂ ∈ W
  have heq : g₁ * g₂ = (x * y) * ((x⁻¹ * g₁) * (y⁻¹ * g₂)) := by
    rw [mul_mul_mul_comm, mul_inv_cancel_left, mul_inv_cancel_left]
  rw [heq]
  exact hsub _ (mul_mem_basicNhd ha hg₁ hg₂)

private lemma t1Space_counterGroup : T1Space CounterGroup := by
  rw [t1Space_iff_exists_open]
  intro x y hxy
  have hne : x⁻¹ * y ≠ 1 := by
    intro h
    apply hxy
    have := congrArg (x * ·) h
    simpa only [mul_one, mul_inv_cancel_left] using this.symm
  have hneF : (x⁻¹ * y).toFinsupp ≠ 0 := fun h => hne (CounterGroup.ext h)
  have hex : ∃ n₀ : ℕ, (x⁻¹ * y).toFinsupp n₀ ≠ 0 := by
    by_contra hall
    push Not at hall
    exact hneF (Finsupp.ext hall)
  obtain ⟨n₀, hn₀⟩ := hex
  obtain ⟨a₀, ha₀, hnot⟩ := exists_posCone_not_dominated ((x⁻¹ * y).toFinsupp n₀)
  refine ⟨{g | x⁻¹ * g ∈ basicNhd {n₀} (fun _ => a₀)},
    isOpen_translate_basicNhd x {n₀} (fun _ => a₀) (fun _ _ => ha₀),
    by simpa only [mem_ofPred_eq, inv_mul_cancel] using one_mem_basicNhd { n₀ } (fun _ => a₀), ?_⟩
  intro hy
  rcases hy n₀ (Finset.mem_singleton_self n₀) with h0 | hpos
  · exact hn₀ h0
  · exact hnot hpos

/-- Every two nonempty open sets in `CounterGroup` intersect (hyperconnectedness). -/
private lemma open_inter_nonempty {W₁ W₂ : Set CounterGroup}
    (h₁ : IsOpen W₁) (h₂ : IsOpen W₂) (hne₁ : W₁.Nonempty) (hne₂ : W₂.Nonempty) :
    (W₁ ∩ W₂).Nonempty := by
  classical
  rcases hne₁ with ⟨x₁, hx₁⟩
  rcases hne₂ with ⟨x₂, hx₂⟩
  obtain ⟨F₁, a₁, _, hsub₁⟩ := h₁ x₁ hx₁
  obtain ⟨F₂, a₂, _, hsub₂⟩ := h₂ x₂ hx₂
  let F := F₁ ∪ F₂
  let f : ℕ → ℕ → ℤ := fun n =>
    if n ∈ F then fun k =>
      1 + max (x₁.toFinsupp n k + a₁ n k) (x₂.toFinsupp n k + a₂ n k)
    else 0
  let z : CounterGroup := ⟨Finsupp.onFinset F f (fun n hn => by
    by_contra hnF; exact hn (by simp only [hnF, ↓reduceIte, f]))⟩
  have hz_eval : ∀ n ∈ F, z.toFinsupp n = fun k =>
      1 + max (x₁.toFinsupp n k + a₁ n k) (x₂.toFinsupp n k + a₂ n k) := fun n hn => by
    change f n = _
    simp only [hn, ↓reduceIte, f]
  have hz₁ : x₁⁻¹ * z ∈ basicNhd F₁ a₁ := fun n hn => by
    right
    refine ⟨0, fun k _ => ?_⟩
    change 0 < (-x₁.toFinsupp n k + z.toFinsupp n k) - a₁ n k
    rw [hz_eval n (Finset.mem_union_left F₂ hn)]
    dsimp only
    have : x₁.toFinsupp n k + a₁ n k ≤
        max (x₁.toFinsupp n k + a₁ n k) (x₂.toFinsupp n k + a₂ n k) := le_max_left _ _
    omega
  have hz₂ : x₂⁻¹ * z ∈ basicNhd F₂ a₂ := fun n hn => by
    right
    refine ⟨0, fun k _ => ?_⟩
    change 0 < (-x₂.toFinsupp n k + z.toFinsupp n k) - a₂ n k
    rw [hz_eval n (Finset.mem_union_right F₁ hn)]
    dsimp only
    have : x₂.toFinsupp n k + a₂ n k ≤
        max (x₁.toFinsupp n k + a₁ n k) (x₂.toFinsupp n k + a₂ n k) := le_max_right _ _
    omega
  refine ⟨z, ?_, ?_⟩
  · simpa only [mul_inv_cancel_left] using hsub₁ (x₁⁻¹ * z) hz₁
  · simpa only [mul_inv_cancel_left] using hsub₂ (x₂⁻¹ * z) hz₂

private lemma isMeagre_univ_counterGroup : IsMeagre (univ : Set CounterGroup) := by
  let e : ℕ → ℤ := fun _ => 1
  let xn : ℕ → CounterGroup := fun n => ⟨Finsupp.single n e⟩
  let V : ℕ → Set CounterGroup := fun n => {g | (xn n)⁻¹ * g ∈ basicNhd {n} (fun _ => e)}
  have hVopen : ∀ n, IsOpen (V n) := fun n =>
    isOpen_translate_basicNhd (xn n) {n} (fun _ => e) (fun _ _ => posCone_const_one)
  have hVne : ∀ n, (V n).Nonempty := fun n =>
    ⟨xn n, by change (xn n)⁻¹ * xn n ∈ basicNhd {n} (fun _ => e); simp [one_mem_basicNhd]⟩
  have hKnd : ∀ n, IsNowhereDense (V n)ᶜ := fun n => by
    rw [IsNowhereDense, (hVopen n).isClosed_compl.closure_eq]
    by_contra hne
    have hne' : (interior (V n)ᶜ).Nonempty := Set.ne_empty_iff_nonempty.mp hne
    obtain ⟨y, hy1, hy2⟩ := open_inter_nonempty isOpen_interior (hVopen n) hne' (hVne n)
    exact interior_subset hy1 hy2
  have hcov : (univ : Set CounterGroup) = ⋃ n : ℕ, (V n)ᶜ := by
    ext z
    simp only [mem_univ, mem_iUnion, mem_compl_iff, true_iff]
    obtain ⟨n, hn⟩ := Infinite.exists_notMem_finset z.toFinsupp.support
    refine ⟨n, fun hz => ?_⟩
    have hzn : z.toFinsupp n = 0 := Finsupp.notMem_support_iff.mp hn
    rcases hz n (Finset.mem_singleton_self n) with h0 | ⟨N, hN⟩
    · have h0' := congrFun h0 0
      simp only [toFinsupp_mul, toFinsupp_inv, Finsupp.coe_add, Finsupp.coe_neg,
        Pi.add_apply, Pi.neg_apply, hzn, xn, Finsupp.single_eq_same, e, Pi.zero_apply] at h0'
      omega
    · have hN' := hN N le_rfl
      change 0 < (-((xn n).toFinsupp n N) + z.toFinsupp n N) - e N at hN'
      simp only [hzn, xn, Finsupp.single_eq_same, e, Pi.zero_apply] at hN'
      omega
  rw [hcov]
  change (⋃ n : ℕ, (V n)ᶜ)ᶜ ∈ residual CounterGroup
  rw [compl_iUnion]
  exact countable_iInter_mem.mpr (fun n => by
    have hm : IsMeagre (V n)ᶜ := (hKnd n).isMeagre
    exact hm)

private lemma not_leftMeager_counterGroup :
    ¬ ∃ (A C : Set CounterGroup), IsNowhereDense A ∧ C.Countable ∧
      ∀ g : CounterGroup, ∃ a ∈ A, ∃ c ∈ C, g = a * c := by
  classical
  rintro ⟨A, C, hAnd, hC, hcov⟩
  have hcompl_ne : (closure A)ᶜ.Nonempty := by
    by_contra hempty
    rw [not_nonempty_iff_eq_empty, compl_empty_iff] at hempty
    rw [IsNowhereDense, hempty, interior_univ] at hAnd
    exact (Set.univ_nonempty (α := CounterGroup)).ne_empty hAnd
  obtain ⟨x₀, hx₀⟩ := hcompl_ne
  have hopen : IsOpen (closure A)ᶜ := isClosed_closure.isOpen_compl
  obtain ⟨F, a, _, hsub⟩ := hopen x₀ hx₀
  have hchoose : ∀ n : ℕ, ∃ b : ℕ → ℤ, PosCone b ∧
      ∀ c ∈ C, PosCone (b - (x₀.toFinsupp n + c.toFinsupp n + a n)) := by
    intro n
    let S : Set (ℕ → ℤ) := (fun c : CounterGroup => x₀.toFinsupp n + c.toFinsupp n + a n) '' C
    obtain ⟨b, hb, hdom⟩ := exists_posCone_dominating_countable S (hC.image _)
    exact ⟨b, hb, fun c hc => hdom _ ⟨c, hc, rfl⟩⟩
  choose b _ hdom using hchoose
  let f : ℕ → ℕ → ℤ := fun n => if n ∈ F then b n else 0
  let z : CounterGroup := ⟨Finsupp.onFinset F f (fun n hn => by
    by_contra hnF; exact hn (by simp only [hnF, ↓reduceIte, f]))⟩
  obtain ⟨gA, hgA, c, hc, hzeq⟩ := hcov z
  have hu : x₀⁻¹ * gA ∈ basicNhd F a := by
    intro n hn
    right
    have hzn : z.toFinsupp n = b n := by change f n = b n; simp only [hn, ↓reduceIte, f]
    have hgA_eq : gA = z * c⁻¹ := by rw [hzeq]; group
    have hdom' := hdom n c hc
    convert hdom' using 1
    ext k
    rw [hgA_eq]
    simp only [toFinsupp_mul, toFinsupp_inv, Finsupp.coe_add, Finsupp.coe_neg,
      Pi.add_apply, Pi.neg_apply, Pi.sub_apply, hzn]
    ring
  have hnotcl : x₀ * (x₀⁻¹ * gA) ∈ (closure A)ᶜ := hsub (x₀⁻¹ * gA) hu
  rw [mul_inv_cancel_left] at hnotcl
  exact hnotcl (subset_closure hgA)

/-- Disproof of `RecentProgress3Part2.BanakhMeagerT1ParatopGroupIsShiftMeager` (TBE-OP-4669). -/
theorem disproved : ¬ BanakhMeagerT1ParatopGroupIsShiftMeager := by
  intro h
  obtain ⟨A, C, hAnd, hC, hleft, _⟩ :=
    h CounterGroup isParatopologicalGroup_counterGroup t1Space_counterGroup
      isMeagre_univ_counterGroup
  exact not_leftMeager_counterGroup ⟨A, C, hAnd, hC, hleft⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp4669

end
end _Consolidated_005

-- Source: TbeOp4670.lean
section _Consolidated_006

/-!
# TBE-OP-4670: Continuous open homomorphisms can increase the Hausdorff number

We disprove `RecentProgress3Part2.TkachenkoOpenHomomorphismPreservesHausdorffNumber`
(Tkachenko, in *Recent Progress in General Topology III*, Sec. 7.2, p. 862): there exists a
continuous open surjective homomorphism `π : G →* H` between Hausdorff abelian paratopological
groups with `Hs(G) ≤ ℵ₀ < Hs(H)`.

## Counterexample

Let `S` be the Sorgenfrey line `(ℝ, +, τ_S)`, let `e : ℝ → ℝ` be `fun _ => 1`, and let
`Σ := {b : ℝ → ℝ | {r | b r ≠ 0}.Countable}`. Define the subgroups
`K := {q · e + b | q ∈ ℚ, b ∈ Σ}` (with the subspace product topology from `ℝ → ℝ`) and
`T := {s · e + b | s ∈ ℝ, b ∈ Σ}`. Set `G := S × S × K`, `H := ℝ × T`, and define
`π(x, y, a) := (x + y, x · e + a)` with the quotient (coinduced) topology on `H`.

1. `G` and `H` are Hausdorff paratopological groups (`τ_H` refines the Euclidean product topology
   on `ℝ × T`), and `π` is a continuous open surjective homomorphism.
2. `Hs(G) ≤ ℵ₀`: any basic open neighborhood `[0, ε)² × {a | ∀ r ∈ F, |a r| < ε}` of `0` in `G`
   contains `⋂_n (V_n - V_n)` for `V_n = [0, 1/(n+1))² × {a | ∀ r ∈ F, |a r| < ε/2}`.
3. `Hs(H) > ℵ₀`: for `U = π([0, 1)² × K)` and any countable family `𝒱` of open neighborhoods of
   `0` in `H`, let `F = ⋃_{V ∈ 𝒱} F_V` (countable) and `b* = -√2 · 1_F ∈ Σ`. Then
   `z* = (0, √2 · e + b*)` lies outside `U` (since `√2 ∉ ℚ` and `ℝ` is uncountable) yet belongs
   to `V - V` for every `V ∈ 𝒱` by approximating `√2` by `q ∈ ℚ`.

This formalization was generated with Gemini 4 Neon in Antigravity and submitted by
Evgenii Pavlov. Codex prepared the submission.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4670

open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.RecentProgress3Part2
open Set Topology Cardinal

/-- The Sorgenfrey line `(ℝ, +, τ_S)` written as a multiplicative commutative group. -/
@[ext]
structure Sorg where
  /-- The underlying real number. -/
  val : ℝ

instance : CommGroup Sorg where
  one := ⟨0⟩
  mul x y := ⟨x.val + y.val⟩
  inv x := ⟨-x.val⟩
  mul_assoc x y z := Sorg.ext (add_assoc _ _ _)
  one_mul x := Sorg.ext (zero_add _)
  mul_one x := Sorg.ext (add_zero _)
  inv_mul_cancel x := Sorg.ext (neg_add_cancel _)
  mul_comm x y := Sorg.ext (add_comm _ _)

instance : TopologicalSpace Sorg where
  IsOpen W := ∀ x ∈ W, ∃ ε : ℝ, 0 < ε ∧ ∀ y : Sorg, x.val ≤ y.val → y.val < x.val + ε → y ∈ W
  isOpen_univ _ _ := ⟨1, zero_lt_one, fun _ _ _ => trivial⟩
  isOpen_inter W₁ W₂ h₁ h₂ x hx := by
    obtain ⟨ε₁, hε₁, hsub₁⟩ := h₁ x hx.1
    obtain ⟨ε₂, hε₂, hsub₂⟩ := h₂ x hx.2
    exact ⟨min ε₁ ε₂, lt_min hε₁ hε₂, fun y hle hlt =>
      ⟨hsub₁ y hle (lt_of_lt_of_le hlt (by linarith [min_le_left ε₁ ε₂])),
       hsub₂ y hle (lt_of_lt_of_le hlt (by linarith [min_le_right ε₁ ε₂]))⟩⟩
  isOpen_sUnion 𝒮 h𝒮 x hx := by
    rcases hx with ⟨W, hW, hxW⟩
    obtain ⟨ε, hε, hsub⟩ := h𝒮 W hW x hxW
    exact ⟨ε, hε, fun y hle hlt => ⟨W, hW, hsub y hle hlt⟩⟩

private lemma isOpen_Ico_sorg (a b : ℝ) : IsOpen {x : Sorg | a ≤ x.val ∧ x.val < b} := by
  intro x hx
  exact ⟨b - x.val, sub_pos.mpr hx.2, fun y hle hlt => ⟨le_trans hx.1 hle, by linarith⟩⟩

private lemma continuous_sorg_val : Continuous Sorg.val := by
  rw [continuous_def]
  intro U hU x hx
  obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.mp hU x.val hx
  refine ⟨ε, hε, fun y hle hlt => hball ?_⟩
  rw [Metric.mem_ball, Real.dist_eq, abs_lt]
  exact ⟨by linarith, by linarith⟩

private lemma t2Space_sorg : T2Space Sorg :=
  ⟨fun x y hxy => by
    have hne : x.val ≠ y.val := fun h => hxy (Sorg.ext h)
    obtain ⟨U, V, hUo, hVo, hxU, hyV, hdisj⟩ := t2_separation hne
    exact ⟨Sorg.val ⁻¹' U, Sorg.val ⁻¹' V, hUo.preimage continuous_sorg_val,
      hVo.preimage continuous_sorg_val, hxU, hyV, hdisj.preimage _⟩⟩

private lemma isParatopologicalGroup_sorg : IsParatopologicalGroup Sorg := by
  rw [IsParatopologicalGroup, continuous_def]
  intro W hW
  rw [isOpen_prod_iff]
  rintro x y hxy
  obtain ⟨ε, hε, hsub⟩ := hW (x * y) hxy
  refine ⟨{u : Sorg | x.val ≤ u.val ∧ u.val < x.val + ε / 2},
    {v : Sorg | y.val ≤ v.val ∧ v.val < y.val + ε / 2},
    isOpen_Ico_sorg _ _, isOpen_Ico_sorg _ _,
    ⟨le_rfl, by linarith⟩, ⟨le_rfl, by linarith⟩, ?_⟩
  rintro ⟨u, v⟩ ⟨hu, hv⟩
  exact hsub (u * v) (by change x.val + y.val ≤ u.val + v.val; linarith [hu.1, hv.1])
    (by change u.val + v.val < x.val + y.val + ε; linarith [hu.2, hv.2])

/-- Functions `ℝ → ℝ` with countable support. -/
def IsCountableSupp (b : ℝ → ℝ) : Prop :=
  {r : ℝ | b r ≠ 0}.Countable

lemma isCountableSupp_zero : IsCountableSupp (0 : ℝ → ℝ) := by
  simp only [IsCountableSupp, Pi.zero_apply, ne_eq, not_true_eq_false, ofPred_false,
      countable_empty]

lemma isCountableSupp_add {b₁ b₂ : ℝ → ℝ}
    (h₁ : IsCountableSupp b₁) (h₂ : IsCountableSupp b₂) : IsCountableSupp (b₁ + b₂) := by
  refine (h₁.union h₂).mono fun r hr => ?_
  by_contra h
  simp only [mem_union, mem_ofPred_eq, not_or, not_not] at h
  exact hr (by simp only [Pi.add_apply, h.1, h.2, add_zero])

lemma isCountableSupp_neg {b : ℝ → ℝ} (h : IsCountableSupp b) : IsCountableSupp (-b) := by
  refine h.mono fun r hr => ?_
  simp only [mem_ofPred_eq, Pi.neg_apply, neg_ne_zero] at hr ⊢
  exact hr

private lemma eq_zero_of_const_countableSupp {s : ℝ} (h : IsCountableSupp (fun _ : ℝ => s)) :
    s = 0 := by
  by_contra hne
  have huniv : {r : ℝ | s ≠ 0} = Set.univ := eq_univ_of_forall (fun _ => hne)
  rw [IsCountableSupp, huniv] at h
  exact (not_countable_iff.mpr (inferInstance : Uncountable ℝ)) (countable_univ_iff.mp h)

/-- Membership in `K = ℚ · e + Σ ⊆ ℝ^ℝ`. -/
def InK (a : ℝ → ℝ) : Prop :=
  ∃ (q : ℚ) (b : ℝ → ℝ), IsCountableSupp b ∧ a = fun r => (q : ℝ) + b r

/-- Membership in `T = ℝ · e + Σ ⊆ ℝ^ℝ`. -/
def InT (t : ℝ → ℝ) : Prop :=
  ∃ (s : ℝ) (b : ℝ → ℝ), IsCountableSupp b ∧ t = fun r => s + b r

/-- The subgroup `K = ℚ · e + Σ ⊆ ℝ^ℝ`, written multiplicatively with the product subspace
topology. -/
@[ext]
structure KSub where
  /-- The underlying function `ℝ → ℝ`. -/
  val : ℝ → ℝ
  /-- Witness that `val ∈ ℚ · e + Σ`. -/
  prop : InK val

instance : CommGroup KSub where
  one := ⟨0, ⟨0, 0, isCountableSupp_zero, by ext; simp⟩⟩
  mul a₁ a₂ := ⟨a₁.val + a₂.val, by
    rcases a₁.prop with ⟨q₁, b₁, hb₁, h₁⟩
    rcases a₂.prop with ⟨q₂, b₂, hb₂, h₂⟩
    refine ⟨q₁ + q₂, b₁ + b₂, isCountableSupp_add hb₁ hb₂, ?_⟩
    ext r
    simp only [h₁, h₂, Pi.add_apply, Rat.cast_add]
    ring⟩
  inv a := ⟨-a.val, by
    rcases a.prop with ⟨q, b, hb, h⟩
    refine ⟨-q, -b, isCountableSupp_neg hb, ?_⟩
    ext r
    simp only [h, Pi.neg_apply, neg_add_rev, Rat.cast_neg]
    ring⟩
  mul_assoc a b c := KSub.ext (add_assoc _ _ _)
  one_mul a := KSub.ext (zero_add _)
  mul_one a := KSub.ext (add_zero _)
  inv_mul_cancel a := KSub.ext (neg_add_cancel _)
  mul_comm a b := KSub.ext (add_comm _ _)

instance : TopologicalSpace KSub :=
  TopologicalSpace.induced KSub.val inferInstance

private lemma continuous_ksub_eval (r : ℝ) : Continuous (fun a : KSub => a.val r) :=
  (continuous_apply r).comp continuous_induced_dom

private lemma t2Space_ksub : T2Space KSub :=
  ⟨fun a b hab => by
    have hne : a.val ≠ b.val := fun h => hab (KSub.ext h)
    obtain ⟨U, V, hUo, hVo, haU, hbV, hdisj⟩ := t2_separation hne
    exact ⟨KSub.val ⁻¹' U, KSub.val ⁻¹' V, hUo.preimage continuous_induced_dom,
      hVo.preimage continuous_induced_dom, haU, hbV, hdisj.preimage _⟩⟩

private lemma isParatopologicalGroup_ksub : IsParatopologicalGroup KSub := by
  rw [IsParatopologicalGroup, continuous_induced_rng]
  refine continuous_pi fun r => ?_
  exact (continuous_ksub_eval r |>.comp continuous_fst).add
    (continuous_ksub_eval r |>.comp continuous_snd)

/-- The subgroup `T = ℝ · e + Σ ⊆ ℝ^ℝ`, written multiplicatively. -/
@[ext]
structure TSub where
  /-- The underlying function `ℝ → ℝ`. -/
  val : ℝ → ℝ
  /-- Witness that `val ∈ ℝ · e + Σ`. -/
  prop : InT val

instance : CommGroup TSub where
  one := ⟨0, ⟨0, 0, isCountableSupp_zero, by ext; simp only [Pi.zero_apply, add_zero]⟩⟩
  mul t₁ t₂ := ⟨t₁.val + t₂.val, by
    rcases t₁.prop with ⟨s₁, b₁, hb₁, h₁⟩
    rcases t₂.prop with ⟨s₂, b₂, hb₂, h₂⟩
    refine ⟨s₁ + s₂, b₁ + b₂, isCountableSupp_add hb₁ hb₂, ?_⟩
    ext r
    simp only [h₁, h₂, Pi.add_apply]
    ring⟩
  inv t := ⟨-t.val, by
    rcases t.prop with ⟨s, b, hb, h⟩
    refine ⟨-s, -b, isCountableSupp_neg hb, ?_⟩
    ext r
    simp only [h, Pi.neg_apply, neg_add_rev]
    ring⟩
  mul_assoc a b c := TSub.ext (add_assoc _ _ _)
  one_mul a := TSub.ext (zero_add _)
  mul_one a := TSub.ext (add_zero _)
  inv_mul_cancel a := TSub.ext (neg_add_cancel _)
  mul_comm a b := TSub.ext (add_comm _ _)

/-- The domain paratopological group `G = S × S × K`. -/
abbrev DomG := Sorg × Sorg × KSub

/-- The codomain group `H = ℝ × T`, written multiplicatively. -/
@[ext]
structure CodH where
  /-- First coordinate in `ℝ`. -/
  fst : ℝ
  /-- Second coordinate in `T = ℝ · e + Σ`. -/
  snd : TSub

instance : CommGroup CodH where
  one := ⟨0, 1⟩
  mul h₁ h₂ := ⟨h₁.fst + h₂.fst, h₁.snd * h₂.snd⟩
  inv h := ⟨-h.fst, h.snd⁻¹⟩
  mul_assoc a b c := CodH.ext (add_assoc _ _ _) (mul_assoc _ _ _)
  one_mul a := CodH.ext (zero_add _) (one_mul _)
  mul_one a := CodH.ext (add_zero _) (mul_one _)
  inv_mul_cancel a := CodH.ext (neg_add_cancel _) (inv_mul_cancel _)
  mul_comm a b := CodH.ext (add_comm _ _) (mul_comm _ _)

/-- The surjective homomorphism `π : G →* H`, `(x, y, a) ↦ (x + y, x · e + a)`. -/
def projHom : DomG →* CodH where
  toFun g := ⟨g.1.val + g.2.1.val, ⟨fun r => g.1.val + g.2.2.val r, by
    rcases g.2.2.prop with ⟨q, b, hb, ha⟩
    exact ⟨g.1.val + (q : ℝ), b, hb, by ext r; simp only [ha]; ring⟩⟩⟩
  map_one' := CodH.ext (by change (0 : ℝ) + 0 = 0; ring)
    (TSub.ext (by ext r; change (0 : ℝ) + 0 = 0; ring))
  map_mul' g₁ g₂ := CodH.ext (by change (g₁.1.val + g₂.1.val) + (g₁.2.1.val + g₂.2.1.val) =
      (g₁.1.val + g₁.2.1.val) + (g₂.1.val + g₂.2.1.val); ring)
    (TSub.ext (by
      ext r
      change (g₁.1.val + g₂.1.val) + (g₁.2.2.val r + g₂.2.2.val r) =
        (g₁.1.val + g₁.2.2.val r) + (g₂.1.val + g₂.2.2.val r)
      ring))

private lemma surjective_projHom : Function.Surjective projHom := by
  rintro ⟨u, ⟨t, ⟨s, b, hb, rfl⟩⟩⟩
  refine ⟨(⟨s⟩, ⟨u - s⟩, ⟨b, ⟨0, b, hb, by ext r; simp only [Rat.cast_zero, zero_add]⟩⟩), ?_⟩
  exact CodH.ext (by change s + (u - s) = u; ring) (TSub.ext (by ext r; rfl))

/-- Equip `CodH` with the quotient topology coinduced by `projHom`. -/
instance : TopologicalSpace CodH :=
  TopologicalSpace.coinduced projHom inferInstance

private lemma isParatopologicalGroup_domG : IsParatopologicalGroup DomG := by
  have h1 : Continuous (fun p : DomG × DomG => p.1.1 * p.2.1) :=
    isParatopologicalGroup_sorg.comp
      ((continuous_fst.comp continuous_fst).prodMk (continuous_fst.comp continuous_snd))
  have h2 : Continuous (fun p : DomG × DomG => p.1.2.1 * p.2.2.1) :=
    isParatopologicalGroup_sorg.comp
      (((continuous_fst.comp continuous_snd).comp continuous_fst).prodMk
        ((continuous_fst.comp continuous_snd).comp continuous_snd))
  have h3 : Continuous (fun p : DomG × DomG => p.1.2.2 * p.2.2.2) :=
    isParatopologicalGroup_ksub.comp
      (((continuous_snd.comp continuous_snd).comp continuous_fst).prodMk
        ((continuous_snd.comp continuous_snd).comp continuous_snd))
  exact h1.prodMk (h2.prodMk h3)

private lemma t2Space_domG : T2Space DomG := by
  have : T2Space Sorg := t2Space_sorg
  have : T2Space KSub := t2Space_ksub
  infer_instance

private lemma continuous_projHom : Continuous projHom :=
  continuous_coinduced_rng

private lemma isOpenMap_projHom : IsOpenMap projHom := by
  intro U hU
  change IsOpen (projHom ⁻¹' (projHom '' U))
  have heq : projHom ⁻¹' (projHom '' U) =
      ⋃ k : {k : DomG // projHom k = 1}, (fun g : DomG => g * k.val) ⁻¹' U := by
    ext g
    simp only [mem_preimage, mem_image, mem_iUnion]
    constructor
    · rintro ⟨u, hu, hgu⟩
      refine ⟨⟨g⁻¹ * u, ?_⟩, ?_⟩
      · rw [map_mul, map_inv, hgu, inv_mul_cancel]
      · simpa only [mul_inv_cancel_left] using hu
    · rintro ⟨⟨k, hk⟩, hgk⟩
      exact ⟨g * k, hgk, by rw [map_mul, hk, mul_one]⟩
  rw [heq]
  refine isOpen_iUnion fun k => hU.preimage ?_
  exact isParatopologicalGroup_domG.comp (continuous_id.prodMk continuous_const)

private lemma isParatopologicalGroup_codH : IsParatopologicalGroup CodH := by
  rw [IsParatopologicalGroup, continuous_def]
  intro W hW
  rw [isOpen_prod_iff]
  rintro h₁ h₂ hh
  obtain ⟨g₁, rfl⟩ := surjective_projHom h₁
  obtain ⟨g₂, rfl⟩ := surjective_projHom h₂
  have hpre : IsOpen ((fun p : DomG × DomG => p.1 * p.2) ⁻¹' (projHom ⁻¹' W)) :=
    (hW.preimage continuous_projHom).preimage isParatopologicalGroup_domG
  have hmem : (g₁, g₂) ∈ (fun p : DomG × DomG => p.1 * p.2) ⁻¹' (projHom ⁻¹' W) := by
    change projHom (g₁ * g₂) ∈ W
    rw [map_mul]
    exact hh
  obtain ⟨U₁, U₂, hU₁, hU₂, hg₁, hg₂, hsub⟩ := isOpen_prod_iff.mp hpre g₁ g₂ hmem
  refine ⟨projHom '' U₁, projHom '' U₂, isOpenMap_projHom U₁ hU₁, isOpenMap_projHom U₂ hU₂,
    ⟨g₁, hg₁, rfl⟩, ⟨g₂, hg₂, rfl⟩, ?_⟩
  rintro ⟨_, _⟩ ⟨⟨u₁, hu₁, rfl⟩, ⟨u₂, hu₂, rfl⟩⟩
  change projHom u₁ * projHom u₂ ∈ W
  rw [← map_mul]
  exact hsub (show (u₁, u₂) ∈ U₁ ×ˢ U₂ from ⟨hu₁, hu₂⟩)

private lemma t2Space_codH : T2Space CodH := by
  let toEucl : CodH → ℝ × (ℝ → ℝ) := fun h => (h.fst, h.snd.val)
  have hcont : Continuous toEucl := by
    rw [continuous_coinduced_dom]
    refine ((continuous_sorg_val.comp continuous_fst).add
      (continuous_sorg_val.comp (continuous_fst.comp continuous_snd))).prodMk ?_
    refine continuous_pi fun r => ?_
    exact (continuous_sorg_val.comp continuous_fst).add
      ((continuous_ksub_eval r).comp (continuous_snd.comp continuous_snd))
  exact ⟨fun h₁ h₂ hne => by
    have hne' : toEucl h₁ ≠ toEucl h₂ := fun heq => hne <|
      CodH.ext (congrArg Prod.fst heq) (TSub.ext (congrArg Prod.snd heq))
    obtain ⟨U, V, hUo, hVo, h1U, h2V, hdisj⟩ := t2_separation hne'
    exact ⟨toEucl ⁻¹' U, toEucl ⁻¹' V, hUo.preimage hcont, hVo.preimage hcont,
      h1U, h2V, hdisj.preimage _⟩⟩

/-- Basic box neighborhood of `1` in `DomG = S × S × K`. -/
private def domBox (ε : ℝ) (F : Finset ℝ) : Set DomG :=
  {g | (0 ≤ g.1.val ∧ g.1.val < ε) ∧ (0 ≤ g.2.1.val ∧ g.2.1.val < ε) ∧
    ∀ r ∈ F, |g.2.2.val r| < ε}

private lemma one_mem_domBox {ε : ℝ} (hε : 0 < ε) (F : Finset ℝ) :
    (1 : DomG) ∈ domBox ε F := by
  refine ⟨⟨le_rfl, hε⟩, ⟨le_rfl, hε⟩, fun r _ => ?_⟩
  change |(0 : ℝ)| < ε
  simpa only [abs_zero] using hε

private lemma isOpen_domBox {ε : ℝ} (F : Finset ℝ) : IsOpen (domBox ε F) := by
  have h1 : IsOpen {g : DomG | 0 ≤ g.1.val ∧ g.1.val < ε} :=
    (isOpen_Ico_sorg 0 ε).preimage continuous_fst
  have h2 : IsOpen {g : DomG | 0 ≤ g.2.1.val ∧ g.2.1.val < ε} :=
    (isOpen_Ico_sorg 0 ε).preimage (continuous_fst.comp continuous_snd)
  have h3 : IsOpen {g : DomG | ∀ r ∈ F, |g.2.2.val r| < ε} := by
    have heq : {g : DomG | ∀ r ∈ F, |g.2.2.val r| < ε} =
        ⋂ r ∈ F, {g : DomG | |g.2.2.val r| < ε} := by ext g; simp only [mem_ofPred_eq, mem_iInter]
    rw [heq]
    exact isOpen_biInter_finset fun r _ =>
      isOpen_lt (continuous_abs.comp ((continuous_ksub_eval r).comp
        (continuous_snd.comp continuous_snd))) continuous_const
  exact h1.inter (h2.inter h3)

private lemma exists_domBox_subset {U : Set DomG} (hUo : IsOpen U) (hU1 : (1 : DomG) ∈ U) :
    ∃ (ε : ℝ) (F : Finset ℝ), 0 < ε ∧ domBox ε F ⊆ U := by
  classical
  obtain ⟨U₁, U₂₃, hU₁o, hU₂₃o, h1₁, h1₂₃, hsub1⟩ := isOpen_prod_iff.mp hUo 1 1 hU1
  obtain ⟨U₂, U₃, hU₂o, hU₃o, h1₂, h1₃, hsub2⟩ := isOpen_prod_iff.mp hU₂₃o 1 1 h1₂₃
  obtain ⟨ε₁, hε₁, hbox₁⟩ := hU₁o 1 h1₁
  obtain ⟨ε₂, hε₂, hbox₂⟩ := hU₂o 1 h1₂
  have hU₃_nhds : U₃ ∈ 𝓝 (1 : KSub) := hU₃o.mem_nhds h1₃
  rw [nhds_induced, Filter.mem_comap] at hU₃_nhds
  obtain ⟨W, hW_nhds, hW_sub⟩ := hU₃_nhds
  rw [nhds_pi, Filter.mem_pi] at hW_nhds
  obtain ⟨I, hIfin, t, ht_nhds, ht_sub⟩ := hW_nhds
  let F : Finset ℝ := hIfin.toFinset
  have hδ : ∀ r : ℝ, ∃ δ : ℝ, 0 < δ ∧ ∀ y : ℝ, |y| < δ → y ∈ t r := fun r => by
    obtain ⟨δ, hδpos, hball⟩ := Metric.mem_nhds_iff.mp (ht_nhds r)
    refine ⟨δ, hδpos, fun y hy => hball ?_⟩
    rw [Metric.mem_ball, Real.dist_eq]
    change |y - 0| < δ
    simpa only [sub_zero] using hy
  choose δ hδpos hδsub using hδ
  let εK : ℝ := if hne : F.Nonempty then F.inf' hne δ else 1
  have hεK_pos : 0 < εK := by
    dsimp only [εK]
    split_ifs with hne
    · exact (Finset.lt_inf'_iff hne).mpr fun r _ => hδpos r
    · exact zero_lt_one
  let ε : ℝ := min (min ε₁ ε₂) εK
  have hε_pos : 0 < ε := lt_min (lt_min hε₁ hε₂) hεK_pos
  refine ⟨ε, F, hε_pos, fun g hg => ?_⟩
  have hε_le₁ : ε ≤ ε₁ := le_trans (min_le_left _ _) (min_le_left _ _)
  have hε_le₂ : ε ≤ ε₂ := le_trans (min_le_left _ _) (min_le_right _ _)
  have hε_leK : ε ≤ εK := min_le_right _ _
  have hg₁ : g.1 ∈ U₁ := hbox₁ g.1 hg.1.1 (by change g.1.val < 0 + ε₁; linarith [hg.1.2])
  have hg₂ : g.2.1 ∈ U₂ := hbox₂ g.2.1 hg.2.1.1 (by change g.2.1.val < 0 + ε₂; linarith [hg.2.1.2])
  have hg₃ : g.2.2 ∈ U₃ := by
    apply hW_sub
    apply ht_sub
    intro r hrI
    have hrF : r ∈ F := hIfin.mem_toFinset.mpr hrI
    have hne : F.Nonempty := ⟨r, hrF⟩
    have hle : εK ≤ δ r := by
      dsimp only [εK]
      rw [dite_eq_left_of_eq_true (eq_true hne)]
      exact Finset.inf'_le δ hrF
    exact hδsub r (g.2.2.val r) (lt_of_lt_of_le (hg.2.2 r hrF) (le_trans hε_leK hle))
  exact hsub1 ⟨hg₁, hsub2 ⟨hg₂, hg₃⟩⟩

private lemma hausdorffNumber_domG_le : hausdorffNumber DomG ≤ ℵ₀ := by
  apply csInf_le ⟨0, fun _ _ => zero_le⟩
  intro U hUo hU1
  obtain ⟨ε, F, hε, hbox⟩ := exists_domBox_subset hUo hU1
  let V : ℕ → Set DomG := fun n =>
    {g | (0 ≤ g.1.val ∧ g.1.val < 1 / ((n : ℝ) + 1)) ∧
         (0 ≤ g.2.1.val ∧ g.2.1.val < 1 / ((n : ℝ) + 1)) ∧
         ∀ r ∈ F, |g.2.2.val r| < ε / 2}
  have hVopen : ∀ n, IsOpen (V n) := fun n => by
    have h1 : IsOpen {g : DomG | 0 ≤ g.1.val ∧ g.1.val < 1 / ((n : ℝ) + 1)} :=
      (isOpen_Ico_sorg 0 _).preimage continuous_fst
    have h2 : IsOpen {g : DomG | 0 ≤ g.2.1.val ∧ g.2.1.val < 1 / ((n : ℝ) + 1)} :=
      (isOpen_Ico_sorg 0 _).preimage (continuous_fst.comp continuous_snd)
    have h3 : IsOpen {g : DomG | ∀ r ∈ F, |g.2.2.val r| < ε / 2} := by
      have heq : {g : DomG | ∀ r ∈ F, |g.2.2.val r| < ε / 2} =
          ⋂ r ∈ F, {g : DomG | |g.2.2.val r| < ε / 2} := by ext g; simp only [mem_ofPred_eq,
              mem_iInter]
      rw [heq]
      exact isOpen_biInter_finset fun r _ =>
        isOpen_lt (continuous_abs.comp ((continuous_ksub_eval r).comp
          (continuous_snd.comp continuous_snd))) continuous_const
    exact h1.inter (h2.inter h3)
  have hV1 : ∀ n, (1 : DomG) ∈ V n := fun n =>
    ⟨⟨le_rfl, by positivity⟩, ⟨le_rfl, by positivity⟩,
     fun r _ => by change |(0 : ℝ)| < ε / 2; rw [abs_zero]; positivity⟩
  refine ⟨range V, mk_range_le.trans (by simp only [mk_eq_aleph0, Std.le_refl]), ?_, ?_⟩
  · rintro _ ⟨n, rfl⟩
    exact ⟨hVopen n, hV1 n⟩
  · intro z hz
    apply hbox
    have hx0 : z.1.val = 0 := by
      by_contra hne
      have habs : 0 < |z.1.val| := abs_pos.mpr hne
      obtain ⟨n, hn⟩ := exists_nat_gt (1 / |z.1.val|)
      have hmem := mem_iInter₂.mp hz (V n) ⟨n, rfl⟩
      rcases hmem with ⟨x, hxV, y, hyV, rfl⟩
      have hpos : (0 : ℝ) < (n : ℝ) + 1 := by positivity
      have hval : (x * y⁻¹).1.val = x.1.val - y.1.val := sub_eq_add_neg _ _
      have hlt : 1 / ((n : ℝ) + 1) < |x.1.val - y.1.val| := by
        have hlt1 : 1 / |x.1.val - y.1.val| < (n : ℝ) + 1 := by rw [← hval]; linarith
        rw [div_lt_iff₀ hpos]
        have hlt2 := (div_lt_iff₀ (hval ▸ habs)).mp hlt1
        linarith
      have hbound : |x.1.val - y.1.val| < 1 / ((n : ℝ) + 1) := by
        rw [abs_lt]
        exact ⟨by linarith [hxV.1.1, hyV.1.2], by linarith [hxV.1.2, hyV.1.1]⟩
      linarith
    have hy0 : z.2.1.val = 0 := by
      by_contra hne
      have habs : 0 < |z.2.1.val| := abs_pos.mpr hne
      obtain ⟨n, hn⟩ := exists_nat_gt (1 / |z.2.1.val|)
      have hmem := mem_iInter₂.mp hz (V n) ⟨n, rfl⟩
      rcases hmem with ⟨x, hxV, y, hyV, rfl⟩
      have hpos : (0 : ℝ) < (n : ℝ) + 1 := by positivity
      have hval : (x * y⁻¹).2.1.val = x.2.1.val - y.2.1.val := sub_eq_add_neg _ _
      have hlt : 1 / ((n : ℝ) + 1) < |x.2.1.val - y.2.1.val| := by
        have hlt1 : 1 / |x.2.1.val - y.2.1.val| < (n : ℝ) + 1 := by rw [← hval]; linarith
        rw [div_lt_iff₀ hpos]
        have hlt2 := (div_lt_iff₀ (hval ▸ habs)).mp hlt1
        linarith
      have hbound : |x.2.1.val - y.2.1.val| < 1 / ((n : ℝ) + 1) := by
        rw [abs_lt]
        exact ⟨by linarith [hxV.2.1.1, hyV.2.1.2], by linarith [hxV.2.1.2, hyV.2.1.1]⟩
      linarith
    have hk : ∀ r ∈ F, |z.2.2.val r| < ε := by
      intro r hr
      have hmem := mem_iInter₂.mp hz (V 0) ⟨0, rfl⟩
      rcases hmem with ⟨x, hxV, y, hyV, rfl⟩
      change |x.2.2.val r + (-y.2.2.val r)| < ε
      calc |x.2.2.val r + (-y.2.2.val r)|
          ≤ |x.2.2.val r| + |-y.2.2.val r| := abs_add_le _ _
        _ = |x.2.2.val r| + |y.2.2.val r| := by rw [abs_neg]
        _ < ε / 2 + ε / 2 := add_lt_add (hxV.2.2 r hr) (hyV.2.2 r hr)
        _ = ε := add_halves ε
    exact ⟨⟨by linarith, by linarith⟩, ⟨by linarith, by linarith⟩, hk⟩

private lemma sqrt_two_ne_rat (q : ℚ) : Real.sqrt 2 ≠ (q : ℝ) := by
  intro h
  have hsq : (2 : ℝ) = ((q : ℝ) ^ 2) := by
    rw [← h, Real.sq_sqrt (by norm_num : (0 : ℝ) ≤ 2)]
  have hqsq : (q : ℚ) ^ 2 = 2 := by exact_mod_cast hsq.symm
  have hnum : (q.num : ℤ) ^ 2 = 2 * (q.den : ℤ) ^ 2 := by
    have hqeq : ((q.num : ℚ) / (q.den : ℚ)) ^ 2 = 2 := by
      simpa only [Rat.num_div_den] using hqsq
    have hden0 : (q.den : ℚ) ≠ 0 := Nat.cast_ne_zero.mpr q.den_nz
    have hq2 : (q.num : ℚ) ^ 2 = 2 * (q.den : ℚ) ^ 2 := by
      rw [div_pow, div_eq_iff (pow_ne_zero 2 hden0)] at hqeq
      linarith
    exact_mod_cast hq2
  have hnat2 : (2 : ℕ) ∣ q.num.natAbs := by
    have h2sq : (2 : ℤ) ∣ q.num ^ 2 := ⟨(q.den : ℤ) ^ 2, hnum⟩
    have hnat : (2 : ℕ) ∣ q.num.natAbs ^ 2 := by
      have : ((2 : ℕ) : ℤ) ∣ (((q.num.natAbs ^ 2 : ℕ) : ℤ)) := by
        simpa only [Nat.cast_ofNat, Nat.cast_pow, Nat.cast_natAbs, Int.cast_abs, Int.cast_eq,
            sq_abs] using h2sq
      exact Int.ofNat_dvd.mp this
    exact Nat.Prime.dvd_of_dvd_pow Nat.prime_two hnat
  have h2dvd_num : (2 : ℤ) ∣ q.num := Int.ofNat_dvd_left.mpr hnat2
  rcases h2dvd_num with ⟨k, hk⟩
  have h2dvd_den : (2 : ℕ) ∣ q.den := by
    have hden_sq : (q.den : ℤ) ^ 2 = 2 * k ^ 2 := by
      have : 4 * k ^ 2 = 2 * (q.den : ℤ) ^ 2 := by rw [← hnum, hk]; ring
      linarith
    have hnat : (2 : ℕ) ∣ q.den ^ 2 := by
      have : ((2 : ℕ) : ℤ) ∣ (((q.den ^ 2 : ℕ) : ℤ)) := ⟨k ^ 2, by simpa using hden_sq⟩
      exact Int.ofNat_dvd.mp this
    exact Nat.Prime.dvd_of_dvd_pow Nat.prime_two hnat
  have hcop : Nat.Coprime q.num.natAbs q.den := q.reduced
  have hdvd1 : (2 : ℕ) ∣ 1 := by
    rw [← hcop.gcd_eq_one]
    exact Nat.dvd_gcd hnat2 h2dvd_den
  omega

private lemma hausdorffNumber_codH_nonempty :
    ({κ : Cardinal.{0} | ∀ U : Set CodH, IsOpen U → (1 : CodH) ∈ U →
      ∃ 𝒱 : Set (Set CodH), #𝒱 ≤ κ ∧ (∀ V ∈ 𝒱, IsOpen V ∧ (1 : CodH) ∈ V) ∧
        (⋂ V ∈ 𝒱, {z : CodH | ∃ x ∈ V, ∃ y ∈ V, z = x * y⁻¹}) ⊆ U}).Nonempty := by
  have : T2Space CodH := t2Space_codH
  refine ⟨#(Set CodH), fun U _ hU1 =>
    ⟨{V : Set CodH | IsOpen V ∧ (1 : CodH) ∈ V}, mk_set_le _, fun _ hV => hV, fun z hz => ?_⟩⟩
  by_cases hz1 : z = 1
  · rwa [hz1]
  · exfalso
    obtain ⟨O₁, O₂, hO₁, hO₂, h1O₁, hzO₂, hdisj⟩ := t2_separation (Ne.symm hz1)
    have hmul_cont : Continuous (fun x : CodH => z * x) :=
      isParatopologicalGroup_codH.comp (continuous_const.prodMk continuous_id)
    let V : Set CodH := O₁ ∩ (fun x : CodH => z * x) ⁻¹' O₂
    have hVo : IsOpen V := hO₁.inter (hO₂.preimage hmul_cont)
    have hV1 : (1 : CodH) ∈ V := ⟨h1O₁, by simpa only [mem_preimage, mul_one] using hzO₂⟩
    rcases mem_iInter₂.mp hz V ⟨hVo, hV1⟩ with ⟨x, hxV, y, hyV, hzeq⟩
    have hxO₁ : x ∈ O₁ := hxV.1
    have hxO₂ : x ∈ O₂ := by
      have : z * y ∈ O₂ := hyV.2
      rwa [hzeq, inv_mul_cancel_right] at this
    exact Set.disjoint_left.mp hdisj hxO₁ hxO₂

private lemma not_hausdorffNumber_codH_le_aleph0 : ¬ hausdorffNumber CodH ≤ ℵ₀ := by
  classical
  intro hle
  have hmem : hausdorffNumber CodH ∈
      {κ : Cardinal.{0} | ∀ U : Set CodH, IsOpen U → (1 : CodH) ∈ U →
        ∃ 𝒱 : Set (Set CodH), #𝒱 ≤ κ ∧ (∀ V ∈ 𝒱, IsOpen V ∧ (1 : CodH) ∈ V) ∧
          (⋂ V ∈ 𝒱, {z : CodH | ∃ x ∈ V, ∃ y ∈ V, z = x * y⁻¹}) ⊆ U} :=
    csInf_mem hausdorffNumber_codH_nonempty
  let W₀ : Set DomG := domBox 1 ∅
  let U : Set CodH := projHom '' W₀
  have hUo : IsOpen U := isOpenMap_projHom W₀ (isOpen_domBox ∅)
  have hU1 : (1 : CodH) ∈ U := ⟨1, one_mem_domBox zero_lt_one ∅, map_one projHom⟩
  obtain ⟨𝒱, h𝒱card, h𝒱open, h𝒱sub⟩ := hmem U hUo hU1
  have h𝒱count : 𝒱.Countable := Cardinal.mk_le_aleph0_iff.mp (h𝒱card.trans hle)
  have hchoose : ∀ V : 𝒱, ∃ (ε : ℝ) (F : Finset ℝ), 0 < ε ∧ domBox ε F ⊆ projHom ⁻¹' V.val :=
    fun V => exists_domBox_subset ((h𝒱open V.val V.property).1.preimage continuous_projHom)
      (by simpa only [mem_preimage, map_one] using (h𝒱open V.val V.property).2)
  choose εV FV hεV hBV using hchoose
  let F : Set ℝ := ⋃ V : 𝒱, (FV V : Set ℝ)
  have : Countable 𝒱 := h𝒱count.to_subtype
  have hFcount : F.Countable := countable_iUnion fun V => (FV V).countable_toSet
  let bStar : ℝ → ℝ := fun r => if r ∈ F then -Real.sqrt 2 else 0
  have hbStar : IsCountableSupp bStar := by
    refine hFcount.mono fun r hr => ?_
    by_contra hrF
    exact hr (by simp only [hrF, ↓reduceIte, bStar])
  let zStar : CodH := ⟨0, ⟨fun r => Real.sqrt 2 + bStar r, ⟨Real.sqrt 2, bStar, hbStar, rfl⟩⟩⟩
  have hzNotU : zStar ∉ U := by
    rintro ⟨g, hgW₀, hge⟩
    have hxy0 : g.1.val + g.2.1.val = 0 := congrArg CodH.fst hge
    have hx0 : g.1.val = 0 := by linarith [hgW₀.1.1, hgW₀.2.1.1]
    have ha_eq : g.2.2.val = fun r => Real.sqrt 2 + bStar r := by
      have ht := congrArg (fun h : CodH => h.snd.val) hge
      ext r
      have htr := congrFun ht r
      change g.1.val + g.2.2.val r = Real.sqrt 2 + bStar r at htr
      linarith
    rcases g.2.2.prop with ⟨q, b', hb', hq⟩
    have hdiff : IsCountableSupp (fun _ : ℝ => Real.sqrt 2 - (q : ℝ)) := by
      have heq : (fun _ : ℝ => Real.sqrt 2 - (q : ℝ)) = b' + (-bStar) := by
        ext r
        have hr1 := congrFun ha_eq r
        have hr2 := congrFun hq r
        simp only [Pi.add_apply, Pi.neg_apply]
        linarith
      rw [heq]
      exact isCountableSupp_add hb' (isCountableSupp_neg hbStar)
    have hzero := eq_zero_of_const_countableSupp hdiff
    exact sqrt_two_ne_rat q (sub_eq_zero.mp hzero)
  have hzInInter : zStar ∈ ⋂ V ∈ 𝒱, {z : CodH | ∃ x ∈ V, ∃ y ∈ V, z = x * y⁻¹} := by
    refine mem_iInter₂.mpr fun V hV => ?_
    let V' : 𝒱 := ⟨V, hV⟩
    obtain ⟨q, hq1, hq2⟩ := exists_rat_btwn
      (by linarith [hεV V'] : Real.sqrt 2 - εV V' < Real.sqrt 2 + εV V')
    let x : ℝ := Real.sqrt 2 - (q : ℝ)
    have hxabs : |x| < εV V' := abs_lt.mpr ⟨by linarith, by linarith⟩
    let a : KSub := ⟨fun r => (q : ℝ) + bStar r, ⟨q, bStar, hbStar, rfl⟩⟩
    let g₁ : DomG := (⟨max x 0⟩, ⟨max (-x) 0⟩, a)
    let g₂ : DomG := (⟨max (-x) 0⟩, ⟨max x 0⟩, 1)
    have hg₁ : g₁ ∈ domBox (εV V') (FV V') := by
      refine ⟨⟨le_max_right _ _, max_lt (abs_lt.mp hxabs).2 (hεV V')⟩,
        ⟨le_max_right _ _, max_lt (by linarith [(abs_lt.mp hxabs).1]) (hεV V')⟩, fun r hr => ?_⟩
      have hrF : r ∈ F := mem_iUnion.mpr ⟨V', hr⟩
      change |(q : ℝ) + bStar r| < εV V'
      have hb : bStar r = -Real.sqrt 2 := by simp only [hrF, ↓reduceIte, bStar]
      rw [hb]
      rw [abs_lt]
      exact ⟨by linarith, by linarith⟩
    have hg₂ : g₂ ∈ domBox (εV V') (FV V') := by
      refine ⟨⟨le_max_right _ _, max_lt (by linarith [(abs_lt.mp hxabs).1]) (hεV V')⟩,
        ⟨le_max_right _ _, max_lt (abs_lt.mp hxabs).2 (hεV V')⟩, fun r _ => ?_⟩
      change |(0 : ℝ)| < εV V'
      simpa only [abs_zero] using hεV V'
    refine ⟨projHom g₁, hBV V' hg₁, projHom g₂, hBV V' hg₂, ?_⟩
    rw [← map_inv, ← map_mul]
    have hmax : max x 0 - max (-x) 0 = x := by
      rcases le_total x 0 with hxle | hxge
      · rw [max_eq_right hxle, max_eq_left (by linarith)]; ring
      · rw [max_eq_left hxge, max_eq_right (by linarith)]; ring
    refine CodH.ext ?_ (TSub.ext ?_)
    · change (0 : ℝ) = (max x 0 + -max (-x) 0) + (max (-x) 0 + -max x 0)
      ring
    · ext r
      change Real.sqrt 2 + bStar r = (max x 0 + -max (-x) 0) + ((q : ℝ) + bStar r + -(0 : ℝ))
      have : max x 0 + -max (-x) 0 = x := by linarith [hmax]
      rw [this]
      dsimp only [x]
      ring
  exact hzNotU (h𝒱sub hzInInter)

/-- Disproof of `RecentProgress3Part2.TkachenkoOpenHomomorphismPreservesHausdorffNumber`
(TBE-OP-4670). -/
theorem disproved : ¬ TkachenkoOpenHomomorphismPreservesHausdorffNumber := by
  intro h
  have hle := h DomG CodH projHom
    isParatopologicalGroup_domG t2Space_domG
    isParatopologicalGroup_codH t2Space_codH
    continuous_projHom isOpenMap_projHom surjective_projHom
  exact not_hausdorffNumber_codH_le_aleph0 (hle.trans hausdorffNumber_domG_le)

end TopologyByExample.OpenProblems.Solutions.TbeOp4670

end
end _Consolidated_006

-- Source: WdsNotDs/Basic.lean
section _Consolidated_007

/-!
# A normal space weakly determined by a selection: the space and its selection

The point set is `Pt`: a point `p`, the finite binary strings `str s`, and the infinite binary
sequences `br c`. The weak selection `psi` chooses

* between two strings, the one with the smaller code (`Encodable.encode`), and a string over `p`;
* between two sequences, the lexicographically smaller one;
* `p` over a sequence;
* between a string `s` and a sequence `b`: `b` if `s` is a prefix of `b`, and `s` otherwise.

`Pt` carries the selection topology of `psi`, so it is weakly determined by a selection by
definition. This file computes the rays of `psi` and the neighbourhoods of `p`: every
neighbourhood of `p` contains a set `nbhdP F H` obtained by removing finitely many strings and the
prefixes of finitely many sequences.

The construction was proposed by an AI model (OpenAI's Codex, GPT-6.2 Astra) asked for help on
this problem, and checked by the agents and by Lean. It is not taken from a published source, is
not claimed as new, and has not been checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.WdsNotDs

open TopologyByExample.OpenProblems.RecentProgress3Part2

/-- The points: `p`, the finite binary strings, and the infinite binary sequences. -/
inductive Pt : Type
  /-- The special point. -/
  | p : Pt
  /-- A finite binary string (an isolated point). -/
  | str : List Bool → Pt
  /-- An infinite binary sequence (a point of the Cantor set). -/
  | br : (ℕ → Bool) → Pt

/-- `IsPre s c`: the string `s` is a prefix of the sequence `c`. -/
def IsPre (s : List Bool) (c : ℕ → Bool) : Prop :=
  ∀ i (h : i < s.length), c i = s[i]

/-- The string of the first `n` values of `c`. -/
def pre (c : ℕ → Bool) (n : ℕ) : List Bool :=
  List.ofFn fun i : Fin n => c i

@[simp] theorem length_pre (c : ℕ → Bool) (n : ℕ) : (pre c n).length = n := by
  simp only [pre, List.length_ofFn]

theorem isPre_pre_iff {c d : ℕ → Bool} {n : ℕ} : IsPre (pre c n) d ↔ ∀ i < n, d i = c i := by
  simp only [IsPre, pre, List.length_ofFn, List.getElem_ofFn]

theorem isPre_pre (c : ℕ → Bool) (n : ℕ) : IsPre (pre c n) c :=
  isPre_pre_iff.2 fun _ _ => rfl

/-- The weak selection on `Pt`. -/
noncomputable def psi : Pt × Pt → Pt
  | (.p, .p) => .p
  | (.p, .str s) => .str s
  | (.str s, .p) => .str s
  | (.p, .br _) => .p
  | (.br _, .p) => .p
  | (.str s, .str t) => by
      classical exact if Encodable.encode s ≤ Encodable.encode t then .str s else .str t
  | (.br c, .br d) => by
      classical exact if toLex c ≤ toLex d then .br c else .br d
  | (.str s, .br b) => by
      classical exact if IsPre s b then .br b else .str s
  | (.br b, .str s) => by
      classical exact if IsPre s b then .br b else .str s

theorem isWeakSelectionMap_psi : IsWeakSelectionMap psi := by
  classical
  refine ⟨?_, ?_⟩
  · rintro (_ | s | c) (_ | t | d) <;> simp only [psi]
    · split_ifs with h₁ h₂ h₂
      · exact congrArg Pt.str (Encodable.encode_injective (le_antisymm h₁ h₂))
      · rfl
      · rfl
      · exact ((le_total _ _).elim h₁ h₂).elim
    · split_ifs with h₁ h₂ h₂
      · exact congrArg Pt.br (toLex.injective (le_antisymm h₁ h₂))
      · rfl
      · rfl
      · exact ((le_total _ _).elim h₁ h₂).elim
  · rintro (_ | s | c) (_ | t | d) <;> simp only [psi] <;> (try split_ifs) <;> simp

/-- The topology of `Pt`: the selection topology of `psi`. -/
noncomputable instance : TopologicalSpace Pt := selectionTopology psi

/-- `Pt` is weakly determined by a selection. -/
theorem isWdsSpace : IsWdsSpace Pt := ⟨psi, isWeakSelectionMap_psi, rfl⟩

/-- The left ray at `x`: the points selected over `x`. -/
def rayL (x : Pt) : Set Pt := {y | y ≠ x ∧ psi (y, x) = y}

/-- The right ray at `x`: the points over which `x` is selected. -/
def rayR (x : Pt) : Set Pt := {y | y ≠ x ∧ psi (x, y) = x}

theorem isOpen_rayL (x : Pt) : IsOpen (rayL x) :=
  TopologicalSpace.GenerateOpen.basic _ (Or.inl ⟨x, rfl⟩)

theorem isOpen_rayR (x : Pt) : IsOpen (rayR x) :=
  TopologicalSpace.GenerateOpen.basic _ (Or.inr ⟨x, rfl⟩)

/-! ### The ray table -/

section rays

variable {s t : List Bool} {b c : ℕ → Bool}

@[simp] theorem p_notMem_rayL_str : Pt.p ∉ rayL (.str s) := by simp [rayL, psi]
@[simp] theorem p_mem_rayR_str : Pt.p ∈ rayR (.str s) := by simp [rayR, psi]

@[simp] theorem str_mem_rayL_str :
    Pt.str t ∈ rayL (.str s) ↔ Encodable.encode t < Encodable.encode s := by
  classical
  simp only [rayL, psi, mem_ofPred_eq, ne_eq, Pt.str.injEq]
  constructor
  · rintro ⟨hne, h⟩
    split_ifs at h with hle
    · exact lt_of_le_of_ne hle fun he => hne (Encodable.encode_injective he)
    · exact absurd (Pt.str.inj h).symm hne
  · intro h
    exact ⟨fun he => by subst he; exact lt_irrefl _ h, by simp only [h.le, ↓reduceIte]⟩

@[simp] theorem str_mem_rayR_str :
    Pt.str t ∈ rayR (.str s) ↔ Encodable.encode s < Encodable.encode t := by
  classical
  simp only [rayR, psi, mem_ofPred_eq, ne_eq, Pt.str.injEq]
  constructor
  · rintro ⟨hne, h⟩
    split_ifs at h with hle
    · exact lt_of_le_of_ne hle fun he => hne (Encodable.encode_injective he).symm
    · exact absurd (Pt.str.inj h) hne
  · intro h
    exact ⟨fun he => by subst he; exact lt_irrefl _ h, by simp only [h.le, ↓reduceIte]⟩

@[simp] theorem br_mem_rayL_str : Pt.br c ∈ rayL (.str s) ↔ IsPre s c := by
  classical
  simp only [rayL, psi, mem_ofPred_eq, ne_eq, reduceCtorEq, not_false_eq_true, true_and]
  split_ifs with h <;> simp [h]

@[simp] theorem br_mem_rayR_str : Pt.br c ∈ rayR (.str s) ↔ ¬ IsPre s c := by
  classical
  simp only [rayR, psi, mem_ofPred_eq, ne_eq, reduceCtorEq, not_false_eq_true, true_and]
  split_ifs with h <;> simp [h]

@[simp] theorem p_notMem_rayL_p : Pt.p ∉ rayL .p := by simp [rayL]
@[simp] theorem p_notMem_rayR_p : Pt.p ∉ rayR .p := by simp [rayR]
@[simp] theorem str_mem_rayL_p : Pt.str s ∈ rayL .p := by simp [rayL, psi]
@[simp] theorem str_notMem_rayR_p : Pt.str s ∉ rayR .p := by simp [rayR, psi]
@[simp] theorem br_notMem_rayL_p : Pt.br c ∉ rayL .p := by simp [rayL, psi]
@[simp] theorem br_mem_rayR_p : Pt.br c ∈ rayR .p := by simp [rayR, psi]

@[simp] theorem p_mem_rayL_br : Pt.p ∈ rayL (.br b) := by simp [rayL, psi]
@[simp] theorem p_notMem_rayR_br : Pt.p ∉ rayR (.br b) := by simp [rayR, psi]

@[simp] theorem str_mem_rayL_br : Pt.str s ∈ rayL (.br b) ↔ ¬ IsPre s b := by
  classical
  simp only [rayL, psi, mem_ofPred_eq, ne_eq, reduceCtorEq, not_false_eq_true, true_and]
  split_ifs with h <;> simp [h]

@[simp] theorem str_mem_rayR_br : Pt.str s ∈ rayR (.br b) ↔ IsPre s b := by
  classical
  simp only [rayR, psi, mem_ofPred_eq, ne_eq, reduceCtorEq, not_false_eq_true, true_and]
  split_ifs with h <;> simp [h]

@[simp] theorem br_mem_rayL_br : Pt.br c ∈ rayL (.br b) ↔ toLex c < toLex b := by
  classical
  simp only [rayL, psi, mem_ofPred_eq, ne_eq, Pt.br.injEq]
  constructor
  · rintro ⟨hne, h⟩
    split_ifs at h with hle
    · exact lt_of_le_of_ne hle fun he => hne (toLex.injective he)
    · exact absurd (Pt.br.inj h).symm hne
  · intro h
    exact ⟨fun he => by subst he; exact lt_irrefl _ h, by simp only [h.le, ↓reduceIte]⟩

@[simp] theorem br_mem_rayR_br : Pt.br c ∈ rayR (.br b) ↔ toLex b < toLex c := by
  classical
  simp only [rayR, psi, mem_ofPred_eq, ne_eq, Pt.br.injEq]
  constructor
  · rintro ⟨hne, h⟩
    split_ifs at h with hle
    · exact lt_of_le_of_ne hle fun he => hne (toLex.injective he).symm
    · exact absurd (Pt.br.inj h) hne
  · intro h
    exact ⟨fun he => by subst he; exact lt_irrefl _ h, by simp only [h.le, ↓reduceIte]⟩

end rays

/-! ### The two pieces -/

/-- The compact piece: the infinite sequences. -/
def K : Set Pt := range Pt.br

@[simp] theorem p_notMem_K : Pt.p ∉ K := by simp [K]
@[simp] theorem str_notMem_K (s : List Bool) : Pt.str s ∉ K := by simp [K]
@[simp] theorem br_mem_K (c : ℕ → Bool) : Pt.br c ∈ K := ⟨c, rfl⟩

theorem rayR_p : rayR .p = K := by
  ext (_ | s | c) <;> simp

theorem isOpen_K : IsOpen K := rayR_p ▸ isOpen_rayR _

theorem isOpen_compl_K : IsOpen Kᶜ := by
  have h : Kᶜ = rayL .p ∪ rayL (.br fun _ => false) := by
    ext (_ | s | c)
    · simp only [mem_compl_iff, p_notMem_K, not_false_eq_true, mem_union, p_notMem_rayL_p,
        p_mem_rayL_br, or_true]
    · simp only [mem_compl_iff, str_notMem_K, not_false_eq_true, mem_union, str_mem_rayL_p,
        str_mem_rayL_br, true_or]
    · simp only [mem_compl_iff, br_mem_K, not_true_eq_false, mem_union, br_notMem_rayL_p,
        br_mem_rayL_br, false_or, false_iff]
      exact not_lt.2 (Pi.toLex_monotone (β := fun _ : ℕ => Bool) fun _ => Bool.false_le _)
  exact h ▸ (isOpen_rayL _).union (isOpen_rayL _)

theorem isClopen_K : IsClopen K := ⟨isOpen_compl_iff.1 isOpen_compl_K, isOpen_K⟩

/-! ### Neighbourhoods of `p` -/

/-- The basic neighbourhood of `p` that omits the strings in `F` and the prefixes of the
sequences in `H`. -/
def nbhdP (F : Finset (List Bool)) (H : Finset (ℕ → Bool)) : Set Pt :=
  {y | y = .p ∨ ∃ s, y = .str s ∧ s ∉ F ∧ ∀ c ∈ H, ¬ IsPre s c}

theorem nbhdP_anti {F F' : Finset (List Bool)} {H H' : Finset (ℕ → Bool)} (hF : F ⊆ F')
    (hH : H ⊆ H') : nbhdP F' H' ⊆ nbhdP F H := by
  rintro y (rfl | ⟨s, rfl, hs, hc⟩)
  · exact Or.inl rfl
  · exact Or.inr ⟨s, rfl, fun h => hs (hF h), fun c hc' => hc c (hH hc')⟩

/-- A generic form of `nhds_generateFrom`: a filter containing every generator through `a`
is finer than the neighbourhood filter of `a`. -/
theorem le_nhds_selectionTopology {Y : Type*} (f : Y × Y → Y) (a : Y) (G : Filter Y)
    (h : ∀ x, a ≠ x → f (a, x) = a → {y : Y | y ≠ x ∧ f (y, x) = y} ∈ G)
    (h' : ∀ x, a ≠ x → f (x, a) = x → {y : Y | y ≠ x ∧ f (x, y) = x} ∈ G) :
    G ≤ @nhds Y (selectionTopology f) a := by
  rw [TopologicalSpace.nhds_generateFrom]
  refine le_iInf₂ fun g ⟨hag, hg⟩ => le_principal_iff.2 ?_
  rcases hg with ⟨x, rfl⟩ | ⟨x, rfl⟩
  · exact h x hag.1 hag.2
  · exact h' x hag.1 hag.2

/-- Every neighbourhood of `p` contains a set `nbhdP F H`. -/
theorem exists_nbhdP_subset {S : Set Pt} (hS : S ∈ 𝓝 Pt.p) :
    ∃ F H, nbhdP F H ⊆ S := by
  classical
  set G : Filter Pt := ⨅ FH : Finset (List Bool) × Finset (ℕ → Bool), 𝓟 (nbhdP FH.1 FH.2)
  have hdir : Directed (· ≥ ·) fun FH : Finset (List Bool) × Finset (ℕ → Bool) =>
      𝓟 (nbhdP FH.1 FH.2) := by
    intro FH FH'
    refine ⟨(FH.1 ∪ FH'.1, FH.2 ∪ FH'.2), ?_, ?_⟩ <;> simp only [ge_iff_le, principal_mono]
    · exact nbhdP_anti Finset.subset_union_left Finset.subset_union_left
    · exact nbhdP_anti Finset.subset_union_right Finset.subset_union_right
  have hmem : ∀ T : Set Pt, (∃ F H, nbhdP F H ⊆ T) → T ∈ G := by
    rintro T ⟨F, H, hT⟩
    exact mem_iInf_of_mem (F, H) (mem_principal.2 hT)
  have hle : G ≤ 𝓝 Pt.p := by
    refine le_nhds_selectionTopology psi Pt.p G (fun x hx hpx => hmem _ ?_)
      (fun x hx hpx => hmem _ ?_)
    · -- left rays through `p`: only at sequences
      rcases x with _ | s | b
      · exact absurd rfl hx
      · exact absurd ⟨hx, hpx⟩ (p_notMem_rayL_str (s := s))
      · refine ⟨∅, {b}, ?_⟩
        rintro y (rfl | ⟨t, rfl, -, ht⟩)
        · exact p_mem_rayL_br
        · exact str_mem_rayL_br.2 (ht b (Finset.mem_singleton_self b))
    · -- right rays through `p`: only at strings
      rcases x with _ | s | b
      · exact absurd rfl hx
      · have hfin : {t : List Bool | Encodable.encode t ≤ Encodable.encode s}.Finite :=
          (Set.finite_Iic _).preimage Encodable.encode_injective.injOn
        refine ⟨hfin.toFinset, ∅, ?_⟩
        rintro y (rfl | ⟨t, rfl, ht, -⟩)
        · exact p_mem_rayR_str
        · simp only [Finite.mem_toFinset, mem_ofPred_eq, not_le] at ht
          exact str_mem_rayR_str.2 ht
      · exact absurd ⟨hx, hpx⟩ (p_notMem_rayR_br (b := b))
  obtain ⟨FH, hFH⟩ := (mem_iInf_of_directed hdir S).1 (hle hS)
  exact ⟨FH.1, FH.2, mem_principal.1 hFH⟩

end TopologyByExample.OpenProblems.Solutions.WdsNotDs

end
end _Consolidated_007

-- Source: TbeOp0476.lean
section _Consolidated_008

/-!
# TBE-OP-0476: Hausdorff first-countable paratopological groups are submetrizable

Arhangel'skiĭ's Problem 3.11, repeated by Tkachenko as Problem 8.7 of his chapter of *Recent
Progress in General Topology III*, asks whether every Hausdorff first-countable paratopological
group admits a coarser metrizable topology. T. Banakh and A. Ravsky answered yes (*Each regular
paratopological group is completely regular*, Proc. Amer. Math. Soc. 145 (2017), Theorem 4 and
Corollary 8; arXiv:1410.1504, read directly): for a Hausdorff paratopological group the
quasi-Roelcke uniformity is separated and coarser than the topology, and it is countably
generated when the group is first countable.

**This file contains no new mathematics.** The theorem is already formalized as
`TopologyByExample.OpenProblems.Solutions.ParatopologicalSubmetrizable.submetrizableSpace`
(written for TBE-OP-2423, the version of the same question for regular groups), and the proof
below is a one-line application of it.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0476

open TopologyByExample.OpenProblems

/-- **TBE-OP-0476** holds: every Hausdorff first-countable paratopological group is
submetrizable. -/
theorem proved :
    RecentProgress3Part2.ArhangelskiiFirstCountableHausdorffParatopGroupSubmetrizable := by
  intro G _ _ hG _ _
  exact ParatopologicalSubmetrizable.submetrizableSpace hG

end TopologyByExample.OpenProblems.Solutions.TbeOp0476

end
end _Consolidated_008

-- Source: TbeOp1328.lean
section _Consolidated_009

/-!
# No continuous splitting of Minkowski sums in `ℝ³`

We disprove `RepovsSemenovMinkowskiSumContinuousSplittingEuclidean`:
closed convex subsets of `ℝ^n` need not admit continuous splitting maps `a : A + B → A`,
`b : A + B → B` with `c = a(c) + b(c)`: it fails for `n = 3`.

The answer is negative by M. V. Balashov and D. Repovš, "On the splitting problem for selections",
J. Math. Anal. Appl. 355 (2009), 277–287 (arXiv:0807.3104), Example 1.1, where compact convex sets
in `ℝ³` built from an upper unit half-circle at height `0`, a lower half-circle at height `1` and a
vertical unit segment are shown to admit no continuous splitting, by an exposed-point argument. The
exposed-point idea is the source's. The sets formalized here are a simplified variant of that
example (a closed convex hull of two planar regions at heights `0` and `1`, with test points at
constant height `1`): the reference and this variant were proposed by an AI model (OpenAI's Codex,
GPT-6.2 Astra) asked for help on this problem, and checked by the agents and by Lean. In the
formalization the half-disks are further replaced by parabolic regions `v₀ + v₁² ≤ 1`, so that the
exposing functionals are polynomial; see `TbeOp1328.not_exists_continuous`. The set `A` is then
closed and convex but unbounded, whereas the source's sets are compact; the question asks only for
closed convex sets, so both examples answer it. Only the continuity of `a` is used.

Not claimed as new. Not checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1328

open TopologyByExample.OpenProblems.RecentProgress3Part2

/-- A convex set in the sense of Mathlib is convex in the sense of `IsRealConvex`. -/
theorem isRealConvex_of_convex {S : Set (Fin 3 → ℝ)} (hS : Convex ℝ S) : IsRealConvex S :=
  fun _ hx _ hy t ht0 ht1 => hS hx hy (sub_nonneg.2 ht1) ht0 (by ring)

/-- The continuous splitting problem for Minkowski sums of closed convex sets
(Euclidean case) has a negative answer. -/
theorem disproved : ¬ RepovsSemenovMinkowskiSumContinuousSplittingEuclidean := by
  intro h
  obtain ⟨a, b, ha, -, hab⟩ := h 3 setA setB isClosed_setA
    (isRealConvex_of_convex convex_setA) isClosed_setB (isRealConvex_of_convex convex_setB)
  exact not_exists_continuous ⟨a, ha, fun c => by rw [hab c]; simp⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp1328

end
end _Consolidated_009

-- Source: TbeOp1767.lean
section _Consolidated_010

/-!
# No continuous splitting of Minkowski sums in Banach spaces

We disprove `RepovsSemenovMinkowskiSumContinuousSplittingBanach`:
closed convex subsets of a Banach space need not admit continuous splitting maps
`a : A + B → A`, `b : A + B → B` with `c = a(c) + b(c)`. The counterexample lives in
`Fin 3 → ℝ` with its sup norm, which is a Banach space.

The answer is negative by M. V. Balashov and D. Repovš, "On the splitting problem for selections",
J. Math. Anal. Appl. 355 (2009), 277–287 (arXiv:0807.3104), Example 1.1, where compact convex sets
in `ℝ³` built from an upper unit half-circle at height `0`, a lower half-circle at height `1` and a
vertical unit segment are shown to admit no continuous splitting, by an exposed-point argument. The
exposed-point idea is the source's. The sets formalized here are a simplified variant of that
example (a closed convex hull of two planar regions at heights `0` and `1`, with test points at
constant height `1`): the reference and this variant were proposed by an AI model (OpenAI's Codex,
GPT-6.2 Astra) asked for help on this problem, and checked by the agents and by Lean. In the
formalization the half-disks are further replaced by parabolic regions `v₀ + v₁² ≤ 1`, so that the
exposing functionals are polynomial; see `TbeOp1328.not_exists_continuous`. The set `A` is then
closed and convex but unbounded, whereas the source's sets are compact; the question asks only for
closed convex sets, so both examples answer it. Only the continuity of `a` is used.

Not claimed as new. Not checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1767

open TopologyByExample.OpenProblems.RecentProgress3Part2
open TopologyByExample.OpenProblems.Solutions.TbeOp1328 (setA setB isClosed_setA convex_setA
  isClosed_setB convex_setB not_exists_continuous)

/-- A convex set in the sense of Mathlib is convex in the sense of `IsRealConvex`. -/
theorem isRealConvex_of_convex {S : Set (Fin 3 → ℝ)} (hS : Convex ℝ S) : IsRealConvex S :=
  fun _ hx _ hy t ht0 ht1 => hS hx hy (sub_nonneg.2 ht1) ht0 (by ring)

/-- The continuous splitting problem for Minkowski sums of closed convex sets
(Banach case) has a negative answer. -/
theorem disproved : ¬ RepovsSemenovMinkowskiSumContinuousSplittingBanach := by
  intro h
  obtain ⟨a, b, ha, -, hab⟩ := h (Fin 3 → ℝ) setA setB inferInstance isClosed_setA
    (isRealConvex_of_convex convex_setA) isClosed_setB (isRealConvex_of_convex convex_setB)
  exact not_exists_continuous ⟨a, ha, fun c => by rw [hab c]; simp⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp1767

end
end _Consolidated_010

-- Source: TbeOp0752/Matrix.lean
section _Consolidated_011

/-!
# Matrix tests for almost disjoint families

These definitions record the scalar diagonal and uniform off-diagonal tail conditions
used in the matrix argument of Koszmider and Laustsen.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0752

open Set Filter Topology

/-- A real matrix with uniformly bounded absolute row sums. -/
def BoundedRows (M : ℕ → ℕ → ℝ) : Prop :=
  ∃ C : ℝ, ∀ k : ℕ, ∀ s : Finset ℕ, ∑ n ∈ s, |M k n| ≤ C

/-- The sum on the columns of the branch has a limit along its rows. -/
def Accepts (M : ℕ → ℕ → ℝ) (b : Set ℕ) : Prop :=
  ∃ c : ℝ, Tendsto (fun k ↦ ∑' n, b.indicator (M k) n) (atTop ⊓ 𝓟 b) (𝓝 c)

/-- Uniform control of the off-diagonal tails from one branch to another. -/
def Tails (M : ℕ → ℕ → ℝ) (rows cols : Set ℕ) : Prop :=
  ∀ ε : ℝ, 0 < ε → ∃ N : ℕ, ∀ k ∈ rows, ∀ s : Finset ℕ,
    (∀ n ∈ s, n ∈ cols ∧ N ≤ n ∧ n ≠ k) → ∑ n ∈ s, |M k n| ≤ ε

/-- On this set the diagonal converges and the off-diagonal tails vanish uniformly. -/
def Good (M : ℕ → ℕ → ℝ) (b : Set ℕ) : Prop :=
  (∃ c : ℝ, Tendsto (fun k ↦ M k k) (atTop ⊓ 𝓟 b) (𝓝 c)) ∧ Tails M b b

/-- An accepted family forces a common limit for the diagonal, outside countably many branches,
and gives uniform bounds from each remaining branch to every other one. -/
def Controls (A : Set (Set ℕ)) (M : ℕ → ℕ → ℝ) : Prop :=
  ∃ (c : ℝ) (s : Set A), s.Countable ∧ ∀ a : A, a ∉ s →
    Tendsto (fun k ↦ M k k) (atTop ⊓ 𝓟 a.val) (𝓝 c) ∧
    ∀ b : A, b ∉ s → Tails M a.val b.val

/-- A family on which all but countably many acceptances imply scalar control. -/
def Few (A : Set (Set ℕ)) : Prop :=
  ∀ M : ℕ → ℕ → ℝ, BoundedRows M → {a : A | ¬ Accepts M a.val}.Countable → Controls A M

end TopologyByExample.OpenProblems.Solutions.TbeOp0752

end
end _Consolidated_011

-- Source: TbeOp2007.lean
section _Consolidated_012

/-!
# TBE-OP-2007: first-countable Tychonoff paratopological groups are Dieudonné complete

Problem 8.8 of Tkachenko's chapter of *Recent Progress in General Topology III* (Problem 6.9.1 of
Arhangel'skiĭ and Tkachenko, *Topological Groups and Related Structures*) asks whether every
first-countable Tychonoff paratopological group is Dieudonné complete. M. Tkachenko's report on
solutions to the book's open problems (Questions Answers Gen. Topology 37 (2019), items 40 and
41, read) records the answer yes, crediting T. Banakh and A. Ravsky (*Each regular
paratopological group is completely regular*, Proc. Amer. Math. Soc. 145 (2017); arXiv:1410.1504,
read). Their Corollary 8 says that every Hausdorff first-countable paratopological group is
submetrizable, and a Tychonoff submetrizable space is Dieudonné complete. The latter is a
standard fact, stated without proof by F. Lin and C. Liu (*On paratopological groups*,
arXiv:1302.4190, after Corollary 3.9, read), who note that it bears on this question; the proof
of it formalized here is our own write-up of a standard argument.

Both ingredients are formalized: the first in
`TopologyByExample.OpenProblems.Solutions.ParatopologicalSubmetrizable` (already in the library),
the second in `TopologyByExample.OpenProblems.Solutions.SubmetrizableDieudonne`.

Here Dieudonné completeness (`RecentProgress3Part2.IsDieudonneComplete`) means being `T₃.₅`
and having a complete uniformity inducing the topology.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2007

open TopologyByExample.OpenProblems

/-- **TBE-OP-2007** holds: every first-countable Tychonoff paratopological group is Dieudonné
complete. -/
theorem proved :
    RecentProgress3Part2.ArhangelskiiTkachenkoFirstCountableTychonoffParatopDieudonneComplete := by
  intro G _ _ hG _ _
  have := ParatopologicalSubmetrizable.submetrizableSpace hG
  exact ⟨inferInstance, SubmetrizableDieudonne.exists_completeSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp2007

end
end _Consolidated_012

-- Source: TbeOp3101/Menger.lean
section _Consolidated_013

/-!
# Productively Lindelöf spaces of cardinality at most `ℵ₁` are Menger

The main result, `menger_of_productivelyLindelof_of_mk_le_aleph_one`, says that a productively
Lindelöf space `X` of cardinality at most `ℵ₁` is Menger. No separation axiom is used.

Suppose the open covers `𝒰 n` witness that `X` is not Menger. Since `X` is Lindelöf, each `𝒰 n`
has a countable subcover `U n 0, U n 1, …`; let `h x n` be the least `k` with `x ∈ U n k`. The
failure of the Menger property says that no `g : ℕ → ℕ` bounds every `h x` at some coordinate:
for every `g` some `x` has `g n < h x n` for all `n`. Order `X` by an injection into the initial
ordinal of `ℵ₁`, so that every initial segment is countable, and choose for each `x` a function
`s x` eventually above `h x'` for all `x'` up to `x`. The family `S` of the `s x` meets each
pointwise bounded set in a countable set, so the Michael-type space over `S` is Lindelöf
(`MichaelSpace.lindelofSpace`). In the product of `X` with that space, the set of pairs `(x, y)`
with `y n ≤ h x n` for all `n` is closed and projects onto the isolated points of `S`; hence `S` is
countable. But a countable `S` is eventually dominated by a single function, against the choice of
`h`.

The result is Corollary 8 of F. D. Tall, "Productively Lindelöf spaces may all be D", Canad. Math.
Bull. 56 (2013) 203–212 (numbering and statement read in the arXiv version, arXiv:1104.2794v1),
whose proof goes through a theorem of Alas, Aurichi, Junqueira and Tall on spaces of countable
type. The argument formalized here is a different, direct one. It was proposed by an AI model
(OpenAI's Codex, GPT-6.2 Astra) and checked by the agents and by Lean; the Michael-type space
resembles the one in Tall's proof of his Lemma 1. Not claimed as new; not checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology Cardinal
open TopologyByExample.SelectionPrinciples TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.RecentProgress3Part2

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3101

/-- Countably many functions `ℕ → ℕ` are eventually bounded by a single function. -/
theorem exists_eventuallyLE_of_countable {F : Set (ℕ → ℕ)} (hF : F.Countable) :
    ∃ g : ℕ → ℕ, ∀ f ∈ F, f ≤ᶠ[atTop] g := by
  obtain ⟨φ, hφ⟩ := (hF.insert 0).exists_eq_range (insert_nonempty _ _)
  refine ⟨fun n => ∑ j ∈ Finset.range (n + 1), φ j n, fun f hf => ?_⟩
  obtain ⟨i, rfl⟩ : f ∈ range φ := hφ ▸ mem_insert_of_mem _ hf
  filter_upwards [eventually_ge_atTop i] with n hn
  exact Finset.single_le_sum (f := fun j => φ j n) (fun _ _ => Nat.zero_le _)
    (Finset.mem_range.2 (Nat.lt_succ_of_le hn))

/-- A Lindelöf set all of whose points are isolated is countable. -/
theorem countable_of_isLindelof_of_isOpen_singleton {Y : Type*} [TopologicalSpace Y]
    {A : Set Y} (hA : IsLindelof A) (h : ∀ y ∈ A, IsOpen ({y} : Set Y)) : A.Countable := by
  obtain ⟨r, hr, hAr⟩ := hA.elim_countable_subcover (fun y : A => ({y.val} : Set Y))
    (fun y => h y.val y.property) (fun y hy => mem_iUnion.2 ⟨⟨y, hy⟩, rfl⟩)
  refine (hr.image Subtype.val).mono fun y hy => ?_
  obtain ⟨j, hj, hyj⟩ := mem_iUnion₂.1 (hAr hy)
  exact ⟨j, hj, (mem_singleton_iff.1 hyj).symm⟩

/-- A productively Lindelöf space is Lindelöf. -/
theorem lindelofSpace_of_isProductivelyLindelof {X : Type} [TopologicalSpace X]
    (hX : IsProductivelyLindelof X) : LindelofSpace X := by
  have := hX PUnit inferInstance
  refine ⟨?_⟩
  have h := (isLindelof_univ (X := X × PUnit)).image continuous_fst
  rwa [image_univ_of_surjective Prod.fst_surjective] at h

/-- An open cover of a Lindelöf space has a subcover indexed by `ℕ`. -/
theorem exists_seq_subcover {X : Type*} [TopologicalSpace X] [LindelofSpace X]
    {𝒰 : Set (Set X)} (h𝒰 : IsOpenCover 𝒰) :
    ∃ U : ℕ → Set X, (∀ k, U k ∈ 𝒰) ∧ ∀ x, ∃ k, x ∈ U k := by
  obtain ⟨r, hr, hcov⟩ := isLindelof_univ.elim_countable_subcover (fun u : 𝒰 => (u : Set X))
    (fun u => h𝒰.isOpen u u.property) fun x _ => by
      obtain ⟨u, hu, hx⟩ := h𝒰.covers x
      exact mem_iUnion.2 ⟨⟨u, hu⟩, hx⟩
  obtain ⟨u₀, hu₀⟩ := h𝒰.nonempty
  obtain ⟨U, hU⟩ := ((hr.image Subtype.val).insert u₀).exists_eq_range (insert_nonempty _ _)
  refine ⟨U, fun k => ?_, fun x => ?_⟩
  · have hk : U k ∈ insert u₀ (Subtype.val '' r) := hU ▸ mem_range_self k
    rcases hk with hk | ⟨u, -, hu⟩
    · exact hk ▸ hu₀
    · exact hu ▸ u.property
  · obtain ⟨u, hu, hx⟩ := mem_iUnion₂.1 (hcov (mem_univ x))
    obtain ⟨k, hk⟩ : (u : Set X) ∈ range U := hU ▸ mem_insert_of_mem _ ⟨u, hu, rfl⟩
    exact ⟨k, hk ▸ hx⟩

/-- Every productively Lindelöf space of cardinality at most `ℵ₁` is Menger. -/
theorem menger_of_productivelyLindelof_of_mk_le_aleph_one {X : Type} [TopologicalSpace X]
    (hX : IsProductivelyLindelof X) (hcard : #X ≤ ℵ₁) : IsMengerSpace X := by
  classical
  have := lindelofSpace_of_isProductivelyLindelof hX
  intro 𝒰 h𝒰
  by_contra hno
  choose U hU𝒰 hUcov using fun n => exists_seq_subcover (h𝒰 n)
  -- `h x n` is the first index of a member of the subcover `U n` containing `x`
  let h : X → ℕ → ℕ := fun x n => Nat.find (hUcov n x)
  have hmem : ∀ x n, x ∈ U n (h x n) := fun x n => Nat.find_spec (hUcov n x)
  have hopen : ∀ n k, IsOpen {x | h x n ≤ k} := by
    intro n k
    have heq : {x | h x n ≤ k} = ⋃ j ∈ Iic k, U n j := by
      ext x
      simp only [mem_ofPred_eq, h, Nat.find_le_iff, mem_iUnion, mem_Iic, exists_prop]
    rw [heq]
    exact isOpen_biUnion fun j _ => (h𝒰 n).isOpen _ (hU𝒰 n j)
  -- the failure of the Menger property
  have key : ∀ g : ℕ → ℕ, ∃ x, ∀ n, g n < h x n := by
    intro g
    by_contra hg
    push Not at hg
    apply hno
    refine ⟨fun n => U n '' Iic (g n),
      fun n => ⟨(finite_Iic _).image _, image_subset_iff.2 fun j _ => hU𝒰 n j⟩, ?_⟩
    refine ⟨⟨⟨U 0 0, mem_iUnion.2 ⟨0, 0, Nat.zero_le _, rfl⟩⟩, fun x => ?_, fun huniv => ?_⟩, ?_⟩
    · obtain ⟨n, hn⟩ := hg x
      exact ⟨U n (h x n), mem_iUnion.2 ⟨n, h x n, hn, rfl⟩, hmem x n⟩
    · obtain ⟨n, j, -, hj⟩ := mem_iUnion.1 huniv
      exact (h𝒰 n).not_univ (hj ▸ hU𝒰 n j)
    · intro V hV
      obtain ⟨n, j, -, rfl⟩ := mem_iUnion.1 hV
      exact (h𝒰 n).isOpen _ (hU𝒰 n j)
  -- an order on `X` with countable initial segments
  obtain ⟨e⟩ : Nonempty (X ↪ (ℵ₁ : Cardinal.{0}).ord.ToType) := by
    rw [← Cardinal.le_def]
    simpa only [ord_aleph, mk_toType, Ordinal.card_omega] using hcard
  have hIio : ∀ x, {x' | e x' < e x}.Countable := by
    intro x
    have hc : (Iio (e x)).Countable := by
      rw [← le_aleph0_iff_set_countable, ← lt_aleph_one_iff]
      simpa using Cardinal.mk_Iio_lt (e x) (by simp)
    exact hc.preimage e.injective
  have hIic : ∀ x, {x' | e x' ≤ e x}.Countable := by
    intro x
    refine ((hIio x).insert x).mono fun x' hx' => ?_
    rcases (show e x' ≤ e x from hx').lt_or_eq with hlt | heq
    · exact mem_insert_of_mem _ hlt
    · exact mem_insert_iff.2 (Or.inl (e.injective heq))
  have hdom : ∀ x, ∃ σ : ℕ → ℕ, ∀ x', e x' ≤ e x → h x' ≤ᶠ[atTop] σ := by
    intro x
    obtain ⟨σ, hσ⟩ := exists_eventuallyLE_of_countable ((hIic x).image h)
    exact ⟨σ, fun x' hx' => hσ _ ⟨x', hx', rfl⟩⟩
  choose s hs using hdom
  -- only countably many `s x` lie below a given function
  have hS : ∀ g : ℕ → ℕ, {σ ∈ range s | ∀ n, σ n ≤ g n}.Countable := by
    intro g
    obtain ⟨x₀, hx₀⟩ := key g
    refine ((hIio x₀).image s).mono ?_
    rintro _ ⟨⟨x, rfl⟩, hxg⟩
    refine ⟨x, ?_, rfl⟩
    by_contra hlt
    obtain ⟨n, hn⟩ := (hs x x₀ (not_lt.1 hlt)).exists
    exact lt_irrefl _ ((hn.trans (hxg n)).trans_lt (hx₀ n))
  have := MichaelSpace.lindelofSpace hS
  have : LindelofSpace (X × MichaelSpace (range s)) := hX _ inferInstance
  let E : Set (X × MichaelSpace (range s)) := {p | ∀ n, p.2.val n ≤ (h p.1 n : ℕ∞)}
  have hE : IsClosed E := by
    have heq : Eᶜ = ⋃ n, ⋃ k : ℕ,
        {x | h x n ≤ k} ×ˢ {y : MichaelSpace (range s) | (k : ℕ∞) < y.val n} := by
      ext ⟨x, y⟩
      simp only [E, mem_compl_iff, mem_ofPred_eq, not_forall, not_le, mem_iUnion, mem_prod]
      constructor
      · rintro ⟨n, hn⟩
        exact ⟨n, h x n, le_rfl, hn⟩
      · rintro ⟨n, k, hk, hlt⟩
        exact ⟨n, lt_of_le_of_lt (by exact_mod_cast hk) hlt⟩
    rw [← isOpen_compl_iff, heq]
    exact isOpen_iUnion fun n => isOpen_iUnion fun k => (hopen n k).prod
      (isOpen_lt continuous_const ((continuous_apply n).comp MichaelSpace.continuous_val))
  have hA : (Prod.snd '' E).Countable := by
    refine countable_of_isLindelof_of_isOpen_singleton (hE.isLindelof.image continuous_snd) ?_
    rintro _ ⟨⟨x, y⟩, hxy, rfl⟩
    refine MichaelSpace.isOpen_singleton ?_
    rcases y.val_mem with ⟨n, hn⟩ | hy
    · have := hxy n
      simp only [hn, top_le_iff] at this
      exact absurd this (ENat.natCast_ne_top _)
    · exact hy
  -- hence `range s` is countable
  have hcinj : Function.Injective fun (σ : ℕ → ℕ) (n : ℕ) => (σ n : ℕ∞) := by
    intro σ τ hστ
    funext n
    simpa only [Nat.cast_inj] using congrFun hστ n
  have hScount : (range s).Countable := by
    refine ((hA.image MichaelSpace.val).preimage hcinj).mono ?_
    rintro σ hσ
    obtain ⟨x, hx⟩ := key σ
    refine ⟨MichaelSpace.mk (fun n => (σ n : ℕ∞)) (Or.inr ⟨σ, hσ, rfl⟩),
      ⟨⟨x, MichaelSpace.mk (fun n => (σ n : ℕ∞)) (Or.inr ⟨σ, hσ, rfl⟩)⟩, fun n => ?_, rfl⟩, rfl⟩
    change ((σ n : ℕ) : ℕ∞) ≤ (h x n : ℕ∞)
    exact_mod_cast (hx n).le
  obtain ⟨g, hg⟩ := exists_eventuallyLE_of_countable hScount
  obtain ⟨x, hx⟩ := key g
  obtain ⟨n, hn⟩ := ((hs x x le_rfl).trans (hg _ (mem_range_self x))).exists
  exact lt_irrefl _ (hn.trans_lt (hx n))

end TopologyByExample.OpenProblems.Solutions.TbeOp3101

end
end _Consolidated_013

-- Source: TbeOp3749/Selection.lean
section _Consolidated_014

/-!
# A continuous selection on three-point sets of the sine curve with two limit points

Let `X = G ∪ {(0, 1), (0, -1)}`, `G` the graph of `sin t⁻¹` over `(0, 1]`. Only the two added
points have first coordinate `0`, and points of `G` are determined by their first coordinate.
Hence a three-point subset `K` of `X` has a unique point of largest first coordinate: if two
distinct points of `K` shared the largest first coordinate, it would be `0`, and `K` would lie in
the two-point set `{(0, 1), (0, -1)}`.

Selecting that point is continuous on `[X]³` in the Vietoris topology. Given `K` with selected
point `a`, choose `r` strictly between `a`'s first coordinate and those of the other points of `K`.
For an open `W ∋ a`, put `V = W ∩ {x₁ > r}`. The Vietoris-open set of all `K'` contained in
`V ∪ {x₁ < r}` and meeting `V` contains `K`, and for every such `K'` the point of largest first
coordinate lies in `V`, hence in `W`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Filter Set Topology TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.RecentProgress3Part2

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3749

/-- Every nonempty finite set of points of the space has a point of largest first coordinate. -/
theorem exists_max (K : ExactNSubsetSpace Space 3) :
    ∃ a ∈ K.val.val, ∀ b ∈ K.val.val, b.val.1 ≤ a.val.1 :=
  Set.exists_max_image _ (fun b : Space ↦ b.val.1) K.property.1 K.val.property.2

/-- The selection: a point of largest first coordinate. -/
noncomputable def sel (K : ExactNSubsetSpace Space 3) : Space := Classical.choose (exists_max K)

/-- The selected point lies in the set. -/
theorem sel_mem (K : ExactNSubsetSpace Space 3) : sel K ∈ K.val.val :=
  (Classical.choose_spec (exists_max K)).1

/-- The selected point has the largest first coordinate. -/
theorem le_sel (K : ExactNSubsetSpace Space 3) {b : Space} (hb : b ∈ K.val.val) :
    b.val.1 ≤ (sel K).val.1 :=
  (Classical.choose_spec (exists_max K)).2 b hb

/-- In a three-point set, a point of largest first coordinate is the only one. -/
theorem lt_of_max {K : Set Space} (hK : K.ncard = 3) {a : Space}
    (hmax : ∀ b ∈ K, b.val.1 ≤ a.val.1) {b : Space} (hb : b ∈ K) (hba : b ≠ a) :
    b.val.1 < a.val.1 := by
  refine (hmax b hb).lt_of_ne fun heq ↦ ?_
  rcases (fst_nonneg a).lt_or_eq with hpos | hzero
  · exact hba (eq_of_fst_eq b a heq (heq ▸ hpos))
  · have hsub : K ⊆ {topPt, botPt} := fun c hc ↦ by
      have hc0 : c.val.1 = 0 := le_antisymm (hzero ▸ hmax c hc) (fst_nonneg c)
      rcases eq_top_or_bot_of_fst_eq_zero c hc0 with rfl | rfl
      · exact mem_insert _ _
      · exact mem_insert_of_mem _ rfl
    have h1 := Set.ncard_le_ncard hsub
    have h2 := Set.ncard_insert_le topPt ({botPt} : Set Space)
    rw [Set.ncard_singleton] at h2
    omega

/-- The selected point has strictly the largest first coordinate. -/
theorem lt_sel (K : ExactNSubsetSpace Space 3) {b : Space} (hb : b ∈ K.val.val)
    (hne : b ≠ sel K) : b.val.1 < (sel K).val.1 :=
  lt_of_max K.property.2 (fun _ hc ↦ le_sel K hc) hb hne

/-- A three-point set has a first-coordinate threshold separating the selected point from the
others. -/
theorem exists_threshold (K : ExactNSubsetSpace Space 3) :
    ∃ r : ℝ, r < (sel K).val.1 ∧ ∀ b ∈ K.val.val, b ≠ sel K → b.val.1 < r := by
  have hne : (K.val.val \ {sel K}).Nonempty := by
    by_contra h
    rw [not_nonempty_iff_eq_empty, sdiff_eq_empty] at h
    have := Set.ncard_le_ncard h
    rw [Set.ncard_singleton, K.property.2] at this
    omega
  obtain ⟨m, hm, hmax⟩ :=
    Set.exists_max_image _ (fun b : Space ↦ b.val.1) (K.property.1.sdiff) hne
  have hm' : m.val.1 < (sel K).val.1 := lt_sel K hm.1 hm.2
  refine ⟨(m.val.1 + (sel K).val.1) / 2, by linarith, fun b hb hbne ↦ ?_⟩
  have := hmax b ⟨hb, hbne⟩
  linarith

/-- The selection is continuous on `[X]³`. -/
theorem continuous_sel : Continuous sel := by
  refine continuous_iff_continuousAt.2 fun K ↦ ?_
  refine ((nhds_basis_opens (sel K)).tendsto_right_iff).2 fun W ⟨haW, hW⟩ ↦ ?_
  obtain ⟨r, hra, hr⟩ := exists_threshold K
  set V : Set Space := W ∩ {x | r < x.val.1}
  set L : Set Space := {x | x.val.1 < r}
  have hcont : Continuous fun x : Space ↦ x.val.1 := continuous_fst.comp continuous_subtypeVal
  have hV : IsOpen V := hW.inter (isOpen_lt continuous_const hcont)
  have hL : IsOpen L := isOpen_lt hcont continuous_const
  have hA : IsOpen {F : VietorisHyperspace Space | F.val ⊆ V ∪ L} :=
    TopologicalSpace.isOpen_generateFrom_of_mem (Or.inl ⟨V ∪ L, hV.union hL, rfl⟩)
  have hB : IsOpen {F : VietorisHyperspace Space | (F.val ∩ V).Nonempty} :=
    TopologicalSpace.isOpen_generateFrom_of_mem (Or.inr ⟨V, hV, rfl⟩)
  have hN : IsOpen ({K' : ExactNSubsetSpace Space 3 | K'.val.val ⊆ V ∪ L} ∩
      {K' | (K'.val.val ∩ V).Nonempty}) :=
    (hA.preimage continuous_subtypeVal).inter (hB.preimage continuous_subtypeVal)
  have hKV : sel K ∈ V := ⟨haW, hra⟩
  have hKN : K ∈ ({K' : ExactNSubsetSpace Space 3 | K'.val.val ⊆ V ∪ L} ∩
      {K' | (K'.val.val ∩ V).Nonempty}) := by
    refine ⟨fun b hb ↦ ?_, ⟨sel K, sel_mem K, hKV⟩⟩
    by_cases hba : b = sel K
    · exact Or.inl (hba ▸ hKV)
    · exact Or.inr (hr b hb hba)
  filter_upwards [hN.mem_nhds hKN] with K' ⟨hsub, z, hzK, hzV⟩
  have hz : r < (sel K').val.1 := lt_of_lt_of_le hzV.2 (le_sel K' hzK)
  rcases hsub (sel_mem K') with h | h
  · exact h.1
  · exact absurd h (not_lt.2 hz.le)

/-- The space `G ∪ {(0, 1), (0, -1)}` has a continuous selection on `[X]³`. -/
theorem hasExactNSelection : HasExactNSelection Space 3 :=
  ⟨sel, continuous_sel, sel_mem⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp3749

end
end _Consolidated_014

-- Source: TbeOp4517.lean
section _Consolidated_015

/-!
# A Ball-proximal selector on a nonseparable metric space

Problem TBE-OP-4517 (V. Gutev, *Selections and hyperspaces*, Recent Progress in General Topology
III, Problem 5.31, Ball-proximal case) asks for a strongly zero-dimensional nonseparable metric
space `(X, d)` such that `ℱ(X)` has a `τ_{ΔB(d)}`-continuous selection. The space of `Levels.lean`
is one. The selector chooses the tip whenever possible, and otherwise the first label on the
deepest occupied level. For an isolated selected point a single closed ball is exactly the set
of points preferred to it, and every point outside that ball has uniformly positive distance
from every point inside, so the fibre of the selector is open. The same selector is continuous
for the Ball topology (`continuous_ball`).

The construction and proof were written by an AI model (OpenAI's Codex, GPT-6.2 Astra) and
checked by Claude agents and by Lean.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

public section

open Set Filter Topology TopologicalSpace
open TopologyByExample.OpenProblems.RecentProgress3Part2

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4517

open Point

private abbrev X := Point true
private abbrev Hyp := VietorisHyperspace X

private def Best (F : Hyp) (x : X) : Prop :=
  x ∈ F.val ∧ match x with
    | tip => True
    | node n a => ∀ y ∈ F.val, y ∉ earlier n a

private theorem exists_best (F : Hyp) : ∃ x, Best F x := by
  classical
  by_cases ht : tip ∈ F.val
  · exact ⟨tip, ht, trivial⟩
  obtain ⟨r, hr, hball⟩ := open_iff_tip.mp F.property.1.isOpen_compl ht
  obtain ⟨N, hN⟩ : ∃ N, weight N < r := exists_pow_lt_of_lt_one hr (by norm_num)
  let L := {n | ∃ a, node n a ∈ F.val}
  have hb : BddAbove L := by
    refine ⟨N, ?_⟩
    rintro m ⟨a, ha⟩
    by_contra! hm
    exact hball (node m a) ((weight_anti hm).trans hN) ha
  have hne : L.Nonempty := by
    obtain ⟨x, hx⟩ := F.property.2
    cases x with
    | tip => exact (ht hx).elim
    | node n a => exact ⟨n, a, hx⟩
  let m := sSup L
  let A := {a | node m a ∈ F.val}
  have hA : A.Nonempty := Nat.sSup_mem hne hb
  refine ⟨node m (wellFounded_lt.min A hA), wellFounded_lt.min_mem A hA, ?_⟩
  rintro ( _ | ⟨j, a⟩ ) hy
  · exact (ht hy).elim
  · change ¬ (m < j ∨ j = m ∧ a < wellFounded_lt.min A hA)
    rintro (hj | ⟨rfl, ha⟩)
    · exact hj.not_ge (le_csSup hb (show j ∈ L from ⟨a, hy⟩))
    · exact wellFounded_lt.not_lt_min A hy ha

/-- Select the tip, or the least label on the deepest level meeting the closed set. -/
noncomputable def selectPoint (F : VietorisHyperspace (Point true)) : Point true :=
  (exists_best F).choose

private theorem best_select (F : Hyp) : Best F (selectPoint F) := (exists_best F).choose_spec

/-- The selected point belongs to the input closed set. -/
theorem selectPoint_mem (F : VietorisHyperspace (Point true)) : selectPoint F ∈ F.val :=
  (best_select F).1

private theorem eq_node_of_best {F : Hyp} {n : ℕ} {a : Label} (hx : Best F (node n a)) :
    selectPoint F = node n a := by
  have hs := best_select F
  cases e : selectPoint F with
  | tip =>
    rw [e] at hs
    exact (hx.2 tip hs.1 trivial).elim
  | node m c =>
    rw [e] at hs
    have h₁ := hx.2 _ hs.1
    have h₂ := hs.2 _ hx.1
    change ¬ (n < m ∨ m = n ∧ c < a) at h₁
    change ¬ (m < n ∨ n = m ∧ a < c) at h₂
    have : m = n := by omega
    subst m
    have : c = a := le_antisymm (le_of_not_gt fun h ↦ h₂ (Or.inr ⟨rfl, h⟩))
      (le_of_not_gt fun h ↦ h₁ (Or.inr ⟨rfl, h⟩))
    rw [this]

private theorem select_min_height (F : Hyp) (y : X) (hy : y ∈ F.val) :
    height (selectPoint F) ≤ height y := by
  have hs := best_select F
  cases e : selectPoint F with
  | tip => cases y with
    | tip => exact le_rfl
    | node m c => exact (weight_pos m).le
  | node n a =>
    rw [e] at hs
    cases y with
    | tip => exact (hs.2 tip hy trivial).elim
    | node m c =>
      exact weight_anti.antitone (le_of_not_gt fun h ↦ hs.2 _ hy (Or.inl h))

private def hit (U : Set X) : Set Hyp := {F | (F.val ∩ U).Nonempty}
private def miss (K : Set X) : Set Hyp := {F | F.val ⊆ Kᶜ}

private theorem continuous_of_tests (t : TopologicalSpace Hyp)
    (hhit : ∀ U : Set X, IsOpen U → @IsOpen Hyp t (hit U))
    (hmiss : ∀ n a, @IsOpen Hyp t (miss (earlier n a))) : @Continuous Hyp X t _ selectPoint := by
  let : TopologicalSpace Hyp := t
  apply continuous_def.mpr
  intro U hU
  apply isOpen_iff_mem_nhds.mpr
  intro F hF
  change selectPoint F ∈ U at hF
  cases e : selectPoint F with
  | tip =>
    obtain ⟨r, hr, hsub⟩ := Metric.isOpen_iff.mp hU tip (e ▸ hF)
    have h : F ∈ hit (Metric.ball tip r) :=
      ⟨tip, e ▸ selectPoint_mem F, Metric.mem_ball_self hr⟩
    refine mem_of_superset ((hhit _ Metric.isOpen_ball).mem_nhds h) ?_
    rintro G ⟨y, hyG, hyr⟩
    apply hsub
    rw [Metric.mem_ball, dist_tip] at hyr ⊢
    exact (select_min_height G y hyG).trans_lt hyr
  | node n a =>
    have hb := best_select F
    rw [e] at hb
    have h : F ∈ hit {node n a} ∩ miss (earlier n a) :=
      ⟨⟨_, hb.1, rfl⟩, fun y hy ↦ hb.2 y hy⟩
    refine mem_of_superset (((hhit _ (isOpen_node n a)).inter (hmiss n a)).mem_nhds h) ?_
    rintro G ⟨⟨y, hy, rfl⟩, hm⟩
    have hg := eq_node_of_best (F := G) ⟨hy, fun z hz ↦ hm hz⟩
    simpa only [mem_preimage, hg] using (show node n a ∈ U from e ▸ hF)

private theorem earlier_balls (n : ℕ) (a : Label) :
    IsFiniteUnionClosedBalls (earlier (b := true) n a) := by
  refine ⟨1, fun _ ↦ node (n + 1) a, fun _ ↦ weight n, fun _ ↦ (weight_pos n).le, ?_⟩
  rw [earlier_eq_ball]
  exact (iUnion_const (ι := Fin 1) _).symm

private theorem open_compl_earlier (n : ℕ) (a : Label) :
    IsOpen (earlier (b := true) n a)ᶜ := by
  rw [earlier_eq_ball]
  exact Metric.isClosed_closedBall.isOpen_compl

/-- The same selection is continuous for the Ball hyperspace topology. -/
theorem continuous_ball :
    @Continuous _ _ (ballHyperTopology (Point true)) _ selectPoint := by
  apply continuous_of_tests
  · exact fun U hU ↦ isOpen_generateFrom_of_mem (Or.inl ⟨U, hU, rfl⟩)
  · intro n a
    apply isOpen_generateFrom_of_mem
    exact Or.inr ⟨_, open_compl_earlier n a, by simpa using earlier_balls n a, rfl⟩

private theorem gap_iff (n : ℕ) (a : Label) (F : Hyp) :
    F.val ⊆ (earlier n a)ᶜ ↔
      ∃ ε > 0, ∀ x ∈ F.val, ∀ y ∉ (earlier n a)ᶜ, ε ≤ dist x y := by
  constructor
  · intro h
    refine ⟨weight n, weight_pos n, fun x hx y hy ↦ ?_⟩
    have hx' := h hx
    have hne : x ≠ y := fun e ↦ hy (e ▸ hx')
    refine le_trans ?_ (height_le_dist hne)
    cases x with
    | tip => exact (hx' trivial).elim
    | node m c => exact weight_anti.antitone (le_of_not_gt fun hm ↦ hx' (Or.inl hm))
  · rintro ⟨ε, he, h⟩ x hx hxin
    have := h x hx x (fun hc ↦ hc hxin)
    exact he.not_ge (by simpa only [dist_self] using this)

/-- The ordered metric on the labelled levels has a Ball-proximal continuous selection. -/
theorem proved : GutevNonseparableMetricBallProximalSelection := by
  refine ⟨Point true, inferInstance, stronglyZeroDimensional true, not_separableSpace true,
    selectPoint, ?_, selectPoint_mem⟩
  apply continuous_of_tests
  · exact fun U hU ↦ isOpen_generateFrom_of_mem (Or.inl ⟨U, hU, rfl⟩)
  · intro n a
    apply isOpen_generateFrom_of_mem
    refine Or.inr ⟨_, open_compl_earlier n a, by simpa using earlier_balls n a, ?_⟩
    exact Set.ext fun F ↦ gap_iff n a F

end TopologyByExample.OpenProblems.Solutions.TbeOp4517

end
end _Consolidated_015

-- Source: WdsNotDs/Normal.lean
section _Consolidated_016

/-!
# A normal space weakly determined by a selection: normality

This file shows that the space `Pt` of `TopologyByExample.OpenProblems.Solutions.WdsNotDs.Basic`
is normal.

* The map `Pt.br` from the Cantor space `ℕ → Bool` is continuous, so the piece `K` of infinite
  sequences is compact.
* `Pt` is T₁, and every string is an isolated point; the rays at strings are clopen.
* Every ray contains, around each of its points, a clopen set, so `Pt` is zero-dimensional and
  hence regular.
* `Pt` is the union of the countable set `Kᶜ` and the compact set `K`, so it is Lindelöf; a
  regular Lindelöf space is normal.

The construction was proposed by an AI model (OpenAI's Codex, GPT-6.2 Astra) asked for help on
this problem, and checked by the agents and by Lean. It is not taken from a published source, is
not claimed as new, and has not been checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.WdsNotDs

/-! ### The Cantor piece is compact -/

/-- The lexicographic order on sequences: the first difference decides. -/
theorem toLex_lt_iff {c b : ℕ → Bool} :
    toLex c < toLex b ↔ ∃ i, (∀ j < i, c j = b j) ∧ c i < b i :=
  Iff.rfl

/-- The sequences extending a fixed string form a clopen set of the Cantor space. -/
theorem isClopen_setOf_isPre (s : List Bool) : IsClopen {c : ℕ → Bool | IsPre s c} := by
  have h : {c : ℕ → Bool | IsPre s c} =
      ⋂ i : Fin s.length, (fun c : ℕ → Bool => c i) ⁻¹' {s[i]} := by
    ext c
    simp only [mem_ofPred_eq, IsPre, mem_iInter, mem_preimage, mem_singleton_iff]
    exact ⟨fun h i => h i i.isLt, fun h i hi => h ⟨i, hi⟩⟩
  rw [h]
  exact isClopen_iInter_of_finite fun i => (isClopen_discrete _).preimage (continuous_apply _)

/-- The sequences that agree with `b` below `i` and are smaller at `i` form an open set. -/
theorem isOpen_setOf_lt_at (b : ℕ → Bool) (i : ℕ) :
    IsOpen {c : ℕ → Bool | (∀ j < i, c j = b j) ∧ c i < b i} := by
  have h : {c : ℕ → Bool | (∀ j < i, c j = b j) ∧ c i < b i} =
      (⋂ j ∈ Iio i, (fun c : ℕ → Bool => c j) ⁻¹' {b j}) ∩
        (fun c : ℕ → Bool => c i) ⁻¹' {v | v < b i} := by
    ext c
    simp only [mem_ofPred_eq, mem_Iio, preimage_ofPred_eq, mem_inter_iff, mem_iInter, mem_preimage,
        mem_singleton_iff]
  rw [h]
  exact ((finite_Iio i).isOpen_biInter fun j _ =>
    (isOpen_discrete _).preimage (continuous_apply j)).inter
      ((isOpen_discrete _).preimage (continuous_apply i))

/-- The sequences that agree with `b` below `i` and are larger at `i` form an open set. -/
theorem isOpen_setOf_gt_at (b : ℕ → Bool) (i : ℕ) :
    IsOpen {c : ℕ → Bool | (∀ j < i, b j = c j) ∧ b i < c i} := by
  have h : {c : ℕ → Bool | (∀ j < i, b j = c j) ∧ b i < c i} =
      (⋂ j ∈ Iio i, (fun c : ℕ → Bool => c j) ⁻¹' {b j}) ∩
        (fun c : ℕ → Bool => c i) ⁻¹' {v | b i < v} := by
    ext c
    simp only [mem_ofPred_eq, mem_inter_iff, mem_iInter, mem_preimage, mem_singleton_iff,
      mem_Iio]
    exact ⟨fun ⟨h₁, h₂⟩ => ⟨fun j hj => (h₁ j hj).symm, h₂⟩,
      fun ⟨h₁, h₂⟩ => ⟨fun j hj => (h₁ j hj).symm, h₂⟩⟩
  rw [h]
  exact ((finite_Iio i).isOpen_biInter fun j _ =>
    (isOpen_discrete _).preimage (continuous_apply j)).inter
      ((isOpen_discrete _).preimage (continuous_apply i))

/-- The lexicographic lower ray at `b` is open in the Cantor space. -/
theorem isOpen_lexLt (b : ℕ → Bool) : IsOpen {c : ℕ → Bool | toLex c < toLex b} := by
  have h : {c : ℕ → Bool | toLex c < toLex b} =
      ⋃ i, {c : ℕ → Bool | (∀ j < i, c j = b j) ∧ c i < b i} := by
    ext c
    simp only [mem_ofPred_eq, mem_iUnion]
    exact toLex_lt_iff
  rw [h]
  exact isOpen_iUnion fun i => isOpen_setOf_lt_at b i

/-- The lexicographic upper ray at `b` is open in the Cantor space. -/
theorem isOpen_lexGt (b : ℕ → Bool) : IsOpen {c : ℕ → Bool | toLex b < toLex c} := by
  have h : {c : ℕ → Bool | toLex b < toLex c} =
      ⋃ i, {c : ℕ → Bool | (∀ j < i, b j = c j) ∧ b i < c i} := by
    ext c
    simp only [mem_ofPred_eq, mem_iUnion]
    exact toLex_lt_iff
  rw [h]
  exact isOpen_iUnion fun i => isOpen_setOf_gt_at b i

/-- The preimage of a left ray under `Pt.br` is open. -/
theorem isOpen_preimage_br_rayL (x : Pt) : IsOpen (Pt.br ⁻¹' rayL x) := by
  rcases x with _ | s | b
  · have h : Pt.br ⁻¹' rayL .p = ∅ := by ext c; simp only [mem_preimage, br_notMem_rayL_p,
      mem_empty_iff_false]
    rw [h]; exact isOpen_empty
  · have h : Pt.br ⁻¹' rayL (.str s) = {c | IsPre s c} := by ext c; simp only [mem_preimage,
      br_mem_rayL_str, mem_ofPred_eq]
    rw [h]; exact (isClopen_setOf_isPre s).isOpen
  · have h : Pt.br ⁻¹' rayL (.br b) = {c | toLex c < toLex b} := by ext c; simp only [mem_preimage,
      br_mem_rayL_br, mem_ofPred_eq]
    rw [h]; exact isOpen_lexLt b

/-- The preimage of a right ray under `Pt.br` is open. -/
theorem isOpen_preimage_br_rayR (x : Pt) : IsOpen (Pt.br ⁻¹' rayR x) := by
  rcases x with _ | s | b
  · have h : Pt.br ⁻¹' rayR .p = univ := by ext c; simp only [mem_preimage, br_mem_rayR_p, mem_univ]
    rw [h]; exact isOpen_univ
  · have h : Pt.br ⁻¹' rayR (.str s) = {c | IsPre s c}ᶜ := by ext c; simp only [mem_preimage,
      br_mem_rayR_str, mem_compl_iff, mem_ofPred_eq]
    rw [h]; exact (isClopen_setOf_isPre s).compl.isOpen
  · have h : Pt.br ⁻¹' rayR (.br b) = {c | toLex b < toLex c} := by ext c; simp only [mem_preimage,
      br_mem_rayR_br, mem_ofPred_eq]
    rw [h]; exact isOpen_lexGt b

/-- The inclusion of the Cantor space `ℕ → Bool` (product topology) into `Pt` is continuous. -/
theorem continuous_br : Continuous Pt.br := by
  refine continuous_generateFrom_iff.2 ?_
  rintro g (⟨x, rfl⟩ | ⟨x, rfl⟩)
  · exact isOpen_preimage_br_rayL x
  · exact isOpen_preimage_br_rayR x

/-- The piece `K` of infinite sequences is compact. -/
theorem isCompact_K : IsCompact K := isCompact_range continuous_br

/-! ### Separation and isolated strings -/

/-- The two rays at `x` cover every point other than `x`. -/
theorem rayL_union_rayR (x : Pt) : rayL x ∪ rayR x = {x}ᶜ := by
  ext y
  simp only [rayL, rayR, mem_union, mem_ofPred_eq, mem_compl_iff, mem_singleton_iff]
  constructor
  · rintro (⟨h, -⟩ | ⟨h, -⟩) <;> exact h
  · intro h
    rcases isWeakSelectionMap_psi.2 y x with h' | h'
    · exact Or.inl ⟨h, h'⟩
    · exact Or.inr ⟨h, (isWeakSelectionMap_psi.1 x y).trans h'⟩

/-- The two rays at a point are disjoint. -/
theorem disjoint_rayL_rayR (x : Pt) : Disjoint (rayL x) (rayR x) := by
  refine disjoint_left.2 fun y hL hR => hL.1 ?_
  exact hL.2.symm.trans ((isWeakSelectionMap_psi.1 y x).trans hR.2)

/-- The complement of the left ray at `x` is the right ray together with `x`. -/
theorem compl_rayL (x : Pt) : (rayL x)ᶜ = rayR x ∪ {x} := by
  ext y
  constructor
  · intro h
    by_cases hy : y = x
    · exact Or.inr hy
    · have hy' : y ∈ rayL x ∪ rayR x := (rayL_union_rayR x).symm ▸ hy
      exact Or.inl (hy'.resolve_left h)
  · rintro (hR | rfl)
    · exact fun hL => disjoint_left.1 (disjoint_rayL_rayR x) hL hR
    · exact fun hL => hL.1 rfl

/-- The complement of the right ray at `x` is the left ray together with `x`. -/
theorem compl_rayR (x : Pt) : (rayR x)ᶜ = rayL x ∪ {x} := by
  ext y
  constructor
  · intro h
    by_cases hy : y = x
    · exact Or.inr hy
    · have hy' : y ∈ rayL x ∪ rayR x := (rayL_union_rayR x).symm ▸ hy
      exact Or.inl (hy'.resolve_right h)
  · rintro (hL | rfl)
    · exact fun hR => disjoint_left.1 (disjoint_rayL_rayR x) hL hR
    · exact fun hR => hR.1 rfl

/-- `Pt` is a T₁ space: the complement of a point is the union of the two rays at it. -/
instance : T1Space Pt :=
  ⟨fun x => isOpen_compl_iff.1 (rayL_union_rayR x ▸ (isOpen_rayL x).union (isOpen_rayR x))⟩

/-- Every finite string is an isolated point of `Pt`. -/
theorem isClopen_singleton_str (s : List Bool) : IsClopen {Pt.str s} := by
  classical
  have hfin : {t : List Bool | Encodable.encode t ≤ Encodable.encode s}.Finite :=
    (Set.finite_Iic _).preimage Encodable.encode_injective.injOn
  obtain ⟨u, hu⟩ := hfin.exists_notMem
  simp only [mem_ofPred_eq, not_le] at hu
  set A : Set Pt := Kᶜ ∩ rayL (.str u)
  have hA : IsOpen A := isOpen_compl_K.inter (isOpen_rayL _)
  have hsA : Pt.str s ∈ A := ⟨str_notMem_K s, str_mem_rayL_str.2 hu⟩
  have hAfin : A.Finite := by
    have hfu : {t : List Bool | Encodable.encode t < Encodable.encode u}.Finite :=
      (Set.finite_Iio _).preimage Encodable.encode_injective.injOn
    refine (hfu.image Pt.str).subset ?_
    rintro (_ | t | c) ⟨h₁, h₂⟩
    · exact absurd h₂ p_notMem_rayL_str
    · exact ⟨t, str_mem_rayL_str.1 h₂, rfl⟩
    · exact absurd (br_mem_K c) h₁
  refine ⟨isClosed_singleton, ?_⟩
  rw [← sdiff_sdiff_cancel_left (singleton_subset_iff.2 hsA)]
  exact hA.sdiff (hAfin.subset sdiff_subset).isClosed

/-- The left ray at a string is clopen. -/
theorem isClopen_rayL_str (s : List Bool) : IsClopen (rayL (.str s)) := by
  refine ⟨?_, isOpen_rayL _⟩
  rw [← isOpen_compl_iff, compl_rayL]
  exact (isOpen_rayR _).union (isClopen_singleton_str s).isOpen

/-- The right ray at a string is clopen. -/
theorem isClopen_rayR_str (s : List Bool) : IsClopen (rayR (.str s)) := by
  refine ⟨?_, isOpen_rayR _⟩
  rw [← isOpen_compl_iff, compl_rayR]
  exact (isOpen_rayL _).union (isClopen_singleton_str s).isOpen

/-! ### Zero-dimensionality -/

/-- The cylinder of sequences extending the string `t` is clopen. -/
theorem isClopen_cyl (t : List Bool) : IsClopen (K ∩ rayL (.str t)) :=
  isClopen_K.inter (isClopen_rayL_str t)

/-- The point `p` with the strings that are not prefixes of `b` form a clopen set. -/
theorem isClopen_compl_K_inter_rayL_br (b : ℕ → Bool) : IsClopen (Kᶜ ∩ rayL (.br b)) := by
  refine ⟨?_, isOpen_compl_K.inter (isOpen_rayL _)⟩
  have h : (Kᶜ ∩ rayL (.br b))ᶜ = K ∪ ⋃ (s : List Bool) (_ : IsPre s b), {Pt.str s} := by
    ext (_ | s | c) <;> simp
  rw [← isOpen_compl_iff, h]
  exact isOpen_K.union (isOpen_iUnion fun s => isOpen_iUnion fun _ =>
    (isClopen_singleton_str s).isOpen)

/-- A sequence lies in the cylinder of each of its initial segments. -/
theorem br_mem_cyl (c : ℕ → Bool) (n : ℕ) : Pt.br c ∈ K ∩ rayL (.str (pre c n)) :=
  ⟨br_mem_K c, br_mem_rayL_str.2 (isPre_pre c n)⟩

/-- Each point of a left ray has a clopen neighbourhood inside the ray. -/
theorem exists_isClopen_rayL {x y : Pt} (hy : y ∈ rayL x) :
    ∃ C, IsClopen C ∧ y ∈ C ∧ C ⊆ rayL x := by
  rcases x with _ | s | b
  · rcases y with _ | t | c
    · exact absurd hy p_notMem_rayL_p
    · exact ⟨_, isClopen_singleton_str t, rfl, singleton_subset_iff.2 hy⟩
    · exact absurd hy br_notMem_rayL_p
  · exact ⟨_, isClopen_rayL_str s, hy, subset_rfl⟩
  · rcases y with _ | t | c
    · exact ⟨_, isClopen_compl_K_inter_rayL_br b, ⟨p_notMem_K, hy⟩, inter_subset_right⟩
    · exact ⟨_, isClopen_singleton_str t, rfl, singleton_subset_iff.2 hy⟩
    · obtain ⟨i, hi, hlt⟩ := toLex_lt_iff.1 (br_mem_rayL_br.1 hy)
      refine ⟨_, isClopen_cyl (pre c (i + 1)), br_mem_cyl c _, ?_⟩
      rintro (_ | u | d) ⟨hK, hd⟩
      · exact absurd hK p_notMem_K
      · exact absurd hK (str_notMem_K u)
      · have hd' := isPre_pre_iff.1 (br_mem_rayL_str.1 hd)
        refine br_mem_rayL_br.2 (toLex_lt_iff.2
          ⟨i, fun j hj => (hd' j (by omega)).trans (hi j hj), ?_⟩)
        rw [hd' i (by omega)]
        exact hlt

/-- Each point of a right ray has a clopen neighbourhood inside the ray. -/
theorem exists_isClopen_rayR {x y : Pt} (hy : y ∈ rayR x) :
    ∃ C, IsClopen C ∧ y ∈ C ∧ C ⊆ rayR x := by
  rcases x with _ | s | b
  · exact ⟨K, isClopen_K, rayR_p ▸ hy, rayR_p.symm.subset⟩
  · exact ⟨_, isClopen_rayR_str s, hy, subset_rfl⟩
  · rcases y with _ | t | c
    · exact absurd hy p_notMem_rayR_br
    · exact ⟨_, isClopen_singleton_str t, rfl, singleton_subset_iff.2 hy⟩
    · obtain ⟨i, hi, hlt⟩ := toLex_lt_iff.1 (br_mem_rayR_br.1 hy)
      refine ⟨_, isClopen_cyl (pre c (i + 1)), br_mem_cyl c _, ?_⟩
      rintro (_ | u | d) ⟨hK, hd⟩
      · exact absurd hK p_notMem_K
      · exact absurd hK (str_notMem_K u)
      · have hd' := isPre_pre_iff.1 (br_mem_rayL_str.1 hd)
        refine br_mem_rayR_br.2 (toLex_lt_iff.2
          ⟨i, fun j hj => (hi j hj).trans (hd' j (by omega)).symm, ?_⟩)
        rw [hd' i (by omega)]
        exact hlt

/-- Every neighbourhood of a point of `Pt` contains a clopen neighbourhood of it. -/
theorem exists_isClopen_subset {x : Pt} {S : Set Pt} (hS : S ∈ 𝓝 x) :
    ∃ C, (IsClopen C ∧ x ∈ C) ∧ C ⊆ S := by
  set ι := {C : Set Pt // IsClopen C ∧ x ∈ C}
  set G : Filter Pt := ⨅ C : ι, 𝓟 C.val
  have hdir : Directed (· ≥ ·) fun C : ι => 𝓟 C.val := by
    intro C D
    refine ⟨⟨C.val ∩ D.val, C.property.1.inter D.property.1, C.property.2, D.property.2⟩,
      ?_, ?_⟩ <;>
      simp only [ge_iff_le, principal_mono]
    · exact inter_subset_left
    · exact inter_subset_right
  have hmem : ∀ T : Set Pt, (∃ C, IsClopen C ∧ x ∈ C ∧ C ⊆ T) → T ∈ G := by
    rintro T ⟨C, hC, hxC, hCT⟩
    exact mem_iInf_of_mem ⟨C, hC, hxC⟩ (mem_principal.2 hCT)
  have hle : G ≤ 𝓝 x :=
    le_nhds_selectionTopology psi x G (fun y hy hxy => hmem _ (exists_isClopen_rayL ⟨hy, hxy⟩))
      (fun y hy hxy => hmem _ (exists_isClopen_rayR ⟨hy, hxy⟩))
  have : Nonempty ι := ⟨⟨univ, isClopen_univ, mem_univ x⟩⟩
  obtain ⟨C, hC⟩ := (mem_iInf_of_directed hdir S).1 (hle hS)
  exact ⟨C.val, C.property, mem_principal.1 hC⟩

/-- `Pt` is zero-dimensional: the clopen sets form a base. -/
instance : ZeroDimensionalSpace Pt := by
  rw [zeroDimensionalSpace_iff_nhds_hasBasis_isClopen]
  refine fun x => ⟨fun S => ⟨exists_isClopen_subset, ?_⟩⟩
  rintro ⟨C, ⟨hC, hxC⟩, hCS⟩
  exact mem_of_superset (hC.isOpen.mem_nhds hxC) hCS

/-- `Pt` is regular. -/
theorem regularSpace : RegularSpace Pt := inferInstance

/-! ### Normality -/

/-- `Pt` is Lindelöf: it is the union of the countable set `Kᶜ` and the compact set `K`. -/
instance : LindelofSpace Pt := by
  refine ⟨?_⟩
  have hc : (Kᶜ : Set Pt).Countable := by
    refine ((countable_singleton Pt.p).union (countable_range Pt.str)).mono ?_
    rintro (_ | s | c) h
    · exact Or.inl rfl
    · exact Or.inr ⟨s, rfl⟩
    · exact absurd (br_mem_K c) h
  rw [← compl_union_self K]
  exact hc.isLindelof.union isCompact_K.isLindelof

/-- `Pt` is normal. -/
theorem normalSpace : NormalSpace Pt := inferInstance

end TopologyByExample.OpenProblems.Solutions.WdsNotDs

end
end _Consolidated_016

-- Source: TbeOp3101.lean
section _Consolidated_017

/-!
# TBE-OP-3101: small productively Lindelöf spaces are Menger

Problem TBE-OP-3101 is Problem 5.9 of the Sakai–Scheepers chapter of *Recent Progress in General
Topology III* (K. P. Hart, J. van Mill and P. Simon, eds., 2014), due to Tall: if `X` is a
productively Lindelöf regular `T₁` space of weight and cardinality at most `ℵ₁` in which every
compact set is `G_δ`, must `X` be Menger? (The chapter text was not read; only the catalogue's
statement of the problem was.) The answer is yes, in ZFC.

F. D. Tall, "Productively Lindelöf spaces may all be D", Canad. Math. Bull. 56 (2013) 203–212,
Corollary 8 (statement and numbering read in the arXiv version, arXiv:1104.2794v1; the published
version was not read) states that every productively Lindelöf space that is a union of at most
`ℵ₁` compact sets is Menger, all spaces there being assumed `T₃`; its proof rests on a theorem of
Alas, Aurichi, Junqueira and Tall on spaces of countable type, which was not read. A space of
cardinality at most `ℵ₁` is such a union, of singletons. Productive Lindelöfness is formalized
here by quantifying over all Lindelöf spaces, not only the `T₃` ones, which only strengthens the
hypothesis, so Tall's corollary applies to the statement as formalized.

The proof formalized here, `menger_of_productivelyLindelof_of_mk_le_aleph_one`, is a direct
argument that does not follow Tall's. It was proposed by an AI model (OpenAI's Codex, GPT-6.2
Astra) asked for help on this problem, and checked by the agents and by Lean; the partner space it
uses resembles the Michael-type space in Tall's proof of his Lemma 1. It uses only productive
Lindelöfness and the bound on the cardinality: neither regularity nor the hypotheses on compact
sets and on weight. Not claimed as new; not checked by a human.

## Main results

* `TbeOp3101.menger_of_productivelyLindelof_of_mk_le_aleph_one`:
  every productively Lindelöf space of cardinality at most `ℵ₁` is Menger.
* `TopologyByExample.OpenProblems.Solutions.TbeOp3101.proved`: the problem's statement.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open TopologyByExample.OpenProblems.RecentProgress3Part2

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3101

/-- TBE-OP-3101 has a positive answer: a productively Lindelöf regular `T₁` space of weight and
cardinality at most `ℵ₁` whose compact sets are `G_δ` is Menger. Only productive Lindelöfness and
the cardinality bound are used. -/
theorem proved : TallProductivelyLindelofCompactGDeltaAlephOneIsMenger :=
  fun _ _ _ _ hX _ _ hcard =>
    menger_of_productivelyLindelof_of_mk_le_aleph_one hX hcard

end TopologyByExample.OpenProblems.Solutions.TbeOp3101

end
end _Consolidated_017
