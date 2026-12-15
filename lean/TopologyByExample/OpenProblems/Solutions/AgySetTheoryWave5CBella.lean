/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import Mathlib.Topology.Compactification.OnePoint.Basic
public import TopologyByExample.Axioms.SetTheoryFoundation
public import TopologyByExample.OpenProblems.QagtPartQ3

/-!
# Bella's Minimal Character and Weight of Sequential Non-Fréchet Spaces under CH

This module formalizes three A-tier consistency resolutions (half-awards) under CH (`𝔠 = ℵ₁`)
from Angelo Bella's QAGT Vol. 39(2) survey (Questions 8 and 9):

1. `TBE-OP-0258` (`BellaLeastCharCompactSequentialNonFrechetEqA`, `consistent` under CH):
   the least character of a compact Hausdorff sequential non-Fréchet space equals `𝔞 = ℵ₁`.
2. `TBE-OP-0525` (`BellaLeastWeightCompactSequentialNonFrechetEqA`, `consistent` under CH):
   the least weight of a compact Hausdorff sequential non-Fréchet space equals `𝔞 = ℵ₁`.
3. `TBE-OP-0356` (`BellaLeastCharSequentialNonFrechetEqB`, `consistent` under CH):
   the least character of a regular `T₁` sequential non-Fréchet space equals `𝔟 = ℵ₁`.

## Construction

For any infinite MAD family `𝒜` on `ℕ`, we construct the Mrówka–Isbell `Ψ`-space `PsiMad 𝒜`
on `ℕ ⊕ 𝒜` and its Alexandroff one-point compactification `OnePoint (PsiMad 𝒜)`. We prove from
first principles that:

* `PsiMad 𝒜` is locally compact and Hausdorff, so `OnePoint (PsiMad 𝒜)` is compact Hausdorff
  (hence regular `T₁`);
* `OnePoint (PsiMad 𝒜)` is sequential (using MAD maximality to capture every infinite subset of
  `ℕ` in some `a ∈ 𝒜` and every infinite subset of `𝒜` converging to `∞`);
* `OnePoint (PsiMad 𝒜)` is not Fréchet–Urysohn (`∞ ∈ closure ℕ` yet no sequence in `ℕ` converges
  to `∞`);
* every compact subset of `PsiMad 𝒜` is covered by a finite box `F ∪ ⋃_{a ∈ G} ({a} ∪ a)`,
  yielding an explicit open basis of `OnePoint (PsiMad 𝒜)` of cardinality `≤ max ℵ₀ #𝒜`;
* any non-Fréchet–Urysohn space `X` satisfies `ℵ₁ ≤ topCharacter X ≤ topWeight X`.

Under CH (`𝔠 = ℵ₁`), taking a MAD family `𝒜` of cardinality `𝔞 = ℵ₁` gives a single compact
Hausdorff sequential non-Fréchet witness with `topCharacter = topWeight = ℵ₁ = 𝔞 = 𝔟`.

