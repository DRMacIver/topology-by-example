/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.RecentProgress3Part2
import Mathlib.Topology.Compactification.OnePoint.Basic
import Mathlib.Topology.ContinuousMap.Algebra
import Mathlib.Topology.Algebra.InfiniteSum.Order
import Mathlib.Topology.Algebra.InfiniteSum.Real
import Mathlib.SetTheory.Cardinal.Continuum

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

open Set Filter Topology TopologicalSpace OnePoint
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

lemma isClosed_basicAd {A : Set (Set ℕ)} (hA : IsAlmostDisjointFamily A) (a : A) (F : Finset ℕ) :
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

lemma t2Space_psi {A : Set (Set ℕ)} (hA : IsAlmostDisjointFamily A) : T2Space (Psi A) := by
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
lemma compact_open_decomp {A : Set (Set ℕ)} (hA : IsAlmostDisjointFamily A)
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

lemma t2Space_onePoint_psi {A : Set (Set ℕ)} (hA : IsAlmostDisjointFamily A) :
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
    | infty => simp
    | coe y => simp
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
    simp [natPt]
  rw [hEq]
  exact ⟨OnePoint.isClosed_image_coe.mpr ⟨isClosed_singleton_inl n, isCompact_singleton⟩,
    OnePoint.isOpen_image_coe.mpr (isOpen_singleton_inl n)⟩

lemma isClopen_clopenAd {A : Set (Set ℕ)} (hA : IsAlmostDisjointFamily A)
    (a : A) (F : Finset ℕ) : IsClopen (clopenAd a F) :=
  ⟨OnePoint.isClosed_image_coe.mpr ⟨isClosed_basicAd hA a F, isCompact_basicAd a F⟩,
    OnePoint.isOpen_image_coe.mpr (isOpen_basicAd a F)⟩