This file was written by Antigravity (Google's Gemini 4 Neon) working under the direction of
Evgenii Pavlov.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Solutions.AgySetTheoryWave5CBella

open TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.QagtPartQ3
open TopologyByExample.CardinalCharacteristics

/-! ### 1. General lower bounds for non-Fréchet–Urysohn spaces -/

/-- Any space with `topCharacter X ≤ ℵ₀` is first-countable. -/
private theorem firstCountable_of_topCharacter_le_aleph0 {X : Type} [TopologicalSpace X]
    (hchar : topCharacter X ≤ ℵ₀) : FirstCountableTopology X := by
  classical
  refine ⟨fun x => ?_⟩
  have hxle : topCharacterAt X x ≤ ℵ₀ := (le_ciSup Cardinal.bddAbove_of_small x).trans hchar
  have hS : {κ : Cardinal.{0} | ∃ ℬ : Set (Set X),
      (∀ U ∈ ℬ, IsOpen U ∧ x ∈ U) ∧
      (∀ U, IsOpen U → x ∈ U → ∃ V ∈ ℬ, V ⊆ U) ∧ #ℬ = κ}.Nonempty :=
    ⟨#{U : Set X | IsOpen U ∧ x ∈ U}, {U : Set X | IsOpen U ∧ x ∈ U},
      fun _ h => h, fun U hU hxU => ⟨U, ⟨hU, hxU⟩, Subset.rfl⟩, rfl⟩
  obtain ⟨ℬ, hℬopen, hℬbase, hℬcard⟩ := csInf_mem hS
  have hℬle : #ℬ ≤ ℵ₀ := by simpa [topCharacterAt, hℬcard] using hxle
  have : Countable ℬ := (Cardinal.le_aleph0_iff_set_countable.mp hℬle).to_subtype
  have hhas : (𝓝 x).HasBasis (fun _ : ℬ => True) Subtype.val := by
    refine ⟨fun t => ⟨fun ht => ?_, fun ⟨U, _, hUt⟩ => ?_⟩⟩
    · obtain ⟨V, hVt, hVopen, hxV⟩ := mem_nhds_iff.mp ht
      obtain ⟨U, hUℬ, hUV⟩ := hℬbase V hVopen hxV
      exact ⟨⟨U, hUℬ⟩, trivial, hUV.trans hVt⟩
    · exact mem_nhds_iff.mpr ⟨U.val, hUt, (hℬopen U.val U.property).1, (hℬopen U.val U.property).2⟩
  exact hhas.isCountablyGenerated

/-- Every non-Fréchet–Urysohn space has `ℵ₁ ≤ topCharacter X`. -/
private theorem aleph_one_le_topCharacter_of_not_frechet {X : Type} [TopologicalSpace X]
    (hnfu : ¬ FrechetUrysohnSpace X) : (ℵ₁ : Cardinal.{0}) ≤ topCharacter X := by
  by_contra hlt
  have hle : topCharacter X ≤ ℵ₀ := Cardinal.lt_aleph_one_iff.mp (not_le.mp hlt)
  have : FirstCountableTopology X := firstCountable_of_topCharacter_le_aleph0 hle
  exact hnfu inferInstance

/-- For every topological space `X`, `topCharacter X ≤ topWeight X`. -/
private theorem topCharacter_le_topWeight {X : Type} [TopologicalSpace X] :
    topCharacter X ≤ topWeight X := by
  have hW : {κ : Cardinal.{0} | ∃ B : Set (Set X), IsTopologicalBasis B ∧ #B = κ}.Nonempty :=
    ⟨#{U : Set X | IsOpen U}, {U : Set X | IsOpen U}, isTopologicalBasis_opens, rfl⟩
  refine le_csInf hW ?_
  rintro κ ⟨B, hB, rfl⟩
  by_cases hne : Nonempty X
  · refine ciSup_le fun x => ?_
    let Bx : Set (Set X) := {U ∈ B | x ∈ U}
    have hmem : #Bx ∈ {μ : Cardinal.{0} | ∃ ℬ : Set (Set X),
        (∀ U ∈ ℬ, IsOpen U ∧ x ∈ U) ∧
        (∀ U, IsOpen U → x ∈ U → ∃ V ∈ ℬ, V ⊆ U) ∧ #ℬ = μ} := by
      refine ⟨Bx, fun U hU => ⟨hB.isOpen hU.1, hU.2⟩, fun U hU hxU => ?_, rfl⟩
      obtain ⟨V, hVB, hxV, hVU⟩ := hB.exists_subset_of_mem_open hxU hU
      exact ⟨V, ⟨hVB, hxV⟩, hVU⟩
    exact (csInf_le' hmem).trans (Cardinal.mk_le_mk_of_subset fun _ h => h.1)
  · have : IsEmpty X := not_nonempty_iff.mp hne
    simp [topCharacter]

/-- Maximality of a MAD family: every infinite `B ⊆ ℕ` has infinite intersection with some
`A ∈ 𝒜`. -/
private theorem exists_infinite_inter_of_mad {𝒜 : Set (Set ℕ)} (h𝒜 : IsMADFamily 𝒜)
    {B : Set ℕ} (hB : B.Infinite) : ∃ A ∈ 𝒜, (B ∩ A).Infinite := by
  by_contra hnone
  push Not at hnone
  have hAD' : IsAlmostDisjointFamily (insert B 𝒜) := by
    refine ⟨?_, ?_⟩
    · rintro C (rfl | hC)
      · exact hB
      · exact h𝒜.2.1.1 C hC
    · rintro C (rfl | hC) D (rfl | hD) hne
      · exact (hne rfl).elim
      · exact hnone D hD
      · change (C ∩ D).Finite; rw [inter_comm]; exact hnone C hC
      · exact h𝒜.2.1.2 C hC D hD hne
  have heq : insert B 𝒜 = 𝒜 := h𝒜.2.2 (insert B 𝒜) hAD' (subset_insert B 𝒜)
  have hBmem : B ∈ 𝒜 := heq ▸ mem_insert B 𝒜
  have hfin : (B ∩ B).Finite := hnone B hBmem
  rw [inter_self] at hfin
  exact hB hfin

/-! ### 2. The Mrówka–Isbell `Ψ`-space `PsiMad 𝒜` and its one-point compactification -/

/-- Carrier of the Mrówka–Isbell `Ψ`-space associated with a family `𝒜` of subsets of `ℕ`. -/
private inductive PsiMad (𝒜 : Set (Set ℕ)) : Type
  | nat (n : ℕ)
  | mad (a : 𝒜)

/-- The Mrówka–Isbell topology on `PsiMad 𝒜`: points `nat n` are isolated, and neighborhoods of
`mad a` contain all but finitely many elements of `a`. -/
private instance instTopologicalSpacePsiMad (𝒜 : Set (Set ℕ)) : TopologicalSpace (PsiMad 𝒜) where
  IsOpen U := ∀ a : 𝒜, PsiMad.mad a ∈ U → {n ∈ a.val | PsiMad.nat n ∉ U}.Finite
  isOpen_univ _ _ := by simp
  isOpen_inter U V hU hV a ha := by
    refine ((hU a ha.1).union (hV a ha.2)).subset ?_
    intro n hn
    by_cases hnu : PsiMad.nat n ∈ U
    · exact Or.inr ⟨hn.1, fun hnv => hn.2 ⟨hnu, hnv⟩⟩
    · exact Or.inl ⟨hn.1, hnu⟩
  isOpen_sUnion S hS a ha := by
    obtain ⟨U, hUS, haU⟩ := mem_sUnion.mp ha
    exact (hS U hUS a haU).subset fun n hn =>
      ⟨hn.1, fun hnu => hn.2 (mem_sUnion.mpr ⟨U, hUS, hnu⟩)⟩

/-- Basic neighborhood of `mad a` in `PsiMad 𝒜`, omitting a finite set `F ⊆ ℕ`. -/
private def psiNbhd {𝒜 : Set (Set ℕ)} (a : 𝒜) (F : Finset ℕ) : Set (PsiMad 𝒜) :=
  insert (PsiMad.mad a) (PsiMad.nat '' (a.val \ (F : Set ℕ)))

private theorem isOpen_psiSing {𝒜 : Set (Set ℕ)} (n : ℕ) :
    IsOpen ({PsiMad.nat n} : Set (PsiMad 𝒜)) := by
  intro a ha
  simp at ha

private theorem isOpen_psiNbhd {𝒜 : Set (Set ℕ)} (a : 𝒜) (F : Finset ℕ) :
    IsOpen (psiNbhd a F) := by
  intro b hb
  have hba : b = a := by
    rcases mem_insert_iff.mp hb with h | ⟨n, -, h⟩
    · exact PsiMad.mad.inj h
    · cases h
  subst hba
  refine F.finite_toSet.subset ?_
  intro n hn
  by_contra hnF
  exact hn.2 (mem_insert_of_mem _ ⟨n, ⟨hn.1, hnF⟩, rfl⟩)

private theorem isClosed_psiNbhd {𝒜 : Set (Set ℕ)} (h𝒜 : IsAlmostDisjointFamily 𝒜)
    (a : 𝒜) (F : Finset ℕ) : IsClosed (psiNbhd a F) := by
  rw [← isOpen_compl_iff]
  intro b hb
  have hba : b ≠ a := by
    intro h
    subst h
    exact hb (mem_insert _ _)
  have hfin : (b.val ∩ a.val).Finite :=
    h𝒜.2 b.val b.property a.val a.property (fun heq => hba (Subtype.ext heq))
  refine hfin.subset ?_
  intro n hn
  have hmem : PsiMad.nat n ∈ psiNbhd a F := not_not.mp hn.2
  rcases mem_insert_iff.mp hmem with h | ⟨m, hm, hEq⟩
  · cases h
  · cases PsiMad.nat.inj hEq
    exact ⟨hn.1, hm.1⟩

private theorem isCompact_psiNbhd {𝒜 : Set (Set ℕ)} (a : 𝒜) (F : Finset ℕ) :
    IsCompact (psiNbhd a F) := by
  classical
  refine isCompact_iff_finite_subcover.mpr fun {ι} U hUopen hcover => ?_
  obtain ⟨i₀, hi₀⟩ := mem_iUnion.mp (hcover (mem_insert _ _))
  have hmiss : {n ∈ a.val | PsiMad.nat n ∉ U i₀}.Finite := hUopen i₀ a hi₀
  have hcov : ∀ n ∈ {n ∈ a.val \ (F : Set ℕ) | PsiMad.nat n ∉ U i₀},
      ∃ i : ι, PsiMad.nat n ∈ U i := by
    intro n hn
    exact mem_iUnion.mp (hcover (mem_insert_of_mem _ ⟨n, hn.1, rfl⟩))
  have hmiss' : {n ∈ a.val \ (F : Set ℕ) | PsiMad.nat n ∉ U i₀}.Finite :=
    hmiss.subset fun n hn => ⟨hn.1.1, hn.2⟩
  let S : Finset ℕ := hmiss'.toFinset
  choose pick hpick using hcov
  refine ⟨insert i₀ (S.attach.image fun x => pick x.val (hmiss'.mem_toFinset.mp x.property)), ?_⟩
  intro x hx
  rcases mem_insert_iff.mp hx with rfl | ⟨n, hn, rfl⟩
  · exact mem_iUnion₂.mpr ⟨i₀, Finset.mem_insert_self _ _, hi₀⟩
  · by_cases h0 : PsiMad.nat n ∈ U i₀
    · exact mem_iUnion₂.mpr ⟨i₀, Finset.mem_insert_self _ _, h0⟩
    · have hnS : n ∈ S := hmiss'.mem_toFinset.mpr ⟨hn, h0⟩
      refine mem_iUnion₂.mpr ⟨pick n ⟨hn, h0⟩, Finset.mem_insert_of_mem ?_, hpick n ⟨hn, h0⟩⟩
      exact Finset.mem_image.mpr ⟨⟨n, hnS⟩, Finset.mem_attach _ _, rfl⟩

private theorem t2Space_psiMad {𝒜 : Set (Set ℕ)} (h𝒜 : IsAlmostDisjointFamily 𝒜) :
    T2Space (PsiMad 𝒜) := by
  classical
  refine ⟨fun x y hxy => ?_⟩
  cases x with
  | nat n =>
    cases y with
    | nat m =>
      refine ⟨{PsiMad.nat n}, {PsiMad.nat m}, isOpen_psiSing n, isOpen_psiSing m, rfl, rfl, ?_⟩
      exact disjoint_singleton.mpr hxy
    | mad a =>
      refine ⟨{PsiMad.nat n}, psiNbhd a {n}, isOpen_psiSing n, isOpen_psiNbhd a {n}, rfl,
        mem_insert _ _, ?_⟩
      rw [disjoint_singleton_left]
      rintro (h | ⟨m, hm, hEq⟩)
      · cases h
      · cases PsiMad.nat.inj hEq; exact hm.2 (Finset.mem_singleton_self n)
  | mad a =>
    cases y with
    | nat n =>
      refine ⟨psiNbhd a {n}, {PsiMad.nat n}, isOpen_psiNbhd a {n}, isOpen_psiSing n,
        mem_insert _ _, rfl, ?_⟩
      rw [disjoint_singleton_right]
      rintro (h | ⟨m, hm, hEq⟩)
      · cases h
      · cases PsiMad.nat.inj hEq; exact hm.2 (Finset.mem_singleton_self n)
    | mad b =>
      have hab : a ≠ b := fun h => hxy (congrArg PsiMad.mad h)
      have hfin : (a.val ∩ b.val).Finite :=
        h𝒜.2 a.val a.property b.val b.property (fun heq => hab (Subtype.ext heq))
      let F : Finset ℕ := hfin.toFinset
      refine ⟨psiNbhd a F, psiNbhd b F, isOpen_psiNbhd a F, isOpen_psiNbhd b F,
        mem_insert _ _, mem_insert _ _, disjoint_left.mpr ?_⟩
      intro z hza hzb
      rcases mem_insert_iff.mp hza with rfl | ⟨n, hn, rfl⟩
      · rcases mem_insert_iff.mp hzb with h | ⟨m, -, h⟩
        · exact hab (PsiMad.mad.inj h)
        · cases h
      · rcases mem_insert_iff.mp hzb with h | ⟨m, hm, hEq⟩
        · cases h
        · cases PsiMad.nat.inj hEq
          exact hn.2 (hfin.mem_toFinset.mpr ⟨hn.1, hm.1⟩)

private theorem locallyCompactSpace_psiMad {𝒜 : Set (Set ℕ)} :
    LocallyCompactSpace (PsiMad 𝒜) := by
  classical
  refine LocallyCompactSpace.mk fun x l hl => ?_
  cases x with
  | nat n =>
    exact ⟨{PsiMad.nat n}, (isOpen_psiSing n).mem_nhds rfl,
      singleton_subset_iff.mpr (mem_of_mem_nhds hl), isCompact_singleton⟩
  | mad a =>
    obtain ⟨U, hUl, hUopen, haU⟩ := mem_nhds_iff.mp hl
    have hfin : {n ∈ a.val | PsiMad.nat n ∉ U}.Finite := hUopen a haU
    refine ⟨psiNbhd a hfin.toFinset, (isOpen_psiNbhd a hfin.toFinset).mem_nhds (mem_insert _ _),
      Subset.trans ?_ hUl, isCompact_psiNbhd a hfin.toFinset⟩
    rintro z (rfl | ⟨n, hn, rfl⟩)
    · exact haU
    · by_contra hnu
      exact hn.2 (hfin.mem_toFinset.mpr ⟨hn.1, hnu⟩)

/-- Finite compact box `F ∪ ⋃_{a ∈ G} ({a} ∪ a)` in `PsiMad 𝒜`. -/
private def psiBox {𝒜 : Set (Set ℕ)} (F : Finset ℕ) (G : Finset 𝒜) : Set (PsiMad 𝒜) :=
  (PsiMad.nat '' (F : Set ℕ)) ∪ (⋃ a ∈ G, psiNbhd a ∅)

private theorem isCompact_psiBox {𝒜 : Set (Set ℕ)} (F : Finset ℕ) (G : Finset 𝒜) :
    IsCompact (psiBox F G) :=
  (F.finite_toSet.image PsiMad.nat).isCompact.union
    (G.finite_toSet.isCompact_biUnion fun a _ => isCompact_psiNbhd a ∅)

private theorem isClosed_psiBox {𝒜 : Set (Set ℕ)} (h𝒜 : IsAlmostDisjointFamily 𝒜)
    (F : Finset ℕ) (G : Finset 𝒜) : IsClosed (psiBox F G) := by
  have : T2Space (PsiMad 𝒜) := t2Space_psiMad h𝒜
  exact (isCompact_psiBox F G).isClosed

/-- Every compact subset of `PsiMad 𝒜` is contained in some finite box `psiBox F G`. -/
private theorem exists_psiBox_of_isCompact {𝒜 : Set (Set ℕ)} {K : Set (PsiMad 𝒜)}
    (hK : IsCompact K) : ∃ (F : Finset ℕ) (G : Finset 𝒜), K ⊆ psiBox F G := by
  classical
  let U : PsiMad 𝒜 → Set (PsiMad 𝒜) := fun x =>
    match x with
    | PsiMad.nat n => {PsiMad.nat n}
    | PsiMad.mad a => psiNbhd a ∅
  have hUopen : ∀ x, IsOpen (U x) := by
    rintro (n | a)
    · exact isOpen_psiSing n
    · exact isOpen_psiNbhd a ∅
  have hcov : K ⊆ ⋃ x : PsiMad 𝒜, U x := by
    intro x _
    refine mem_iUnion.mpr ⟨x, ?_⟩
    cases x with
    | nat n => exact rfl
    | mad a => exact mem_insert _ _
  obtain ⟨T, hT⟩ := hK.elim_finite_subcover U hUopen hcov
  let F : Finset ℕ := T.biUnion fun x => match x with | PsiMad.nat n => {n} | PsiMad.mad _ => ∅
  let G : Finset 𝒜 := T.biUnion fun x => match x with | PsiMad.nat _ => ∅ | PsiMad.mad a => {a}
  refine ⟨F, G, hT.trans ?_⟩
  intro y hy
  obtain ⟨x, hxT, hyx⟩ := mem_iUnion₂.mp hy
  cases x with
  | nat n =>
    simp only [U] at hyx
    subst hyx
    exact Or.inl ⟨n, Finset.mem_biUnion.mpr ⟨PsiMad.nat n, hxT, Finset.mem_singleton_self n⟩, rfl⟩
  | mad a =>
    refine Or.inr (mem_iUnion₂.mpr ⟨a, ?_, hyx⟩)
    exact Finset.mem_biUnion.mpr ⟨PsiMad.mad a, hxT, Finset.mem_singleton_self a⟩

/-! ### 3. Sequentiality and non-Fréchet–Urysohn property of `OnePoint (PsiMad 𝒜)` -/

/-- Any injective sequence inside `a ∈ 𝒜` converges to `mad a` in `OnePoint (PsiMad 𝒜)`. -/
private theorem tendsto_nat_to_mad {𝒜 : Set (Set ℕ)} (a : 𝒜) {f : ℕ → ℕ}
    (hf_inj : Injective f) (hf_mem : ∀ k, f k ∈ a.val) :
    Tendsto (fun k => OnePoint.some (PsiMad.nat (f k))) atTop
      (𝓝 (OnePoint.some (PsiMad.mad a))) := by
  rw [tendsto_nhds]
  intro U hUopen haU
  have hpre_open : IsOpen ((OnePoint.some : PsiMad 𝒜 → OnePoint (PsiMad 𝒜)) ⁻¹' U) :=
    hUopen.preimage OnePoint.continuous_coe
  have hfin : {n ∈ a.val | PsiMad.nat n ∉ (OnePoint.some : PsiMad 𝒜 → _) ⁻¹' U}.Finite :=
    hpre_open a haU
  have hfin_k : {k : ℕ | f k ∈ {n ∈ a.val |
      PsiMad.nat n ∉ (OnePoint.some : PsiMad 𝒜 → _) ⁻¹' U}}.Finite :=
    hfin.preimage hf_inj.injOn
  obtain ⟨N, hN⟩ := hfin_k.bddAbove
  refine Filter.eventually_atTop.mpr ⟨N + 1, fun k hk => ?_⟩
  by_contra hnot
  have hle : k ≤ N := hN ⟨hf_mem k, hnot⟩
  omega

/-- Any injective sequence in `𝒜` converges to `OnePoint.infty` in `OnePoint (PsiMad 𝒜)`. -/
private theorem tendsto_mad_to_infty {𝒜 : Set (Set ℕ)} {g : ℕ → 𝒜} (hg_inj : Injective g) :
    Tendsto (fun k => OnePoint.some (PsiMad.mad (g k))) atTop
      (𝓝 (OnePoint.infty : OnePoint (PsiMad 𝒜))) := by
  rw [tendsto_nhds]
  intro U hUopen hinfU
  have hK : IsCompact ((OnePoint.some : PsiMad 𝒜 → OnePoint (PsiMad 𝒜)) ⁻¹' U)ᶜ :=
    ((OnePoint.isOpen_iff_of_mem hinfU).mp hUopen).2
  obtain ⟨F, G, hFG⟩ := exists_psiBox_of_isCompact hK
  have hfin_k : {k : ℕ | g k ∈ (G : Set 𝒜)}.Finite := G.finite_toSet.preimage hg_inj.injOn
  obtain ⟨N, hN⟩ := hfin_k.bddAbove
  refine Filter.eventually_atTop.mpr ⟨N + 1, fun k hk => ?_⟩
  by_contra hnot
  have hmem : PsiMad.mad (g k) ∈ psiBox F G := hFG hnot
  rcases hmem with ⟨n, -, h⟩ | hmem
  · cases h
  · obtain ⟨a, haG, ha⟩ := mem_iUnion₂.mp hmem
    rcases mem_insert_iff.mp ha with heq | ⟨n, -, h⟩
    · have hgk : g k = a := PsiMad.mad.inj heq
      have hle : k ≤ N := hN (by change g k ∈ (G : Set 𝒜); rw [hgk]; exact haG)
      omega
    · cases h

/-- For any MAD family `𝒜`, `OnePoint (PsiMad 𝒜)` is a sequential space. -/
private theorem sequentialSpace_onePoint_psiMad {𝒜 : Set (Set ℕ)} (h𝒜 : IsMADFamily 𝒜) :
    SequentialSpace (OnePoint (PsiMad 𝒜)) := by
  classical
  have : T2Space (PsiMad 𝒜) := t2Space_psiMad h𝒜.2.1
  refine ⟨fun S hS => ?_⟩
  rw [← closure_subset_iff_isClosed]
  intro x hx
  cases x with
  | infty =>
    by_contra hinfS
    have hGfin : {a : 𝒜 | OnePoint.some (PsiMad.mad a) ∈ S}.Finite := by
      by_contra hGinf
      have hinf : Infinite {a : 𝒜 | OnePoint.some (PsiMad.mad a) ∈ S} :=
        Set.infinite_coe_iff.mpr hGinf
      let g := Infinite.natEmbedding {a : 𝒜 | OnePoint.some (PsiMad.mad a) ∈ S}
      have hg'inj : Injective (fun k => (g k).val) := fun k l h => g.injective (Subtype.ext h)
      exact hinfS (hS (fun k => (g k).property) (tendsto_mad_to_infty hg'inj))
    let G : Finset 𝒜 := hGfin.toFinset
    let B : Set ℕ := {n : ℕ | OnePoint.some (PsiMad.nat n) ∈ S} \ ⋃ a ∈ G, a.val
    have hBfin : B.Finite := by
      by_contra hBinf
      obtain ⟨A, hA𝒜, hBAinf⟩ := exists_infinite_inter_of_mad h𝒜 hBinf
      let a' : 𝒜 := ⟨A, hA𝒜⟩
      have hinf : Infinite ↑(B ∩ a'.val) := Set.infinite_coe_iff.mpr hBAinf
      let f := Infinite.natEmbedding ↑(B ∩ a'.val)
      have hf'inj : Injective (fun k => (f k).val) := fun k l h => f.injective (Subtype.ext h)
      have hlim := tendsto_nat_to_mad a' hf'inj (fun k => (f k).property.2)
      have ha'S : OnePoint.some (PsiMad.mad a') ∈ S := hS (fun k => (f k).property.1.1) hlim
      have ha'G : a' ∈ G := hGfin.mem_toFinset.mpr ha'S
      obtain ⟨n, hnB, hna'⟩ := hBAinf.nonempty
      exact hnB.2 (mem_iUnion₂.mpr ⟨a', ha'G, hna'⟩)
    let F : Finset ℕ := hBfin.toFinset
    let U : Set (OnePoint (PsiMad 𝒜)) := (OnePoint.some '' psiBox F G)ᶜ
    have hUopen : IsOpen U := by
      rw [OnePoint.isOpen_iff_of_mem (by simp [U])]
      have hpre : (OnePoint.some : PsiMad 𝒜 → OnePoint (PsiMad 𝒜)) ⁻¹' U = (psiBox F G)ᶜ := by
        ext z; simp [U]
      rw [hpre, compl_compl]
      exact ⟨isClosed_psiBox h𝒜.2.1 F G, isCompact_psiBox F G⟩
    have hUS : Disjoint U S := by
      refine disjoint_left.mpr fun y hyU hyS => hyU ?_
      cases y with
      | infty => exact (hinfS hyS).elim
      | coe z =>
        refine ⟨z, ?_, rfl⟩
        cases z with
        | nat n =>
          by_cases hcov : n ∈ ⋃ a ∈ G, a.val
          · obtain ⟨a, haG, hna⟩ := mem_iUnion₂.mp hcov
            exact Or.inr (mem_iUnion₂.mpr ⟨a, haG, mem_insert_of_mem _ ⟨n, ⟨hna, by simp⟩, rfl⟩⟩)
          · exact Or.inl ⟨n, hBfin.mem_toFinset.mpr ⟨hyS, hcov⟩, rfl⟩
        | mad a =>
          exact Or.inr (mem_iUnion₂.mpr ⟨a, hGfin.mem_toFinset.mpr hyS, mem_insert _ _⟩)
    obtain ⟨y, hyU, hyS⟩ := mem_closure_iff.mp hx U hUopen (by simp [U])
    exact disjoint_left.mp hUS hyU hyS
  | coe z =>
    cases z with
    | nat n =>
      have hopen : IsOpen ({OnePoint.some (PsiMad.nat n)} : Set (OnePoint (PsiMad 𝒜))) := by
        simpa using OnePoint.isOpenEmbedding_coe.isOpenMap _ (isOpen_psiSing (𝒜 := 𝒜) n)
      obtain ⟨y, hy, hyS⟩ := mem_closure_iff.mp hx _ hopen rfl
      rw [mem_singleton_iff.mp hy] at hyS
      exact hyS
    | mad a =>
      have hpick : ∀ m : ℕ, ∃ y ∈ S, y ∈ OnePoint.some '' (psiNbhd a (Finset.range m)) := by
        intro m
        have hopen : IsOpen (OnePoint.some '' (psiNbhd a (Finset.range m))) :=
          OnePoint.isOpenEmbedding_coe.isOpenMap _ (isOpen_psiNbhd a (Finset.range m))
        obtain ⟨y, hy, hyS⟩ := mem_closure_iff.mp hx _ hopen ⟨PsiMad.mad a, mem_insert _ _, rfl⟩
        exact ⟨y, hyS, hy⟩
      choose u huS huN using hpick
      have hlim : Tendsto u atTop (𝓝 (OnePoint.some (PsiMad.mad a))) := by
        rw [tendsto_nhds]
        intro U hUopen haU
        have hpre_open : IsOpen ((OnePoint.some : PsiMad 𝒜 → OnePoint (PsiMad 𝒜)) ⁻¹' U) :=
          hUopen.preimage OnePoint.continuous_coe
        have hfin : {n ∈ a.val | PsiMad.nat n ∉ (OnePoint.some : PsiMad 𝒜 → _) ⁻¹' U}.Finite :=
          hpre_open a haU
        obtain ⟨N, hN⟩ := hfin.bddAbove
        refine Filter.eventually_atTop.mpr ⟨N + 1, fun m hm => ?_⟩
        obtain ⟨w, hw, hwu⟩ := huN m
        rw [← hwu]
        rcases mem_insert_iff.mp hw with rfl | ⟨n, ⟨hna, hnrange⟩, rfl⟩
        · exact haU
        · by_contra hnot
          have hle : n ≤ N := hN ⟨hna, hnot⟩
          exact hnrange (Finset.mem_range.mpr (by omega))
      exact hS huS hlim

/-- For any MAD family `𝒜`, `OnePoint (PsiMad 𝒜)` is NOT Fréchet–Urysohn: `OnePoint.infty` lies
in the closure of `ℕ`, yet no sequence in `ℕ` converges to `OnePoint.infty`. -/
private theorem not_frechetUrysohn_onePoint_psiMad {𝒜 : Set (Set ℕ)} (h𝒜 : IsMADFamily 𝒜) :
    ¬ FrechetUrysohnSpace (OnePoint (PsiMad 𝒜)) := by
  classical
  have : T2Space (PsiMad 𝒜) := t2Space_psiMad h𝒜.2.1
  intro hfu
  let Nset : Set (OnePoint (PsiMad 𝒜)) := range fun n : ℕ => OnePoint.some (PsiMad.nat n)
  have hcl : (OnePoint.infty : OnePoint (PsiMad 𝒜)) ∈ closure Nset := by
    rw [mem_closure_iff]
    intro U hUopen hinfU
    have hK : IsCompact ((OnePoint.some : PsiMad 𝒜 → OnePoint (PsiMad 𝒜)) ⁻¹' U)ᶜ :=
      ((OnePoint.isOpen_iff_of_mem hinfU).mp hUopen).2
    obtain ⟨F, G, hFG⟩ := exists_psiBox_of_isCompact hK
    have hGsub : (G.image Subtype.val : Set (Set ℕ)).Finite := Finset.finite_toSet _
    obtain ⟨A, hA𝒜, hAG⟩ := (h𝒜.1.sdiff hGsub).nonempty
    have hfin_bad : (A ∩ ((F : Set ℕ) ∪ ⋃ a ∈ G, a.val)).Finite := by
      rw [inter_union_distrib_left]
      refine (F.finite_toSet.subset inter_subset_right).union ?_
      rw [inter_iUnion₂]
      refine G.finite_toSet.biUnion fun a haG => ?_
      have hne : A ≠ a.val := fun heq => hAG (Finset.mem_image.mpr ⟨a, haG, heq.symm⟩)
      exact h𝒜.2.1.2 A hA𝒜 a.val a.property hne
    obtain ⟨n, hnA, hnbad⟩ := ((h𝒜.2.1.1 A hA𝒜).sdiff hfin_bad).nonempty
    refine ⟨OnePoint.some (PsiMad.nat n), ?_, ⟨n, rfl⟩⟩
    by_contra hnotU
    have hmem : PsiMad.nat n ∈ psiBox F G := hFG hnotU
    rcases hmem with ⟨m, hmF, hEq⟩ | hmem
    · cases PsiMad.nat.inj hEq
      exact hnbad ⟨hnA, Or.inl hmF⟩
    · obtain ⟨a, haG, ha⟩ := mem_iUnion₂.mp hmem
      rcases mem_insert_iff.mp ha with h | ⟨m, hm, hEq⟩
      · cases h
      · cases PsiMad.nat.inj hEq
        exact hnbad ⟨hnA, Or.inr (mem_iUnion₂.mpr ⟨a, haG, hm.1⟩)⟩
  obtain ⟨u, huN, hlim⟩ := hfu.closure_subset_seqClosure Nset hcl
  choose f hf using huN
  by_cases hfin : (range f).Finite
  · let F : Finset ℕ := hfin.toFinset
    let U : Set (OnePoint (PsiMad 𝒜)) := (OnePoint.some '' psiBox F ∅)ᶜ
    have hUopen : IsOpen U := by
      rw [OnePoint.isOpen_iff_of_mem (by simp [U])]
      have hpre : (OnePoint.some : PsiMad 𝒜 → OnePoint (PsiMad 𝒜)) ⁻¹' U = (psiBox F ∅)ᶜ := by
        ext z; simp [U]
      rw [hpre, compl_compl]
      exact ⟨isClosed_psiBox h𝒜.2.1 F ∅, isCompact_psiBox F ∅⟩
    obtain ⟨N, hN⟩ := Filter.eventually_atTop.mp (hlim.eventually (hUopen.mem_nhds (by simp [U])))
    have hmemU : u N ∈ U := hN N le_rfl
    rw [← hf N] at hmemU
    exact hmemU ⟨PsiMad.nat (f N), Or.inl ⟨f N, hfin.mem_toFinset.mpr ⟨N, rfl⟩, rfl⟩, rfl⟩
  · obtain ⟨A, hA𝒜, hinf⟩ := exists_infinite_inter_of_mad h𝒜 hfin
    let a : 𝒜 := ⟨A, hA𝒜⟩
    let U : Set (OnePoint (PsiMad 𝒜)) := (OnePoint.some '' psiNbhd a ∅)ᶜ
    have hUopen : IsOpen U := by
      rw [OnePoint.isOpen_iff_of_mem (by simp [U])]
      have hpre : (OnePoint.some : PsiMad 𝒜 → OnePoint (PsiMad 𝒜)) ⁻¹' U = (psiNbhd a ∅)ᶜ := by
        ext z; simp [U]
      rw [hpre, compl_compl]
      exact ⟨isClosed_psiNbhd h𝒜.2.1 a ∅, isCompact_psiNbhd a ∅⟩
    obtain ⟨N, hN⟩ := Filter.eventually_atTop.mp (hlim.eventually (hUopen.mem_nhds (by simp [U])))
    have hfin_pref : (f '' {k : ℕ | k < N}).Finite := (finite_lt_nat N).image f
    obtain ⟨m, ⟨⟨k, rfl⟩, hmA⟩, hmnot⟩ := (hinf.sdiff hfin_pref).nonempty
    have hkN : N ≤ k := by
      by_contra hlt
      exact hmnot ⟨k, Nat.lt_of_not_le hlt, rfl⟩
    have hmemU : u k ∈ U := hN k hkN
    rw [← hf k] at hmemU
    exact hmemU ⟨PsiMad.nat (f k), mem_insert_of_mem _ ⟨f k, ⟨hmA, by simp⟩, rfl⟩, rfl⟩

/-! ### 4. Explicit open basis of `OnePoint (PsiMad 𝒜)` of weight `≤ ℵ₁` -/

/-- Under `#𝒜 = ℵ₁`, `topWeight (OnePoint (PsiMad 𝒜)) ≤ ℵ₁`. -/
private theorem topWeight_onePoint_psiMad_le {𝒜 : Set (Set ℕ)} (h𝒜 : IsAlmostDisjointFamily 𝒜)
    (hcard : #𝒜 = ℵ₁) : topWeight (OnePoint (PsiMad 𝒜)) ≤ ℵ₁ := by
  classical
  have : T2Space (PsiMad 𝒜) := t2Space_psiMad h𝒜
  have h01 : (ℵ₀ : Cardinal.{0}) ≤ ℵ₁ := Cardinal.aleph0_lt_aleph_one.le
  let B₁ : Set (Set (OnePoint (PsiMad 𝒜))) :=
    range fun n : ℕ => ({OnePoint.some (PsiMad.nat n)} : Set (OnePoint (PsiMad 𝒜)))
  let B₂ : Set (Set (OnePoint (PsiMad 𝒜))) :=
    range fun p : 𝒜 × ℕ => OnePoint.some '' psiNbhd p.1 (Finset.range p.2)
  let B₃ : Set (Set (OnePoint (PsiMad 𝒜))) :=
    range fun p : Finset ℕ × Finset 𝒜 => (OnePoint.some '' psiBox p.1 p.2)ᶜ
  let B : Set (Set (OnePoint (PsiMad 𝒜))) := B₁ ∪ (B₂ ∪ B₃)
  have hBbasis : IsTopologicalBasis B := by
    refine isTopologicalBasis_of_isOpen_of_nhds (fun V hV => ?_) (fun x U hxU hUopen => ?_)
    · rcases hV with ⟨n, rfl⟩ | ⟨⟨a, m⟩, rfl⟩ | ⟨⟨F, G⟩, rfl⟩
      · simpa using OnePoint.isOpenEmbedding_coe.isOpenMap _ (isOpen_psiSing (𝒜 := 𝒜) n)
      · exact OnePoint.isOpenEmbedding_coe.isOpenMap _ (isOpen_psiNbhd a (Finset.range m))
      · rw [OnePoint.isOpen_iff_of_mem (by simp)]
        have hpre : (OnePoint.some : PsiMad 𝒜 → OnePoint (PsiMad 𝒜)) ⁻¹'
            (OnePoint.some '' psiBox F G)ᶜ = (psiBox F G)ᶜ := by ext z; simp
        rw [hpre, compl_compl]
        exact ⟨isClosed_psiBox h𝒜 F G, isCompact_psiBox F G⟩
    · cases x with
      | infty =>
        have hK : IsCompact ((OnePoint.some : PsiMad 𝒜 → OnePoint (PsiMad 𝒜)) ⁻¹' U)ᶜ :=
          ((OnePoint.isOpen_iff_of_mem hxU).mp hUopen).2
        obtain ⟨F, G, hFG⟩ := exists_psiBox_of_isCompact hK
        refine ⟨(OnePoint.some '' psiBox F G)ᶜ, Or.inr (Or.inr ⟨(F, G), rfl⟩), by simp, ?_⟩
        intro y hy
        cases y with
        | infty => exact hxU
        | coe z =>
          by_contra hzU
          exact hy ⟨z, hFG hzU, rfl⟩
      | coe z =>
        cases z with
        | nat n =>
          exact ⟨{OnePoint.some (PsiMad.nat n)}, Or.inl ⟨n, rfl⟩, rfl,
            singleton_subset_iff.mpr hxU⟩
        | mad a =>
          have hpre_open : IsOpen ((OnePoint.some : PsiMad 𝒜 → OnePoint (PsiMad 𝒜)) ⁻¹' U) :=
            hUopen.preimage OnePoint.continuous_coe
          have hfin : {n ∈ a.val | PsiMad.nat n ∉ (OnePoint.some : PsiMad 𝒜 → _) ⁻¹' U}.Finite :=
            hpre_open a hxU
          obtain ⟨N, hN⟩ := hfin.bddAbove
          refine ⟨OnePoint.some '' psiNbhd a (Finset.range (N + 1)),
            Or.inr (Or.inl ⟨(a, N + 1), rfl⟩), ⟨PsiMad.mad a, mem_insert _ _, rfl⟩, ?_⟩
          rintro _ ⟨w, hw, rfl⟩
          rcases mem_insert_iff.mp hw with rfl | ⟨n, ⟨hna, hnrange⟩, rfl⟩
          · exact hxU
          · by_contra hnot
            have hle : n ≤ N := hN ⟨hna, hnot⟩
            exact hnrange (Finset.mem_range.mpr (by omega))
  have hB1 : #B₁ ≤ ℵ₁ :=
    (Cardinal.mk_range_le).trans (by rw [Cardinal.mk_nat]; exact h01)
  have hB2 : #B₂ ≤ ℵ₁ := by
    refine (Cardinal.mk_range_le).trans ?_
    rw [Cardinal.mk_prod, Cardinal.lift_id, Cardinal.lift_id, hcard, Cardinal.mk_nat,
      Cardinal.mul_eq_left h01 h01 Cardinal.aleph0_ne_zero]
  have hB3 : #B₃ ≤ ℵ₁ := by
    have hfinNat : #(Finset ℕ) ≤ ℵ₀ := Cardinal.mk_le_aleph0
    have hfinA : #(Finset 𝒜) ≤ ℵ₁ := by
      have : Infinite 𝒜 := by rw [← Cardinal.aleph0_le_mk_iff, hcard]; exact h01
      rw [Cardinal.mk_finset_of_infinite, hcard]
    refine (Cardinal.mk_range_le).trans ?_
    rw [Cardinal.mk_prod, Cardinal.lift_id, Cardinal.lift_id]
    exact (mul_le_mul' (hfinNat.trans h01) hfinA).trans (by rw [Cardinal.mul_eq_self h01])
  have hBcard : #B ≤ ℵ₁ := by
    refine (Cardinal.mk_union_le B₁ (B₂ ∪ B₃)).trans ?_
    refine (add_le_add le_rfl (Cardinal.mk_union_le B₂ B₃)).trans ?_
    calc #B₁ + (#B₂ + #B₃) ≤ ℵ₁ + (ℵ₁ + ℵ₁) := add_le_add hB1 (add_le_add hB2 hB3)
      _ = ℵ₁ := by rw [Cardinal.add_eq_self h01, Cardinal.add_eq_self h01]
  exact (csInf_le' (s := {κ : Cardinal.{0} | ∃ B : Set (Set (OnePoint (PsiMad 𝒜))),
    IsTopologicalBasis B ∧ #B = κ}) ⟨B, hBbasis, rfl⟩).trans hBcard

/-! ### 5. Resolutions of Bella's three A-tier problems under CH (TBE-OP-0258, 0525, 0356) -/

/-- Under CH (`𝔠 = ℵ₁`), `OpenProblems.boundingNumber = ℵ₁`. -/
private theorem openProblems_boundingNumber_eq_aleph_one_of_ch (hCH : Cardinal.continuum.{0} = ℵ₁) :
    OpenProblems.boundingNumber = ℵ₁ := by
  classical
  have hall_mem : #(univ : Set (ℕ → ℕ)) ∈ {κ : Cardinal.{0} | ∃ F : Set (ℕ → ℕ), #F = κ ∧
      ∀ g : ℕ → ℕ, ∃ f ∈ F, ¬ EventuallyLeNat f g} :=
    ⟨univ, rfl, fun g => ⟨fun n => g n + 1, mem_univ _, fun ⟨N, hN⟩ => by
      have h : g N + 1 ≤ g N := hN N le_rfl
      omega⟩⟩
  have hall_card : #(univ : Set (ℕ → ℕ)) = ℵ₁ := by
    rw [Cardinal.mk_univ, Cardinal.mk_arrow, Cardinal.mk_nat, Cardinal.lift_id,
      Cardinal.aleph0_power_aleph0, hCH]
  refine le_antisymm ((csInf_le' hall_mem).trans hall_card.le) (le_csInf ⟨_, hall_mem⟩ ?_)
  rintro κ ⟨F, rfl, hF⟩
  by_contra hlt
  have hFcnt : F.Countable :=
    Cardinal.le_aleph0_iff_set_countable.mp (Cardinal.lt_aleph_one_iff.mp (not_le.mp hlt))
  rcases F.eq_empty_or_nonempty with rfl | hFne
  · obtain ⟨_, hmem, _⟩ := hF (fun _ => 0); exact hmem
  · have : Countable F := hFcnt.to_subtype
    have : Nonempty F := hFne.to_subtype
    obtain ⟨e, he⟩ := exists_surjective_nat F
    let g : ℕ → ℕ := fun n => (Finset.range (n + 1)).sum fun k => (e k).val n
    obtain ⟨f, hfF, hnot⟩ := hF g
    obtain ⟨k, hk⟩ := he ⟨f, hfF⟩
    refine hnot ⟨k, fun n hkn => ?_⟩
    have hfeq : (e k).val n = f n := congrFun (congrArg Subtype.val hk) n
    rw [← hfeq]
    exact Finset.single_le_sum (f := fun j => (e j).val n) (fun _ _ => Nat.zero_le _)
      (Finset.mem_range.mpr (Nat.lt_succ_of_le hkn))

/-- Under CH (`𝔠 = ℵ₁`), there exists a compact Hausdorff sequential non-Fréchet space whose
character and weight are both `ℵ₁`. -/
private theorem exists_compact_sequential_nonFrechet_of_ch (hCH : Cardinal.continuum.{0} = ℵ₁) :
    ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧ T2Space X ∧ SequentialSpace X ∧ ¬ FrechetUrysohnSpace X ∧
      topCharacter X = ℵ₁ ∧ topWeight X = ℵ₁ := by
  obtain ⟨𝒜, h𝒜mad, h𝒜card⟩ := almostDisjointNumber_exists_witness
  rw [almostDisjointNumber_eq_aleph_one_of_ch hCH] at h𝒜card
  have : T2Space (PsiMad 𝒜) := t2Space_psiMad h𝒜mad.2.1
  have : LocallyCompactSpace (PsiMad 𝒜) := locallyCompactSpace_psiMad
  have hseq : SequentialSpace (OnePoint (PsiMad 𝒜)) := sequentialSpace_onePoint_psiMad h𝒜mad
  have hnfu : ¬ FrechetUrysohnSpace (OnePoint (PsiMad 𝒜)) :=
    not_frechetUrysohn_onePoint_psiMad h𝒜mad
  have hlo : (ℵ₁ : Cardinal.{0}) ≤ topCharacter (OnePoint (PsiMad 𝒜)) :=
    aleph_one_le_topCharacter_of_not_frechet hnfu
  have hmid : topCharacter (OnePoint (PsiMad 𝒜)) ≤ topWeight (OnePoint (PsiMad 𝒜)) :=
    topCharacter_le_topWeight
  have hhi : topWeight (OnePoint (PsiMad 𝒜)) ≤ ℵ₁ :=
    topWeight_onePoint_psiMad_le h𝒜mad.2.1 h𝒜card
  exact ⟨OnePoint (PsiMad 𝒜), inferInstance, inferInstance, inferInstance, hseq, hnfu,
    le_antisymm (hmid.trans hhi) hlo, le_antisymm hhi (hlo.trans hmid)⟩

/-- Under CH (`𝔠 = ℵ₁`), the least character of a compact Hausdorff sequential non-Fréchet space
equals `𝔞 = ℵ₁` (`TBE-OP-0258`). -/
theorem bellaLeastCharCompactSequentialNonFrechetEqA_of_ch (hCH : Cardinal.continuum.{0} = ℵ₁) :
    BellaLeastCharCompactSequentialNonFrechetEqA := by
  rw [BellaLeastCharCompactSequentialNonFrechetEqA, almostDisjointNumber_eq_aleph_one_of_ch hCH]
  obtain ⟨X, tX, hcomp, ht2, hseq, hnfu, hchar, -⟩ :=
    exists_compact_sequential_nonFrechet_of_ch hCH
  have hmem : (ℵ₁ : Cardinal.{0}) ∈ {κ : Cardinal.{0} | ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧ T2Space X ∧ SequentialSpace X ∧ ¬ FrechetUrysohnSpace X ∧
      topCharacter X = κ} := ⟨X, tX, hcomp, ht2, hseq, hnfu, hchar⟩
  refine le_antisymm (csInf_le' hmem) (le_csInf ⟨_, hmem⟩ ?_)
  rintro κ ⟨Y, tY, -, -, -, hnfuY, rfl⟩
  exact aleph_one_le_topCharacter_of_not_frechet hnfuY

/-- Under CH (`𝔠 = ℵ₁`), the least weight of a compact Hausdorff sequential non-Fréchet space
equals `𝔞 = ℵ₁` (`TBE-OP-0525`). -/
theorem bellaLeastWeightCompactSequentialNonFrechetEqA_of_ch (hCH : Cardinal.continuum.{0} = ℵ₁) :
    BellaLeastWeightCompactSequentialNonFrechetEqA := by
  rw [BellaLeastWeightCompactSequentialNonFrechetEqA, almostDisjointNumber_eq_aleph_one_of_ch hCH]
  obtain ⟨X, tX, hcomp, ht2, hseq, hnfu, -, hwt⟩ :=
    exists_compact_sequential_nonFrechet_of_ch hCH
  have hmem : (ℵ₁ : Cardinal.{0}) ∈ {κ : Cardinal.{0} | ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧ T2Space X ∧ SequentialSpace X ∧ ¬ FrechetUrysohnSpace X ∧
      topWeight X = κ} := ⟨X, tX, hcomp, ht2, hseq, hnfu, hwt⟩
  refine le_antisymm (csInf_le' hmem) (le_csInf ⟨_, hmem⟩ ?_)
  rintro κ ⟨Y, tY, -, -, -, hnfuY, rfl⟩
  exact (aleph_one_le_topCharacter_of_not_frechet hnfuY).trans topCharacter_le_topWeight

/-- Under CH (`𝔠 = ℵ₁`), the least character of a regular `T₁` sequential non-Fréchet space
equals `𝔟 = ℵ₁` (`TBE-OP-0356`). -/
theorem bellaLeastCharSequentialNonFrechetEqB_of_ch (hCH : Cardinal.continuum.{0} = ℵ₁) :
    BellaLeastCharSequentialNonFrechetEqB := by
  rw [BellaLeastCharSequentialNonFrechetEqB, openProblems_boundingNumber_eq_aleph_one_of_ch hCH]
  obtain ⟨X, tX, hcomp, ht2, hseq, hnfu, hchar, -⟩ :=
    exists_compact_sequential_nonFrechet_of_ch hCH
  let : TopologicalSpace X := tX
  have : CompactSpace X := hcomp
  have : T2Space X := ht2
  have hmem : (ℵ₁ : Cardinal.{0}) ∈ {κ : Cardinal.{0} | ∃ (X : Type) (_ : TopologicalSpace X),
      RegularSpace X ∧ T1Space X ∧ SequentialSpace X ∧ ¬ FrechetUrysohnSpace X ∧
      topCharacter X = κ} := ⟨X, tX, inferInstance, inferInstance, hseq, hnfu, hchar⟩
  refine le_antisymm (csInf_le' hmem) (le_csInf ⟨_, hmem⟩ ?_)
  rintro κ ⟨Y, tY, -, -, -, hnfuY, rfl⟩
  exact aleph_one_le_topCharacter_of_not_frechet hnfuY

end TopologyByExample.OpenProblems.Solutions.AgySetTheoryWave5CBella