/-- Every open neighborhood of every point in `OnePoint (Psi A)` contains a clopen neighborhood. -/
lemma exists_clopen_subset_of_mem_open {A : Set (Set ℕ)} (hA : IsAlmostDisjointFamily A)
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
      simp [hx, hy]
    · filter_upwards [hU.1.isOpen_compl.mem_nhds hx] with y hy
      have hy' : y ∉ U := hy
      simp [hx, hy']⟩

@[simp]
lemma clopenInd_apply {K : Type} [TopologicalSpace K]
    (U : Set K) (hU : IsClopen U) (x : K) :
    clopenInd U hU x = U.indicator (fun _ => (1 : ℝ)) x := rfl

/-- Restriction of `C(OnePoint (Psi A), ℝ)` to the embedded copy of `ℕ`. -/
def restrictNat (A : Set (Set ℕ)) (g : C(OnePoint (Psi A), ℝ)) : ℕ → ℝ :=
  fun n => g (natPt A n)

lemma indicator_mem_range_restrictNat {A : Set (Set ℕ)} (hA : IsAlmostDisjointFamily A)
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
  · simp [restrictNat, hmem.mpr hn, hn]
  · simp [restrictNat, show natPt A n ∉ clopenAd b ∅ from mt hmem.mp hn, hn]

lemma indicator_notMem_range_restrictNat {A₀ X : Set (Set ℕ)}
    (hA₀ : IsAlmostDisjointFamily A₀) (hXA₀ : X ⊆ A₀) (hXinf : X.Infinite)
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
    simpa using haNotD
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
    ext x; simp [sub_eq_add_neg]
  rw [h, φ.map_add', φ.map_smul']
  ring

lemma map_finset_sum {ι : Type*} (φ : BoundedFunctional K) (s : Finset ι) (f : ι → C(K, ℝ)) :
    φ.toFun (∑ i ∈ s, f i) = ∑ i ∈ s, φ.toFun (f i) := by
  classical
  induction s using Finset.induction_on with
  | empty => simp [φ.map_zero]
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
    simp [hxU, hxV]
  · by_cases hxV : x ∈ V
    · simp [hxU, hxV]
    · simp [hxU, hxV]

lemma mu_union_of_disjoint (φ : BoundedFunctional K) {U V : Set K}
    (hU : IsClopen U) (hV : IsClopen V) (hdisj : Disjoint U V) :
    φ.mu (U ∪ V) (hU.union hV) = φ.mu U hU + φ.mu V hV := by
  unfold mu
  rw [clopenInd_union_of_disjoint hU hV hdisj, φ.map_add']

lemma mu_compl (φ : BoundedFunctional K) {U : Set K} (hU : IsClopen U) :
    φ.mu U hU + φ.mu Uᶜ hU.compl = φ.mu univ isClopen_univ := by
  have h := φ.mu_union_of_disjoint hU hU.compl disjoint_compl_right
  have hu : U ∪ Uᶜ = univ := union_compl_self U
  simpa [mu, hu] using h.symm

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
      simpa [mem_iUnion₂] using hx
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
  · simp [hn]
  · simp [hn]

/-- Residual mass of `φ` at the point `Psi.inr a` after subtracting the `ℕ`-atoms in `a`. -/
noncomputable def weight (hA : IsAlmostDisjointFamily A)
    (φ : BoundedFunctional (OnePoint (Psi A))) (a : A) : ℝ :=
  φ.mu (clopenAd a ∅) (isClopen_clopenAd hA a ∅) - ∑' n : ℕ, a.val.indicator φ.atom n

lemma mu_clopenAd_eq (hA : IsAlmostDisjointFamily A)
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
    simpa [mu, hunion, atom] using h1
  have hind_split : ∀ n : ℕ, a.val.indicator φ.atom n =
      (a.val \ (F : Set ℕ)).indicator φ.atom n + (F' : Set ℕ).indicator φ.atom n := by
    intro n
    by_cases hna : n ∈ a.val
    · by_cases hnF : n ∈ F
      · have hnF' : n ∈ F' := Finset.mem_filter.mpr ⟨hnF, hna⟩
        simp [hna, hnF, hnF']
      · have hnF' : n ∉ F' := fun h => hnF (Finset.mem_filter.mp h).1
        simp [hna, hnF, hnF']
    · have hnF' : n ∉ F' := fun h => hna (Finset.mem_filter.mp h).2
      simp [hna, hnF']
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

lemma countable_support_weight (hA : IsAlmostDisjointFamily A)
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
              simp [hn, hnG]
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

lemma mu_eq_of_data_eq (hA : IsAlmostDisjointFamily A)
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
      | infty => simp [hinf]
      | coe y => simp [V']
    have hVeq : V = (⋃ a ∈ S, clopenAd a (F a)) ∪
        (⋃ n ∈ E, ({natPt A n} : Set (OnePoint (Psi A)))) := by
      rw [hVeq_img, hV'eq, image_union, image_iUnion₂]
      congr 1
      ext x
      simp [natPt, eq_comm]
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
        ext x; simp [natPt, eq_comm]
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
        simpa [mu, hVeq, atom] using h1
      rw [hVmu]
      congr 1
      exact Finset.sum_congr rfl fun a _ => φ.mu_clopenAd_eq hA a (F a)
    rw [hformula φ₁, hformula φ₂, hatom, hweight]
  by_cases hinf : ∞ ∈ U
  · have hcompl : φ₁.mu Uᶜ hU.compl = φ₂.mu Uᶜ hU.compl :=
      hnotMem Uᶜ hU.compl (by simp [hinf])
    have h1 := φ₁.mu_compl hU
    have h2 := φ₂.mu_compl hU
    linarith
  · exact hnotMem U hU hinf

lemma eq_of_mu_eq (hA : IsAlmostDisjointFamily A)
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
    have hxU : x ∈ U := by simp [U, hε]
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
    hM₁ (f - g) ε (le_of_lt hε) (fun y => by simpa using hfg y)
  have h2 : |φ₂.toFun (f - g)| ≤ M₂ * ε :=
    hM₂ (f - g) ε (le_of_lt hε) (fun y => by simpa using hfg y)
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
lemma mk_boundedFunctional_le_continuum (hA : IsAlmostDisjointFamily A) (hAcard : #A = 𝔠) :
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
  have hA₀ : IsAlmostDisjointFamily A₀ := hMAD.2.1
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
  have hfam_ad : ∀ S : Set A₂, IsAlmostDisjointFamily (fam S) := fun S =>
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
