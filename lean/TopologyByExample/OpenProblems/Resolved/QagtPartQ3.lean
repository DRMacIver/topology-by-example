/-
Copyright (c) 2026 Evgenii Pavlov, Lucas Wiman, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov, Lucas Wiman, David R. MacIver
-/
module

import Mathlib.Algebra.Group.TransferInstance
public import Mathlib.Analysis.Convex.Gauge
public import Mathlib.Analysis.LocallyConvex.AbsConvex
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Topology.Algebra.Group.Basic
public import Mathlib.Topology.Algebra.IsUniformGroup.Defs
public import Mathlib.Topology.Algebra.Module.Cardinality
import Mathlib.Topology.Baire.Lemmas
import Mathlib.Topology.Baire.LocallyCompactRegular
public import Mathlib.Topology.Compactification.OnePoint.Basic
public import Mathlib.Topology.DiscreteSubset
public import Mathlib.Topology.Instances.CantorSet
public import Mathlib.Topology.LocallyFinite
import Mathlib.Topology.MetricSpace.HausdorffDistance
public import Mathlib.Topology.Metrizable.Uniformity
public import Mathlib.Topology.Order.UpperLowerSetTopology
public import TopologyByExample.OpenProblems.QagtPartQ3
public import TopologyByExample.Theorems.PolishSpacesBrouwerDim
import TopologyByExample.Cardinals.Inequalities
import TopologyByExample.Spaces.SparseTwin017

/-!
# Consolidated module `TopologyByExample.OpenProblems.Resolved.QagtPartQ3`

Consolidated from 17 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: AgySetTheoryWave5CBella.lean
section _Consolidated_001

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
local notation "IsAlmostDisjointFamily" =>
  TopologyByExample.CardinalCharacteristics.IsAlmostDisjointFamily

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
  have hℬle : #ℬ ≤ ℵ₀ := by simpa only [hℬcard, topCharacterAt] using hxle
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
    simp only [topCharacter, iSup_of_empty', csSup_empty, bot_eq_zero', zero_le]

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
  isOpen_univ _ _ := by simp only [mem_univ, not_true_eq_false, and_false, ofPred_false,
      finite_empty]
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
  simp only [mem_singleton_iff, reduceCtorEq] at ha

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
        ext z; simp only [preimage_compl, mem_compl_iff, mem_preimage, mem_image,
            OnePoint.some_eq_iff, exists_eq_right, U]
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
        ext z; simp only [preimage_compl, mem_compl_iff, mem_preimage, mem_image,
            OnePoint.some_eq_iff, exists_eq_right, U]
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
        ext z; simp only [preimage_compl, mem_compl_iff, mem_preimage, mem_image,
            OnePoint.some_eq_iff, exists_eq_right, U]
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
            (OnePoint.some '' psiBox F G)ᶜ = (psiBox F G)ᶜ := by ext z; simp only [preimage_compl,
                mem_compl_iff, mem_preimage, mem_image, OnePoint.some_eq_iff, exists_eq_right]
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

end
end _Consolidated_001

-- Source: AlexandroffDimension/AlexPoset.lean
section _Consolidated_002

/-!
# Dimensions of partial orders with the upper-set topology

A partial order carrying the topology whose open sets are its upper sets is an Alexandroff
`T₀`-space, and every Alexandroff `T₀`-space arises this way. This file computes, or bounds,
the classical dimensions of such spaces in terms of the order.

* `smallInd_le_of_rank`, `largeInd_le_of_rank`: a strictly monotone rank function into
  `{0, …, h}` gives `ind ≤ h` and `Ind ≤ h`.
* `not_smallInd_of_chain`: a strict chain of `k + 2` points gives `ind > k`. So `ind` is the
  height of the order.
* `largeInd_succ_of`: `Ind ≤ h + 1` as soon as the frontiers of the open neighbourhoods of
  nonempty closed sets have `Ind ≤ h`.
* `not_largeInd_of_config`: a configuration of minimal points `p 0, …, p (k + 1)` and points
  `q 1, …, q (k + 1)` with `p i ≤ q j` exactly when `i ≤ j` (and `p 0 ≤ q 1`) gives `Ind > k`.
* `coveringDimLe_of_cover`, `quasiCoveringDimLe_of_width`: upper bounds for the covering and
  the quasi covering dimensions, and `card_le_ncard_of_refines`: the counting argument behind
  all the lower bounds for covering-type dimensions.

Several of these facts are known: for instance, that `ind` of an Alexandroff `T₀`-space is the
height of its specialization order, and the description of the covering dimension of a finite
space through its minimal open sets, are recorded in the survey of Georgiou, Hattori, Megaritis
and Sereti (Questions and Answers in General Topology 42 (2024)) with references there. The
proofs here are the agents' own; they are not claimed as new and have not been checked by a
human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set TopologyByExample.OpenProblems TopologyByExample.OpenProblems.QagtPartQ3

namespace TopologyByExample.OpenProblems.Solutions.AlexPoset

variable {α : Type} [PartialOrder α] [TopologicalSpace α] [Topology.IsUpperSet α]

/-- Open sets are the upper sets. -/
theorem isOpen_iff {s : Set α} : IsOpen s ↔ IsUpperSet s :=
  Topology.IsUpperSet.isOpen_iff_isUpperSet

/-- Closed sets are the lower sets. -/
theorem isClosed_iff {s : Set α} : IsClosed s ↔ IsLowerSet s :=
  Topology.IsUpperSet.isClosed_iff_isLower

/-- The frontier of an upper set `V` consists of the points outside `V` below a point of `V`. -/
theorem mem_frontier_iff {V : Set α} (hV : IsUpperSet V) {y : α} :
    y ∈ frontier V ↔ y ∉ V ∧ ∃ v ∈ V, y ≤ v := by
  rw [frontier, (isOpen_iff.2 hV).interior_eq, Topology.IsUpperSet.closure_eq_lowerClosure]
  simp only [mem_sdiff, SetLike.mem_coe, mem_lowerClosure]
  tauto

/-- A point of the frontier of an upper set `V` lies strictly below a point of `V`. -/
theorem lt_of_mem_frontier {V : Set α} (hV : IsUpperSet V) {y : α} (hy : y ∈ frontier V) :
    ∃ v ∈ V, y < v := by
  obtain ⟨hyV, v, hv, hyv⟩ := (mem_frontier_iff hV).1 hy
  exact ⟨v, hv, lt_of_le_of_ne hyv fun h => hyV (h ▸ hv)⟩

/-- A subspace of an upper-set space carries the upper-set topology of the induced order. -/
instance isUpperSet_subtype (S : Set α) : Topology.IsUpperSet S := by
  refine ⟨TopologicalSpace.ext (funext fun U => propext ?_)⟩
  change IsOpen U ↔ IsUpperSet U
  rw [isOpen_induced_iff]
  constructor
  · rintro ⟨W, hW, rfl⟩ a b hab ha
    exact isOpen_iff.1 hW hab ha
  · intro hU
    refine ⟨upperClosure (Subtype.val '' U), isOpen_iff.2 (upperClosure _).upper, ?_⟩
    ext x
    simp only [mem_preimage, SetLike.mem_coe, mem_upperClosure, mem_image]
    constructor
    · rintro ⟨_, ⟨u, hu, rfl⟩, hux⟩
      exact hU (show u ≤ x from hux) hu
    · intro hx
      exact ⟨x, ⟨x, hx, rfl⟩, le_rfl⟩

/-- An upper-set space is Alexandroff. -/
theorem isAlexandroffSpace {β : Type} [PartialOrder β] [TopologicalSpace β]
    [Topology.IsUpperSet β] : IsAlexandroffSpace β := fun _ h𝒰 =>
  isOpen_iff.2 (isUpperSet_sInter fun U hU => isOpen_iff.1 (h𝒰 U hU))

/-- An upper-set space on a partial order is `T₀`. -/
instance t0Space : T0Space α :=
  (t0Space_iff_inseparable α).2 fun x y h => by
    rw [inseparable_iff_specializes_and, Topology.IsUpperSet.specializes_iff_le,
      Topology.IsUpperSet.specializes_iff_le] at h
    exact le_antisymm h.2 h.1

/-! ### The inductive dimensions -/

/-- A strictly monotone rank function with values `≤ h` gives `ind ≤ h`. -/
theorem smallInd_le_of_rank : ∀ (h : ℕ) {β : Type} [PartialOrder β] [TopologicalSpace β]
    [Topology.IsUpperSet β] (ρ : β → ℕ), StrictMono ρ → (∀ x, ρ x ≤ h) →
    SmallInductiveDimLe h β
  | 0, β, _, _, _, ρ, hρ, hle => by
    intro x U hU hx
    refine ⟨Ici x, isOpen_iff.2 (IsUpperSet.Ici x), le_rfl,
      fun y hy => isOpen_iff.1 hU hy hx, ?_⟩
    refine eq_empty_of_forall_notMem fun y hy => ?_
    obtain ⟨v, -, hyv⟩ := lt_of_mem_frontier (IsUpperSet.Ici x) hy
    have := hρ hyv
    have := hle v
    omega
  | h + 1, β, _, _, _, ρ, hρ, hle => by
    intro x U hU hx
    refine ⟨Ici x, isOpen_iff.2 (IsUpperSet.Ici x), le_rfl,
      fun y hy => isOpen_iff.1 hU hy hx, ?_⟩
    refine smallInd_le_of_rank h (fun y : frontier (Ici x) => ρ y)
      (fun a b hab => hρ hab) fun y => ?_
    obtain ⟨v, -, hyv⟩ := lt_of_mem_frontier (IsUpperSet.Ici x) y.property
    have := hρ hyv
    have := hle v
    omega

/-- A strictly monotone rank function with values `≤ h` gives `Ind ≤ h`. -/
theorem largeInd_le_of_rank : ∀ (h : ℕ) {β : Type} [PartialOrder β] [TopologicalSpace β]
    [Topology.IsUpperSet β] (ρ : β → ℕ), StrictMono ρ → (∀ x, ρ x ≤ h) →
    LargeInductiveDimLe h β
  | 0, β, _, _, _, ρ, hρ, hle => by
    intro F U _ hU hFU
    refine ⟨U, hU, hFU, le_rfl, eq_empty_of_forall_notMem fun y hy => ?_⟩
    obtain ⟨v, -, hyv⟩ := lt_of_mem_frontier (isOpen_iff.1 hU) hy
    have := hρ hyv
    have := hle v
    omega
  | h + 1, β, _, _, _, ρ, hρ, hle => by
    intro F U _ hU hFU
    refine ⟨U, hU, hFU, le_rfl, ?_⟩
    refine largeInd_le_of_rank h (fun y : frontier U => ρ y) (fun a b hab => hρ hab)
      fun y => ?_
    obtain ⟨v, -, hyv⟩ := lt_of_mem_frontier (isOpen_iff.1 hU) y.property
    have := hρ hyv
    have := hle v
    omega

/-- The empty space has `Ind ≤ h` for every `h`. -/
theorem largeInd_of_isEmpty : ∀ (h : ℕ) (X : Type*) [TopologicalSpace X] [IsEmpty X],
    LargeInductiveDimLe h X
  | 0, X, _, _ => by
    intro F U _ _ _
    exact ⟨∅, isOpen_empty, by simp [eq_empty_of_isEmpty F], empty_subset _, frontier_empty⟩
  | h + 1, X, _, _ => by
    intro F U _ _ _
    refine ⟨∅, isOpen_empty, by simp only [eq_empty_of_isEmpty F, Std.le_refl], empty_subset _, ?_⟩
    have : IsEmpty (frontier (∅ : Set X)) := ⟨fun y => isEmptyElim y.val⟩
    exact largeInd_of_isEmpty h _

/-- `Ind ≤ h + 1` as soon as, for every nonempty closed `F` inside an open `U`, the frontier of
`U` has `Ind ≤ h`. -/
theorem largeInd_succ_of {X : Type*} [TopologicalSpace X] {h : ℕ}
    (H : ∀ F U : Set X, IsClosed F → IsOpen U → F ⊆ U → F.Nonempty →
      LargeInductiveDimLe h (frontier U)) :
    LargeInductiveDimLe (h + 1) X := by
  intro F U hF hU hFU
  rcases F.eq_empty_or_nonempty with rfl | hne
  · refine ⟨∅, isOpen_empty, empty_subset _, empty_subset _, ?_⟩
    have : IsEmpty (frontier (∅ : Set X)) := by rw [frontier_empty]; infer_instance
    exact largeInd_of_isEmpty h _
  · exact ⟨U, hU, hFU, le_rfl, H F U hF hU hFU hne⟩

/-- A strict chain of `k + 2` points gives `ind > k`. -/
theorem not_smallInd_of_chain : ∀ (k : ℕ) {β : Type} [PartialOrder β] [TopologicalSpace β]
    [Topology.IsUpperSet β] (c : Fin (k + 2) → β), StrictMono c → ¬ SmallInductiveDimLe k β
  | 0, β, _, _, _, c, hc, hind => by
    obtain ⟨V, hV, hxV, hVU, hfr⟩ :=
      hind (c 1) (Ici (c 1)) (isOpen_iff.2 (IsUpperSet.Ici _)) le_rfl
    have hVeq : V = Ici (c 1) := hVU.antisymm fun y hy => isOpen_iff.1 hV hy hxV
    have hlt : c 0 < c 1 := hc (by decide)
    have : c 0 ∈ frontier V := by
      rw [mem_frontier_iff (isOpen_iff.1 hV), hVeq]
      exact ⟨hlt.not_ge, c 1, le_rfl, hlt.le⟩
    simp only [hfr, Fin.isValue, mem_empty_iff_false] at this
  | k + 1, β, _, _, _, c, hc, hind => by
    obtain ⟨V, hV, hxV, hVU, hfr⟩ :=
      hind (c (Fin.last _)) (Ici (c (Fin.last _))) (isOpen_iff.2 (IsUpperSet.Ici _)) le_rfl
    have hVeq : V = Ici (c (Fin.last _)) :=
      hVU.antisymm fun y hy => isOpen_iff.1 hV hy hxV
    subst hVeq
    have hmem : ∀ i : Fin (k + 2), c i.castSucc ∈ frontier (Ici (c (Fin.last _))) := by
      intro i
      have hlt : c i.castSucc < c (Fin.last _) := hc (Fin.castSucc_lt_last i)
      rw [mem_frontier_iff (IsUpperSet.Ici _)]
      exact ⟨hlt.not_ge, _, le_rfl, hlt.le⟩
    exact not_smallInd_of_chain k (fun i => ⟨c i.castSucc, hmem i⟩)
      (fun i j hij => show c i.castSucc < c j.castSucc from hc (Fin.castSucc_lt_castSucc_iff.2 hij))
      hfr

/-- The configuration of `not_largeInd_of_config`: minimal points `p 0, …, p (k + 1)` and points
`q 1, …, q (k + 1)` with `p i ≤ q j` for `i ≤ j`, `p i ≰ q j` for `j < i`, and `q` monotone.
-/
structure IndConfig {β : Type} [PartialOrder β] (k : ℕ) (p q : ℕ → β) : Prop where
  min : ∀ i ≤ k + 1, ∀ a, a ≤ p i → a = p i
  inj : ∀ i ≤ k + 1, ∀ j ≤ k + 1, p i = p j → i = j
  le : ∀ i j, 1 ≤ j → j ≤ k + 1 → i ≤ j → p i ≤ q j
  not_le : ∀ i j, 1 ≤ j → j < i → i ≤ k + 1 → ¬ p i ≤ q j
  mono : ∀ j j', 1 ≤ j → j ≤ j' → j' ≤ k + 1 → q j ≤ q j'

/-- A configuration `IndConfig k p q` gives `Ind > k`: the closed point `p (k + 1)` and its
minimal neighbourhood leave no choice of partition, and the frontier contains the configuration
`IndConfig (k - 1)`. -/
theorem not_largeInd_of_config : ∀ (k : ℕ) {β : Type} [PartialOrder β] [TopologicalSpace β]
    [Topology.IsUpperSet β] (p q : ℕ → β), IndConfig k p q → ¬ LargeInductiveDimLe k β := by
  intro k
  induction k with
  | zero =>
    intro β _ _ _ p q hc hind
    have hF : IsClosed ({p 1} : Set β) :=
      isClosed_iff.2 fun a b hab ha => by
        rw [mem_singleton_iff] at ha ⊢
        exact hc.min 1 le_rfl b (ha ▸ hab)
    obtain ⟨V, hV, hFV, hVU, hfr⟩ := hind {p 1} (Ici (p 1)) hF
      (isOpen_iff.2 (IsUpperSet.Ici _)) (by simp only [singleton_subset_iff, mem_Ici, Std.le_refl])
    have hVeq : V = Ici (p 1) :=
      hVU.antisymm fun y hy => isOpen_iff.1 hV hy (hFV rfl)
    subst hVeq
    have h0 : p 0 ∈ frontier (Ici (p 1)) := by
      rw [mem_frontier_iff (IsUpperSet.Ici _)]
      refine ⟨fun h => ?_, q 1, hc.le 1 1 le_rfl le_rfl le_rfl, hc.le 0 1 le_rfl le_rfl
        (by omega)⟩
      have := hc.inj 0 (by omega) 1 le_rfl (hc.min 0 (by omega) _ h).symm
      omega
    simp only [hfr, mem_empty_iff_false] at h0
  | succ k ih =>
    intro β _ _ _ p q hc hind
    have hF : IsClosed ({p (k + 2)} : Set β) :=
      isClosed_iff.2 fun a b hab ha => by
        rw [mem_singleton_iff] at ha ⊢
        exact hc.min (k + 2) le_rfl b (ha ▸ hab)
    obtain ⟨V, hV, hFV, hVU, hfr⟩ := hind {p (k + 2)} (Ici (p (k + 2))) hF
      (isOpen_iff.2 (IsUpperSet.Ici _)) (by simp only [singleton_subset_iff, mem_Ici, Std.le_refl])
    have hVeq : V = Ici (p (k + 2)) :=
      hVU.antisymm fun y hy => isOpen_iff.1 hV hy (hFV rfl)
    subst hVeq
    have hpm : ∀ i ≤ k + 1, p i ∈ frontier (Ici (p (k + 2))) := by
      intro i hi
      rw [mem_frontier_iff (IsUpperSet.Ici _)]
      refine ⟨fun h => ?_, q (k + 2), hc.le _ _ (by omega) le_rfl le_rfl,
        hc.le _ _ (by omega) le_rfl (by omega)⟩
      have := hc.inj i (by omega) (k + 2) le_rfl (hc.min i (by omega) _ h).symm
      omega
    have hqm : ∀ j, 1 ≤ j → j ≤ k + 1 → q j ∈ frontier (Ici (p (k + 2))) := by
      intro j hj1 hj2
      rw [mem_frontier_iff (IsUpperSet.Ici _)]
      exact ⟨hc.not_le _ _ hj1 (by omega) le_rfl, q (k + 2), hc.le _ _ (by omega) le_rfl
        le_rfl, hc.mono j (k + 2) hj1 (by omega) le_rfl⟩
    let S := frontier (Ici (p (k + 2)))
    let p' : ℕ → S := fun i => if h : i ≤ k + 1 then ⟨p i, hpm i h⟩ else ⟨p 0, hpm 0 (by omega)⟩
    let q' : ℕ → S := fun j =>
      if h : 1 ≤ j ∧ j ≤ k + 1 then ⟨q j, hqm j h.1 h.2⟩ else ⟨p 0, hpm 0 (by omega)⟩
    have hp' : ∀ i ≤ k + 1, (p' i : β) = p i := fun i hi => by simp only [hi, ↓reduceDIte, p']
    have hq' : ∀ j, 1 ≤ j → j ≤ k + 1 → (q' j : β) = q j := fun j h1 h2 => by
      simp only [h1, h2, and_self, ↓reduceDIte, q']
    refine ih p' q' ⟨?_, ?_, ?_, ?_, ?_⟩ hfr
    · intro i hi a ha
      apply Subtype.ext
      rw [hp' i (by omega)]
      exact hc.min i (by omega) a (by simpa [hp' i (by omega)] using
        (show (a : β) ≤ p' i from ha))
    · intro i hi j hj h
      have := congrArg Subtype.val h
      rw [hp' i (by omega), hp' j (by omega)] at this
      exact hc.inj i (by omega) j (by omega) this
    · intro i j h1 h2 hij
      change (p' i : β) ≤ q' j
      rw [hp' i (by omega), hq' j h1 (by omega)]
      exact hc.le i j h1 (by omega) hij
    · intro i j h1 h2 h3 hle
      change (p' i : β) ≤ q' j at hle
      rw [hp' i (by omega), hq' j h1 (by omega)] at hle
      exact hc.not_le i j h1 h2 (by omega) hle
    · intro j j' h1 h2 h3
      change (q' j : β) ≤ q' j'
      rw [hq' j h1 (by omega), hq' j' (by omega) h3]
      exact hc.mono j j' h1 h2 (by omega)

/-! ### Covering-type dimensions -/

/-- The counting argument behind the lower bounds: if every member of a refinement `V` of upper
sets meets the points `a j` in a set contained in one member of `U`, each member of `U` contains
at most one `a j`, and every `a j` is covered, then a point above every `a j` lies in at least
`r` members of `V`. -/
theorem card_le_ncard_of_refines {β : Type*} [Preorder β] {r m r' : ℕ} (a : Fin r → β)
    (V : Fin m → Set β) (U : Fin r' → Set β) (hup : ∀ l, IsUpperSet (V l))
    (hVU : ∀ l, ∃ i, ∀ j, a j ∈ V l → a j ∈ U i)
    (hU : ∀ i j j', a j ∈ U i → a j' ∈ U i → j = j')
    (hcov : ∀ j, ∃ l, a j ∈ V l) (x : β) (hx : ∀ j, a j ≤ x) :
    r ≤ {l : Fin m | x ∈ V l}.ncard := by
  choose l hl using hcov
  have hinj : Function.Injective l := by
    intro j j' h
    obtain ⟨i, hi⟩ := hVU (l j)
    exact hU i j j' (hi j (hl j)) (hi j' (h ▸ hl j'))
  calc r = (range l).ncard := by rw [ncard_range_of_injective hinj, Nat.card_eq_fintype_card,
          Fintype.card_fin]
    _ ≤ _ := ncard_le_ncard (by rintro _ ⟨j, rfl⟩; exact hup _ (hx j) (hl j))

/-- Covering dimension `≤ n` from `n + 1` points whose upper closures cover the space. -/
theorem coveringDimLe_of_cover (n : ℕ) (a : Fin (n + 1) → α) (ha : ∀ x, ∃ j, a j ≤ x) :
    CoveringDimLe n α := by
  intro k U hU hcov
  have hmem : ∀ j, ∃ i, a j ∈ U i := fun j => by
    have : a j ∈ ⋃ i, U i := hcov ▸ mem_univ _
    simpa only [mem_iUnion] using this
  choose i hi using hmem
  refine ⟨n + 1, fun j => Ici (a j), fun j => ⟨isOpen_iff.2 (IsUpperSet.Ici _), i j,
    fun y hy => isOpen_iff.1 (hU _) hy (hi j)⟩, ?_, fun x => ?_⟩
  · exact eq_univ_of_forall fun x => mem_iUnion.2 (ha x)
  · calc _ ≤ (univ : Set (Fin (n + 1))).ncard := ncard_le_ncard (subset_univ _)
      _ = n + 1 := by simp

/-- Lower bound for the covering dimension: `r` distinct minimal points whose upper closures
cover the space, all below one point, force `r ≤ k + 1`. -/
theorem card_le_of_coveringDimLe {k : ℕ} (hk : CoveringDimLe k α) {r : ℕ} (a : Fin r → α)
    (hmin : ∀ j y, y ≤ a j → y = a j) (hinj : Function.Injective a) (hcov : ∀ x, ∃ j, a j ≤ x)
    (x : α) (hx : ∀ j, a j ≤ x) : r ≤ k + 1 := by
  obtain ⟨m, V, hV, hVcov, hord⟩ := hk r (fun j => Ici (a j))
    (fun j => isOpen_iff.2 (IsUpperSet.Ici _))
    (eq_univ_of_forall fun x => mem_iUnion.2 (hcov x))
  refine le_trans (card_le_ncard_of_refines a V (fun j => Ici (a j))
    (fun l => isOpen_iff.1 (hV l).1) (fun l => ?_) (fun i j j' hj hj' => ?_) (fun j => ?_) x hx)
    (hord x)
  · obtain ⟨i, hi⟩ := (hV l).2
    exact ⟨i, fun j hj => hi hj⟩
  · exact hinj ((hmin j _ hj).symm.trans (hmin j' _ hj'))
  · have : a j ∈ ⋃ l, V l := hVcov ▸ mem_univ _
    simpa only [mem_iUnion] using this

/-- Quasi covering dimension `≤ n` for a finite order of width `≤ n + 1`. -/
theorem quasiCoveringDimLe_of_width [Finite α] (n : ℕ)
    (hw : ∀ s : Finset α, IsAntichain (· ≤ ·) (s : Set α) → s.card ≤ n + 1) :
    QuasiCoveringDimLe n α := by
  intro r U hU _
  set W := ⋃ i, U i
  have hWup : IsUpperSet W := isUpperSet_iUnion fun i => isOpen_iff.1 (hU i)
  set M : Set α := {x | Minimal (· ∈ W) x}
  have hMfin : M.Finite := toFinite M
  set s := hMfin.toFinset
  have hs : s.card ≤ n + 1 := hw s (by simpa [s] using setOfPred_minimal_antichain (· ∈ W))
  let e := s.equivFin.symm
  have hmem : ∀ j, ∃ i, (e j : α) ∈ U i := fun j => by
    have : (e j : α) ∈ W := ((hMfin.mem_toFinset).1 (e j).property).prop
    simpa only [mem_iUnion, W] using this
  choose i hi using hmem
  refine ⟨s.card, fun j => Ici (e j : α), fun j => ⟨isOpen_iff.2 (IsUpperSet.Ici _), i j,
    fun y hy => isOpen_iff.1 (hU _) hy (hi j)⟩, ?_, fun x => ?_⟩
  · ext y
    simp only [mem_iUnion, mem_Ici]
    constructor
    · rintro ⟨j, hj⟩
      exact hWup hj ((hMfin.mem_toFinset).1 (e j).property).prop
    · intro hy
      obtain ⟨b, hby, hb⟩ := exists_minimal_le_of_wellFoundedLT (· ∈ W) y hy
      refine ⟨e.symm ⟨b, (hMfin.mem_toFinset).2 hb⟩, ?_⟩
      simpa only [Equiv.apply_symm_apply] using hby
  · calc _ ≤ (univ : Set (Fin s.card)).ncard := ncard_le_ncard (subset_univ _)
      _ ≤ n + 1 := by simpa only [ncard_univ, Nat.card_eq_fintype_card, Fintype.card_fin] using hs

/-- Lower bound for the quasi covering dimension: an antichain of `r` points whose upper
closure is dense, all below one point, forces `r ≤ k + 1`. -/
theorem card_le_of_quasiCoveringDimLe {k : ℕ} (hk : QuasiCoveringDimLe k α) {r : ℕ}
    (a : Fin r → α) (hanti : ∀ i j, a i ≤ a j → i = j) (hdense : ∀ y, ∃ j z, a j ≤ z ∧ y ≤ z)
    (x : α) (hx : ∀ j, a j ≤ x) : r ≤ k + 1 := by
  have hD : Dense (⋃ j, Ici (a j)) := by
    rw [dense_iff_closure_eq, Topology.IsUpperSet.closure_eq_lowerClosure]
    refine eq_univ_of_forall fun y => ?_
    obtain ⟨j, z, hjz, hyz⟩ := hdense y
    simp only [SetLike.mem_coe, mem_lowerClosure, mem_iUnion, mem_Ici]
    exact ⟨z, ⟨j, hjz⟩, hyz⟩
  obtain ⟨m, V, hV, hVeq, hord⟩ := hk r (fun j => Ici (a j))
    (fun j => isOpen_iff.2 (IsUpperSet.Ici _)) hD
  refine le_trans (card_le_ncard_of_refines a V (fun j => Ici (a j))
    (fun l => isOpen_iff.1 (hV l).1) (fun l => ?_) (fun i j j' hj hj' => ?_) (fun j => ?_) x hx)
    (hord x)
  · obtain ⟨i, hi⟩ := (hV l).2
    exact ⟨i, fun j hj => hi hj⟩
  · exact (hanti i j hj).symm.trans (hanti i j' hj')
  · have : a j ∈ ⋃ l, V l := hVeq ▸ mem_iUnion.2 ⟨j, le_rfl⟩
    simpa only [mem_iUnion] using this

end TopologyByExample.OpenProblems.Solutions.AlexPoset

end
end _Consolidated_002

-- Source: CriticalPowers/SigmaProperties.lean
section _Consolidated_003

/-!
# Subgroups containing the sigma product

Finite supports suffice to meet basic open sets. The countable-support subgroup
is countably compact by the library instance. Elements with just one nontrivial
coordinate give a discrete subspace witnessing the lower bound for weight.

This proof was developed with Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

public section
namespace TopologyByExample.OpenProblems.Solutions.CriticalPowers
open Set Function Topology TopologicalSpace Cardinal

/-- Density, strong pseudocompactness and weight from the sigma product. -/
theorem sigma_properties {ι B : Type} [CommGroup B] [TopologicalSpace B]
    [IsTopologicalGroup B] [CompactSpace B] [T2Space B] [Nontrivial B]
    (H : Subgroup (ι → B))
    (h : ∀ x : ι → B, (Function.mulSupport x).Countable → x ∈ H) :
    Dense (H : Set (ι → B)) ∧ QagtPartQ3.IsStronglyPseudocompactGroup H ∧
      PseudocompactSpace H ∧ #ι ≤ topWeight H := by
  classical
  let S := sigmaProduct ι B
  have hS : S ≤ H := fun {x} hx ↦ h x hx
  have hd : Dense (S : Set (ι → B)) := by
    intro x
    apply mem_closure_iff.mpr
    intro U hu hx
    obtain ⟨_, ⟨V, F, _, rfl⟩, hxF, hFU⟩ :=
      (isTopologicalBasis_pi fun _ : ι ↦
        isTopologicalBasis_opens (α := B)).mem_nhds_iff.mp (hu.mem_nhds hx)
    refine ⟨(F : Set ι).mulIndicator x, hFU ?_, F.countable_toSet.mono
      mulSupport_mulIndicator_subset⟩
    intro i hi
    rw [mulIndicator_of_mem hi]
    exact hxF i hi
  let A := S.comap H.subtype
  have he : Subtype.val '' (A : Set H) = (S : Set (ι → B)) := by
    ext x
    exact ⟨by rintro ⟨a, ha, rfl⟩; exact ha, fun hx ↦ ⟨⟨x, hS hx⟩, hx, rfl⟩⟩
  have ha : Dense (A : Set H) := by
    intro x
    rw [IsEmbedding.subtypeVal.closure_eq_preimage_closure_image, he]
    exact hd _
  have hc : CountablyCompactSpace (A : Set H) := by
    rw [← isCountablyCompact_iff_countablyCompactSpace,
      Subtype.isCountablyCompact_iff, he, isCountablyCompact_iff_countablyCompactSpace]
    exact inferInstanceAs (CountablyCompactSpace (sigmaProduct ι B))
  refine ⟨hd.mono hS, ⟨inferInstance, inferInstance, A, ha, hc⟩, ⟨?_⟩, ?_⟩
  · intro f
    let g : C((A : Set H), ℝ) := ⟨fun a ↦ f a.val, f.continuous.comp continuous_subtypeVal⟩
    obtain ⟨⟨u, hu⟩, ⟨l, hl⟩⟩ := PseudocompactSpace.bddAbove_and_bddBelow_range g
    refine ⟨⟨u, ?_⟩, ⟨l, ?_⟩⟩
    · rintro _ ⟨x, rfl⟩
      exact ha.denseRange_subtypeVal.induction_on (p := fun x ↦ f x ≤ u) x
        (isClosed_le f.continuous continuous_const) fun a ↦ hu (mem_range_self a)
    · rintro _ ⟨x, rfl⟩
      exact ha.denseRange_subtypeVal.induction_on (p := fun x ↦ l ≤ f x) x
        (isClosed_le continuous_const f.continuous) fun a ↦ hl (mem_range_self a)
  · obtain ⟨b, hb⟩ := exists_ne (1 : B)
    let e (i : ι) : H := ⟨({i} : Set ι).mulIndicator (fun _ ↦ b),
      h _ ((countable_singleton i).mono mulSupport_mulIndicator_subset)⟩
    apply le_csInf
    · exact ⟨_, _, isTopologicalBasis_opens, rfl⟩
    rintro _ ⟨T, ht, rfl⟩
    have aux (i : ι) : ∃ W ∈ T, e i ∈ W ∧ W ⊆ {x : H | x.val i ≠ 1} := by
      apply ht.mem_nhds_iff.mp
      apply (isOpen_ne_fun ((continuous_apply i).comp continuous_subtypeVal)
        continuous_const).mem_nhds
      change ({i} : Set ι).mulIndicator (fun _ ↦ b) i ≠ 1
      rwa [mulIndicator_of_mem (mem_singleton i)]
    choose W hw hm hs using aux
    refine mk_le_of_injective (f := fun i ↦ (⟨W i, hw i⟩ : T)) ?_
    intro i j hij
    by_contra hne
    have heq : W i = W j := congrArg Subtype.val hij
    have hh := hs j (show e i ∈ W j by rw [← heq]; exact hm i)
    exact hh (mulIndicator_of_notMem (show j ∉ ({i} : Set ι) from Ne.symm hne) (fun _ ↦ b))

end TopologyByExample.OpenProblems.Solutions.CriticalPowers

end
end _Consolidated_003

-- Source: HilbertCubeSlices.lean
section _Consolidated_004

/-!
# Embedding a cube with its inner box on a prescribed slice

Use a continuous scalar vanishing precisely on the inner box. Record this scalar in
the first output coordinate. On the box, expand the remaining coordinates affinely to
fill the whole slice. Outside the box, add a positive multiple of each input coordinate
to the corresponding clipped affine value, restoring strict monotonicity and injectivity.

Written by OpenAI Codex (GPT-6) under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Topology TopologicalSpace
open scoped unitInterval

namespace TopologyByExample.OpenProblems.Solutions.HilbertCubeSlices

private abbrev Q := ℕ → I
private def core : Set Q := {x | ∀ i, (x i : ℝ) ∈ Icc (1 / 3) (2 / 3)}

private theorem zero_parameter : ∃ t : Q → I, Continuous t ∧ ∀ x, t x = 0 ↔ x ∈ core := by
  let _ : MetricSpace Q := metrizableSpaceMetric Q
  have hc : IsClosed core := by
    simp only [core, ofPred_forall]
    exact isClosed_iInter fun i ↦ isClosed_Icc.preimage
      (continuous_subtypeVal.comp (continuous_apply i))
  have hn : core.Nonempty := ⟨fun _ ↦ ⟨1 / 2, by constructor <;> norm_num⟩, fun _ ↦ by
    constructor <;> norm_num⟩
  let t (x : Q) : I := ⟨min (Metric.infDist x core) 1,
    le_min Metric.infDist_nonneg zero_le_one, min_le_right _ _⟩
  refine ⟨t, ((Metric.continuous_infDist_pt core).min continuous_const).subtype_mk _, fun x ↦ ?_⟩
  rw [hc.mem_iff_infDist_zero hn, Subtype.ext_iff]
  change min (Metric.infDist x core) 1 = 0 ↔ _
  constructor
  · intro h
    rcases le_total (Metric.infDist x core) 1 with h'|h'
    · simpa only [min_eq_left h'] using h
    · simp only [min_eq_right h', one_ne_zero] at h
  · intro h
    simp only [h, zero_le_one, inf_of_le_left]

private def stretch (u : I) : ℝ := max 0 (min 1 (3 * u.val - 1))
private def blend (t u : I) : I := ⟨(1 - t.val) * stretch u + t.val * u.val, by
  have h0 : 0 ≤ stretch u := le_max_left _ _
  have h1 : stretch u ≤ 1 := max_le zero_le_one (min_le_left _ _)
  constructor
  · exact add_nonneg (mul_nonneg (sub_nonneg.mpr t.property.2) h0)
      (mul_nonneg t.property.1 u.property.1)
  · nlinarith [mul_nonneg (sub_nonneg.mpr t.property.2) (sub_nonneg.mpr h1),
      mul_nonneg t.property.1 (sub_nonneg.mpr u.property.2)]⟩

private theorem stretch_on_core (u : I) (hu : (u : ℝ) ∈ Icc (1 / 3) (2 / 3)) :
    stretch u = 3 * u.val - 1 := by
  rcases hu with ⟨h₁,h₂⟩
  rw [stretch, min_eq_right (by linarith), max_eq_right (by linarith)]

private theorem blend_strict {t : I} (ht : 0 < t.val) : StrictMono (blend t) := by
  intro u v huv
  have hlt : u.val < v.val := huv
  have hm : stretch u ≤ stretch v := max_le_max_left _ (min_le_min_left _ (by linarith))
  exact add_lt_add_of_le_of_lt (mul_le_mul_of_nonneg_left hm (sub_nonneg.mpr t.property.2))
    (mul_lt_mul_of_pos_left hlt ht)

/-- The image of the open-coordinate cube under an embedding can contain a whole specified
positive-coordinate slice. -/
theorem exists_embedding (c : I) (hc : 0 < c.val) :
    ∃ f : (ℕ → I) → (ℕ → I), IsEmbedding f ∧
      {z : ℕ → I | z 0 = c} ⊆ f '' {x : ℕ → I | ∀ i, 0 < (x i : ℝ) ∧ (x i : ℝ) < 1} := by
  obtain ⟨t, ht, hz⟩ := zero_parameter
  let lead (x : Q) : I := ⟨c.val * (1 - (t x).val), by
    constructor
    · exact mul_nonneg hc.le (sub_nonneg.mpr (t x).property.2)
    · nlinarith [c.property.2, mul_nonneg hc.le (t x).property.1]⟩
  let f (x : Q) : Q := Nat.rec (lead x) (fun i _ ↦ blend (t x) (x i))
  have hf : Continuous f := by
    apply continuous_pi
    intro i
    cases i with
    | zero => exact (continuous_const.mul (continuous_const.sub
        (continuous_subtypeVal.comp ht))).subtype_mk _
    | succ i =>
      change Continuous fun x ↦ blend (t x) (x i)
      dsimp only [blend, stretch]
      fun_prop
  have inj : Function.Injective f := by
    intro x y hxy
    have e := congrArg (fun z : Q ↦ (z 0).val) hxy
    change c.val * (1 - (t x).val) = c.val * (1 - (t y).val) at e
    have et : t x = t y := Subtype.ext (by
      have := mul_left_cancel₀ hc.ne' e
      linarith)
    funext i
    have hi := congrFun hxy (i + 1)
    change blend (t x) (x i) = blend (t y) (y i) at hi
    rw [← et] at hi
    by_cases h0 : t x = 0
    · have ex := stretch_on_core _ (((hz x).mp h0) i)
      have ey := stretch_on_core _ (((hz y).mp (et.symm.trans h0)) i)
      have hv := congrArg Subtype.val hi
      rw [h0] at hv
      change (1 - (0 : ℝ)) * stretch (x i) + 0 * _ = (1 - 0) * stretch (y i) + 0 * _ at hv
      rw [ex, ey] at hv
      simp only [sub_zero, one_mul, zero_mul, add_zero, sub_left_inj, mul_eq_mul_left_iff,
          OfNat.ofNat_ne_zero, or_false] at hv
      exact Subtype.ext (by linarith)
    · exact (blend_strict (lt_of_le_of_ne (t x).property.1
        (fun he ↦ h0 (Subtype.ext he.symm)))).injective hi
  refine ⟨f, (hf.isClosedEmbedding inj).isEmbedding, ?_⟩
  intro z h
  let x (i : ℕ) : I := ⟨((z (i + 1)).val + 1) / 3, by
    constructor <;> linarith [(z (i + 1)).property.1, (z (i + 1)).property.2]⟩
  have hcore : x ∈ core := fun i ↦ by
    change 1 / 3 ≤ ((z (i + 1)).val + 1) / 3 ∧ ((z (i + 1)).val + 1) / 3 ≤ 2 / 3
    constructor <;> linarith [(z (i + 1)).property.1, (z (i + 1)).property.2]
  have h0 := (hz x).mpr hcore
  refine ⟨x, fun i ↦ ⟨lt_of_lt_of_le (by norm_num) (hcore i).1,
    lt_of_le_of_lt (hcore i).2 (by norm_num)⟩, ?_⟩
  funext i
  cases i with
  | zero =>
    change lead x = z 0
    rw [show z 0 = c from h]
    exact Subtype.ext (by simp only [h0, Icc.coe_zero, sub_zero, mul_one, lead])
  | succ i =>
    apply Subtype.ext
    change (1 - (t x).val) * stretch (x i) + (t x).val * (x i).val = _
    rw [h0, stretch_on_core _ (hcore i)]
    simp only [Icc.coe_zero, sub_zero, one_mul, zero_mul, add_zero, x]
    ring

private theorem compatible_group_on_range {G X : Type} [TopologicalSpace G] [Group G]
    [IsTopologicalGroup G] [TopologicalSpace X] {j : G → X} (hj : IsEmbedding j) :
    ∃ (_ : Group (range j)), IsTopologicalGroup (range j) := by
  let h := hj.toHomeomorph.symm
  let _ : Group (range j) := h.toEquiv.group
  exact ⟨inferInstance, h.isInducing.isTopologicalGroup h.toEquiv.mulEquiv⟩

/-- The image of the pseudo-interior of an embedded Hilbert cube carries a compatible group. -/
theorem groupwiseEmbedded_pseudoInterior {X : Type} [TopologicalSpace X]
    (e : (ℕ → unitInterval) → X) (he : IsEmbedding e) :
    OpenProblems.QagtPartQ3.IsGroupwiseEmbedded
      (e '' {x : ℕ → unitInterval | ∀ i, 0 < (x i : ℝ) ∧ (x i : ℝ) < 1}) := by
  let h := (SeparatedRealSubsets.intervalReal 0 1 zero_lt_one).symm
  let inc : Ioo (0 : ℝ) 1 → unitInterval := Set.inclusion Ioo_subset_Icc_self
  let g : Multiplicative ℝ → unitInterval := inc ∘ h
  have hg : IsEmbedding g := (IsEmbedding.inclusion Ioo_subset_Icc_self).comp h.isEmbedding
  let j : (ℕ → Multiplicative ℝ) → X := e ∘ Pi.map (fun _ ↦ g)
  have hj : IsEmbedding j := he.comp (IsEmbedding.piMap (fun _ : ℕ ↦ hg))
  refine ⟨range j, ?_, compatible_group_on_range hj⟩
  rintro _ ⟨x, hx, rfl⟩
  refine ⟨fun i ↦ h.symm ⟨x i, hx i⟩, ?_⟩
  apply congrArg e
  funext i
  change inc (h (h.symm ⟨_, _⟩)) = x i
  rw [h.apply_symm_apply]

end TopologyByExample.OpenProblems.Solutions.HilbertCubeSlices

end
end _Consolidated_004

-- Source: TbeOp0221/Bridge.lean
section _Consolidated_005

/-!
# The catalogue's Scott topology is Mathlib's Scott topology

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0221

open TopologyByExample.OpenProblems.QagtPartQ3

variable {P : Type} [PartialOrder P]

/-- The catalogue's `scottTop` is Mathlib's Scott topology `Topology.scott P univ`. -/
theorem scottTop_eq : scottTop P = Topology.scott P univ := by
  let : TopologicalSpace P := Topology.scott P univ
  have : Topology.IsScott P univ := ⟨rfl⟩
  conv_rhs => rw [← TopologicalSpace.generateFrom_setOfPred_isOpen (Topology.scott P univ)]
  unfold scottTop
  congr 1
  ext U
  rw [Set.mem_ofPred_eq, Set.mem_ofPred_eq,
    Topology.IsScott.isOpen_iff_isUpperSet_and_dirSupInaccOn (D := univ), dirSupInaccOn_univ]
  refine and_congr ⟨fun h a b hab ha ↦ h a ha b hab, fun h a ha b hab ↦ h hab ha⟩ ?_
  constructor
  · intro h d hd hdir a ha haU
    exact h d hd (fun x hx y hy ↦ hdir x hx y hy) a ha.1 (fun u hu ↦ ha.2 hu) haU
  · intro h d hd hdir a h1 h2 haU
    exact h hd (fun x hx y hy ↦ hdir x hx y hy) ⟨h1, fun u hu ↦ h2 u hu⟩ haU

end TopologyByExample.OpenProblems.Solutions.TbeOp0221

end
end _Consolidated_005

-- Source: TbeOp0412.lean
section _Consolidated_006

/-!
# TBE-OP-0412: The Sorgenfrey square is not countably dense homogeneous

We disprove `QagtPartQ3.ChatyrkoKarassevSorgenfreyPowersBelowContinuumCdh` (Chatyrko and Karassev,
*Questions and Answers in General Topology* 39(2), 2021, Question 4.13, p. 13): already for
`ι = Fin 2`, the Sorgenfrey square `(Fin 2 → ℝₗ) ≃ₜ ℝₗ × ℝₗ` is not countably dense homogeneous.

## Proof overview

1. **Two countable dense subsets of `ℝₗ × ℝₗ`:** Let `D₁ := ℚ × ℚ` and let
   `D₂ := {(a + b√2, a√2 - b) | a, b ∈ ℚ}` (the image of `ℚ × ℚ` under an invertible linear map of
   determinant `-3`). Both are countable and Euclidean-dense in `ℝ × ℝ`, hence dense in `ℝₗ × ℝₗ`.
   By irrationality of `√2`, no two distinct points of `D₂` share either coordinate.
2. **Local coordinatewise monotonicity via Baire category:** For any Sorgenfrey-continuous map
   `F : ℝ × ℝ → ℝ × ℝ` (transported from `ℝₗ × ℝₗ → ℝₗ × ℝₗ`) and any nonempty Euclidean open set
   `W ⊆ ℝ × ℝ`, the sets `E n` of points `p` where `F p ≤ F q` on `[p.1, p.1 + 1/(n+1)) ×
   [p.2, p.2 + 1/(n+1))` cover `ℝ × ℝ`. By Baire category on `ℝ × ℝ`, some `closure (E n)` contains
   a nonempty Euclidean open rectangle `R ⊆ W` of side length `< 1/(n+1)`. Right-continuity of `F`
   then forces `F` to be coordinatewise order-preserving (`p ≤ q → F p ≤ F q`) on all of `R`.
3. **Local order-isomorphism:** Given a homeomorphism `Φ : ℝₗ × ℝₗ ≃ₜ ℝₗ × ℝₗ` sending `D₂` onto
   `D₁`, applying Step 2 first to `F` on `univ` (obtaining `R₁`) and then to `F⁻¹` on a nonempty
   Euclidean open rectangle inside the Sorgenfrey-open set `F '' R₁` (obtaining `R₂ ⊆ F '' R₁`),
   a nonempty Euclidean open rectangle `Q = (α, β) × (γ, δ) ⊆ F⁻¹ '' R₂` satisfies
   `∀ p q ∈ Q, p ≤ q ↔ F p ≤ F q`.
4. **Off-diagonal corner contradiction:** Choosing two horizontally aligned rational points
   `w₀ = (r₁, s₀)` and `w₁ = (r₂, s₀)` (`r₁ < r₂`) in a Euclidean open rectangle inside `F '' Q`,
   their preimages `p₀, p₁ ∈ Q ∩ D₂` satisfy `p₀.1 < p₁.1` and `p₀.2 < p₁.2`. The off-diagonal
   corners `c₁ = (p₁.1, p₀.2)` and `c₂ = (p₀.1, p₁.2)` lie in `Q` with `p₀ ≤ cᵢ ≤ p₁`, forcing
   `(F c₁).2 = s₀ = (F c₂).2`. Thus `F c₁` and `F c₂` are comparable in the product order, hence
   `c₁` and `c₂` are comparable, contradicting `p₀.1 < p₁.1` and `p₀.2 < p₁.2`.

This file was written by Antigravity (Google's AI model) working under the direction of
Evgenii Pavlov.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0412

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.SorgenfreyLine
open Cardinal Filter Set Topology
open scoped TopologyByExample.SorgenfreyLine

section SorgenfreySquareNotCDH

/-- Convert a point of the Sorgenfrey square to the Euclidean plane. -/
private def toEuc (p : ℝₗ × ℝₗ) : ℝ × ℝ :=
  (SorgenfreyLine.toReal p.1, SorgenfreyLine.toReal p.2)

/-- Convert a point of the Euclidean plane to the Sorgenfrey square. -/
private def ofEuc (p : ℝ × ℝ) : ℝₗ × ℝₗ :=
  (SorgenfreyLine.toReal.symm p.1, SorgenfreyLine.toReal.symm p.2)

private lemma toEuc_ofEuc (p : ℝ × ℝ) : toEuc (ofEuc p) = p := by
  ext <;> simp [toEuc, ofEuc]

private lemma ofEuc_toEuc (p : ℝₗ × ℝₗ) : ofEuc (toEuc p) = p := by
  ext <;> simp [toEuc, ofEuc]

private lemma toEuc_injective : Function.Injective toEuc :=
  Function.LeftInverse.injective ofEuc_toEuc

private lemma continuous_toEuc : Continuous toEuc :=
  SorgenfreyLine.continuous_toReal.prodMap SorgenfreyLine.continuous_toReal

private lemma toReal_symm_le_iff {a b : ℝ} :
    SorgenfreyLine.toReal.symm a ≤ SorgenfreyLine.toReal.symm b ↔ a ≤ b := by
  rw [← SorgenfreyLine.toReal_le_toReal]
  simp only [RingEquiv.apply_symm_apply]

private lemma dense_image_homeo {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    (e : X ≃ₜ Y) {s : Set X} (hs : Dense s) : Dense (e '' s) := by
  rw [dense_iff_inter_open]
  intro U hU ⟨y, hyU⟩
  have hpre_open : IsOpen (e ⁻¹' U) := hU.preimage e.continuous
  have hpre_ne : (e ⁻¹' U).Nonempty := ⟨e.symm y, by simpa using hyU⟩
  obtain ⟨x, hxU, hxs⟩ := dense_iff_inter_open.mp hs (e ⁻¹' U) hpre_open hpre_ne
  exact ⟨e x, hxU, ⟨x, hxs, rfl⟩⟩

/-- Every nonempty Sorgenfrey-open subset of `ℝₗ × ℝₗ` contains `ofEuc '' (Ioo a b ×ˢ Ioo c d)`
for some `a < b` and `c < d`. -/
private lemma exists_euc_rect_subset_of_isOpen_sorg {U : Set (ℝₗ × ℝₗ)}
    (hU : IsOpen U) (hUne : U.Nonempty) :
    ∃ a b c d : ℝ, a < b ∧ c < d ∧ Ioo a b ×ˢ Ioo c d ⊆ ofEuc ⁻¹' U := by
  rcases hUne with ⟨u, hu⟩
  have hmem : U ∈ 𝓝 u := hU.mem_nhds hu
  have hbasis := (SorgenfreyLine.nhds_basis_Ico u.1).prod_nhds (SorgenfreyLine.nhds_basis_Ico u.2)
  rw [hbasis.mem_iff] at hmem
  rcases hmem with ⟨⟨b₁, b₂⟩, ⟨hb₁, hb₂⟩, hsub⟩
  refine ⟨SorgenfreyLine.toReal u.1, SorgenfreyLine.toReal b₁,
    SorgenfreyLine.toReal u.2, SorgenfreyLine.toReal b₂,
    SorgenfreyLine.toReal_lt_toReal.mpr hb₁, SorgenfreyLine.toReal_lt_toReal.mpr hb₂, ?_⟩
  rintro ⟨x, y⟩ ⟨⟨hx₁, hx₂⟩, ⟨hy₁, hy₂⟩⟩
  have hx1' : u.1 < SorgenfreyLine.toReal.symm x :=
    SorgenfreyLine.toReal_lt_toReal.mp (by simpa only [RingEquiv.apply_symm_apply] using hx₁)
  have hx2' : SorgenfreyLine.toReal.symm x < b₁ :=
    SorgenfreyLine.toReal_lt_toReal.mp (by simpa only [RingEquiv.apply_symm_apply] using hx₂)
  have hy1' : u.2 < SorgenfreyLine.toReal.symm y :=
    SorgenfreyLine.toReal_lt_toReal.mp (by simpa only [RingEquiv.apply_symm_apply] using hy₁)
  have hy2' : SorgenfreyLine.toReal.symm y < b₂ :=
    SorgenfreyLine.toReal_lt_toReal.mp (by simpa only [RingEquiv.apply_symm_apply] using hy₂)
  exact hsub ⟨⟨le_of_lt hx1', hx2'⟩, ⟨le_of_lt hy1', hy2'⟩⟩

/-- A Euclidean-dense subset of `ℝ × ℝ` pulls back to a Sorgenfrey-dense subset of `ℝₗ × ℝₗ`. -/
private lemma dense_sorg_of_dense_euc {D : Set (ℝ × ℝ)} (hD : Dense D) :
    Dense (toEuc ⁻¹' D) := by
  rw [dense_iff_inter_open]
  intro U hU hUne
  obtain ⟨a, b, c, d, hab, hcd, hsub⟩ := exists_euc_rect_subset_of_isOpen_sorg hU hUne
  have hrect_open : IsOpen (Ioo a b ×ˢ Ioo c d) := isOpen_Ioo.prod isOpen_Ioo
  have hrect_ne : (Ioo a b ×ˢ Ioo c d).Nonempty :=
    ⟨((a + b) / 2, (c + d) / 2), ⟨by linarith, by linarith⟩, ⟨by linarith, by linarith⟩⟩
  obtain ⟨p, hp_rect, hpD⟩ := dense_iff_inter_open.mp hD _ hrect_open hrect_ne
  refine ⟨ofEuc p, hsub hp_rect, ?_⟩
  simpa only [mem_preimage, toEuc_ofEuc] using hpD

/-- The rational grid `ℚ × ℚ` in `ℝ × ℝ`. -/
private def D₁Euc : Set (ℝ × ℝ) :=
  Set.range (fun q : ℚ × ℚ => ((q.1 : ℝ), (q.2 : ℝ)))

/-- The invertible linear homeomorphism `(x, y) ↦ (x + y√2, x√2 - y)` of `ℝ × ℝ`. -/
private def rotHomeo : (ℝ × ℝ) ≃ₜ (ℝ × ℝ) where
  toFun p := (p.1 + p.2 * Real.sqrt 2, p.1 * Real.sqrt 2 - p.2)
  invFun p := ((p.1 + p.2 * Real.sqrt 2) / 3, (p.1 * Real.sqrt 2 - p.2) / 3)
  left_inv p := by
    have hsq : Real.sqrt 2 ^ 2 = 2 := Real.sq_sqrt (by norm_num)
    ext
    · dsimp only; linear_combination p.1 / 3 * hsq
    · dsimp only; linear_combination p.2 / 3 * hsq
  right_inv p := by
    have hsq : Real.sqrt 2 ^ 2 = 2 := Real.sq_sqrt (by norm_num)
    ext
    · dsimp only; linear_combination p.1 / 3 * hsq
    · dsimp only; linear_combination p.2 / 3 * hsq
  continuous_toFun := by fun_prop
  continuous_invFun := by fun_prop

/-- The rotated rational grid `{(a + b√2, a√2 - b) | a, b ∈ ℚ}` in `ℝ × ℝ`. -/
private def D₂Euc : Set (ℝ × ℝ) :=
  rotHomeo '' D₁Euc

private lemma countable_D₁Euc : D₁Euc.Countable :=
  Set.countable_range _

private lemma dense_D₁Euc : Dense D₁Euc := by
  have h : D₁Euc = Set.range ((↑) : ℚ → ℝ) ×ˢ Set.range ((↑) : ℚ → ℝ) := by
    ext ⟨x, y⟩
    simp only [D₁Euc, mem_range, mem_prod, Prod.exists, Prod.mk.injEq]
    constructor
    · rintro ⟨a, b, rfl, rfl⟩
      exact ⟨⟨a, rfl⟩, ⟨b, rfl⟩⟩
    · rintro ⟨⟨a, rfl⟩, ⟨b, rfl⟩⟩
      exact ⟨a, b, rfl, rfl⟩
  rw [h]
  exact Rat.denseRange_cast.prod Rat.denseRange_cast

private lemma countable_D₂Euc : D₂Euc.Countable :=
  countable_D₁Euc.image rotHomeo

private lemma dense_D₂Euc : Dense D₂Euc :=
  dense_image_homeo rotHomeo dense_D₁Euc

/-- Distinct points of `D₂Euc` share neither their first nor their second coordinate. -/
private lemma D₂Euc_coords_ne {p q : ℝ × ℝ} (hp : p ∈ D₂Euc) (hq : q ∈ D₂Euc) (hne : p ≠ q) :
    p.1 ≠ q.1 ∧ p.2 ≠ q.2 := by
  rcases hp with ⟨_, ⟨⟨a₁, b₁⟩, rfl⟩, rfl⟩
  rcases hq with ⟨_, ⟨⟨a₂, b₂⟩, rfl⟩, rfl⟩
  have hne_ab : a₁ ≠ a₂ ∨ b₁ ≠ b₂ := by
    by_contra h
    push Not at h
    rcases h with ⟨rfl, rfl⟩
    exact hne rfl
  constructor
  · intro h1
    dsimp only [rotHomeo, Homeomorph.homeomorph_mk_coe, Equiv.coe_fn_mk] at h1
    by_cases hb : b₁ = b₂
    · subst hb
      have ha : (a₁ : ℝ) = (a₂ : ℝ) := by linarith
      exact hne_ab.elim (fun h => h (Rat.cast_injective ha)) (fun h => h rfl)
    · have hb_real : (b₁ : ℝ) - (b₂ : ℝ) ≠ 0 := sub_ne_zero.mpr (Rat.cast_injective.ne hb)
      have hrat : (((a₂ - a₁) / (b₁ - b₂) : ℚ) : ℝ) = Real.sqrt 2 := by
        push_cast
        rw [div_eq_iff hb_real]
        linarith
      exact irrational_sqrt_two ⟨(a₂ - a₁) / (b₁ - b₂), hrat⟩
  · intro h2
    dsimp only [rotHomeo, Homeomorph.homeomorph_mk_coe, Equiv.coe_fn_mk] at h2
    by_cases ha : a₁ = a₂
    · subst ha
      have hb : (b₁ : ℝ) = (b₂ : ℝ) := by linarith
      exact hne_ab.elim (fun h => h rfl) (fun h => h (Rat.cast_injective hb))
    · have ha_real : (a₁ : ℝ) - (a₂ : ℝ) ≠ 0 := sub_ne_zero.mpr (Rat.cast_injective.ne ha)
      have hrat : (((b₁ - b₂) / (a₁ - a₂) : ℚ) : ℝ) = Real.sqrt 2 := by
        push_cast
        rw [div_eq_iff ha_real]
        linarith
      exact irrational_sqrt_two ⟨(b₁ - b₂) / (a₁ - a₂), hrat⟩

/-- Right-continuity of a Sorgenfrey-continuous map `f : ℝₗ × ℝₗ → ℝₗ × ℝₗ` expressed in Euclidean
coordinates: at `p` and for any `ε > 0`, there is `η > 0` such that `F` sends
`[p.1, p.1 + η) × [p.2, p.2 + η)` into `[F p.1, F p.1 + ε) × [F p.2, F p.2 + ε)`. -/
private lemma sorg_right_continuous {f : ℝₗ × ℝₗ → ℝₗ × ℝₗ} (hf : Continuous f)
    (p : ℝ × ℝ) {ε : ℝ} (hε : 0 < ε) :
    ∃ η : ℝ, 0 < η ∧ ∀ q : ℝ × ℝ,
      p.1 ≤ q.1 → q.1 < p.1 + η → p.2 ≤ q.2 → q.2 < p.2 + η →
      (toEuc (f (ofEuc p))).1 ≤ (toEuc (f (ofEuc q))).1 ∧
      (toEuc (f (ofEuc q))).1 < (toEuc (f (ofEuc p))).1 + ε ∧
      (toEuc (f (ofEuc p))).2 ≤ (toEuc (f (ofEuc q))).2 ∧
      (toEuc (f (ofEuc q))).2 < (toEuc (f (ofEuc p))).2 + ε := by
  set y := f (ofEuc p)
  set V : Set (ℝₗ × ℝₗ) :=
    Ico y.1 (y.1 + SorgenfreyLine.toReal.symm ε) ×ˢ
    Ico y.2 (y.2 + SorgenfreyLine.toReal.symm ε)
  have hV_open : IsOpen V := (SorgenfreyLine.isOpen_Ico _ _).prod (SorgenfreyLine.isOpen_Ico _ _)
  have hyV : y ∈ V := by
    have hε_l : (0 : ℝₗ) < SorgenfreyLine.toReal.symm ε := by
      rw [← SorgenfreyLine.toReal_lt_toReal]
      simpa only [map_zero, RingEquiv.apply_symm_apply] using hε
    exact ⟨⟨le_rfl, lt_add_of_pos_right _ hε_l⟩, ⟨le_rfl, lt_add_of_pos_right _ hε_l⟩⟩
  have hpre : f ⁻¹' V ∈ 𝓝 (ofEuc p) := (hV_open.preimage hf).mem_nhds hyV
  have hbasis :=
    (SorgenfreyLine.nhds_basis_Ico (ofEuc p).1).prod_nhds
      (SorgenfreyLine.nhds_basis_Ico (ofEuc p).2)
  rw [hbasis.mem_iff] at hpre
  rcases hpre with ⟨⟨b₁, b₂⟩, ⟨hb₁, hb₂⟩, hsub⟩
  have hη₁ : 0 < SorgenfreyLine.toReal b₁ - p.1 := by
    have hb₁' : p.1 < SorgenfreyLine.toReal b₁ := by
      have := SorgenfreyLine.toReal_lt_toReal.mpr hb₁
      simpa only [gt_iff_lt, ofEuc, RingEquiv.apply_symm_apply] using this
    linarith
  have hη₂ : 0 < SorgenfreyLine.toReal b₂ - p.2 := by
    have hb₂' : p.2 < SorgenfreyLine.toReal b₂ := by
      have := SorgenfreyLine.toReal_lt_toReal.mpr hb₂
      simpa only [gt_iff_lt, ofEuc, RingEquiv.apply_symm_apply] using this
    linarith
  set η : ℝ := min (SorgenfreyLine.toReal b₁ - p.1) (SorgenfreyLine.toReal b₂ - p.2)
  refine ⟨η, lt_min hη₁ hη₂, ?_⟩
  intro q hq1l hq1u hq2l hq2u
  have hη_le₁ : η ≤ SorgenfreyLine.toReal b₁ - p.1 := min_le_left _ _
  have hη_le₂ : η ≤ SorgenfreyLine.toReal b₂ - p.2 := min_le_right _ _
  have h1u : q.1 < SorgenfreyLine.toReal b₁ := by linarith
  have h2u : q.2 < SorgenfreyLine.toReal b₂ := by linarith
  have hq_mem : ofEuc q ∈ Ico (ofEuc p).1 b₁ ×ˢ Ico (ofEuc p).2 b₂ := by
    refine ⟨⟨?_, ?_⟩, ⟨?_, ?_⟩⟩
    · exact toReal_symm_le_iff.mpr hq1l
    · rw [← SorgenfreyLine.toReal_lt_toReal]; simpa only [ofEuc,
        RingEquiv.apply_symm_apply] using h1u
    · exact toReal_symm_le_iff.mpr hq2l
    · rw [← SorgenfreyLine.toReal_lt_toReal]; simpa only [ofEuc,
        RingEquiv.apply_symm_apply] using h2u
  have hfq : f (ofEuc q) ∈ V := hsub hq_mem
  rcases hfq with ⟨⟨h1l, h1u'⟩, ⟨h2l, h2u'⟩⟩
  refine ⟨SorgenfreyLine.toReal_le_toReal.mpr h1l, ?_,
    SorgenfreyLine.toReal_le_toReal.mpr h2l, ?_⟩
  · have := SorgenfreyLine.toReal_lt_toReal.mpr h1u'
    simpa only [toEuc, gt_iff_lt, map_add, RingEquiv.apply_symm_apply] using this
  · have := SorgenfreyLine.toReal_lt_toReal.mpr h2u'
    simpa only [toEuc, gt_iff_lt, map_add, RingEquiv.apply_symm_apply] using this

/-- Baire category local monotonicity: for every Sorgenfrey-continuous map `f : ℝₗ × ℝₗ → ℝₗ × ℝₗ`
and every nonempty Euclidean open set `W ⊆ ℝ × ℝ`, there is a nonempty Euclidean open rectangle
`R = Ioo a b ×ˢ Ioo c d ⊆ W` on which `F = toEuc ∘ f ∘ ofEuc` is coordinatewise order-preserving. -/
private lemma exists_local_monotone_rect {f : ℝₗ × ℝₗ → ℝₗ × ℝₗ} (hf : Continuous f)
    {W : Set (ℝ × ℝ)} (hW_open : IsOpen W) (hW_ne : W.Nonempty) :
    ∃ a b c d : ℝ, a < b ∧ c < d ∧ Ioo a b ×ˢ Ioo c d ⊆ W ∧
      ∀ p ∈ Ioo a b ×ˢ Ioo c d, ∀ q ∈ Ioo a b ×ˢ Ioo c d,
        p ≤ q → toEuc (f (ofEuc p)) ≤ toEuc (f (ofEuc q)) := by
  let F : ℝ × ℝ → ℝ × ℝ := fun p => toEuc (f (ofEuc p))
  let E : ℕ → Set (ℝ × ℝ) := fun n =>
    {p | ∀ q : ℝ × ℝ,
      p.1 ≤ q.1 → q.1 < p.1 + ((n : ℝ) + 1)⁻¹ →
      p.2 ≤ q.2 → q.2 < p.2 + ((n : ℝ) + 1)⁻¹ →
      F p ≤ F q}
  have hE_cover : ∀ p : ℝ × ℝ, ∃ n : ℕ, p ∈ E n := by
    intro p
    obtain ⟨η, hη_pos, hη⟩ := sorg_right_continuous hf p (ε := 1) one_pos
    obtain ⟨n, hn⟩ := exists_nat_one_div_lt hη_pos
    refine ⟨n, fun q h1l h1u h2l h2u => ?_⟩
    rw [one_div] at hn
    have hq := hη q h1l (by linarith) h2l (by linarith)
    exact ⟨hq.1, hq.2.2.1⟩
  -- By Baire category on `ℝ × ℝ`, some `interior (closure (E n))` meets `W`.
  have hBaire : ∃ n : ℕ, (interior (closure (E n)) ∩ W).Nonempty := by
    by_contra hnone
    push Not at hnone
    have hopen : ∀ n : ℕ, IsOpen (closure (E n ∩ W))ᶜ := fun _ => isClosed_closure.isOpen_compl
    have hdense : ∀ n : ℕ, Dense (closure (E n ∩ W))ᶜ := by
      intro n
      rw [dense_iff_inter_open]
      intro V hV hVne
      by_cases hVW : (V ∩ W).Nonempty
      · by_contra hdisj
        have hsub_cl : V ∩ W ⊆ closure (E n) := by
          intro x hx
          have hx_cl : x ∈ closure (E n ∩ W) := by
            by_contra hx_not
            exact hdisj ⟨x, hx.1, hx_not⟩
          exact closure_mono inter_subset_left hx_cl
        have hsub_int : V ∩ W ⊆ interior (closure (E n)) :=
          interior_maximal hsub_cl (hV.inter hW_open)
        rcases hVW with ⟨x, hxV, hxW⟩
        have hmem : x ∈ interior (closure (E n)) ∩ W := ⟨hsub_int ⟨hxV, hxW⟩, hxW⟩
        rw [hnone n] at hmem
        exact hmem
      · rcases hVne with ⟨x, hxV⟩
        have hV_disj : Disjoint V (E n ∩ W) := by
          rw [Set.disjoint_left]
          intro y hyV hyEW
          exact hVW ⟨y, hyV, hyEW.2⟩
        have hx_not_cl : x ∉ closure (E n ∩ W) :=
          Set.disjoint_left.mp (hV_disj.closure_right hV) hxV
        exact ⟨x, hxV, hx_not_cl⟩
    have hInter_dense : Dense (⋂ n : ℕ, (closure (E n ∩ W))ᶜ) :=
      dense_iInter_of_isOpen_nat hopen hdense
    obtain ⟨x, hxW, hxInter⟩ := dense_iff_inter_open.mp hInter_dense W hW_open hW_ne
    obtain ⟨n, hxn⟩ := hE_cover x
    have hx_compl : x ∈ (closure (E n ∩ W))ᶜ := mem_iInter.mp hxInter n
    exact hx_compl (subset_closure ⟨hxn, hxW⟩)
  rcases hBaire with ⟨n, x₀, hx₀_int, hx₀_W⟩
  have hU_open : IsOpen (interior (closure (E n)) ∩ W) := isOpen_interior.inter hW_open
  obtain ⟨r, hr_pos, hr_sub⟩ := Metric.isOpen_iff.mp hU_open x₀ ⟨hx₀_int, hx₀_W⟩
  have hinv_pos : (0 : ℝ) < ((n : ℝ) + 1)⁻¹ := inv_pos.mpr (by positivity)
  set δ : ℝ := min r (((n : ℝ) + 1)⁻¹ / 4)
  have hδ_pos : 0 < δ := lt_min hr_pos (by linarith)
  set R : Set (ℝ × ℝ) := Ioo (x₀.1 - δ) (x₀.1 + δ) ×ˢ Ioo (x₀.2 - δ) (x₀.2 + δ)
  have hR_sub_ball : R ⊆ Metric.ball x₀ r := by
    rintro ⟨x, y⟩ ⟨⟨hx₁, hx₂⟩, ⟨hy₁, hy₂⟩⟩
    rw [Metric.mem_ball, Prod.dist_eq, max_lt_iff]
    have hδr : δ ≤ r := min_le_left _ _
    constructor
    · rw [Real.dist_eq, abs_lt]
      constructor <;> linarith
    · rw [Real.dist_eq, abs_lt]
      constructor <;> linarith
  have hR_sub_cl : R ⊆ closure (E n) :=
    fun p hp => interior_subset (hr_sub (hR_sub_ball hp)).1
  have hR_sub_W : R ⊆ W :=
    fun p hp => (hr_sub (hR_sub_ball hp)).2
  have h2δ_lt : 2 * δ < ((n : ℝ) + 1)⁻¹ := by
    have hδ_le : δ ≤ ((n : ℝ) + 1)⁻¹ / 4 := min_le_right _ _
    linarith
  -- Step A: strict monotonicity on `R`.
  have hstrict : ∀ p ∈ R, ∀ q ∈ R, p.1 < q.1 → p.2 < q.2 → F p ≤ F q := by
    intro p hp q hq h1 h2
    obtain ⟨η, hη_pos, hη⟩ := sorg_right_continuous hf p (ε := 1) one_pos
    set μ : ℝ := min (min η (q.1 - p.1)) (q.2 - p.2)
    have hμ_pos : 0 < μ := lt_min (lt_min hη_pos (sub_pos.mpr h1)) (sub_pos.mpr h2)
    set U : Set (ℝ × ℝ) := Ioo p.1 (p.1 + μ) ×ˢ Ioo p.2 (p.2 + μ)
    have hU_open' : IsOpen U := isOpen_Ioo.prod isOpen_Ioo
    have hμ_eta : μ ≤ η := le_trans (min_le_left _ _) (min_le_left _ _)
    have hμ1 : μ ≤ q.1 - p.1 := le_trans (min_le_left _ _) (min_le_right _ _)
    have hμ2 : μ ≤ q.2 - p.2 := min_le_right _ _
    have hmid_U : (p.1 + μ / 2, p.2 + μ / 2) ∈ U :=
      ⟨⟨by linarith, by linarith⟩, ⟨by linarith, by linarith⟩⟩
    have hmid_R : (p.1 + μ / 2, p.2 + μ / 2) ∈ R :=
      ⟨⟨by linarith [hp.1.1], by linarith [hq.1.2]⟩,
       ⟨by linarith [hp.2.1], by linarith [hq.2.2]⟩⟩
    obtain ⟨r₀, hr₀_U, hr₀_E⟩ := mem_closure_iff.mp (hR_sub_cl hmid_R) U hU_open' hmid_U
    have hFpr : F p ≤ F r₀ := by
      have hr_est := hη r₀ (le_of_lt hr₀_U.1.1) (by linarith [hr₀_U.1.2])
        (le_of_lt hr₀_U.2.1) (by linarith [hr₀_U.2.2])
      exact ⟨hr_est.1, hr_est.2.2.1⟩
    have hFrq : F r₀ ≤ F q := by
      refine hr₀_E q (by linarith [hr₀_U.1.2]) ?_ (by linarith [hr₀_U.2.2]) ?_
      · linarith [hp.1.1, hr₀_U.1.1, hq.1.2]
      · linarith [hp.2.1, hr₀_U.2.1, hq.2.2]
    exact le_trans hFpr hFrq
  -- Step B: weak monotonicity on `R` by perturbing `q` slightly up-and-right inside `R`.
  refine ⟨x₀.1 - δ, x₀.1 + δ, x₀.2 - δ, x₀.2 + δ, by linarith, by linarith, hR_sub_W, ?_⟩
  intro p hp q hq hpq
  have hcoord : ∀ ε > 0, (F p).1 < (F q).1 + ε ∧ (F p).2 < (F q).2 + ε := by
    intro ε hε
    obtain ⟨η, hη_pos, hη⟩ := sorg_right_continuous hf q hε
    set μ : ℝ := min (min η ((x₀.1 + δ) - q.1)) ((x₀.2 + δ) - q.2)
    have hμ_pos : 0 < μ :=
      lt_min (lt_min hη_pos (sub_pos.mpr hq.1.2)) (sub_pos.mpr hq.2.2)
    have hμ_eta : μ ≤ η := le_trans (min_le_left _ _) (min_le_left _ _)
    have hμ1 : μ ≤ (x₀.1 + δ) - q.1 := le_trans (min_le_left _ _) (min_le_right _ _)
    have hμ2 : μ ≤ (x₀.2 + δ) - q.2 := min_le_right _ _
    have hq'_R : (q.1 + μ / 2, q.2 + μ / 2) ∈ R :=
      ⟨⟨by linarith [hq.1.1], by linarith⟩, ⟨by linarith [hq.2.1], by linarith⟩⟩
    have hFpq' : F p ≤ F (q.1 + μ / 2, q.2 + μ / 2) :=
      hstrict p hp (q.1 + μ / 2, q.2 + μ / 2) hq'_R
        (by dsimp only; linarith [hpq.1]) (by dsimp only; linarith [hpq.2])
    have hq'_est := hη (q.1 + μ / 2, q.2 + μ / 2)
      (by dsimp only; linarith) (by dsimp only; linarith)
      (by dsimp only; linarith) (by dsimp only; linarith)
    exact ⟨lt_of_le_of_lt hFpq'.1 hq'_est.2.1, lt_of_le_of_lt hFpq'.2 hq'_est.2.2.2⟩
  exact ⟨le_of_forall_pos_lt_add fun ε hε => (hcoord ε hε).1,
         le_of_forall_pos_lt_add fun ε hε => (hcoord ε hε).2⟩

/-- No autohomeomorphism of the Sorgenfrey square maps `toEuc ⁻¹' D₂Euc` onto `toEuc ⁻¹' D₁Euc`. -/
private lemma no_sorg_homeo_D₂_to_D₁ (Φ : (ℝₗ × ℝₗ) ≃ₜ (ℝₗ × ℝₗ))
    (hΦ : Φ '' (toEuc ⁻¹' D₂Euc) = toEuc ⁻¹' D₁Euc) : False := by
  let F : ℝ × ℝ → ℝ × ℝ := fun p => toEuc (Φ (ofEuc p))
  let G : ℝ × ℝ → ℝ × ℝ := fun p => toEuc (Φ.symm (ofEuc p))
  have hGF : ∀ p, G (F p) = p := fun p => by simp only [ofEuc_toEuc, Homeomorph.symm_apply_apply,
      toEuc_ofEuc, G, F]
  have hFG : ∀ p, F (G p) = p := fun p => by simp only [ofEuc_toEuc, Homeomorph.apply_symm_apply,
      toEuc_ofEuc, F, G]
  have hG_mem_D₂ : ∀ w ∈ D₁Euc, G w ∈ D₂Euc := by
    intro w hw
    have hw_pre : ofEuc w ∈ toEuc ⁻¹' D₁Euc := by
      simpa only [mem_preimage, toEuc_ofEuc] using hw
    rw [← hΦ] at hw_pre
    rcases hw_pre with ⟨x, hx, hΦx⟩
    have hx_eq : x = Φ.symm (ofEuc w) := by
      rw [← hΦx, Φ.symm_apply_apply]
    simpa [G, ← hx_eq] using hx
  -- Step 1: get a nonempty Euclidean open rectangle `R₁` where `F` is monotone.
  obtain ⟨a₁, b₁, c₁, d₁, ha₁, hc₁, _, hF_mono⟩ :=
    exists_local_monotone_rect Φ.continuous isOpen_univ ⟨(0, 0), mem_univ _⟩
  set R₁ : Set (ℝ × ℝ) := Ioo a₁ b₁ ×ˢ Ioo c₁ d₁
  have hR₁_open_euc : IsOpen R₁ := isOpen_Ioo.prod isOpen_Ioo
  have hR₁_ne : R₁.Nonempty :=
    ⟨((a₁ + b₁) / 2, (c₁ + d₁) / 2), ⟨by linarith, by linarith⟩, ⟨by linarith, by linarith⟩⟩
  -- Step 2: `Φ '' (toEuc ⁻¹' R₁)` is nonempty Sorgenfrey-open, so it contains a Euclidean open
  -- rectangle `W₂ ⊆ F '' R₁`.
  have hΦR₁_open : IsOpen (Φ '' (toEuc ⁻¹' R₁)) :=
    Φ.isOpen_image.mpr (hR₁_open_euc.preimage continuous_toEuc)
  have hΦR₁_ne : (Φ '' (toEuc ⁻¹' R₁)).Nonempty := by
    rcases hR₁_ne with ⟨p, hp⟩
    exact ⟨Φ (ofEuc p), ofEuc p, by simpa only [mem_preimage, toEuc_ofEuc] using hp, rfl⟩
  obtain ⟨u₁, u₂, v₁, v₂, hu, hv, hW₂_sub⟩ :=
    exists_euc_rect_subset_of_isOpen_sorg hΦR₁_open hΦR₁_ne
  set W₂ : Set (ℝ × ℝ) := Ioo u₁ u₂ ×ˢ Ioo v₁ v₂
  have hW₂_open : IsOpen W₂ := isOpen_Ioo.prod isOpen_Ioo
  have hW₂_ne : W₂.Nonempty :=
    ⟨((u₁ + u₂) / 2, (v₁ + v₂) / 2), ⟨by linarith, by linarith⟩, ⟨by linarith, by linarith⟩⟩
  -- Step 3: get a nonempty Euclidean open rectangle `R₂ ⊆ W₂` where `G` is monotone.
  obtain ⟨a₂, b₂, c₂, d₂, ha₂, hc₂, hR₂_sub_W₂, hG_mono⟩ :=
    exists_local_monotone_rect Φ.symm.continuous hW₂_open hW₂_ne
  set R₂ : Set (ℝ × ℝ) := Ioo a₂ b₂ ×ˢ Ioo c₂ d₂
  have hR₂_open_euc : IsOpen R₂ := isOpen_Ioo.prod isOpen_Ioo
  have hR₂_ne : R₂.Nonempty :=
    ⟨((a₂ + b₂) / 2, (c₂ + d₂) / 2), ⟨by linarith, by linarith⟩, ⟨by linarith, by linarith⟩⟩
  -- Step 4: `Φ.symm '' (toEuc ⁻¹' R₂)` is nonempty Sorgenfrey-open, so it contains a Euclidean
  -- open rectangle `Q = Ioo α β ×ˢ Ioo γ δ` with `Q ⊆ R₁` and `F '' Q ⊆ R₂`.
  have hΨR₂_open : IsOpen (Φ.symm '' (toEuc ⁻¹' R₂)) :=
    Φ.symm.isOpen_image.mpr (hR₂_open_euc.preimage continuous_toEuc)
  have hΨR₂_ne : (Φ.symm '' (toEuc ⁻¹' R₂)).Nonempty := by
    rcases hR₂_ne with ⟨p, hp⟩
    exact ⟨Φ.symm (ofEuc p), ofEuc p, by simpa only [mem_preimage, toEuc_ofEuc] using hp, rfl⟩
  obtain ⟨α, β, γ, δ, hαβ, hγδ, hQ_sub⟩ :=
    exists_euc_rect_subset_of_isOpen_sorg hΨR₂_open hΨR₂_ne
  set Q : Set (ℝ × ℝ) := Ioo α β ×ˢ Ioo γ δ
  have hQ_open_euc : IsOpen Q := isOpen_Ioo.prod isOpen_Ioo
  have hQ_ne : Q.Nonempty :=
    ⟨((α + β) / 2, (γ + δ) / 2), ⟨by linarith, by linarith⟩, ⟨by linarith, by linarith⟩⟩
  have hFQ_sub_R₂ : ∀ p ∈ Q, F p ∈ R₂ := by
    intro p hp
    have hp' : ofEuc p ∈ Φ.symm '' (toEuc ⁻¹' R₂) := hQ_sub hp
    rcases hp' with ⟨y, hy, hy_eq⟩
    have : Φ (ofEuc p) = y := by rw [← hy_eq, Φ.apply_symm_apply]
    simpa [F, this] using hy
  have hQ_sub_R₁ : Q ⊆ R₁ := by
    intro p hp
    have hFp_W₂ : F p ∈ W₂ := hR₂_sub_W₂ (hFQ_sub_R₂ p hp)
    have hFp_mem : ofEuc (F p) ∈ Φ '' (toEuc ⁻¹' R₁) := hW₂_sub hFp_W₂
    rcases hFp_mem with ⟨x, hx, hx_eq⟩
    have hx_p : x = ofEuc p := by
      have : Φ x = Φ (ofEuc p) := by simpa [F, ofEuc_toEuc] using hx_eq
      exact Φ.injective this
    simpa only [hx_p, mem_preimage, toEuc_ofEuc] using hx
  -- Order-isomorphism on `Q`: `p ≤ q ↔ F p ≤ F q` for `p, q ∈ Q`.
  have hQ_ord : ∀ p ∈ Q, ∀ q ∈ Q, p ≤ q ↔ F p ≤ F q := by
    intro p hp q hq
    constructor
    · exact hF_mono p (hQ_sub_R₁ hp) q (hQ_sub_R₁ hq)
    · intro hle
      have hG_le : G (F p) ≤ G (F q) :=
        hG_mono (F p) (hFQ_sub_R₂ p hp) (F q) (hFQ_sub_R₂ q hq) hle
      rwa [hGF p, hGF q] at hG_le
  -- Step 5: `Φ '' (toEuc ⁻¹' Q)` contains a nonempty Euclidean open rectangle `S`; pick two
  -- horizontally aligned rational points `w₀, w₁ ∈ S ∩ D₁Euc`.
  have hΦQ_open : IsOpen (Φ '' (toEuc ⁻¹' Q)) :=
    Φ.isOpen_image.mpr (hQ_open_euc.preimage continuous_toEuc)
  have hΦQ_ne : (Φ '' (toEuc ⁻¹' Q)).Nonempty := by
    rcases hQ_ne with ⟨p, hp⟩
    exact ⟨Φ (ofEuc p), ofEuc p, by simpa only [mem_preimage, toEuc_ofEuc] using hp, rfl⟩
  obtain ⟨x₁, x₂, y₁, y₂, hx₁₂, hy₁₂, hS_sub⟩ :=
    exists_euc_rect_subset_of_isOpen_sorg hΦQ_open hΦQ_ne
  obtain ⟨r₁, hr₁_lo, hr₁_hi⟩ := exists_rat_btwn hx₁₂
  obtain ⟨r₂, hr₂_lo, hr₂_hi⟩ := exists_rat_btwn hr₁_hi
  obtain ⟨s₀, hs₀_lo, hs₀_hi⟩ := exists_rat_btwn hy₁₂
  set w₀ : ℝ × ℝ := ((r₁ : ℝ), (s₀ : ℝ))
  set w₁ : ℝ × ℝ := ((r₂ : ℝ), (s₀ : ℝ))
  have hw₀_S : w₀ ∈ Ioo x₁ x₂ ×ˢ Ioo y₁ y₂ :=
    ⟨⟨hr₁_lo, hr₁_hi⟩, ⟨hs₀_lo, hs₀_hi⟩⟩
  have hw₁_S : w₁ ∈ Ioo x₁ x₂ ×ˢ Ioo y₁ y₂ :=
    ⟨⟨lt_trans hr₁_lo hr₂_lo, hr₂_hi⟩, ⟨hs₀_lo, hs₀_hi⟩⟩
  have hw₀_D₁ : w₀ ∈ D₁Euc := ⟨(r₁, s₀), rfl⟩
  have hw₁_D₁ : w₁ ∈ D₁Euc := ⟨(r₂, s₀), rfl⟩
  have hGS_sub_Q : ∀ w ∈ Ioo x₁ x₂ ×ˢ Ioo y₁ y₂, G w ∈ Q := by
    intro w hw
    have hw' : ofEuc w ∈ Φ '' (toEuc ⁻¹' Q) := hS_sub hw
    rcases hw' with ⟨x, hx, hx_eq⟩
    have : Φ.symm (ofEuc w) = x := by rw [← hx_eq, Φ.symm_apply_apply]
    simpa [G, this] using hx
  set p₀ : ℝ × ℝ := G w₀
  set p₁ : ℝ × ℝ := G w₁
  have hp₀_Q : p₀ ∈ Q := hGS_sub_Q w₀ hw₀_S
  have hp₁_Q : p₁ ∈ Q := hGS_sub_Q w₁ hw₁_S
  have hp₀_D₂ : p₀ ∈ D₂Euc := hG_mem_D₂ w₀ hw₀_D₁
  have hp₁_D₂ : p₁ ∈ D₂Euc := hG_mem_D₂ w₁ hw₁_D₁
  have hp₀_ne_p₁ : p₀ ≠ p₁ := by
    intro heq
    have hw_eq : w₀ = w₁ := by
      calc w₀ = F p₀ := (hFG w₀).symm
        _ = F p₁ := by rw [heq]
        _ = w₁ := hFG w₁
    have : (r₁ : ℝ) = (r₂ : ℝ) := congrArg Prod.fst hw_eq
    linarith
  have hp₀_le_p₁ : p₀ ≤ p₁ :=
    (hQ_ord p₀ hp₀_Q p₁ hp₁_Q).mpr (by simpa [p₀, p₁, hFG] using
      (show w₀ ≤ w₁ from ⟨le_of_lt hr₂_lo, le_rfl⟩))
  have hcoords_ne := D₂Euc_coords_ne hp₀_D₂ hp₁_D₂ hp₀_ne_p₁
  have hp1_lt : p₀.1 < p₁.1 := lt_of_le_of_ne hp₀_le_p₁.1 hcoords_ne.1
  have hp2_lt : p₀.2 < p₁.2 := lt_of_le_of_ne hp₀_le_p₁.2 hcoords_ne.2
  -- Step 6: off-diagonal corners `k₁, k₂ ∈ Q` yield comparability contradiction.
  set k₁ : ℝ × ℝ := (p₁.1, p₀.2)
  set k₂ : ℝ × ℝ := (p₀.1, p₁.2)
  have hk₁_Q : k₁ ∈ Q := ⟨hp₁_Q.1, hp₀_Q.2⟩
  have hk₂_Q : k₂ ∈ Q := ⟨hp₀_Q.1, hp₁_Q.2⟩
  have hFk₁_lo : w₀ ≤ F k₁ := by
    simpa [p₀, hFG] using (hQ_ord p₀ hp₀_Q k₁ hk₁_Q).mp ⟨le_of_lt hp1_lt, le_rfl⟩
  have hFk₁_hi : F k₁ ≤ w₁ := by
    simpa [p₁, hFG] using (hQ_ord k₁ hk₁_Q p₁ hp₁_Q).mp ⟨le_rfl, le_of_lt hp2_lt⟩
  have hFk₂_lo : w₀ ≤ F k₂ := by
    simpa [p₀, hFG] using (hQ_ord p₀ hp₀_Q k₂ hk₂_Q).mp ⟨le_rfl, le_of_lt hp2_lt⟩
  have hFk₂_hi : F k₂ ≤ w₁ := by
    simpa [p₁, hFG] using (hQ_ord k₂ hk₂_Q p₁ hp₁_Q).mp ⟨le_of_lt hp1_lt, le_rfl⟩
  have hFk₁_snd : (F k₁).2 = (s₀ : ℝ) := le_antisymm hFk₁_hi.2 hFk₁_lo.2
  have hFk₂_snd : (F k₂).2 = (s₀ : ℝ) := le_antisymm hFk₂_hi.2 hFk₂_lo.2
  rcases le_total (F k₁).1 (F k₂).1 with h12 | h21
  · have hle : F k₁ ≤ F k₂ := ⟨h12, by rw [hFk₁_snd, hFk₂_snd]⟩
    have hk_le : k₁ ≤ k₂ := (hQ_ord k₁ hk₁_Q k₂ hk₂_Q).mpr hle
    exact not_lt_of_ge hk_le.1 hp1_lt
  · have hle : F k₂ ≤ F k₁ := ⟨h21, by rw [hFk₁_snd, hFk₂_snd]⟩
    have hk_le : k₂ ≤ k₁ := (hQ_ord k₂ hk₂_Q k₁ hk₁_Q).mpr hle
    exact not_lt_of_ge hk_le.2 hp2_lt

/-- Identification `(Fin 2 → ℝₗ) ≃ₜ ℝₗ × ℝₗ`. -/
private def piFinTwoHomeo : (Fin 2 → ℝₗ) ≃ₜ (ℝₗ × ℝₗ) where
  toFun f := (f 0, f 1)
  invFun p i := if i = 0 then p.1 else p.2
  left_inv f := by
    ext i
    fin_cases i <;> rfl
  right_inv _ := rfl
  continuous_toFun := (continuous_apply 0).prodMk (continuous_apply 1)
  continuous_invFun :=
    continuous_pi fun i => by
      fin_cases i
      · exact continuous_fst
      · exact continuous_snd

end SorgenfreySquareNotCDH

/-- **TBE-OP-0412** is false: the Sorgenfrey square `(Fin 2 → ℝₗ)` is not countably dense
homogeneous, refuting Chatyrko–Karassev's question for `2 ≤ #ι < 𝔠`, `#ι ≠ ℵ₀`. -/
theorem disproved :
    ¬ QagtPartQ3.ChatyrkoKarassevSorgenfreyPowersBelowContinuumCdh := by
  intro h
  have h2_le : (2 : Cardinal.{0}) ≤ #(Fin 2) := by simp only [mk_fintype, Fintype.card_fin,
      Nat.cast_ofNat, Std.le_refl]
  have h2_lt_aleph0 : #(Fin 2) < ℵ₀ := by simp only [mk_fintype, Fintype.card_fin, Nat.cast_ofNat,
      ofNat_lt_aleph0]
  have h2_lt_c : #(Fin 2) < Cardinal.continuum.{0} :=
    lt_trans h2_lt_aleph0 Cardinal.aleph0_lt_continuum
  have h2_ne_aleph0 : #(Fin 2) ≠ ℵ₀ := ne_of_lt h2_lt_aleph0
  have hCDH := h (Fin 2) h2_le h2_lt_c h2_ne_aleph0
  set D₁ : Set (ℝₗ × ℝₗ) := toEuc ⁻¹' D₁Euc
  set D₂ : Set (ℝₗ × ℝₗ) := toEuc ⁻¹' D₂Euc
  have hD₁_cnt : D₁.Countable := countable_D₁Euc.preimage toEuc_injective
  have hD₂_cnt : D₂.Countable := countable_D₂Euc.preimage toEuc_injective
  have hD₁_dense : Dense D₁ := dense_sorg_of_dense_euc dense_D₁Euc
  have hD₂_dense : Dense D₂ := dense_sorg_of_dense_euc dense_D₂Euc
  obtain ⟨H, hH⟩ := hCDH.2 (piFinTwoHomeo.symm '' D₂) (piFinTwoHomeo.symm '' D₁)
    (hD₂_cnt.image _) (dense_image_homeo piFinTwoHomeo.symm hD₂_dense)
    (hD₁_cnt.image _) (dense_image_homeo piFinTwoHomeo.symm hD₁_dense)
  let Φ : (ℝₗ × ℝₗ) ≃ₜ (ℝₗ × ℝₗ) := piFinTwoHomeo.symm.trans (H.trans piFinTwoHomeo)
  have hΦ : Φ '' D₂ = D₁ := by
    have hstep : Φ '' D₂ = piFinTwoHomeo '' (H '' (piFinTwoHomeo.symm '' D₂)) := by
      ext y
      simp only [mem_image, Φ, Homeomorph.trans_apply]
      constructor
      · rintro ⟨x, hx, rfl⟩
        exact ⟨H (piFinTwoHomeo.symm x), ⟨piFinTwoHomeo.symm x, ⟨x, hx, rfl⟩, rfl⟩, rfl⟩
      · rintro ⟨_, ⟨_, ⟨x, hx, rfl⟩, rfl⟩, rfl⟩
        exact ⟨x, hx, rfl⟩
    rw [hstep, hH]
    ext ⟨a, b⟩
    simp only [mem_image, Prod.exists, ↓existsAndEq, and_true, Homeomorph.apply_symm_apply,
        Prod.mk.injEq, exists_eq_right_right, exists_eq_right]
  exact no_sorg_homeo_D₂_to_D₁ Φ hΦ

end TopologyByExample.OpenProblems.Solutions.TbeOp0412

end
end _Consolidated_006

-- Source: TbeOp0466.lean
section _Consolidated_007

/-!
# TBE-OP-0466: a group condensing onto a compactum need not condense onto a compact group

We disprove `QagtPartQ3.ArhangelskiiBuzyakovaGroupOntoCompactOntoCompactGroup`, the compact case
of Question 2.8 of Arhangel'skii and Buzyakova: must a Hausdorff topological group that admits a
continuous bijection onto a compact Hausdorff space admit one onto a compact Hausdorff
topological group?

The answer is no, for a reason of cardinality. The discrete group `ℤ` (written multiplicatively)
condenses onto the one-point compactification of `ℕ`, since both are countably infinite and every
map out of a discrete space is continuous. But a countable compact Hausdorff group is finite
(`finite_of_countable`): it is a countable union of closed singletons, so by the Baire category
theorem some singleton is open, and then the group is discrete and compact. Hence no continuous
bijection from `ℤ` onto a compact Hausdorff group exists, whatever the group structure.

The answer is in the literature: I. Juhász, J. van Mill and L. Soukup, *Condensations with extra
properties* (arXiv:2511.13850, preprint), §4.3, quote the compact case for locally compact groups
and answer it negatively by a cardinality argument, with a discrete group of cardinality `ℵ_ω`
(an infinite compact group has cardinality `2^τ` for some `τ`, by a theorem of Comfort). They
remark that the intended question may be about groups of the right cardinality, and answer that
version too: `ℝ` and `ℤ × (S¹)^τ` condense onto compact spaces but not onto compact homogeneous
spaces. Our counterexample is discrete, hence locally compact, so it also answers the locally
compact form. The countable witness `ℤ` and the Baire argument below differ from the paper's
witness and argument. Section 4.3 of the arXiv version of the paper, and Question 2.8 in the
arXiv version of Arhangel'skii and Buzyakova, *Better subtopologies* (arXiv:2510.16254), were read
directly.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0466

open Function

/-- A countable compact Hausdorff topological group is finite. -/
theorem finite_of_countable (H : Type*) [Group H] [TopologicalSpace H] [IsTopologicalGroup H]
    [CompactSpace H] [T2Space H] [Countable H] : Finite H := by
  obtain ⟨x, hx⟩ := nonempty_interior_of_iUnion_of_closed (fun x : H ↦ isClosed_singleton)
    (Set.iUnion_singleton_eq_range id ▸ Set.range_id)
  have hx' : interior ({x} : Set H) = {x} := by
    obtain ⟨y, hy⟩ := hx
    obtain rfl : y = x := interior_subset hy
    exact Set.Subset.antisymm interior_subset (Set.singleton_subset_iff.2 hy)
  have h1 : IsOpen ({1} : Set H) := by
    have := (Homeomorph.mulLeft x⁻¹).isOpenMap _ (hx' ▸ isOpen_interior : IsOpen ({x} : Set H))
    simpa only [Homeomorph.coe_mulLeft, Set.image_singleton, inv_mul_cancel] using this
  have : DiscreteTopology H := discreteTopology_of_isOpen_singleton_one h1
  exact finite_of_compact_of_discrete

/-- The discrete topology on the multiplicative integers. -/
@[implicit_reducible]
def discreteInt : TopologicalSpace (Multiplicative ℤ) := ⊥

attribute [local instance] discreteInt

instance : DiscreteTopology (Multiplicative ℤ) := ⟨rfl⟩

/-- The counterexample group is locally compact (it is discrete). -/
theorem locallyCompactSpace_int : LocallyCompactSpace (Multiplicative ℤ) := inferInstance

/-- The discrete group `ℤ` condenses onto the one-point compactification of `ℕ`. -/
theorem exists_condensation_onePoint :
    ∃ f : Multiplicative ℤ → OnePoint ℕ, Continuous f ∧ Bijective f :=
  let e : Multiplicative ℤ ≃ OnePoint ℕ :=
    (Multiplicative.toAdd.trans (Denumerable.eqv ℤ)).trans (Denumerable.eqv (Option ℕ)).symm
  ⟨e, continuous_of_discreteTopology, e.bijective⟩

/-- The discrete group `ℤ` admits no continuous bijection onto a compact Hausdorff topological
group. -/
theorem not_exists_condensation_compactGroup :
    ¬ ∃ (H : Type) (_ : Group H) (_ : TopologicalSpace H) (g : Multiplicative ℤ → H),
      IsTopologicalGroup H ∧ CompactSpace H ∧ T2Space H ∧ Continuous g ∧ Bijective g := by
  rintro ⟨H, _, _, g, _, _, _, -, hg⟩
  have : Countable (Multiplicative ℤ) := inferInstanceAs (Countable ℤ)
  have : Countable H := (Equiv.ofBijective g hg).symm.injective.countable
  have := finite_of_countable H
  have : Finite ℤ := Finite.of_injective g hg.1
  exact not_finite ℤ

/-- **TBE-OP-0466** fails: the discrete group `ℤ` condenses onto a compact Hausdorff space but
not onto a compact Hausdorff topological group. -/
theorem disproved : ¬ QagtPartQ3.ArhangelskiiBuzyakovaGroupOntoCompactOntoCompactGroup := by
  intro h
  obtain ⟨f, hf, hb⟩ := exists_condensation_onePoint
  exact not_exists_condensation_compactGroup
    (h (Multiplicative ℤ) inferInstance inferInstance ⟨OnePoint ℕ, inferInstance, f,
      inferInstance, inferInstance, hf, hb⟩)

end TopologyByExample.OpenProblems.Solutions.TbeOp0466

end
end _Consolidated_007

-- Source: TbeOp0467.lean
section _Consolidated_008

/-!
# A closed Hilbert cube slab is not groupwise embedded

We answer Question 4.2 of Arhangel'skii and van Mill, *Groupwise embedded subspaces of
Tychonoff cubes*, Questions and Answers in General Topology 40 (2022), 107–112, negatively.
Retract the Hilbert cube onto the slab where the first coordinate is at most one half.
Truncating a single distant coordinate is uniformly close to the identity on the slab.
If a group subspace contained the slab, the Hilbert cube fixed-point property applied to
a small group translation of that truncation error would force a prescribed point of
the slab to occur in the truncated image.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Filter Function Topology
open scoped unitInterval
open TopologyByExample.OpenProblems.QagtPartQ3

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0467

private abbrev Q := ℕ → I
private noncomputable def half : I := ⟨1 / 2, by constructor <;> norm_num⟩
private def slab : Set Q := {x | x 0 ≤ half}
private noncomputable def cap (x : Q) (i : ℕ) : I := if i = 0 then min (x i) half else x i
private def topPoint : Q := fun _ ↦ 1
private def farPoint : Q := fun i ↦ if i = 0 then 0 else 1

private theorem cap_cont : Continuous cap := by
  apply continuous_pi
  intro i
  by_cases hi : i = 0
  · simpa [cap, hi] using
      (continuous_apply (0 : ℕ) (A := fun _ ↦ I)).min (continuous_const (y := half))
  · simpa only [cap, hi, ↓reduceIte] using (continuous_apply i (A := fun _ ↦ I))

private theorem cap_of_mem {x : Q} (hx : x ∈ slab) : cap x = x := by
  change x 0 ≤ half at hx
  funext i
  by_cases hi : i = 0
  · subst i
    simp only [cap, ↓reduceIte, min_eq_left hx]
  · simp only [cap, hi, ↓reduceIte]

private theorem no_group : ¬ IsGroupwiseEmbedded slab := by
  classical
  rintro ⟨Z, hZ, grp, hgrp⟩
  let R (x : Q) : Z := ⟨cap x, hZ (by change cap x 0 ≤ half; simp [cap])⟩
  let E (p : Q × Q) : Z := ⟨fun i ↦ min ((cap p.2) i) (p.1 i), hZ (by
    change min (cap p.2 0) (p.1 0) ≤ half
    exact (min_le_left _ _).trans (by simp only [cap, ↓reduceIte, inf_le_right]))⟩
  have hR : Continuous R := cap_cont.subtype_mk _
  have hE : Continuous E := by
    apply Continuous.subtype_mk
    exact continuous_pi fun i ↦
      ((continuous_apply i).comp (cap_cont.comp continuous_snd)).min
        ((continuous_apply i).comp continuous_fst)
  have same (x : Q) : E (topPoint, x) = R x := by
    apply Subtype.ext
    funext i
    exact min_eq_left (cap x i).property.2
  let y : Z := ⟨farPoint, hZ (by change farPoint 0 ≤ half; norm_num [farPoint, half])⟩
  -- At the all-ones mask the two factors cancel and the result is the interior point y.
  let H (p : Q × Q) : Z := R p.2 * (E p)⁻¹ * y
  have hH : Continuous H := ((hR.comp continuous_snd).mul hE.inv).mul continuous_const
  let O := {p : Q × Q | ((H p).val 0).val < (1 / 2 : ℝ)}
  have hO : IsOpen O := isOpen_lt (continuous_subtypeVal.comp
      ((continuous_apply 0).comp (continuous_subtypeVal.comp hH))) continuous_const
  have hin : ({topPoint} : Set Q) ×ˢ (univ : Set Q) ⊆ O := by
    rintro ⟨s, x⟩ ⟨hs, _⟩
    have hst : s = topPoint := hs
    subst s
    change ((R x * (E (topPoint, x))⁻¹ * y).val 0).val < 1 / 2
    rw [same, mul_inv_cancel, one_mul]
    norm_num [y, farPoint]
  -- Compactness makes one choice of mask work on the whole cube.
  obtain ⟨U, V, hU, _, hs, hV, htube⟩ :=
    generalized_tube_lemma isCompact_singleton isCompact_univ hO hin
  let mask (n i : ℕ) : I := if i = n + 1 then 0 else 1
  have lim : Tendsto mask atTop (𝓝 topPoint) := by
    apply tendsto_pi_nhds.mpr
    intro i
    apply tendsto_const_nhds.congr'
    filter_upwards [eventually_ge_atTop i] with n hn
    simp only [topPoint, show i ≠ n + 1 by omega, ↓reduceIte, mask]
  have hmask : ∀ᶠ n in atTop, mask n ∈ U := lim (hU.mem_nhds (hs (mem_singleton _)))
  obtain ⟨n, hn⟩ := hmask.exists
  let F (x : Q) : Q := (H (mask n, x)).val
  have hF : Continuous F :=
    continuous_subtypeVal.comp (hH.comp (continuous_const.prodMk continuous_id))
  obtain ⟨x, hx⟩ := PolishSpaces.fixedPointProperty_hilbertCube.out F hF
  have hxs : x ∈ slab := by
    have h := htube (show (mask n, x) ∈ U ×ˢ V from ⟨hn, hV (mem_univ x)⟩)
    change ((F x) 0).val < (1 / 2 : ℝ) at h
    rw [hx] at h
    exact h.le
  -- At a fixed point the cap is inactive, so group cancellation forces E to hit y.
  have heq : R x * (E (mask n, x))⁻¹ * y = R x := by
    apply Subtype.ext
    exact hx.trans (cap_of_mem hxs).symm
  have he : E (mask n, x) = y := by
    have hc : (E (mask n, x))⁻¹ * y = 1 := by
      apply mul_left_cancel (a := R x)
      rwa [← mul_assoc, mul_one]
    simpa using (congrArg (fun z : Z ↦ E (mask n, x) * z) hc).symm
  have bad := congrArg (fun z : Z ↦ (z.val (n + 1)).val) he
  simp [E, mask, y, farPoint] at bad

/-- The proper closed slab cut out by the zeroth coordinate cannot be contained in any
topological-group subspace of the Hilbert cube. -/
theorem disproved : ¬ ArhangelskiiVanMillHilbertCubeProperClosedGroupwise := by
  intro h
  apply no_group (h slab (isClosed_le (continuous_apply _) continuous_const) ?_)
  intro hall
  have ht : topPoint ∈ slab := hall ▸ mem_univ _
  change (1 : ℝ) ≤ 1 / 2 at ht
  linarith

end TopologyByExample.OpenProblems.Solutions.TbeOp0467

end
end _Consolidated_008

-- Source: TbeOp0833/LocallyConvexShrinking.lean
section _Consolidated_009

/-!
# Non-metrizable locally convex spaces have the discrete shrinking property

Let `V` be a Hausdorff locally convex real topological vector space that is not metrizable, and
let `U₀, U₁, …` be nonempty open subsets of `V`. We construct nonempty open sets `V'ₙ ⊆ Uₙ` and
points `zₙ ∈ V'ₙ` such that every point of `V` has an open neighbourhood meeting at most one of
the sets `V'ₙ`. Consequently `V` has the discrete shrinking property, the disjoint shrinking
property, and is discretely selective.

The result is due to V. V. Tkachuk (*Discrete and disjoint shrinking properties of locally convex
spaces*, Acta Math. Hungar. 170 (2023), 709–720), answering Problems 38–40 of his survey in
Questions Answers Gen. Topology 41 (2023). The full text of the paper was not read: its publisher
abstract (read) states that a locally convex space has the discrete shrinking property if and
only if it is not metrizable, and the disjoint shrinking property if and only if its weight is
uncountable, and its zbMATH review (read) agrees. The proof formalized here is our own
reconstruction, not taken from the paper:

* choose `xₙ ∈ Uₙ` and an open neighbourhood `Oₙ` of `0` with `xₙ + Oₙ + Oₙ ⊆ Uₙ`;
* some absolutely convex open neighbourhood `W` of `0` has a gauge `q` unbounded on every `Oₙ`:
  otherwise the sets `(k + 1)⁻¹ • Oₙ` form a countable base at `0`, and a first-countable
  Hausdorff topological group is metrizable;
* choose recursively `zₙ ∈ xₙ + Oₙ` with `q zₙ` exceeding `q zₘ + 4` for all `m < n`, and put
  `V'ₙ = zₙ + (Oₙ ∩ W)`; a translate `p + W` cannot meet two of these sets by the triangle
  inequality for `q`.

The definition `QagtPartQ3.IsLocallyConvexTVS` is stated with raw continuity hypotheses, so we
first build the corresponding Mathlib instances.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.LocallyConvexShrinking

open TopologyByExample.OpenProblems Set Filter Topology Pointwise

variable {V : Type} [AddCommGroup V] [Module ℝ V] [TopologicalSpace V]

/-- A space satisfying `IsLocallyConvexTVS` is a topological additive group. -/
theorem isTopologicalAddGroup (h : QagtPartQ3.IsLocallyConvexTVS V) :
    IsTopologicalAddGroup V where
  continuous_add := h.2.1
  continuous_neg := h.2.2.1

/-- A space satisfying `IsLocallyConvexTVS` has jointly continuous scalar multiplication. -/
theorem continuousSMul (h : QagtPartQ3.IsLocallyConvexTVS V) : ContinuousSMul ℝ V :=
  ⟨h.2.2.2.1⟩

/-- A space satisfying `IsLocallyConvexTVS` is a locally convex space in Mathlib's sense. -/
theorem locallyConvexSpace (h : QagtPartQ3.IsLocallyConvexTVS V) : LocallyConvexSpace ℝ V := by
  have := isTopologicalAddGroup h
  refine (locallyConvexSpace_iff_exists_convex_subset_zero ℝ V).2 fun U hU => ?_
  obtain ⟨U', hU'U, hU'o, h0⟩ := mem_nhds_iff.1 hU
  obtain ⟨W, hWo, hW0, hWU, hWc⟩ := h.2.2.2.2 U' hU'o h0
  refine ⟨W, hWo.mem_nhds hW0, fun x hx y hy a b ha hb hab => ?_, hWU.trans hU'U⟩
  have := hWc x hx y hy a ha (by linarith)
  rwa [show 1 - a = b by linarith] at this

omit [Module ℝ V] in
/-- A Hausdorff topological additive commutative group whose neighbourhood filter at `0` is
countably generated is metrizable. -/
theorem metrizableSpace_of_isCountablyGenerated [IsTopologicalAddGroup V] [T2Space V]
    (hc : (𝓝 (0 : V)).IsCountablyGenerated) : TopologicalSpace.MetrizableSpace V := by
  let _ := IsTopologicalAddGroup.rightUniformSpace V
  have := isUniformAddGroup_of_addCommGroup (G := V)
  have := IsUniformAddGroup.uniformity_countably_generated (α := V)
  exact UniformSpace.metrizableSpace

/-- In a non-metrizable Hausdorff locally convex space, for any sequence of open neighbourhoods
`O n` of `0` there is an absolutely convex open neighbourhood `W` of `0` whose gauge is unbounded
on every `O n`. -/
theorem exists_absConvex_gauge_unbounded [IsTopologicalAddGroup V] [ContinuousSMul ℝ V]
    [LocallyConvexSpace ℝ V] [T2Space V] (hnm : ¬ TopologicalSpace.MetrizableSpace V)
    (O : ℕ → Set V) (hO : ∀ n, IsOpen (O n) ∧ (0 : V) ∈ O n) :
    ∃ W : Set V, (0 : V) ∈ W ∧ IsOpen W ∧ AbsConvex ℝ W ∧
      ∀ n (M : ℝ), ∃ v ∈ O n, M < gauge W v := by
  by_contra hcon
  push Not at hcon
  apply hnm
  apply metrizableSpace_of_isCountablyGenerated
  have hb : (𝓝 (0 : V)).HasBasis (fun _ : ℕ × ℕ => True)
      (fun p => ((p.1 : ℝ) + 1)⁻¹ • O p.2) := by
    refine ⟨fun t => ⟨fun ht => ?_, fun ⟨p, _, hpt⟩ => ?_⟩⟩
    · obtain ⟨W, ⟨hW0, hWo, hWac⟩, hWt⟩ := (nhds_hasBasis_absConvex_open ℝ V).mem_iff.1 ht
      obtain ⟨n, M, hM⟩ := hcon W hW0 hWo hWac
      refine ⟨(⌈M⌉₊, n), trivial, ?_⟩
      rintro _ ⟨v, hv, rfl⟩
      apply hWt
      have hk : (0 : ℝ) < (⌈M⌉₊ : ℝ) + 1 := by positivity
      have hMk : M < (⌈M⌉₊ : ℝ) + 1 := (Nat.le_ceil M).trans_lt (lt_add_one _)
      rw [← setOfPred_gauge_lt_one_eq_self_of_isOpen hWac.2 hW0 hWo]
      change gauge W (((⌈M⌉₊ : ℝ) + 1)⁻¹ • v) < 1
      rw [gauge_smul_of_nonneg (inv_nonneg.2 hk.le), smul_eq_mul, inv_mul_lt_iff₀ hk, mul_one]
      exact (hM v hv).trans_lt hMk
    · refine mem_of_superset (IsOpen.mem_nhds ?_ ?_) hpt
      · exact (hO p.2).1.smul₀ (inv_ne_zero (by positivity))
      · simpa only [smul_zero] using smul_mem_smul_set (a := ((p.1 : ℝ) + 1)⁻¹) (hO p.2).2
  exact hb.isCountablyGenerated

/-- The central construction: in a non-metrizable Hausdorff locally convex real topological
vector space, every sequence of nonempty open sets `U n` has open subsets `V' n ⊆ U n` with chosen
points `z n ∈ V' n` forming a discrete family. -/
theorem exists_discreteFamily_shrinking (h : QagtPartQ3.IsLocallyConvexTVS V)
    (hnm : ¬ TopologicalSpace.MetrizableSpace V) (U : ℕ → Set V)
    (hU : ∀ n, IsOpen (U n) ∧ (U n).Nonempty) :
    ∃ (V' : ℕ → Set V) (z : ℕ → V), (∀ n, IsOpen (V' n) ∧ z n ∈ V' n ∧ V' n ⊆ U n) ∧
      IsDiscreteFamily V' := by
  have := isTopologicalAddGroup h
  have := continuousSMul h
  have := locallyConvexSpace h
  have : T2Space V := h.1
  choose x hx using fun n => (hU n).2
  have hs : ∀ n, (fun v => x n + v) ⁻¹' U n ∈ 𝓝 (0 : V) := fun n =>
    ((hU n).1.preimage (continuous_const.add continuous_id)).mem_nhds (by simpa using hx n)
  choose O hOo hO0 hOU using fun n => exists_open_nhds_zero_half (hs n)
  obtain ⟨W, hW0, hWo, hWac, hunb⟩ :=
    exists_absConvex_gauge_unbounded hnm O fun n => ⟨hOo n, hO0 n⟩
  let q : Seminorm ℝ V :=
    gaugeSeminorm hWac.1 hWac.2 (absorbent_nhds_zero (hWo.mem_nhds hW0))
  have hqW : ∀ v, v ∈ W → q v < 1 := fun v hv => gaugeSeminorm_lt_one_of_isOpen hWo hv
  have hunb' : ∀ n (C : ℝ), ∃ w ∈ O n, C < q (x n + w) := by
    intro n C
    obtain ⟨w, hw, hlt⟩ := hunb n (C + q (x n))
    refine ⟨w, hw, ?_⟩
    have hle : q w ≤ q (x n + w) + q (x n) := by
      calc q w = q ((x n + w) + -x n) := by congr 1; abel
        _ ≤ q (x n + w) + q (-x n) := map_add_le_add q _ _
        _ = q (x n + w) + q (x n) := by rw [map_neg_eq_map]
    have : q w = gauge W w := rfl
    linarith
  choose w hwO hwq using hunb'
  let B : ℕ → ℝ := fun n => Nat.rec 0 (fun k b => max b (q (x k + w k b)) + 4) n
  have hBsucc : ∀ n, B (n + 1) = max (B n) (q (x n + w n (B n))) + 4 := fun n => rfl
  let z : ℕ → V := fun n => x n + w n (B n)
  have hzB : ∀ n, B n < q (z n) := fun n => hwq n (B n)
  have hBmono : Monotone B := monotone_nat_of_le_succ fun n => by
    rw [hBsucc]; linarith [le_max_left (B n) (q (x n + w n (B n)))]
  have hsep : ∀ m n, m < n → q (z m) + 4 ≤ B n := fun m n hmn => by
    have h1 : q (z m) + 4 ≤ B (m + 1) := by
      rw [hBsucc]; linarith [le_max_right (B m) (q (x m + w m (B m)))]
    exact h1.trans (hBmono hmn)
  -- the triangle-inequality estimate behind discreteness
  have hkey : ∀ m n (p a b : V), a - p ∈ W → a - z m ∈ W → b - p ∈ W → b - z n ∈ W →
      q (z n) < q (z m) + 4 := by
    intro m n p a b hap ham hbp hbn
    have e : z n = -(b - z n) + (b - p) + -(a - p) + (a - z m) + z m := by abel
    have h1 := hqW _ hap
    have h2 := hqW _ ham
    have h3 := hqW _ hbp
    have h4 := hqW _ hbn
    calc q (z n) = q (-(b - z n) + (b - p) + -(a - p) + (a - z m) + z m) := by rw [← e]
      _ ≤ q (-(b - z n)) + q (b - p) + q (-(a - p)) + q (a - z m) + q (z m) := by
          refine (map_add_le_add q _ _).trans (add_le_add_left ?_ _)
          refine (map_add_le_add q _ _).trans (add_le_add_left ?_ _)
          refine (map_add_le_add q _ _).trans (add_le_add_left ?_ _)
          exact map_add_le_add q _ _
      _ < q (z m) + 4 := by rw [map_neg_eq_map, map_neg_eq_map]; linarith
  refine ⟨fun n => (fun y => y - z n) ⁻¹' (O n ∩ W), z, fun n => ⟨?_, ?_, ?_⟩, ?_⟩
  · exact ((hOo n).inter hWo).preimage (continuous_id.sub continuous_const)
  · simpa only [preimage_inter, mem_inter_iff, mem_preimage, sub_self] using ⟨hO0 n, hW0⟩
  · intro y hy
    have := hOU n (w n (B n)) (hwO n (B n)) (y - z n) hy.1
    simp only [mem_preimage] at this
    convert this using 1
    simp only [z]
    abel
  · intro p
    refine ⟨(fun y => y - p) ⁻¹' W, hWo.preimage (continuous_id.sub continuous_const),
      by simpa only [mem_preimage, sub_self] using hW0, ?_⟩
    rintro i j ⟨a, hap, hai⟩ ⟨b, hbp, hbj⟩
    by_contra hij
    rcases lt_or_gt_of_ne hij with hlt | hlt
    · linarith [hkey i j p a b hap hai.2 hbp hbj.2, hsep i j hlt, hzB j]
    · linarith [hkey j i p b a hbp hbj.2 hap hai.2, hsep j i hlt, hzB i]

/-- The members of a discrete family are pairwise disjoint. -/
theorem IsDiscreteFamily.pairwise_disjoint {X ι : Type*} [TopologicalSpace X] {F : ι → Set X}
    (hF : IsDiscreteFamily F) : Pairwise fun i j => Disjoint (F i) (F j) := by
  intro i j hij
  rw [Set.disjoint_left]
  intro y hyi hyj
  obtain ⟨U, -, hyU, hU⟩ := hF y
  exact hij (hU i j ⟨y, hyU, hyi⟩ ⟨y, hyU, hyj⟩)

/-- In a `T₁` space, a selection of one point from each member of a discrete family has closed
discrete range. -/
theorem IsDiscreteFamily.isClosed_isDiscrete_range {X ι : Type*} [TopologicalSpace X] [T1Space X]
    {F : ι → Set X} (hF : IsDiscreteFamily F) {z : ι → X} (hz : ∀ i, z i ∈ F i) :
    IsClosed (range z) ∧ IsDiscrete (range z) := by
  have hlf : LocallyFinite F := by
    intro p
    obtain ⟨U, hUo, hpU, hU⟩ := hF p
    refine ⟨U, hUo.mem_nhds hpU, Set.Subsingleton.finite ?_⟩
    intro i hi j hj
    exact hU i j (by rwa [inter_comm]) (by rwa [inter_comm])
  refine ⟨?_, ?_⟩
  · rw [← iUnion_singleton_eq_range]
    exact (hlf.subset fun i => singleton_subset_iff.2 (hz i)).isClosed_iUnion
      fun _ => isClosed_singleton
  · rw [isDiscrete_iff_forall_mem_exists_isOpen]
    rintro _ ⟨i, rfl⟩
    obtain ⟨U, hUo, hiU, hU⟩ := hF (z i)
    refine ⟨U, hUo, Subset.antisymm ?_ (singleton_subset_iff.2 ⟨hiU, i, rfl⟩)⟩
    rintro _ ⟨hjU, j, rfl⟩
    rw [hU j i ⟨z j, hjU, hz j⟩ ⟨z i, hiU, hz i⟩]
    rfl

end TopologyByExample.OpenProblems.Solutions.LocallyConvexShrinking

end
end _Consolidated_009

-- Source: TbeOp0884.lean
section _Consolidated_010

/-!
# TBE-OP-0884: A topological group condensing onto a compactum need not be paracompact

Problem TBE-OP-0884 (`QagtPartQ3.ArhangelskiiBuzyakovaGroupOntoCompactIsParacompact`, from
Arhangel'skii and Buzyakova, *Better subtopologies*, QAGT 44(2) (2026), Question 2.8) asks
whether every Hausdorff topological group `G` admitting a continuous bijection onto a compact
Hausdorff space must itself be paracompact. The answer is no, in ZFC.

## The proof

Let `D := ℕ → ℤˣ` (the Cantor abelian group `(ℤ/2ℤ)^ℕ` of cardinality `𝔠`), let `κ := Set D`
(so `#D < #κ` by Cantor's theorem), and let `G := κ → D` with pointwise multiplication.

1. Equip `G` with the **countable-box topology** `τ`, where `W ⊆ G` is open iff for every `g ∈ W`
   there is a countable `C ⊆ κ` such that `{h : G | ∀ α ∈ C, h α = g α} ⊆ W`. This makes `(G, τ)`
   a Hausdorff topological group.
2. Equip the same underlying type `K := κ → (ℕ → ℤˣ)` with the Tychonoff product topology `σ`
   (with `ℤˣ` discrete and finite). Then `(K, σ)` is compact Hausdorff and `id : (G, τ) → (K, σ)`
   is a continuous bijection.
3. The sets `A₀` (functions injective off `d0 := 1`) and `A₁` (functions injective off
   `d1 := fun _ ↦ -1`) are closed in `(G, τ)`, disjoint (by Cantor's theorem `#D < #κ`), and
   cannot be separated by disjoint `τ`-open sets `U, V`, proved by a transfinite recursion along
   `OmegaOne` using an injection `OmegaOne × ℕ ↪ {d : D // d ≠ d0 ∧ d ≠ d1}` and regularity of
   `ω₁`. Hence `(G, τ)` is not normal, and therefore not paracompact.

This file was written by Antigravity (Google's AI model) working under the direction of
Evgenii Pavlov.
-/

@[expose] public section

open Set Function Cardinal

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0884

/-- The Cantor abelian group `D = (ℤˣ)^ℕ` of cardinality `𝔠`. -/
private abbrev D : Type := ℕ → ℤˣ

/-- The index type `κ = Set D`, which satisfies `#D < #κ` by Cantor's theorem. -/
private abbrev KIdx : Type := Set D

/-- The underlying abelian group `G = κ → D`. -/
private abbrev G : Type := KIdx → D

private def d0 : D := 1

private def d1 : D := fun _ ↦ -1

private lemma d0_ne_d1 : d0 ≠ d1 := by
  intro h
  have h0 : (1 : ℤˣ) = -1 := congr_fun h 0
  exact (by decide : (1 : ℤˣ) ≠ -1) h0

/-- The basic countable-box neighborhood of `g` determined by a coordinate set `C`. -/
private def basicNbhd (g : G) (C : Set KIdx) : Set G :=
  {h : G | ∀ α ∈ C, h α = g α}

private lemma mem_basicNbhd_self (g : G) (C : Set KIdx) : g ∈ basicNbhd g C :=
  fun _ _ ↦ rfl

/-- The countable-box topology on `G = κ → D`. -/
@[instance_reducible]
private def countableBoxTop : TopologicalSpace G where
  IsOpen W := ∀ g ∈ W, ∃ C : Set KIdx, C.Countable ∧ basicNbhd g C ⊆ W
  isOpen_univ _ _ := ⟨∅, countable_empty, fun _ _ ↦ trivial⟩
  isOpen_inter W₁ W₂ h₁ h₂ g hg := by
    obtain ⟨C₁, hC₁, hsub₁⟩ := h₁ g hg.1
    obtain ⟨C₂, hC₂, hsub₂⟩ := h₂ g hg.2
    exact ⟨C₁ ∪ C₂, hC₁.union hC₂, fun h hh ↦
      ⟨hsub₁ fun α hα ↦ hh α (Or.inl hα), hsub₂ fun α hα ↦ hh α (Or.inr hα)⟩⟩
  isOpen_sUnion 𝒮 h𝒮 g hg := by
    obtain ⟨W, hW, hgW⟩ := hg
    obtain ⟨C, hC, hsub⟩ := h𝒮 W hW g hgW
    exact ⟨C, hC, fun h hh ↦ ⟨W, hW, hsub hh⟩⟩

private lemma isOpen_basicNbhd (g : G) {C : Set KIdx} (hC : C.Countable) :
    @IsOpen G countableBoxTop (basicNbhd g C) := by
  intro h hh
  refine ⟨C, hC, fun x hx α hα ↦ ?_⟩
  exact (hx α hα).trans (hh α hα)

private lemma isTopologicalGroup_countableBox :
    @IsTopologicalGroup G countableBoxTop _ := by
  let _ : TopologicalSpace G := countableBoxTop
  have hmul : Continuous fun p : G × G ↦ p.1 * p.2 := by
    rw [continuous_def]
    intro W hW
    rw [isOpen_iff_forall_mem_open]
    intro p hp
    obtain ⟨C, hC, hsub⟩ := hW (p.1 * p.2) hp
    refine ⟨basicNbhd p.1 C ×ˢ basicNbhd p.2 C, ?_,
      (isOpen_basicNbhd p.1 hC).prod (isOpen_basicNbhd p.2 hC),
      ⟨mem_basicNbhd_self p.1 C, mem_basicNbhd_self p.2 C⟩⟩
    intro q hq
    apply hsub
    intro α hα
    change q.1 α * q.2 α = p.1 α * p.2 α
    rw [hq.1 α hα, hq.2 α hα]
  have hinv : Continuous fun g : G ↦ g⁻¹ := by
    rw [continuous_def]
    intro W hW g hg
    obtain ⟨C, hC, hsub⟩ := hW g⁻¹ hg
    refine ⟨C, hC, fun h hh ↦ hsub fun α hα ↦ ?_⟩
    change (h α)⁻¹ = (g α)⁻¹
    rw [hh α hα]
  exact { continuous_mul := hmul, continuous_inv := hinv }

private lemma t2Space_countableBox : @T2Space G countableBoxTop := by
  let _ : TopologicalSpace G := countableBoxTop
  refine ⟨fun f g hfg ↦ ?_⟩
  have hex : ∃ α : KIdx, f α ≠ g α := by
    by_contra h
    push Not at h
    exact hfg (funext h)
  obtain ⟨α, hα⟩ := hex
  refine ⟨basicNbhd f {α}, basicNbhd g {α},
    isOpen_basicNbhd f (countable_singleton α),
    isOpen_basicNbhd g (countable_singleton α),
    mem_basicNbhd_self f {α}, mem_basicNbhd_self g {α}, ?_⟩
  rw [Set.disjoint_left]
  intro h hhf hhg
  exact hα ((hhf α rfl).symm.trans (hhg α rfl))

private lemma exists_compact_condensation :
    ∃ (K : Type) (_ : TopologicalSpace K) (f : G → K),
      CompactSpace K ∧ T2Space K ∧ @Continuous G K countableBoxTop _ f ∧ Bijective f := by
  let _ : TopologicalSpace ℤˣ := ⊥
  have _ : DiscreteTopology ℤˣ := ⟨rfl⟩
  let σD : TopologicalSpace D := Pi.topologicalSpace
  let σG : TopologicalSpace G := @Pi.topologicalSpace KIdx (fun _ ↦ D) (fun _ ↦ σD)
  refine ⟨G, σG, id, ?_, ?_, ?_, bijective_id⟩
  · let _ : TopologicalSpace D := σD
    exact Pi.compactSpace
  · let _ : TopologicalSpace D := σD
    exact Pi.t2Space
  · let _ : TopologicalSpace G := countableBoxTop
    change @Continuous G G countableBoxTop σG id
    rw [continuous_pi_iff]
    intro α
    rw [continuous_pi_iff]
    intro n
    rw [continuous_def]
    intro S _ g hg
    refine ⟨{α}, countable_singleton α, fun h hh ↦ ?_⟩
    have hα : h α = g α := hh α rfl
    change h α n ∈ S
    rw [hα]
    exact hg

/-- Functions injective on all coordinates taking values other than `d0`. -/
private def A0 : Set G :=
  {f : G | ∀ d : D, d ≠ d0 → ∀ α β : KIdx, f α = d → f β = d → α = β}

/-- Functions injective on all coordinates taking values other than `d1`. -/
private def A1 : Set G :=
  {f : G | ∀ d : D, d ≠ d1 → ∀ α β : KIdx, f α = d → f β = d → α = β}

private lemma isClosed_A0 : @IsClosed G countableBoxTop A0 := by
  let _ : TopologicalSpace G := countableBoxTop
  rw [← isOpen_compl_iff]
  intro f hf
  simp only [mem_compl_iff, A0, mem_ofPred_eq, not_forall] at hf
  obtain ⟨d, hd, α, β, hα, hβ, hne⟩ := hf
  refine ⟨{α, β}, (countable_singleton β).insert α, fun g hg ↦ ?_⟩
  simp only [mem_compl_iff, A0, mem_ofPred_eq, not_forall]
  refine ⟨d, hd, α, β, ?_, ?_, hne⟩
  · exact (hg α (Or.inl rfl)).trans hα
  · exact (hg β (Or.inr rfl)).trans hβ

private lemma isClosed_A1 : @IsClosed G countableBoxTop A1 := by
  let _ : TopologicalSpace G := countableBoxTop
  rw [← isOpen_compl_iff]
  intro f hf
  simp only [mem_compl_iff, A1, mem_ofPred_eq, not_forall] at hf
  obtain ⟨d, hd, α, β, hα, hβ, hne⟩ := hf
  refine ⟨{α, β}, (countable_singleton β).insert α, fun g hg ↦ ?_⟩
  simp only [mem_compl_iff, A1, mem_ofPred_eq, not_forall]
  refine ⟨d, hd, α, β, ?_, ?_, hne⟩
  · exact (hg α (Or.inl rfl)).trans hα
  · exact (hg β (Or.inr rfl)).trans hβ

private lemma disjoint_A0_A1 : Disjoint A0 A1 := by
  rw [Set.disjoint_left]
  intro f hf0 hf1
  have hinj : Injective f := by
    intro α β hab
    by_cases h0 : f α = d0
    · exact hf1 d0 d0_ne_d1 α β h0 (hab.symm.trans h0)
    · exact hf0 (f α) h0 α β rfl hab.symm
  have hle : #KIdx ≤ #D := Cardinal.mk_le_of_injective hinj
  exact not_le_of_gt (Cardinal.cantor #D) (by simpa [KIdx] using hle)

/-- Explicit injection from `ℕ → Bool` into `{d : D // d ≠ d0 ∧ d ≠ d1}`. -/
private def boolSeqToD (b : ℕ → Bool) : {d : D // d ≠ d0 ∧ d ≠ d1} :=
  ⟨fun n ↦ match n with
    | 0 => 1
    | 1 => -1
    | n + 2 => if b n then 1 else -1,
    by
      constructor
      · intro h
        have h1 : (-1 : ℤˣ) = 1 := congr_fun h 1
        exact (by decide : (-1 : ℤˣ) ≠ 1) h1
      · intro h
        have h0 : (1 : ℤˣ) = -1 := congr_fun h 0
        exact (by decide : (1 : ℤˣ) ≠ -1) h0⟩

private lemma boolSeqToD_injective : Injective boolSeqToD := by
  intro b₁ b₂ h
  funext n
  have hval : (boolSeqToD b₁).val (n + 2) = (boolSeqToD b₂).val (n + 2) :=
    congr_fun (congr_arg Subtype.val h) (n + 2)
  simp only [boolSeqToD] at hval
  cases hb₁ : b₁ n <;> cases hb₂ : b₂ n <;> simp_all

/-- Existence of an injection `OmegaOne × ℕ → {d : D // d ≠ d0 ∧ d ≠ d1}`. -/
private lemma exists_inj_omegaOne_nat :
    ∃ ψ : OmegaOne × ℕ → {d : D // d ≠ d0 ∧ d ≠ d1}, Injective ψ := by
  have hmkO : #OmegaOne = ℵ₁ := by
    change #(Ordinal.omega 1).ToType = ℵ₁
    rw [Cardinal.mk_toType, Ordinal.card_omega]
  have hle : #(OmegaOne × ℕ) ≤ #(ℕ → Bool) := by
    rw [Cardinal.mk_prod, hmkO, Cardinal.mk_nat, Cardinal.lift_id, Cardinal.lift_id,
      Cardinal.mul_eq_left (Cardinal.aleph0_le_aleph 1) (Cardinal.aleph0_le_aleph 1)
        Cardinal.aleph0_ne_zero]
    have hcont : #(ℕ → Bool) = 𝔠 := by
      rw [Cardinal.mk_pi, Cardinal.prod_const, Cardinal.lift_id, Cardinal.mk_bool,
        Cardinal.mk_nat, Cardinal.lift_id, Cardinal.two_power_aleph0]
    rw [hcont]
    exact Cardinal.aleph_one_le_continuum
  obtain ⟨e⟩ := (Cardinal.le_def _ _).1 hle
  exact ⟨boolSeqToD ∘ e, boolSeqToD_injective.comp e.injective⟩

open Classical in
/-- Total choice of a natural-number coding on a countable subset `S ⊆ KIdx`. -/
private noncomputable def chooseNatCode (S : Set KIdx) (α : KIdx) : ℕ :=
  if hS : S.Countable then
    if hα : α ∈ S then
      letI : Countable S := hS.to_subtype
      Classical.choose (exists_injective_nat S) ⟨α, hα⟩
    else 0
  else 0

private lemma chooseNatCode_inj {S : Set KIdx} (hS : S.Countable)
    {α β : KIdx} (hα : α ∈ S) (hβ : β ∈ S) (heq : chooseNatCode S α = chooseNatCode S β) :
    α = β := by
  classical
  have _ : Countable S := hS.to_subtype
  simp only [chooseNatCode, hS, ↓reduceDIte, hα, hβ] at heq
  have hinj := Classical.choose_spec (exists_injective_nat S)
  exact congr_arg Subtype.val (hinj heq)

open Classical in
/-- Total choice of a countable neighborhood witness `E` for `f ∈ U`. -/
private noncomputable def chooseE (U : Set G) (f : G) : Set KIdx :=
  if h : ∃ E : Set KIdx, E.Countable ∧ basicNbhd f E ⊆ U then Classical.choose h else ∅

private lemma chooseE_spec {U : Set G} (hU : @IsOpen G countableBoxTop U) {f : G} (hf : f ∈ U) :
    (chooseE U f).Countable ∧ basicNbhd f (chooseE U f) ⊆ U := by
  classical
  have hex : ∃ E : Set KIdx, E.Countable ∧ basicNbhd f E ⊆ U := hU f hf
  simpa only [chooseE, hex, ↓reduceDIte] using Classical.choose_spec hex

/-- Raw triple `(C_ξ, f_ξ, E_ξ)` built at each stage `ξ : OmegaOne`. -/
private structure RawStage where
  C : Set KIdx
  f : G
  E : Set KIdx

open Classical in
/-- Transfinite recursion along `OmegaOne` producing `(C_ξ, f_ξ, E_ξ)`. -/
private noncomputable def stage (U : Set G)
    (ψ : OmegaOne × ℕ → {d : D // d ≠ d0 ∧ d ≠ d1}) : OmegaOne → RawStage :=
  WellFoundedLT.fix fun ξ prev ↦
    let BaseC : Set KIdx := ⋃ η : {η : OmegaOne // η < ξ}, (prev η.val η.property).C
    let Cξ : Set KIdx :=
      ⋃ η : {η : OmegaOne // η < ξ}, ((prev η.val η.property).C ∪ (prev η.val η.property).E)
    let fξ : G := fun α ↦
      if h1 : α ∈ BaseC then
        let η := Classical.choose (mem_iUnion.mp h1)
        (prev η.val η.property).f α
      else if α ∈ Cξ then
        (ψ (ξ, chooseNatCode (Cξ \ BaseC) α)).val
      else
        d0
    ⟨Cξ, fξ, chooseE U fξ⟩

open Classical in
private lemma stage_eq (U : Set G) (ψ : OmegaOne × ℕ → {d : D // d ≠ d0 ∧ d ≠ d1})
    (ξ : OmegaOne) :
    stage U ψ ξ =
      let BaseC : Set KIdx := ⋃ η : {η : OmegaOne // η < ξ}, (stage U ψ η.val).C
      let Cξ : Set KIdx :=
        ⋃ η : {η : OmegaOne // η < ξ}, ((stage U ψ η.val).C ∪ (stage U ψ η.val).E)
      let fξ : G := fun α ↦
        if h1 : α ∈ BaseC then
          let η := Classical.choose (mem_iUnion.mp h1)
          (stage U ψ η.val).f α
        else if α ∈ Cξ then
          (ψ (ξ, chooseNatCode (Cξ \ BaseC) α)).val
        else
          d0
      ⟨Cξ, fξ, chooseE U fξ⟩ := by
  simpa only [stage] using WellFoundedLT.fix_eq _ ξ

private lemma not_normal_countableBox : ¬ @NormalSpace G countableBoxTop := by
  classical
  let _ : TopologicalSpace G := countableBoxTop
  intro hnorm
  obtain ⟨U, V, hU, hV, hA0U, hA1V, hUV⟩ :=
    normal_separation isClosed_A0 isClosed_A1 disjoint_A0_A1
  obtain ⟨ψ, hψ⟩ := exists_inj_omegaOne_nat
  let C : OmegaOne → Set KIdx := fun ξ ↦ (stage U ψ ξ).C
  let f : OmegaOne → G := fun ξ ↦ (stage U ψ ξ).f
  let E : OmegaOne → Set KIdx := fun ξ ↦ (stage U ψ ξ).E
  let BaseC : OmegaOne → Set KIdx := fun ξ ↦ ⋃ η : {η : OmegaOne // η < ξ}, C η.val
  have hC_eq : ∀ ξ, C ξ = ⋃ η : {η : OmegaOne // η < ξ}, (C η.val ∪ E η.val) := fun ξ ↦
    congr_arg RawStage.C (stage_eq U ψ ξ)
  have hf_eq : ∀ ξ α, f ξ α =
      if h1 : α ∈ BaseC ξ then
        f (Classical.choose (mem_iUnion.mp h1)).val α
      else if α ∈ C ξ then
        (ψ (ξ, chooseNatCode (C ξ \ BaseC ξ) α)).val
      else
        d0 := fun ξ α ↦ by
    have h := congr_fun (congr_arg RawStage.f (stage_eq U ψ ξ)) α
    dsimp only at h
    change f ξ α = _ at h
    rw [← hC_eq ξ] at h
    exact h
  have hE_eq : ∀ ξ, E ξ = chooseE U (f ξ) := fun ξ ↦ by
    have h1 := congr_arg RawStage.E (stage_eq U ψ ξ)
    have h2 := congr_arg RawStage.f (stage_eq U ψ ξ)
    dsimp only at h1 h2
    exact h1.trans (congr_arg (chooseE U) h2.symm)
  have hBase_sub : ∀ ξ, BaseC ξ ⊆ C ξ := by
    intro ξ α hα
    rw [hC_eq]
    obtain ⟨η, hη⟩ := mem_iUnion.mp hα
    exact mem_iUnion.mpr ⟨η, Or.inl hη⟩
  have hE_sub_succ : ∀ ξ, E ξ ⊆ C (Order.succ ξ) := by
    intro ξ α hα
    rw [hC_eq]
    exact mem_iUnion.mpr ⟨⟨ξ, Order.lt_succ ξ⟩, Or.inr hα⟩
  -- Prove all stage invariants simultaneously by well-founded induction on `OmegaOne`.
  have hInv : ∀ ξ : OmegaOne,
      (C ξ).Countable ∧
      (∀ α, α ∉ C ξ → f ξ α = d0) ∧
      (∀ α ∈ C ξ, ∃ ζ ≤ ξ, ∃ n : ℕ, f ξ α = (ψ (ζ, n)).val) ∧
      (∀ α ∈ C ξ, ∀ β ∈ C ξ, f ξ α = f ξ β → α = β) ∧
      (∀ η ≤ ξ, C η ⊆ C ξ ∧ ∀ α ∈ C η, f ξ α = f η α) ∧
      ((E ξ).Countable ∧ basicNbhd (f ξ) (E ξ) ⊆ U) := by
    intro ξ
    induction ξ using WellFoundedLT.induction with
    | ind ξ ih =>
      have hIio : Countable {η : OmegaOne // η < ξ} := (OmegaOne.countable_Iio ξ).to_subtype
      have hC_count : (C ξ).Countable := by
        rw [hC_eq]
        exact countable_iUnion fun η ↦
          (ih η.val η.property).1.union (ih η.val η.property).2.2.2.2.2.1
      have hf_zero : ∀ α, α ∉ C ξ → f ξ α = d0 := by
        intro α hα
        have hnotBase : α ∉ BaseC ξ := fun h ↦ hα (hBase_sub ξ h)
        rw [hf_eq, dite_eq_right hnotBase, ite_eq_right hα]
      have hcoh : ∀ η ≤ ξ, C η ⊆ C ξ ∧ ∀ α ∈ C η, f ξ α = f η α := by
        intro η hηξ
        rcases eq_or_lt_of_le hηξ with rfl | hlt
        · exact ⟨Subset.rfl, fun _ _ ↦ rfl⟩
        · refine ⟨fun α hα ↦ hBase_sub ξ (mem_iUnion.mpr ⟨⟨η, hlt⟩, hα⟩), fun α hα ↦ ?_⟩
          have hmem : α ∈ BaseC ξ := mem_iUnion.mpr ⟨⟨η, hlt⟩, hα⟩
          rw [hf_eq, dite_eq_left hmem]
          set η' := Classical.choose (mem_iUnion.mp hmem)
          have hα' : α ∈ C η'.val := Classical.choose_spec (mem_iUnion.mp hmem)
          rcases le_total η η'.val with hle | hle
          · exact ((ih η'.val η'.property).2.2.2.2.1 η hle).2 α hα
          · exact (((ih η hlt).2.2.2.2.1 η'.val hle).2 α hα').symm
      have hf_range : ∀ α ∈ C ξ, ∃ ζ ≤ ξ, ∃ n : ℕ, f ξ α = (ψ (ζ, n)).val := by
        intro α hα
        by_cases hbase : α ∈ BaseC ξ
        · obtain ⟨η, hη⟩ := mem_iUnion.mp hbase
          rw [(hcoh η.val (le_of_lt η.property)).2 α hη]
          obtain ⟨ζ, hζη, n, hn⟩ := (ih η.val η.property).2.2.1 α hη
          exact ⟨ζ, hζη.trans (le_of_lt η.property), n, hn⟩
        · rw [hf_eq, dite_eq_right hbase, ite_eq_left hα]
          exact ⟨ξ, le_rfl, chooseNatCode (C ξ \ BaseC ξ) α, rfl⟩
      have hf_inj : ∀ α ∈ C ξ, ∀ β ∈ C ξ, f ξ α = f ξ β → α = β := by
        intro α hα β hβ hab
        by_cases hαb : α ∈ BaseC ξ <;> by_cases hβb : β ∈ BaseC ξ
        · obtain ⟨η₁, hη₁⟩ := mem_iUnion.mp hαb
          obtain ⟨η₂, hη₂⟩ := mem_iUnion.mp hβb
          let η := max η₁.val η₂.val
          have hηlt : η < ξ := max_lt η₁.property η₂.property
          have hαη : α ∈ C η := ((ih η hηlt).2.2.2.2.1 η₁.val (le_max_left _ _)).1 hη₁
          have hβη : β ∈ C η := ((ih η hηlt).2.2.2.2.1 η₂.val (le_max_right _ _)).1 hη₂
          have hfa : f η α = f ξ α := ((hcoh η (le_of_lt hηlt)).2 α hαη).symm
          have hfb : f η β = f ξ β := ((hcoh η (le_of_lt hηlt)).2 β hβη).symm
          exact (ih η hηlt).2.2.2.1 α hαη β hβη (hfa.trans (hab.trans hfb.symm))
        · exfalso
          obtain ⟨η, hη⟩ := mem_iUnion.mp hαb
          rw [(hcoh η.val (le_of_lt η.property)).2 α hη,
            hf_eq ξ β, dite_eq_right hβb, ite_eq_left hβ] at hab
          obtain ⟨ζ, hζη, n, hn⟩ := (ih η.val η.property).2.2.1 α hη
          rw [hn] at hab
          have hpair := hψ (Subtype.ext hab)
          have hζξ : ζ = ξ := congr_arg Prod.fst hpair
          exact ne_of_lt (hζη.trans_lt η.property) hζξ
        · exfalso
          obtain ⟨η, hη⟩ := mem_iUnion.mp hβb
          rw [(hcoh η.val (le_of_lt η.property)).2 β hη,
            hf_eq ξ α, dite_eq_right hαb, ite_eq_left hα] at hab
          obtain ⟨ζ, hζη, n, hn⟩ := (ih η.val η.property).2.2.1 β hη
          rw [hn] at hab
          have hpair := hψ (Subtype.ext hab.symm)
          have hζξ : ζ = ξ := congr_arg Prod.fst hpair
          exact ne_of_lt (hζη.trans_lt η.property) hζξ
        · rw [hf_eq ξ α, dite_eq_right hαb, ite_eq_left hα,
            hf_eq ξ β, dite_eq_right hβb, ite_eq_left hβ] at hab
          have hpair := hψ (Subtype.ext hab)
          have hcode : chooseNatCode (C ξ \ BaseC ξ) α = chooseNatCode (C ξ \ BaseC ξ) β :=
            congr_arg Prod.snd hpair
          exact chooseNatCode_inj (hC_count.mono sdiff_subset) ⟨hα, hαb⟩ ⟨hβ, hβb⟩ hcode
      have hf_A0 : f ξ ∈ A0 := by
        intro d hd α β hα hβ
        have hαC : α ∈ C ξ := by
          by_contra hnot
          exact hd (hα.symm.trans (hf_zero α hnot))
        have hβC : β ∈ C ξ := by
          by_contra hnot
          exact hd (hβ.symm.trans (hf_zero β hnot))
        exact hf_inj α hαC β hβC (hα.trans hβ.symm)
      have hE_ok : (E ξ).Countable ∧ basicNbhd (f ξ) (E ξ) ⊆ U := by
        rw [hE_eq]
        exact chooseE_spec hU (hA0U hf_A0)
      exact ⟨hC_count, hf_zero, hf_range, hf_inj, hcoh, hE_ok⟩
  -- Assemble the limit function `y ∈ A₁`.
  let Call : Set KIdx := ⋃ ξ : OmegaOne, C ξ
  let y : G := fun α ↦
    if h : α ∈ Call then f (Classical.choose (mem_iUnion.mp h)) α else d1
  have hy_eq : ∀ ξ : OmegaOne, ∀ α ∈ C ξ, y α = f ξ α := by
    intro ξ α hα
    have hmem : α ∈ Call := mem_iUnion.mpr ⟨ξ, hα⟩
    simp only [y, hmem, ↓reduceDIte]
    set η := Classical.choose (mem_iUnion.mp hmem)
    have hαη : α ∈ C η := Classical.choose_spec (mem_iUnion.mp hmem)
    rcases le_total ξ η with hle | hle
    · exact ((hInv η).2.2.2.2.1 ξ hle).2 α hα
    · exact (((hInv ξ).2.2.2.2.1 η hle).2 α hαη).symm
  have hy_A1 : y ∈ A1 := by
    intro d hd α β hα hβ
    have hαC : α ∈ Call := by
      by_contra hnot
      exact hd (hα.symm.trans (by simp only [hnot, ↓reduceDIte, y]))
    have hβC : β ∈ Call := by
      by_contra hnot
      exact hd (hβ.symm.trans (by simp only [hnot, ↓reduceDIte, y]))
    obtain ⟨ξ₁, hξ₁⟩ := mem_iUnion.mp hαC
    obtain ⟨ξ₂, hξ₂⟩ := mem_iUnion.mp hβC
    let ξ := max ξ₁ ξ₂
    have hαξ : α ∈ C ξ := ((hInv ξ).2.2.2.2.1 ξ₁ (le_max_left _ _)).1 hξ₁
    have hβξ : β ∈ C ξ := ((hInv ξ).2.2.2.2.1 ξ₂ (le_max_right _ _)).1 hξ₂
    have hfa : f ξ α = d := (hy_eq ξ α hαξ).symm.trans hα
    have hfb : f ξ β = d := (hy_eq ξ β hβξ).symm.trans hβ
    exact (hInv ξ).2.2.2.1 α hαξ β hβξ (hfa.trans hfb.symm)
  -- Pick a countable neighborhood `basicNbhd y F ⊆ V`.
  obtain ⟨F, hF_count, hF_sub⟩ := hV y (hA1V hy_A1)
  -- Bound the birth stages of `F ∩ Call` by some `ξ* : OmegaOne`.
  let stageOf : ↥(F ∩ Call) → OmegaOne := fun x ↦ Classical.choose (mem_iUnion.mp x.property.2)
  have hFC_count : Countable ↥(F ∩ Call) := (hF_count.mono inter_subset_left).to_subtype
  have hrange_count : (range stageOf).Countable := countable_range stageOf
  obtain ⟨ξstar, hξstar⟩ := OmegaOne.bddAbove_of_countable hrange_count
  have hFC_sub : F ∩ Call ⊆ C ξstar := by
    intro α ⟨hαF, hαC⟩
    have hle : stageOf ⟨α, hαF, hαC⟩ ≤ ξstar := hξstar (mem_range_self _)
    have hmem : α ∈ C (stageOf ⟨α, hαF, hαC⟩) := Classical.choose_spec (mem_iUnion.mp hαC)
    exact ((hInv ξstar).2.2.2.2.1 _ hle).1 hmem
  -- Construct `g ∈ U ∩ V`.
  let g : G := fun α ↦ if α ∈ E ξstar then f ξstar α else y α
  have hgU : g ∈ U := (hInv ξstar).2.2.2.2.2.2 fun α hα ↦ by simp only [hα, ↓reduceIte, g]
  have hgV : g ∈ V := by
    apply hF_sub
    intro α hαF
    by_cases hαE : α ∈ E ξstar
    · have hαCall : α ∈ Call := mem_iUnion.mpr ⟨Order.succ ξstar, hE_sub_succ ξstar hαE⟩
      have hαC : α ∈ C ξstar := hFC_sub ⟨hαF, hαCall⟩
      simp only [g, hαE, ↓reduceIte]
      exact (hy_eq ξstar α hαC).symm
    · simp only [g, hαE, ↓reduceIte]
  exact Set.disjoint_left.mp hUV hgU hgV

/-- Disproof of `QagtPartQ3.ArhangelskiiBuzyakovaGroupOntoCompactIsParacompact` (TBE-OP-0884):
the countable-box Boolean group `G = (Set (ℕ → ℤˣ)) → (ℕ → ℤˣ)` is a Hausdorff topological group
condensing onto a compact Hausdorff group via `id`, yet is not normal and hence not paracompact. -/
theorem disproved : ¬ QagtPartQ3.ArhangelskiiBuzyakovaGroupOntoCompactIsParacompact := by
  intro h
  have hpara : @ParacompactSpace G countableBoxTop :=
    @h G _ countableBoxTop isTopologicalGroup_countableBox t2Space_countableBox
      exists_compact_condensation
  let _ : TopologicalSpace G := countableBoxTop
  have _ : T2Space G := t2Space_countableBox
  have _ : ParacompactSpace G := hpara
  exact not_normal_countableBox inferInstance

end TopologyByExample.OpenProblems.Solutions.TbeOp0884

end
end _Consolidated_010

-- Source: TbeOp1083.lean
section _Consolidated_011

/-!
# Functionally countable dense subspaces of pointwise function spaces

For a separable compact Hausdorff space K, a dense functionally countable subspace of
Cₚ(K) would be countable, since evaluations on a dense sequence separate its points.
These countably many functions would also separate the points of K and metrize it.
The double-arrow space therefore answers Problems 21 and 22 in Tkachuk's
*Cₚ-theory in 2022* negatively. This witness also follows from Tkachuk's later
characterization of zero-dimensional countably compact spaces with this property
(Journal of Mathematical Analysis and Applications 533 (2024), Theorem 3.21).

This file was written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1083

open Set Function TopologicalSpace Topology QagtPartQ3

/-- A countable family of real functions separating points of a functionally countable
space forces that space to be countable. Use cuts outside all the coordinate ranges,
so their characteristic functions are continuous. -/
private theorem countable_of_separating {Y : Type} [TopologicalSpace Y]
    (hY : IsFunctionallyCountable Y) (F : ℕ → C(Y, ℝ))
    (hF : ∀ x y, (∀ n, F n x = F n y) → x = y) : Countable Y := by
  classical
  let S := ⋃ n, range (F n)
  have hS : S.Countable := countable_iUnion fun n => hY (F n)
  obtain ⟨T, hTS, hTc, hT⟩ := (hS.dense_compl (𝕜 := ℝ)).exists_countable_dense_subset
  have : Countable T := hTc.to_subtype
  have : Nonempty T := hT.nonempty.to_subtype
  obtain ⟨e, he⟩ := exists_surjective_nat (ℕ × T)
  let U (n : ℕ) (t : T) : Set Y := {y | F n y < t.val}
  have hU (n : ℕ) (t : T) : IsClopen (U n t) := by
    have hne (y : Y) : F n y ≠ t.val := fun h =>
      hTS t.property (mem_iUnion.mpr ⟨n, y, h⟩)
    refine ⟨?_, isOpen_lt (F n).continuous continuous_const⟩
    have heq : U n t = {y | F n y ≤ t.val} :=
      Set.ext fun y => lt_iff_le_and_ne.trans (and_iff_left (hne y))
    rw [heq]
    exact isClosed_le (F n).continuous continuous_const
  let c (y : Y) (k : ℕ) := (U (e k).1 (e k).2).boolIndicator y
  have hc : Continuous c := continuous_pi fun k =>
    (continuous_boolIndicator_iff_isClopen _).2 (hU _ _)
  have hi : Injective c := by
    intro x y hxy
    apply hF
    intro n
    have same (t : T) : x ∈ U n t ↔ y ∈ U n t := by
      obtain ⟨k, hk⟩ := he (n, t)
      have hk' := congrFun hxy k
      simp only [c, hk] at hk'
      rw [(U n t).mem_iff_boolIndicator x, (U n t).mem_iff_boolIndicator y, hk']
    have hle (a b : Y) (hab : ∀ t : T, a ∈ U n t ↔ b ∈ U n t) : F n a ≤ F n b := by
      by_contra! h
      obtain ⟨t, ht, ⟨htb, hta⟩⟩ := hT.exists_mem_open isOpen_Ioo (nonempty_Ioo.mpr h)
      exact hta.not_gt ((hab ⟨t, ht⟩).2 htb)
    exact le_antisymm (hle x y same) (hle y x fun t => (same t).symm)
  let f : C(Y, ℝ) := ⟨fun y => (cantorSetHomeomorphNatToBool.symm (c y)).val,
    continuous_subtypeVal.comp (cantorSetHomeomorphNatToBool.symm.continuous.comp hc)⟩
  have hf : Injective f :=
    Subtype.val_injective.comp (cantorSetHomeomorphNatToBool.symm.injective.comp hi)
  have : Countable (range f) := (hY f).to_subtype
  exact hf.codRestrict (fun x => mem_range_self x) |>.countable

/-- For compact separable Hausdorff K, density of a functionally countable subspace in
Cₚ(K) implies metrizability of K. -/
theorem metrizable_of_dense_functionallyCountable {K : Type} [TopologicalSpace K]
    [Nonempty K] [CompactSpace K] [T2Space K] [SeparableSpace K]
    {D : Set (CpSpace K)} (hd : Dense D) (hfc : IsFunctionallyCountable D) :
    MetrizableSpace K := by
  obtain ⟨a, ha⟩ := TopologicalSpace.exists_dense_seq K
  let ev (x : K) : C(CpSpace K, ℝ) :=
    ⟨fun f => f.val x, (continuous_apply x).comp continuous_subtypeVal⟩
  let F (n : ℕ) : C(D, ℝ) := (ev (a n)).comp ⟨_, continuous_subtypeVal⟩
  have : Countable D := countable_of_separating hfc F fun f g h =>
    Subtype.ext (Subtype.ext (ha.equalizer f.val.property g.val.property (funext h)))
  let j (x : K) (f : D) := f.val.val x
  have hj : Continuous j := continuous_pi fun f => f.val.property
  have hij : Injective j := by
    intro x y h
    by_contra hne
    obtain ⟨f, hcont, hf⟩ := separatesPoints_continuous_of_t35Space hne
    have hclosed := isClosed_eq (ev x).continuous (ev y).continuous
    have hall := hclosed.closure_subset_iff.mpr
      (show D ⊆ {g | ev x g = ev y g} from fun g hg => congrFun h ⟨g, hg⟩)
      (hd (⟨f, hcont⟩ : CpSpace K))
    exact hf hall
  exact (hj.isClosedEmbedding hij).isEmbedding.metrizableSpace

/-- The compact double-arrow space refutes the claim for general Tychonoff domains. -/
theorem disproved : ¬ TkachukCpHasDenseFuncCountableSubspace := by
  intro h
  obtain ⟨D, hd, hfc⟩ := h DoubleArrow inferInstance
  exact DoubleArrow.not_metrizableSpace (metrizable_of_dense_functionallyCountable hd hfc)

/-- The same double-arrow witness refutes the compact Hausdorff claim. -/
theorem compact_disproved : ¬ TkachukCpCompactHasDenseFuncCountableSubspace := by
  intro h
  obtain ⟨D, hd, hfc⟩ := h DoubleArrow inferInstance inferInstance
  exact DoubleArrow.not_metrizableSpace (metrizable_of_dense_functionallyCountable hd hfc)

end TopologyByExample.OpenProblems.Solutions.TbeOp1083

end
end _Consolidated_011

-- Source: TbeOp1086.lean
section _Consolidated_012

/-!
# TBE-OP-1086: no Fréchet–Urysohn `C_p(X)` is discretely `g`-selective

We disprove `QagtPartQ3.TkachukFrechetCpDiscretelyGSelective`: there is no nonempty Tychonoff
space `X` such that `C_p(X)` is Fréchet–Urysohn and the point-picking player has a winning
strategy in the discrete selection game `CD(C_p(X))` (in each round the other player names a
nonempty open set and the picker chooses a point of it; the picker wins if the chosen points form
a closed discrete set). The question is V. V. Tkachuk's, recorded in his survey *`C_p`-theory in
2022*, Questions and Answers in General Topology 41 (2023), Problem 47.

*Sources.* The QAGT survey was read after this file was first written: its Problem 47 and its
definition of the game `CD(X)` agree with the formalized reading. That reading (the picker, with
perfect information, wins
`CD(C_p(X))`; the other player may name any nonempty open set; the picked set must be closed and
discrete) agrees with the description of the game `CD(X)` by S. Clontz and J. Holshouser,
*Limited information strategies and discrete selectivity*, Topology Appl. (2019) (read in the
preprint arXiv:1806.06001), and with a quotation of Tkachuk's question in the abstract of a
conference talk by L. Chiozini (seen only as a search-engine excerpt). Chiozini's paper
*On the connection between games on a space and on its `C_p`-space*, Acta Math. Hungar. 177
(2025) 326–338, addresses the question; it was not read.

The negative answer can also be obtained by combining published results, although no source
that was read states it: if `C_p(X)` is Fréchet–Urysohn then `X` is a `γ`-space, and `γ`-spaces
satisfy the selection principle `S₁(Ω, Γ)`, hence `S₁(Ω, Ω)` (J. Gerlits and Zs. Nagy, Topology
Appl. 14 (1982); not read), while by Clontz–Holshouser (preprint, Theorem 23, read) the picker
has a winning strategy in `CD(C_p(X))` exactly when `X` fails `S₁(Ω, Ω)`. The proof below does
not follow that route: it is a direct argument by the agents, using only the Fréchet–Urysohn
property of `C_p(X)` at the zero function. It has not been checked by a human and is not claimed
as new.

*Proof sketch.* Let `σ` be a strategy for the picker. The other player always plays a punctured
open neighbourhood `V \ {0}` of the zero function, so the picks are never `0`.
1. For every finite history the responses to all such moves have `0` in their closure, so the
   Fréchet–Urysohn property gives countably many moves whose responses tend to `0`.
2. This gives a countably branching tree of plays, indexed by lists of naturals. A diagonal
   lemma (`exists_diag`, again from the Fréchet–Urysohn property, applied to the functions
   `∑_{i ≤ j} |h i k| + 1 / (j + 1)`) chooses one child at every node so that the chosen
   responses tend to `0` along the cofinite filter of nodes.
3. Following these choices from the root gives a play whose picks tend to `0` and are never `0`,
   so their set is not closed.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1086

open TopologyByExample.OpenProblems

variable {X : Type} [TopologicalSpace X]

/-- The zero function as a point of `C_p(X)`. -/
def zeroCp : CpSpace X := ⟨fun _ => 0, continuous_const⟩

/-- The constant function with value `c`, as a point of `C_p(X)`. -/
def constCp (c : ℝ) : CpSpace X := ⟨fun _ => c, continuous_const⟩

/-- Convergence in `C_p(X)` is pointwise convergence. -/
theorem tendsto_cp_iff {α : Type*} {l : Filter α} {u : α → CpSpace X} {f : CpSpace X} :
    Tendsto u l (𝓝 f) ↔ ∀ x, Tendsto (fun a => (u a).val x) l (𝓝 (f.val x)) := by
  have hi : IsInducing (Subtype.val : {g : X → ℝ // Continuous g} → X → ℝ) :=
    IsEmbedding.subtypeVal.isInducing
  exact (hi.tendsto_nhds_iff (f := u) (y := f)).trans tendsto_pi_nhds

instance instT2SpaceCpSpace : T2Space (CpSpace X) :=
  inferInstanceAs (T2Space {f : X → ℝ // Continuous f})

/-- Small nonzero constants tend to the zero function. -/
theorem tendsto_constCp :
    Tendsto (fun n : ℕ => constCp (X := X) (1 / ((n : ℝ) + 1))) atTop (𝓝 zeroCp) :=
  tendsto_cp_iff.2 fun _ => tendsto_one_div_add_atTop_nhds_zero_nat

/-- On a nonempty space, the constant `1 / (n + 1)` is not the zero function. -/
theorem constCp_ne_zeroCp [Nonempty X] (n : ℕ) :
    constCp (X := X) (1 / ((n : ℝ) + 1)) ≠ zeroCp := by
  intro h
  have := congrArg (fun f : CpSpace X => f.val (Classical.arbitrary X)) h
  simp only [constCp, zeroCp] at this
  have hpos : (0 : ℝ) < 1 / ((n : ℝ) + 1) := by positivity
  linarith

/-- **Diagonal lemma.** If `C_p(X)` is Fréchet–Urysohn and each sequence `h j` tends to the zero
function, then one term `h j (κ j)` can be chosen from each so that the chosen terms tend to
zero. -/
theorem exists_diag [Nonempty X] [FrechetUrysohnSpace (CpSpace X)]
    (h : ℕ → ℕ → CpSpace X) (hh : ∀ j, Tendsto (h j) atTop (𝓝 zeroCp)) :
    ∃ κ : ℕ → ℕ, Tendsto (fun j => h j (κ j)) atTop (𝓝 zeroCp) := by
  classical
  have hh' : ∀ j x, Tendsto (fun k => (h j k).val x) atTop (𝓝 0) := fun j x =>
    tendsto_cp_iff.1 (hh j) x
  let c : ℕ → ℕ → CpSpace X := fun j k =>
    ⟨fun x => (∑ i ∈ Finset.range (j + 1), |(h i k).val x|) + 1 / ((j : ℝ) + 1),
      (continuous_finsetSum _ fun i _ => (h i k).property.abs).add continuous_const⟩
  let C : Set (CpSpace X) := {g | ∃ j k, c j k = g}
  have hcl : ∀ j : ℕ, constCp (1 / ((j : ℝ) + 1)) ∈ closure C := by
    intro j
    refine mem_closure_of_tendsto (f := c j) (b := atTop) ?_
      (Eventually.of_forall fun k => ⟨j, k, rfl⟩)
    refine tendsto_cp_iff.2 fun x => ?_
    have hs : Tendsto (fun k => ∑ i ∈ Finset.range (j + 1), |(h i k).val x|) atTop (𝓝 0) := by
      have := tendsto_finsetSum (Finset.range (j + 1))
        (fun i _ => (hh' i x).abs)
      simpa using this
    simpa [c, constCp] using hs.add_const (1 / ((j : ℝ) + 1))
  have h0 : zeroCp ∈ closure C := by
    have := mem_closure_of_tendsto (tendsto_constCp (X := X))
      (Eventually.of_forall fun j => hcl j)
    rwa [closure_closure] at this
  obtain ⟨u, huC, hu⟩ := mem_closure_iff_seq_limit.1 h0
  choose jj kk hjk using huC
  have hux : ∀ x, Tendsto (fun n => (u n).val x) atTop (𝓝 0) := fun x => tendsto_cp_iff.1 hu x
  -- the lower bound `1 / (jj n + 1)` forces `jj n → ∞`
  obtain ⟨x₀⟩ := ‹Nonempty X›
  have hle : ∀ n, 1 / ((jj n : ℝ) + 1) ≤ (u n).val x₀ := by
    intro n
    rw [← hjk n]
    simp only [c]
    have : 0 ≤ ∑ i ∈ Finset.range (jj n + 1), |(h i (kk n)).val x₀| :=
      Finset.sum_nonneg fun i _ => abs_nonneg _
    linarith
  have hj : Tendsto (fun n => 1 / ((jj n : ℝ) + 1)) atTop (𝓝 0) :=
    squeeze_zero (fun n => by positivity) hle (hux x₀)
  have hjev : ∀ i : ℕ, ∃ n, i ≤ n ∧ i ≤ jj n := by
    intro i
    have hpos : (0 : ℝ) < 1 / ((i : ℝ) + 1) := by positivity
    obtain ⟨N, hN⟩ := eventually_atTop.1 (hj.eventually (gt_mem_nhds hpos))
    refine ⟨max N i, le_max_right _ _, ?_⟩
    have := hN (max N i) (le_max_left _ _)
    by_contra hlt
    have hlt' : ((jj (max N i) : ℕ) : ℝ) ≤ (i : ℝ) := by exact_mod_cast (not_le.1 hlt).le
    have : (jj (max N i) : ℝ) + 1 ≤ (i : ℝ) + 1 := by linarith
    have h1 : 1 / ((i : ℝ) + 1) ≤ 1 / ((jj (max N i) : ℝ) + 1) :=
      one_div_le_one_div_of_le (by positivity) this
    linarith
  choose nn hnn using hjev
  refine ⟨fun i => kk (nn i), tendsto_cp_iff.2 fun x => ?_⟩
  have hnn' : Tendsto nn atTop atTop := tendsto_atTop_mono (fun i => (hnn i).1) tendsto_id
  have hbound : ∀ i, ‖(h i (kk (nn i))).val x‖ ≤ (u (nn i)).val x := by
    intro i
    rw [← hjk (nn i), Real.norm_eq_abs]
    simp only [c]
    have hmem : i ∈ Finset.range (jj (nn i) + 1) := Finset.mem_range.2 (by have := (hnn i).2; omega)
    have := Finset.single_le_sum (f := fun i' => |(h i' (kk (nn i))).val x|)
      (fun i' _ => abs_nonneg _) hmem
    have : (0 : ℝ) ≤ 1 / ((jj (nn i) : ℝ) + 1) := by positivity
    linarith
  exact squeeze_zero_norm hbound ((hux x).comp hnn')

/-- The diagonal lemma over the countable index type `List ℕ`, along the cofinite filter. -/
theorem exists_diag_list [Nonempty X] [FrechetUrysohnSpace (CpSpace X)]
    (h : List ℕ → ℕ → CpSpace X) (hh : ∀ t, Tendsto (h t) atTop (𝓝 zeroCp)) :
    ∃ κ : List ℕ → ℕ, Tendsto (fun t => h t (κ t)) cofinite (𝓝 zeroCp) := by
  let e : List ℕ ≃ ℕ := Denumerable.eqv (List ℕ)
  obtain ⟨κ, hκ⟩ := exists_diag (fun j k => h (e.symm j) k) fun j => hh _
  refine ⟨fun t => κ (e t), ?_⟩
  have he : Tendsto e cofinite atTop := by
    rw [← Nat.cofinite_eq_atTop]; exact e.injective.tendsto_cofinite
  have := hκ.comp he
  refine this.congr fun t => ?_
  simp only [comp_apply, Equiv.symm_apply_apply]

/-- The moves of a tree of plays: `movesOf Ch d t` is the sequence of moves along the node `t`
(the most recent choice is the head of `t`); after the first `t.length` entries it is junk. -/
def movesOf {α : Type*} (Ch : ℕ → (ℕ → α) → ℕ → α) (d : α) : List ℕ → ℕ → α
  | [] => fun _ => d
  | k :: t => fun j => if j < t.length then movesOf Ch d t j else Ch t.length (movesOf Ch d t) k

/-- The branch chosen by `κ`, as a sequence of nodes. -/
def path (κ : List ℕ → ℕ) : ℕ → List ℕ
  | 0 => []
  | n + 1 => κ (path κ n) :: path κ n

/-- The `n`-th node of the branch has length `n`. -/
theorem length_path (κ : List ℕ → ℕ) (n : ℕ) : (path κ n).length = n := by
  induction n with
  | zero => rfl
  | succ n ih => simp [path, ih]

/-- Along the branch, the `j`-th move at any later node is the one made at node `j + 1`. -/
theorem movesOf_path {α : Type*} (Ch : ℕ → (ℕ → α) → ℕ → α) (d : α) (κ : List ℕ → ℕ) :
    ∀ N j, j < N → movesOf Ch d (path κ N) j = movesOf Ch d (path κ (j + 1)) j := by
  intro N
  induction N with
  | zero => intro j hj; omega
  | succ N ih =>
    intro j hj
    rcases Nat.lt_succ_iff_lt_or_eq.1 hj with hj | rfl
    · rw [← ih j hj]
      simp only [path, movesOf, length_path, hj, ↓reduceIte]
    · rfl

/-- The open sets played: punctured open neighbourhoods of the zero function. -/
abbrev NbhdZero (X : Type) [TopologicalSpace X] :=
  {V : Set (CpSpace X) // IsOpen V ∧ zeroCp ∈ V}

/-- The punctured neighbourhood `V \ {0}`, a nonempty open set when `X` is nonempty. -/
def punct [Nonempty X] (V : NbhdZero X) : {U : Set (CpSpace X) // IsOpen U ∧ U.Nonempty} :=
  ⟨V.val \ {zeroCp}, V.property.1.sdiff isClosed_singleton, by
    obtain ⟨n, hn⟩ :=
      ((tendsto_constCp (X := X)).eventually (V.property.1.mem_nhds V.property.2)).exists
    exact ⟨_, hn, constCp_ne_zeroCp n⟩⟩

/-- **Main theorem.** If `X` is nonempty and `C_p(X)` is Fréchet–Urysohn, then `C_p(X)` is not
discretely `g`-selective. -/
theorem not_isDiscretelyGSelective [Nonempty X] [FrechetUrysohnSpace (CpSpace X)] :
    ¬ QagtPartQ3.IsDiscretelyGSelective (CpSpace X) := by
  classical
  rintro ⟨σ, hσ, hwin⟩
  -- the response to the history `F 0, …, F n`
  have congrσ : ∀ (F : ℕ → {U : Set (CpSpace X) // IsOpen U ∧ U.Nonempty}) {m n : ℕ},
      m = n → σ m (fun j => F j) = σ n (fun j => F j) := by
    intro F m n h; subst h; rfl
  -- step 1: at each node, moves whose responses tend to zero
  have hnode : ∀ (n : ℕ) (ms : ℕ → NbhdZero X), ∃ Vs : ℕ → NbhdZero X,
      Tendsto (fun k => σ n (fun j => punct (if (j : ℕ) < n then ms j else Vs k))) atTop
        (𝓝 zeroCp) := by
    intro n ms
    let r : NbhdZero X → CpSpace X :=
      fun V => σ n (fun j => punct (if (j : ℕ) < n then ms j else V))
    have hr : zeroCp ∈ closure (range r) := by
      rw [mem_closure_iff]
      intro o ho hz
      refine ⟨r ⟨o, ho, hz⟩, ?_, mem_range_self _⟩
      have := hσ n (fun j => punct (if (j : ℕ) < n then ms j else ⟨o, ho, hz⟩))
      simp only [Fin.val_last, lt_irrefl, ↓reduceIte, punct] at this
      exact this.1
    obtain ⟨u, hu, hlim⟩ := mem_closure_iff_seq_limit.1 hr
    choose Vs hVs using hu
    have hu' : u = fun k => r (Vs k) := funext fun k => (hVs k).symm
    exact ⟨Vs, hu' ▸ hlim⟩
  choose Ch hCh using hnode
  let d : NbhdZero X := ⟨univ, isOpen_univ, mem_univ _⟩
  let M := movesOf Ch d
  -- the response at node `t` to its `k`-th child
  let g : List ℕ → ℕ → CpSpace X := fun t k => σ t.length (fun j => punct (M (k :: t) j))
  have hg : ∀ t, Tendsto (g t) atTop (𝓝 zeroCp) := fun t => hCh t.length (M t)
  have hg0 : ∀ t k, g t k ≠ zeroCp := by
    intro t k hk
    have := hσ t.length (fun j => punct (M (k :: t) j))
    simp only [punct] at this
    exact this.2 hk
  -- step 2: the diagonal choice
  obtain ⟨κ, hκ⟩ := exists_diag_list g hg
  -- step 3: the branch
  let U : ℕ → {U : Set (CpSpace X) // IsOpen U ∧ U.Nonempty} :=
    fun j => punct (M (path κ (j + 1)) j)
  have hpick : ∀ n, σ n (fun i => U i.val) = g (path κ n) (κ (path κ n)) := by
    intro n
    have h1 : (fun i : Fin (n + 1) => U i.val) =
        fun i : Fin (n + 1) => punct (M (path κ (n + 1)) i) := by
      funext i
      exact congrArg punct (movesOf_path Ch d κ (n + 1) i i.isLt).symm
    rw [h1]
    exact congrσ (fun j => punct (M (path κ (n + 1)) j)) (length_path κ n).symm
  have hinj : Injective (path κ) := by
    intro a b hab
    simpa only [length_path] using congrArg List.length hab
  have hlim : Tendsto (fun n => σ n (fun i => U i.val)) atTop (𝓝 zeroCp) := by
    simp only [hpick]
    have := hκ.comp (hinj.tendsto_cofinite)
    rwa [Nat.cofinite_eq_atTop] at this
  obtain ⟨hclosed, -⟩ := hwin U
  have hmem : zeroCp ∈ range (fun n => σ n (fun i => U i.val)) :=
    hclosed.closure_subset
      (mem_closure_of_tendsto hlim (Eventually.of_forall fun n => mem_range_self n))
  obtain ⟨n, hn⟩ := hmem
  exact hg0 _ _ ((hpick n).symm.trans hn)

/-- **TBE-OP-1086** (negative answer): there is no nonempty Tychonoff space `X` such that `C_p(X)`
is Fréchet–Urysohn and discretely `g`-selective. -/
theorem disproved : ¬ QagtPartQ3.TkachukFrechetCpDiscretelyGSelective := by
  rintro ⟨X, _, hne, -, hFU, hsel⟩
  exact @not_isDiscretelyGSelective X _ hne hFU hsel

end TopologyByExample.OpenProblems.Solutions.TbeOp1086

end
end _Consolidated_012

-- Source: TbeOp3159.lean
section _Consolidated_013

/-!
# Resolution of TBE-OP-3159

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

open Cardinal TopologicalSpace Set Function
open TopologyByExample.OpenProblems.QagtPartQ3
open TopologyByExample.OpenProblems

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3159

/-- Verified resolution of TBE-OP-3159. -/
public theorem proved : TkachukFirstCountableLindelofExpOmegaCofinalCountableIWeight := by
  intro X _ hT hFC hL hExp
  -- Step 1: |X| ≤ 𝔠 (Arhangel'skii).
  have hcard : #X ≤ 𝔠 := by
    have hχ : TopologyByExample.Cardinals.character X ≤ ℵ₀ :=
      ((TopologyByExample.Cardinals.character_eq_aleph0_iff).2 hFC).le
    have hLd : TopologyByExample.Cardinals.lindelofDegree X ≤ ℵ₀ :=
      ((TopologyByExample.Cardinals.lindelofDegree_eq_aleph0_iff).2 hL).le
    exact (TopologyByExample.Cardinals.card_le_continuum_iff).1
      (open TopologyByExample.Cardinals in
        card_le_continuum_of_character_le_aleph0_of_lindelofDegree_le_aleph0
        hχ hLd)
  -- Step 2: separating functions.
  have hsep : ∀ p : {p : X × X // p.1 ≠ p.2}, ∃ f : CpSpace X, f.val p.val.1 ≠ f.val p.val.2 := by
    rintro ⟨⟨x, y⟩, hxy⟩
    obtain ⟨f, hf, hfx, hfy⟩ :=
      CompletelyRegularSpace.completely_regular x {y} isClosed_singleton
        (by simpa only [mem_singleton_iff, ne_eq] using hxy)
    refine ⟨⟨fun t => ((f t : unitInterval) : ℝ), continuous_subtypeVal.comp hf⟩, ?_⟩
    simp only
    have : f y = 1 := hfy (mem_singleton y)
    rw [hfx, this]
    norm_num
  choose g hg using hsep
  have hB : #(range g) ≤ 𝔠 := by
    calc #(range g) ≤ #{p : X × X // p.1 ≠ p.2} := Cardinal.mk_range_le
      _ ≤ #(X × X) := Cardinal.mk_subtype_le _
      _ = #X * #X := by simp only [mk_prod, lift_eq_id, id_eq]
      _ ≤ 𝔠 * 𝔠 := mul_le_mul' hcard hcard
      _ = 𝔠 := Cardinal.continuum_mul_self
  obtain ⟨A, hA, hBA⟩ := hExp (range g) hB
  -- Step 3: A separates points.
  have hAsep : ∀ x y : X, x ≠ y → ∃ a ∈ A, a.val x ≠ a.val y := by
    intro x y hxy
    by_contra hcon
    push Not at hcon
    let S : Set (CpSpace X) := {h | h.val x = h.val y}
    have hval : Continuous (fun h : CpSpace X => (h.val : X → ℝ)) :=
      (continuous_subtypeVal : Continuous (Subtype.val : {f : X → ℝ // Continuous f} → X → ℝ))
    have hS : IsClosed S :=
      isClosed_eq ((continuous_apply x).comp hval) ((continuous_apply y).comp hval)
    have hAS : A ⊆ S := fun a ha => hcon a ha
    have hmem : g ⟨(x, y), hxy⟩ ∈ closure A := hBA (mem_range_self _)
    exact hg ⟨(x, y), hxy⟩ (closure_minimal hAS hS hmem)
  -- Step 4: evaluation map.
  have : Countable A := hA.to_subtype
  let e : X → (A → ℝ) := fun x a => a.val.val x
  have he : Continuous e := continuous_pi fun a => a.val.property
  have heinj : Injective e := by
    intro x y hxy
    by_contra hne
    obtain ⟨a, ha, hne'⟩ := hAsep x y hne
    exact hne' (congrFun hxy ⟨a, ha⟩)
  refine ⟨range e, inferInstance, rangeFactorization e, inferInstance, inferInstance,
    he.rangeFactorization, ⟨?_, rangeFactorization_surjective⟩⟩
  intro x y hxy
  exact heinj (congrArg Subtype.val hxy)

end TopologyByExample.OpenProblems.Solutions.TbeOp3159

end _Consolidated_013

-- Source: TbeOp3160/Banakh.lean
section _Consolidated_014

/-!
# The Banakh property of `C_p(X)` for first-countable pseudocompact non-scattered `X`

A space `Y` has the *Banakh property* if there are closed nowhere dense sets `F 0, F 1, …` in `Y`
such that every compact subset of `Y` lies in some `F n`. We prove that if `X` is a Tychonoff,
first-countable, pseudocompact space that is not scattered, then `C_p(X)` (pointwise topology)
has the Banakh property. This answers a question of Tkachuk; the result is Corollary 3.5 of
M. Krupski, K. Kucharski and W. Marciszewski, *Characterizing function spaces which have the
property (B) of Banakh*, Rev. R. Acad. Cienc. Exactas Fís. Nat. Ser. A Mat. RACSAM 119 (2025),
Art. 75 (we read the arXiv preprint version, arXiv:2407.18618v1, whose numbering we use; the
journal version was not consulted).

Their proof combines two results. First, their Proposition 3.1: if `C_p(X)` fails the Banakh
property, then every disjoint sequence of finite sets `S n` in `X` has a subsequence covered by a
point-finite sequence of open sets (the property `(κ)`); the proof uses the open dense sets
`U k = { f | ∃ n, f > k on S n }` and a compact set meeting all of them. Second, they cite
V. V. Tkachuk, *A note on κ-Fréchet–Urysohn property in function spaces*, Bull. Belg. Math. Soc.
Simon Stevin 28 (2021), 123–132, Theorem 3.19, for the fact that a first-countable pseudocompact
space with `(κ)` is scattered. We have not read Tkachuk's paper.

We do not formalize `(κ)` or Tkachuk's theorem. We build one specific sequence of disjoint finite
sets inside a nonempty preperfect set and use the sets `U k` of Proposition 3.1 for it, following
Krupski, Kucharski and Marciszewski. The contradiction for a compact set meeting every `U k` is
then obtained directly from first countability and pseudocompactness (a decreasing sequence of
nonempty open sets, each containing the closure of the next, has a common point of all the
closures), using the boundedness of evaluations on the compact set rather than point-finiteness.
This second part replaces the appeal to Tkachuk's Theorem 3.19 and is our own reconstruction,
not a published argument.

## Main statements

* `exists_mem_forall_closure`: the nested-closures property of pseudocompact spaces.
* `hasBanakhProp_cpSpace`: the main theorem.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3160

variable {X : Type*} [TopologicalSpace X]

/-! ### Preliminaries -/

/-- Evaluation at a point is continuous on `C_p(X)`. -/
theorem continuous_eval (x : X) : Continuous fun f : CpSpace X => f.val x :=
  (continuous_apply x).comp continuous_subtypeVal

/-- A neighbourhood of `g` in `C_p(X)` contains a basic neighbourhood determined by finitely many
points. -/
theorem exists_finite_of_mem_nhds {g : CpSpace X} {O : Set (CpSpace X)} (hO : O ∈ 𝓝 g) :
    ∃ I : Set X, I.Finite ∧ ∃ t : X → Set ℝ, (∀ y, t y ∈ 𝓝 (g.val y)) ∧
      ∀ g' : CpSpace X, (∀ y ∈ I, g'.val y ∈ t y) → g' ∈ O := by
  obtain ⟨u, hu, hsub⟩ := (mem_nhds_induced (fun g : CpSpace X => g.val) g O).1 hO
  rw [nhds_pi, Filter.mem_pi] at hu
  obtain ⟨I, hI, t, ht, hIt⟩ := hu
  exact ⟨I, hI, t, ht, fun g' hg' => hsub (hIt hg')⟩

/-- In a `T₁` space, a neighbourhood of a point of a preperfect set `P` contains a point of `P`
outside any given finite set. -/
theorem exists_fresh [T1Space X] {P : Set X} (hP : Preperfect P) {x : X} (hx : x ∈ P)
    {V : Set X} (hV : V ∈ 𝓝 x) (E : Finset X) : ∃ y ∈ P, y ∈ V ∧ y ∉ E := by
  have hE : ((E : Set X) \ {x})ᶜ ∈ 𝓝 x :=
    (E.finite_toSet.sdiff (t := {x})).isClosed.isOpen_compl.mem_nhds (by simp)
  obtain ⟨y, ⟨⟨hyV, hyE⟩, hyP⟩, hyx⟩ := accPt_iff_nhds.mp (hP x hx) _ (inter_mem hV hE)
  exact ⟨y, hyP, hyV, fun h => hyE ⟨h, hyx⟩⟩

/-- In a completely regular `T₁` space, given a finite set `I` and a finite set `S` disjoint from
it, there is a nonnegative continuous function vanishing on `I` and at least `1` on `S`. -/
theorem exists_bump [CompletelyRegularSpace X] [T1Space X] {I : Set X} (hI : I.Finite)
    (S : Finset X) (hS : ∀ y ∈ S, y ∉ I) :
    ∃ ψ : X → ℝ, Continuous ψ ∧ (∀ x, 0 ≤ ψ x) ∧ (∀ x ∈ I, ψ x = 0) ∧ ∀ y ∈ S, 1 ≤ ψ y := by
  have h1 : ∀ y : X, ∃ φ : X → ℝ, Continuous φ ∧ (∀ x, 0 ≤ φ x) ∧ (∀ x ∈ I, φ x = 0) ∧
      (y ∉ I → φ y = 1) := by
    intro y
    by_cases hy : y ∈ I
    · exact ⟨0, continuous_const, fun _ => le_rfl, fun _ _ => rfl, fun h => (h hy).elim⟩
    obtain ⟨g, hg, hgy, hg1⟩ :=
      CompletelyRegularSpace.completely_regular_isOpen y Iᶜ hI.isClosed.isOpen_compl hy
    refine ⟨fun x => 1 - (g x : ℝ), continuous_const.sub (continuous_subtypeVal.comp hg),
      fun x => sub_nonneg.2 (g x).property.2, fun x hx => ?_, fun _ => by simp [hgy]⟩
    simp [hg1 (show x ∈ Iᶜᶜ by simpa using hx)]
  choose φ hφc hφ0 hφI hφy using h1
  refine ⟨fun x => ∑ y ∈ S, φ y x, continuous_finsetSum _ fun y _ => hφc y,
    fun x => Finset.sum_nonneg fun y _ => hφ0 y x,
    fun x hx => Finset.sum_eq_zero fun y _ => hφI y x hx, fun y hy => ?_⟩
  have := Finset.single_le_sum (f := fun z => φ z y) (fun z _ => hφ0 z y) hy
  simp only [hφy y (hS y hy)] at this
  exact this

/-- In a completely regular pseudocompact space, a sequence of nonempty open sets, each
containing the closure of the next, has a point common to all their closures. -/
theorem exists_mem_forall_closure [CompletelyRegularSpace X] [PseudocompactSpace X]
    (V : ℕ → Set X) (ho : ∀ i, IsOpen (V i)) (hne : ∀ i, (V i).Nonempty)
    (hsub : ∀ i, closure (V (i + 1)) ⊆ V i) : ∃ x, ∀ i, x ∈ closure (V i) := by
  by_contra h
  push Not at h
  have hanti : Antitone V := antitone_nat_of_succ_le fun i => subset_closure.trans (hsub i)
  have hlf : LocallyFinite V := by
    intro x
    obtain ⟨i₀, hi₀⟩ := h x
    refine ⟨(closure (V i₀))ᶜ, isClosed_closure.isOpen_compl.mem_nhds hi₀,
      (Set.finite_Iio i₀).subset ?_⟩
    rintro i ⟨z, hzV, hzN⟩
    by_contra hi
    exact hzN (subset_closure (hanti (not_lt.mp hi) hzV))
  have hfin := finite_nonempty_locallyFinite_open hlf ho
  rw [show {i | (V i).Nonempty} = univ from eq_univ_of_forall hne] at hfin
  exact infinite_univ hfin

/-! ### A sequence of finite sets inside a preperfect set -/

section Sequence

variable (P : Set X) (x₀ : X) (B : X → ℕ → Set X)

open Classical in
/-- A point of `P` in `B c n` outside `E`, if there is one (and `x₀` otherwise). -/
noncomputable def nextPt (c : X) (n : ℕ) (E : Finset X) : X :=
  if h : ∃ y ∈ P, y ∈ B c n ∧ y ∉ E then h.choose else x₀

open Classical in
/-- The first `i + 1` terms of the sequence `pt`, as a function on `ℕ` (junk beyond `i`). -/
noncomputable def hist : ℕ → ℕ → X
  | 0 => fun _ => x₀
  | i + 1 => Function.update (hist i) (i + 1)
      (nextPt P x₀ B (hist i (Nat.unpair (i + 1)).1) (Nat.unpair (i + 1)).2
        ((Finset.range (i + 1)).image (hist i)))

/-- The sequence: `pt 0 = x₀`, and for `i ≥ 1`, writing `i = pair j n`, the point `pt i` is a
point of `P` in `B (pt j) n` different from all earlier terms. -/
noncomputable def pt (i : ℕ) : X := hist P x₀ B i i

omit [TopologicalSpace X] in
/-- `hist i` agrees with `pt` up to `i`. -/
theorem hist_eq {i k : ℕ} (hk : k ≤ i) : hist P x₀ B i k = pt P x₀ B k := by
  induction i with
  | zero => obtain rfl := Nat.le_zero.mp hk; rfl
  | succ i ih =>
    rcases eq_or_lt_of_le hk with rfl | hlt
    · rfl
    · rw [hist, Function.update_of_ne hlt.ne, ih (Nat.lt_succ_iff.mp hlt)]

open Classical in
omit [TopologicalSpace X] in
/-- The recursion equation of `pt`. -/
theorem pt_succ (i : ℕ) : pt P x₀ B (i + 1) =
    nextPt P x₀ B (pt P x₀ B (Nat.unpair (i + 1)).1) (Nat.unpair (i + 1)).2
      ((Finset.range (i + 1)).image (pt P x₀ B)) := by
  have h1 : (Nat.unpair (i + 1)).1 ≤ i := Nat.lt_succ_iff.mp (Nat.unpair_lt (by omega))
  have h2 : (Finset.range (i + 1)).image (hist P x₀ B i) =
      (Finset.range (i + 1)).image (pt P x₀ B) :=
    Finset.image_congr fun k hk => hist_eq P x₀ B (Nat.lt_succ_iff.mp (Finset.mem_range.mp hk))
  rw [pt, hist, Function.update_self, hist_eq P x₀ B h1, h2]

variable {P x₀ B}

omit [TopologicalSpace X] in
/-- Every term of `pt` lies in `P`. -/
theorem pt_mem (hx₀ : x₀ ∈ P) (i : ℕ) : pt P x₀ B i ∈ P := by
  cases i with
  | zero => exact hx₀
  | succ i =>
    rw [pt_succ, nextPt]
    split_ifs with h
    · exact h.choose_spec.1
    · exact hx₀

/-- Each later term is a fresh point of the prescribed neighbourhood. -/
theorem pt_spec [T1Space X] (hP : Preperfect P) (hx₀ : x₀ ∈ P) (hB : ∀ x n, B x n ∈ 𝓝 x)
    (i : ℕ) : pt P x₀ B (i + 1) ∈ B (pt P x₀ B (Nat.unpair (i + 1)).1) (Nat.unpair (i + 1)).2 ∧
      ∀ k ≤ i, pt P x₀ B k ≠ pt P x₀ B (i + 1) := by
  classical
  have hex := exists_fresh hP (pt_mem hx₀ (Nat.unpair (i + 1)).1)
    (hB (pt P x₀ B (Nat.unpair (i + 1)).1) (Nat.unpair (i + 1)).2)
    ((Finset.range (i + 1)).image (pt P x₀ B))
  rw [pt_succ, nextPt]
  split_ifs
  obtain ⟨-, hB', hE⟩ := hex.choose_spec
  refine ⟨hB', fun k hk heq => hE ?_⟩
  rw [← heq]
  exact Finset.mem_image_of_mem _ (Finset.mem_range.mpr (Nat.lt_succ_of_le hk))

/-- The sequence `pt` is injective. -/
theorem pt_injective [T1Space X] (hP : Preperfect P) (hx₀ : x₀ ∈ P)
    (hB : ∀ x n, B x n ∈ 𝓝 x) : Injective (pt P x₀ B) := by
  have key : ∀ a b, a < b → pt P x₀ B a ≠ pt P x₀ B b := by
    intro a b hab
    obtain ⟨i, rfl⟩ : ∃ i, b = i + 1 := ⟨b - 1, by omega⟩
    exact (pt_spec hP hx₀ hB i).2 a (by omega)
  intro a b h
  by_contra hne
  rcases lt_or_gt_of_ne hne with hlt | hlt
  · exact key a b hlt h
  · exact key b a hlt h.symm

variable (P x₀ B)

open Classical in
/-- The `n`-th finite set: the points `pt (pair j n)` with `j ≤ n`. -/
noncomputable def block (n : ℕ) : Finset X :=
  (Finset.range (n + 1)).image fun j => pt P x₀ B (Nat.pair j n)

variable {P x₀ B}

open Classical in
/-- Every neighbourhood of a term of the sequence meets all but finitely many blocks. -/
theorem eventually_block_meets [T1Space X] (hP : Preperfect P) (hx₀ : x₀ ∈ P)
    (hB : ∀ x, (𝓝 x).HasAntitoneBasis (B x)) (j : ℕ) {V : Set X}
    (hV : V ∈ 𝓝 (pt P x₀ B j)) : ∀ᶠ n in atTop, ∃ y ∈ block P x₀ B n, y ∈ V := by
  obtain ⟨N, -, hN⟩ := (hB _).toHasBasis.mem_iff.mp hV
  filter_upwards [eventually_ge_atTop (max N (j + 1))] with n hn
  have hmem : ∀ x n, B x n ∈ 𝓝 x := fun x n => (hB x).toHasBasis.mem_of_mem trivial
  obtain ⟨i, hi⟩ : ∃ i, Nat.pair j n = i + 1 :=
    ⟨Nat.pair j n - 1, by have := Nat.right_le_pair j n; omega⟩
  refine ⟨pt P x₀ B (Nat.pair j n),
    Finset.mem_image.mpr ⟨j, Finset.mem_range.mpr (by omega), rfl⟩, hN ?_⟩
  have hs := (pt_spec hP hx₀ hmem i).1
  rw [← hi, Nat.unpair_pair] at hs
  exact (hB _).antitone (le_of_max_le_left hn) hs

open Classical in
/-- Every finite set misses some block. -/
theorem exists_block_disjoint [T1Space X] (hP : Preperfect P) (hx₀ : x₀ ∈ P)
    (hB : ∀ x n, B x n ∈ 𝓝 x) {I : Set X} (hI : I.Finite) :
    ∃ n, ∀ y ∈ block P x₀ B n, y ∉ I := by
  obtain ⟨M, hM⟩ := (hI.preimage (pt_injective hP hx₀ hB).injOn).bddAbove
  refine ⟨M + 1, fun y hy hyI => ?_⟩
  obtain ⟨j, -, rfl⟩ := Finset.mem_image.mp hy
  have h1 := hM (show Nat.pair j (M + 1) ∈ pt P x₀ B ⁻¹' I from hyI)
  have h2 := Nat.right_le_pair j (M + 1)
  omega

end Sequence

end TopologyByExample.OpenProblems.Solutions.TbeOp3160

end
end _Consolidated_014

-- Source: TbeOp3185.lean
section _Consolidated_015

/-!
# TBE-OP-3185: the convergent sequence `ω + 1` and discrete selectivity of `C_p(X, [0, 1])`

We disprove `QagtPartQ3.TkachukSimpleSpaceCpIDiscretelySelectiveIffNotPSpace`, the statement of
Problem 42 of V. V. Tkachuk, *`C_p`-theory in 2022*, Questions and Answers in General Topology 41
(2023), as printed there (p. 105): for every Tychonoff space `X` with a unique non-isolated point,
`C_p(X, [0, 1])` is discretely selective if and only if `X` is not a `P`-space. The printed
statement carries no cardinality hypothesis on `X`, and is formalized that way.

The convergent sequence `ω + 1`, here `OnePoint ℕ`, refutes it:

* `OnePoint ℕ` is compact Hausdorff, hence Tychonoff, and `∞` is its only non-isolated point;
* it is not a `P`-space: the sets `{n}ᶜ` are open and their intersection is `{∞}`, which is not;
* `C_p(OnePoint ℕ, [0, 1])` is not discretely selective. Let `U n` be the set of `f` with
  `f ∞ < 1` and `f y > 1 - 1 / (n + 1)` for `y = ∞` and for `y = k`, `k ≤ n`. It is open, and it
  contains a constant function. Every selection `f n ∈ U n` converges pointwise to the constant
  function `1`, which lies in no `U n`, so the range of the selection is not closed.

The second part is the special case, written out directly, of the fact that a first-countable
discretely selective space is discrete (Proposition 5.2(b) of Tkachuk's survey, which cites it
from earlier work): `C_p(ω + 1, [0, 1])` is metrizable and not discrete. The argument uses only
that `ω + 1` is countable and not discrete; it says nothing about uncountable `X`. The refutation
of the printed statement by `ω + 1` is recorded in the problem's catalogue notes. The survey's
text was read directly; the short argument above is the agents' own and is not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Filter Set Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3185

open TopologyByExample.OpenProblems

/-- In `ω + 1 = OnePoint ℕ`, the point at infinity is not isolated. -/
theorem not_isOpen_singleton_infty : ¬ IsOpen ({OnePoint.infty} : Set (OnePoint ℕ)) := by
  rw [OnePoint.isOpen_iff_of_mem (mem_singleton _)]
  rintro ⟨-, h⟩
  have hu : ((↑) ⁻¹' ({OnePoint.infty} : Set (OnePoint ℕ)))ᶜ = (univ : Set ℕ) := by
    ext n
    simp only [OnePoint.coe_preimage_infty, compl_empty, mem_univ]
  rw [hu] at h
  exact noncompact_univ ℕ h

/-- In `ω + 1 = OnePoint ℕ`, every natural number is an isolated point. -/
theorem isOpen_singleton_coe (n : ℕ) : IsOpen ({(n : OnePoint ℕ)} : Set (OnePoint ℕ)) := by
  rw [← image_singleton]
  exact OnePoint.isOpen_image_coe.2 (isOpen_discrete _)

/-- In `ω + 1 = OnePoint ℕ`, the point at infinity is the unique point whose singleton is not
open. -/
theorem existsUnique_not_isOpen_singleton :
    ∃! p : OnePoint ℕ, ¬ IsOpen ({p} : Set (OnePoint ℕ)) := by
  refine ⟨OnePoint.infty, not_isOpen_singleton_infty, fun p hp => ?_⟩
  induction p using OnePoint.rec with
  | infty => rfl
  | coe n => exact absurd (isOpen_singleton_coe n) hp

/-- `ω + 1 = OnePoint ℕ` is not a `P`-space. -/
theorem not_isPSpace : ¬ IsPSpace (OnePoint ℕ) := by
  intro h
  have hinter : (⋂ n : ℕ, ({(n : OnePoint ℕ)}ᶜ : Set (OnePoint ℕ))) = {OnePoint.infty} := by
    ext p
    induction p using OnePoint.rec with
    | infty => simp only [mem_iInter, mem_compl_iff, mem_singleton_iff, OnePoint.infty_ne_coe,
        not_false_eq_true, implies_true]
    | coe m => simp only [mem_iInter, mem_compl_iff, mem_singleton_iff, OnePoint.some_eq_iff,
        forall_eq', OnePoint.coe_ne_infty]
  have hopen := h (fun n => ({(n : OnePoint ℕ)}ᶜ : Set (OnePoint ℕ)))
    (fun _ => isOpen_compl_singleton)
  rw [hinter] at hopen
  exact not_isOpen_singleton_infty hopen

/-- Evaluation at a point, as a real-valued map on `C_p(X, [0, 1])`, is continuous. -/
theorem continuous_eval {X : Type} [TopologicalSpace X] (y : X) :
    Continuous fun f : QagtPartQ3.CpUnitInterval X => ((f.val y : Set.Icc (0 : ℝ) 1) : ℝ) :=
  continuous_subtypeVal.comp ((continuous_apply y).comp continuous_subtypeVal)

/-- The value of `f ∈ C_p(ω + 1, [0, 1])` at `y`, as a real number. -/
abbrev ev (f : QagtPartQ3.CpUnitInterval (OnePoint ℕ)) (y : OnePoint ℕ) : ℝ :=
  ((f.val y : Set.Icc (0 : ℝ) 1) : ℝ)

/-- The `n`-th open set: functions below `1` at `∞` and above `1 - 1 / (n + 1)` at the points
`∞, 0, …, n`. -/
def openSeq (n : ℕ) : Set (QagtPartQ3.CpUnitInterval (OnePoint ℕ)) :=
  {f | ev f OnePoint.infty < 1} ∩ {f | 1 - 1 / ((n : ℝ) + 1) < ev f OnePoint.infty} ∩
    ⋂ k ∈ Finset.range (n + 1), {f | 1 - 1 / ((n : ℝ) + 1) < ev f (k : OnePoint ℕ)}

/-- The sets `openSeq n` are open. -/
theorem isOpen_openSeq (n : ℕ) : IsOpen (openSeq n) := by
  refine ((isOpen_lt (continuous_eval _) continuous_const).inter
    (isOpen_lt continuous_const (continuous_eval _))).inter ?_
  exact isOpen_biInter_finset fun k _ => isOpen_lt continuous_const (continuous_eval _)

/-- The constant function with value `c ∈ [0, 1]`, as a point of `C_p(X, [0, 1])`. -/
def constFun {X : Type} [TopologicalSpace X] (c : Set.Icc (0 : ℝ) 1) :
    QagtPartQ3.CpUnitInterval X :=
  ⟨fun _ => c, continuous_const⟩

/-- The sets `openSeq n` are nonempty: each contains a constant function. -/
theorem openSeq_nonempty (n : ℕ) : (openSeq n).Nonempty := by
  have hn : (0 : ℝ) < (n : ℝ) + 1 := by positivity
  have hpos : 0 < 1 / (2 * ((n : ℝ) + 1)) := by positivity
  have hlt : 1 / (2 * ((n : ℝ) + 1)) < 1 / ((n : ℝ) + 1) :=
    one_div_lt_one_div_of_lt hn (by linarith)
  have hle : 1 / ((n : ℝ) + 1) ≤ 1 := by
    rw [div_le_one hn]
    have : (0 : ℝ) ≤ n := Nat.cast_nonneg n
    linarith
  set c : ℝ := 1 - 1 / (2 * ((n : ℝ) + 1)) with hc
  have h1 : c < 1 := by linarith
  have h2 : 1 - 1 / ((n : ℝ) + 1) < c := by linarith
  have h0 : 0 ≤ c := by linarith
  refine ⟨constFun ⟨c, h0, h1.le⟩, ⟨h1, h2⟩, ?_⟩
  simp only [mem_iInter]
  exact fun _ _ => h2

/-- Any selection from the sets `openSeq n` converges to the constant function `1`. -/
theorem tendsto_of_mem_openSeq (x : ℕ → QagtPartQ3.CpUnitInterval (OnePoint ℕ))
    (hx : ∀ n, x n ∈ openSeq n) :
    Tendsto x atTop (𝓝 (constFun ⟨1, zero_le_one, le_rfl⟩)) := by
  rw [tendsto_subtype_rng, tendsto_pi_nhds]
  intro y
  rw [tendsto_subtype_rng]
  have hlow : Tendsto (fun n : ℕ => 1 - 1 / ((n : ℝ) + 1)) atTop (𝓝 1) := by
    simpa only [one_div, sub_zero] using tendsto_one_div_add_atTop_nhds_zero_nat.const_sub (1 : ℝ)
  refine tendsto_of_tendsto_of_tendsto_of_le_of_le' hlow tendsto_const_nhds ?_ ?_
  · induction y using OnePoint.rec with
    | infty => exact Eventually.of_forall fun n => (hx n).1.2.le
    | coe m =>
      filter_upwards [eventually_ge_atTop m] with n hn
      have := (hx n).2
      simp only [mem_iInter] at this
      exact (this m (Finset.mem_range.2 (by omega))).le
  · exact Eventually.of_forall fun n => ((x n).val y).property.2

/-- `C_p(ω + 1, [0, 1])` is not discretely selective. -/
theorem not_isDiscretelySelective :
    ¬ QagtPartQ3.IsDiscretelySelective (QagtPartQ3.CpUnitInterval (OnePoint ℕ)) := by
  intro h
  obtain ⟨x, hx, hclosed, -⟩ := h openSeq fun n => ⟨isOpen_openSeq n, openSeq_nonempty n⟩
  obtain ⟨m, hm⟩ := hclosed.mem_of_tendsto (tendsto_of_mem_openSeq x hx)
    (Eventually.of_forall fun n => mem_range_self n)
  have h1 := (hx m).1.1
  rw [hm] at h1
  exact lt_irrefl (1 : ℝ) h1

/-- **TBE-OP-3185** (negative answer to the statement as printed): the convergent sequence
`ω + 1` is a Tychonoff space with a unique non-isolated point that is not a `P`-space, while
`C_p(ω + 1, [0, 1])` is not discretely selective. -/
theorem disproved : ¬ QagtPartQ3.TkachukSimpleSpaceCpIDiscretelySelectiveIffNotPSpace := by
  intro h
  exact not_isDiscretelySelective
    ((h (OnePoint ℕ) inferInstance existsUnique_not_isOpen_singleton).2 not_isPSpace)

end TopologyByExample.OpenProblems.Solutions.TbeOp3185

end
end _Consolidated_015

-- Source: TbeOp3187/Game.lean
section _Consolidated_016

/-!
# The picker wins the discrete selection game on `C_p(X, [0, 1])`

Let `X` be a compact Hausdorff space and `F ⊆ X` a set without isolated points (every
neighbourhood of a point of `F` contains another point of `F`) containing a point `p` with a
countable neighbourhood base. Then Player P has a winning strategy in V. V. Tkachuk's discrete
selection game `CD(C_p(X, [0, 1]))`: in round `n` Player O names a nonempty open set `Uₙ` and P
answers with a point `fₙ ∈ Uₙ`; P wins when `{fₙ}` is closed and discrete
(`isDiscretelyGSelective_of_crowded`).

The argument adapts the proof of Theorem 5.49 of V. V. Tkachuk, *`C_p`-theory in 2022*,
Questions and Answers in General Topology 41 (2023), which treats zero-dimensional crowded
pseudocompact `X`. The adequate-set bookkeeping, the enlargement step `(∗)` and the final
compactness argument follow that proof. The agents' own changes: the clopen pieces are replaced
by pairwise disjoint closed neighbourhoods `E m` of points of `F` converging to `p`
(`exists_blocks`), and the answers are built from Urysohn functions (`exists_cp_eqOn`) instead of
finite-valued locally constant functions, so zero-dimensionality is not needed. Not claimed as
new; not checked by a human.

Outline. Fix an antitone open base `V k` at `p`. A set `W` is *adequate* if it is open and every
`interior (E m) \ closure W` meets `F` (`Adequate`). Each round enlarges the adequate set
`W` to cover the finite support of a basic neighbourhood inside `Uₙ`
(`exists_adequate_union`), and answers with a function that agrees with a point of `Uₙ` on that
support, is `0` on `E (2j) \ W` and `1` on `E (2j+1) \ W` for `j ≤ n`. Given any `f`, compactness
yields `a ∈ E (2N)` and `b ∈ E (2N+1)` outside every `Wᵢ`, with `N` chosen so that `f` varies
little on `V N`; then all answers from round `N` on stay away from `f` at `a` or `b`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

noncomputable section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3187

open OpenProblems.QagtPartQ3 (CpUnitInterval IsDiscretelyGSelective)

variable {X : Type} [TopologicalSpace X]

/-! ### Facts about `C_p(X, [0, 1])` -/

/-- Every nonempty open subset of `C_p(X, [0, 1])` contains a point `g` and a finite set `Q` such
that every function agreeing with `g` on `Q` lies in the open set. -/
theorem exists_center (U : {U : Set (CpUnitInterval X) // IsOpen U ∧ U.Nonempty}) :
    ∃ g : CpUnitInterval X, ∃ Q : Set X, Q.Finite ∧
      ∀ h : CpUnitInterval X, (∀ i ∈ Q, h.val i = g.val i) → h ∈ U.val := by
  obtain ⟨g, hg⟩ := U.property.2
  have hU : U.val ∈ 𝓝 g := U.property.1.mem_nhds hg
  rw [nhds_induced, Filter.mem_comap] at hU
  obtain ⟨s, hs, hsU⟩ := hU
  rw [nhds_pi, Filter.mem_pi] at hs
  obtain ⟨Q, hQ, t, ht, hQt⟩ := hs
  refine ⟨g, Q, hQ, fun h hh ↦ hsU (hQt fun i hi ↦ ?_)⟩
  change h.val i ∈ t i
  rw [hh i hi]
  exact mem_of_mem_nhds (ht i)

/-- In a normal space, a member `g` of `C_p(X, [0, 1])` can be modified to be `0` on a closed set
`A` and `1` on a disjoint closed set `B`, keeping its values on a closed set `S` disjoint from
both. -/
theorem exists_cp_eqOn [NormalSpace X] (g : CpUnitInterval X) {A B S : Set X} (hA : IsClosed A)
    (hB : IsClosed B) (hS : IsClosed S) (hAB : Disjoint A B) (hSAB : Disjoint S (A ∪ B)) :
    ∃ h : CpUnitInterval X, (∀ x ∈ S, h.val x = g.val x) ∧ (∀ x ∈ A, (h.val x : ℝ) = 0) ∧
      ∀ x ∈ B, (h.val x : ℝ) = 1 := by
  obtain ⟨u, hu0, hu1, hu⟩ := exists_continuous_zero_one_of_isClosed hA hB hAB
  obtain ⟨v, hv0, hv1, hv⟩ := exists_continuous_zero_one_of_isClosed (hA.union hB) hS hSAB.symm
  set φ : X → ℝ := fun x ↦ v x * (g.val x : ℝ) + (1 - v x) * u x with hφ_def
  have hφ : ∀ x, φ x ∈ Icc (0 : ℝ) 1 := by
    intro x
    obtain ⟨hv0', hv1'⟩ := hv x
    obtain ⟨hu0', hu1'⟩ := hu x
    obtain ⟨hg0, hg1⟩ := (g.val x).property
    have h1 := mul_nonneg hv0' hg0
    have h2 := mul_nonneg (sub_nonneg.2 hv1') hu0'
    have h3 := mul_le_mul_of_nonneg_left hg1 hv0'
    have h4 := mul_le_mul_of_nonneg_left hu1' (sub_nonneg.2 hv1')
    constructor <;> nlinarith
  have hgc : Continuous fun x ↦ (g.val x : ℝ) := continuous_subtypeVal.comp g.property
  have hφc : Continuous φ := by
    simp only [hφ_def]
    fun_prop
  refine ⟨⟨fun x ↦ ⟨φ x, hφ x⟩, hφc.subtype_mk _⟩, fun x hx ↦ ?_, fun x hx ↦ ?_, fun x hx ↦ ?_⟩
  · apply Subtype.ext
    simp only [hφ_def, hv1 hx, Pi.one_apply, one_mul, sub_self, zero_mul, add_zero]
  · simp only [hφ_def, hv0 (Or.inl hx), Pi.zero_apply, zero_mul, sub_zero, hu0 hx, mul_zero,
      add_zero]
  · simp only [hφ_def, hv0 (Or.inr hx), Pi.zero_apply, zero_mul, sub_zero, hu1 hx, Pi.one_apply,
      mul_one, zero_add]

/-- In a `T₁` space, a set that meets some neighbourhood of every point in a finite set is closed
and discrete. -/
theorem isClosed_and_isDiscrete_of_finite {Z : Type*} [TopologicalSpace Z] [T1Space Z]
    {S : Set Z} (h : ∀ z, ∃ H ∈ 𝓝 z, (H ∩ S).Finite) : IsClosed S ∧ IsDiscrete S := by
  constructor
  · refine isOpen_compl_iff.1 (isOpen_iff_mem_nhds.2 fun z hz ↦ ?_)
    obtain ⟨H, hH, hfin⟩ := h z
    filter_upwards [hH, hfin.isClosed.isOpen_compl.mem_nhds fun hz' ↦ hz hz'.2] with y hy hy'
      hyS
    exact hy' ⟨hy, hyS⟩
  · refine isDiscrete_iff_forall_mem_exists_isOpen.2 fun y hy ↦ ?_
    obtain ⟨H, hH, hfin⟩ := h y
    have hfin' : ((H ∩ S) \ {y}).Finite := hfin.sdiff
    have hmem : H ∩ ((H ∩ S) \ {y})ᶜ ∈ 𝓝 y :=
      inter_mem hH (hfin'.isClosed.isOpen_compl.mem_nhds fun h' ↦ h'.2 rfl)
    obtain ⟨u, hu, huo, hyu⟩ := mem_nhds_iff.1 hmem
    refine ⟨u, huo, Subset.antisymm (fun z ⟨hzu, hzS⟩ ↦ ?_) ?_⟩
    · by_contra hzy
      exact (hu hzu).2 ⟨⟨(hu hzu).1, hzS⟩, hzy⟩
    · exact singleton_subset_iff.2 ⟨hyu, hy⟩

/-! ### Recursion along histories -/

/-- The state reached by applying `step` successively to the moves `h 0, …, h n`. -/
def histState {α β : Type*} (s₀ : β) (step : β → α → β) : (n : ℕ) → (Fin (n + 1) → α) → β
  | 0, h => step s₀ (h (Fin.last 0))
  | n + 1, h => step (histState s₀ step n fun i ↦ h i.castSucc) (h (Fin.last (n + 1)))

/-- An invariant preserved by `step`, with a property of the last move, holds along every
history. -/
theorem histState_induction {α β : Type*} {s₀ : β} {step : β → α → β} (I : β → Prop)
    (R : α → β → Prop) (h₀ : I s₀) (hs : ∀ s a, I s → I (step s a) ∧ R a (step s a)) :
    ∀ n h, I (histState s₀ step n h) ∧ R (h (Fin.last n)) (histState s₀ step n h)
  | 0, _ => hs _ _ h₀
  | n + 1, _ => hs _ _ (histState_induction I R h₀ hs n _).1

/-! ### The blocks `E m` -/

/-- In a regular space, a point `p` with a countable neighbourhood base has an antitone base of
open sets. -/
theorem exists_open_antitone_basis (p : X) [(𝓝 p).IsCountablyGenerated] :
    ∃ V : ℕ → Set X, (∀ k, V k ∈ 𝓝 p) ∧ (∀ s ∈ 𝓝 p, ∃ k, V k ⊆ s) ∧ Antitone V ∧
      ∀ k, IsOpen (V k) := by
  obtain ⟨V, hV⟩ := (𝓝 p).exists_antitone_basis
  refine ⟨fun k ↦ interior (V k), fun k ↦ interior_mem_nhds.2 (hV.mem k), fun s hs ↦ ?_,
    fun i j hij ↦ interior_mono (hV.antitone hij), fun k ↦ isOpen_interior⟩
  obtain ⟨k, -, hk⟩ := hV.toHasBasis.mem_iff.1 hs
  exact ⟨k, interior_subset.trans hk⟩

variable {p : X} {F : Set X} {V : ℕ → Set X}

/-- Points other than `p` eventually leave the closures of a base at `p`. -/
theorem exists_notMem_closure [RegularSpace X] [T1Space X]
    (hVb : ∀ s ∈ 𝓝 p, ∃ k, V k ⊆ s) {y : X} (hy : y ≠ p) : ∃ k, y ∉ closure (V k) := by
  obtain ⟨t, ht, htc, hty⟩ :=
    exists_mem_nhds_isClosed_subset (isOpen_compl_singleton.mem_nhds hy.symm)
  obtain ⟨k, hk⟩ := hVb t ht
  exact ⟨k, fun h ↦ hty (closure_minimal hk htc h) rfl⟩

/-- A finite set avoiding `p` misses the closure of some member of an antitone base at `p`. -/
theorem exists_disjoint_closure [RegularSpace X] [T1Space X]
    (hVb : ∀ s ∈ 𝓝 p, ∃ k, V k ⊆ s) (hVa : Antitone V) {P : Set X} (hP : P.Finite)
    (hpP : p ∉ P) : ∃ K, ∀ y ∈ P, y ∉ closure (V K) := by
  have : ∀ y ∈ P, ∃ k, y ∉ closure (V k) := fun y hy ↦
    exists_notMem_closure hVb fun h ↦ hpP (h ▸ hy)
  choose! k hk using this
  obtain ⟨K, hK⟩ := (hP.image k).bddAbove
  exact ⟨K, fun y hy hyK ↦ hk y hy (closure_mono (hVa (hK ⟨y, hy, rfl⟩)) hyK)⟩

/-- Pairwise disjoint closed sets `E m ⊆ V m` avoiding `p`, each a neighbourhood of a point
of `F`. -/
theorem exists_blocks [RegularSpace X] [T1Space X] (hpF : p ∈ F)
    (hF : ∀ x ∈ F, ∀ U ∈ 𝓝 x, ∃ y ∈ U ∩ F, y ≠ x) (hVn : ∀ k, V k ∈ 𝓝 p)
    (hVb : ∀ s ∈ 𝓝 p, ∃ k, V k ⊆ s) (hVa : Antitone V) (hVo : ∀ k, IsOpen (V k)) :
    ∃ E : ℕ → Set X, (∀ m, IsClosed (E m)) ∧ (∀ m, (interior (E m) ∩ F).Nonempty) ∧
      (∀ m, E m ⊆ V m) ∧ (∀ m, p ∉ E m) ∧ Pairwise fun i j ↦ Disjoint (E i) (E j) := by
  have hc : ∀ k, ∃ c ∈ V k ∩ F, c ≠ p := fun k ↦ hF p hpF (V k) (hVn k)
  choose c hcF hcp using hc
  choose k' hk' using fun k ↦ exists_notMem_closure hVb (hcp k)
  set nxt : ℕ → ℕ := fun k ↦ max (k + 1) (k' k)
  set ks : ℕ → ℕ := fun m ↦ nxt^[m] 0 with hks_def
  have hks_succ : ∀ m, ks (m + 1) = nxt (ks m) := fun m ↦ Function.iterate_succ_apply' _ _ _
  have hks_mono : StrictMono ks := strictMono_nat_of_lt_succ fun m ↦ by
    rw [hks_succ]; exact lt_of_lt_of_le (Nat.lt_succ_self _) (le_max_left _ _)
  have hks_ge : ∀ m, m ≤ ks m := fun m ↦ hks_mono.le_apply
  have hcm : ∀ m, c (ks m) ∉ closure (V (ks (m + 1))) := fun m h ↦
    hk' (ks m) (closure_mono (hVa (by rw [hks_succ]; exact le_max_right _ _)) h)
  have hO : ∀ m, V (ks m) \ closure (V (ks (m + 1))) ∈ 𝓝 (c (ks m)) := fun m ↦
    ((hVo _).sdiff isClosed_closure).mem_nhds ⟨(hcF _).1, hcm m⟩
  choose E hE hEc hEO using fun m ↦ exists_mem_nhds_isClosed_subset (hO m)
  refine ⟨E, hEc, fun m ↦ ⟨c (ks m), mem_interior_iff_mem_nhds.2 (hE m), (hcF _).2⟩,
    fun m ↦ (hEO m).trans (sdiff_subset.trans (hVa (hks_ge m))), fun m hpm ↦ ?_, ?_⟩
  · exact (hEO m hpm).2 (subset_closure (mem_of_mem_nhds (hVn _)))
  · refine (pairwise_disjoint_on E).2 fun i j hij ↦ disjoint_left.2 fun x hxi hxj ↦ ?_
    have : x ∈ V (ks (i + 1)) :=
      hVa (hks_mono.monotone (Nat.succ_le_of_lt hij)) ((hEO j hxj).1)
    exact (hEO i hxi).2 (subset_closure this)

/-! ### Adequate sets -/

/-- A set `W` is adequate (for the blocks `E` and the set `F`) if it is open and each
`interior (E m) \ closure W` meets `F`. -/
def Adequate (F : Set X) (E : ℕ → Set X) (W : Set X) : Prop :=
  IsOpen W ∧ ∀ m, ((interior (E m) \ closure W) ∩ F).Nonempty

/-- A nonempty open-in-`F` set of a set without isolated points is not contained in a finite
set. -/
theorem exists_mem_inter_notMem [T1Space X] (hF : ∀ x ∈ F, ∀ U ∈ 𝓝 x, ∃ y ∈ U ∩ F, y ≠ x)
    {O : Set X} (hO : IsOpen O) {x : X} (hx : x ∈ O ∩ F) {P : Set X} (hP : P.Finite) :
    ∃ y ∈ O ∩ F, y ∉ P := by
  have hfin : (P \ {x}).Finite := hP.sdiff
  obtain ⟨y, ⟨⟨hyO, hyP⟩, hyF⟩, hyx⟩ :=
    hF x hx.2 _ (inter_mem (hO.mem_nhds hx.1) (hfin.isClosed.isOpen_compl.mem_nhds
      fun h ↦ h.2 rfl))
  exact ⟨y, ⟨hyO, hyF⟩, fun hy ↦ hyP ⟨hy, hyx⟩⟩

/-- Tkachuk's step `(∗)`: an adequate set can be enlarged to an adequate set containing a given
finite set avoiding `p`. -/
theorem exists_adequate_union [RegularSpace X] [T2Space X]
    (hF : ∀ x ∈ F, ∀ U ∈ 𝓝 x, ∃ y ∈ U ∩ F, y ≠ x) (hVb : ∀ s ∈ 𝓝 p, ∃ k, V k ⊆ s)
    (hVa : Antitone V) (hVo : ∀ k, IsOpen (V k)) {E : ℕ → Set X} (hEV : ∀ m, E m ⊆ V m)
    {W : Set X} (hW : Adequate F E W) {P : Set X} (hP : P.Finite) (hpP : p ∉ P) :
    ∃ W', Adequate F E W' ∧ W ⊆ W' ∧ P ⊆ W' := by
  obtain ⟨K, hK⟩ := exists_disjoint_closure hVb hVa hP hpP
  have hc : ∀ m, ∃ y ∈ (interior (E m) \ closure W) ∩ F, y ∉ P := fun m ↦
    exists_mem_inter_notMem hF (isOpen_interior.sdiff isClosed_closure) (hW.2 m).some_mem hP
  choose c hcW hcP using hc
  have hCfin : (c '' Iio K).Finite := (finite_Iio K).image c
  have hdisj : Disjoint P (c '' Iio K) := by
    rw [disjoint_right]
    rintro _ ⟨m, -, rfl⟩
    exact hcP m
  obtain ⟨OP, OC, hOP, hOC, hPOP, hCOC, hOPC⟩ :=
    SeparatedNhds.of_isCompact_isCompact hP.isCompact hCfin.isCompact hdisj
  set W'' := (closure (V K))ᶜ ∩ OP with hW''
  have hcl : closure W'' ⊆ (V K)ᶜ ∩ OCᶜ := closure_minimal
    (inter_subset_inter (compl_subset_compl.2 subset_closure) (hOPC.subset_compl_right))
    ((hVo K).isClosed_compl.inter hOC.isClosed_compl)
  refine ⟨W ∪ W'', ⟨hW.1.union (isClosed_closure.isOpen_compl.inter hOP), fun m ↦ ?_⟩,
    subset_union_left, fun y hy ↦ Or.inr ⟨hK y hy, hPOP hy⟩⟩
  rw [closure_union]
  by_cases hm : m < K
  · obtain ⟨⟨hci, hcW'⟩, hcF⟩ := hcW m
    refine ⟨c m, ⟨hci, ?_⟩, hcF⟩
    rintro (h | h)
    · exact hcW' h
    · exact (hcl h).2 (hCOC ⟨m, hm, rfl⟩)
  · obtain ⟨x, ⟨hxi, hxW⟩, hxF⟩ := hW.2 m
    refine ⟨x, ⟨hxi, ?_⟩, hxF⟩
    rintro (h | h)
    · exact hxW h
    · exact (hcl h).1 (hVa (not_lt.1 hm) (hEV m (interior_subset hxi)))

/-- The union of the blocks `E (2j + r) \ W` over `j ≤ n`. -/
def blockUnion (E : ℕ → Set X) (r n : ℕ) (W : Set X) : Set X :=
  ⋃ j ∈ Finset.range (n + 1), E (2 * j + r) \ W

/-- `blockUnion E r n W` is closed when the blocks are closed and `W` is open. -/
theorem isClosed_blockUnion {E : ℕ → Set X} (hE : ∀ m, IsClosed (E m)) (r n : ℕ) {W : Set X}
    (hW : IsOpen W) : IsClosed (blockUnion E r n W) :=
  isClosed_biUnion_finset fun _ _ ↦ (hE _).sdiff hW

/-- Compactness: a closed set with nonempty differences from an increasing sequence of open
sets has a point outside all of them. -/
theorem exists_mem_forall_notMem [CompactSpace X] {A : Set X} (hA : IsClosed A)
    {W : ℕ → Set X} (hWm : Monotone W) (hWo : ∀ i, IsOpen (W i))
    (hne : ∀ i, (A \ W i).Nonempty) : ∃ a ∈ A, ∀ i, a ∉ W i := by
  obtain ⟨a, ha⟩ := IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed
    (fun i ↦ A \ W i) (fun i ↦ sdiff_subset_sdiff_right (hWm (Nat.le_succ i))) hne
    (hA.sdiff (hWo 0)).isCompact fun i ↦ hA.sdiff (hWo i)
  rw [mem_iInter] at ha
  exact ⟨a, (ha 0).1, fun i ↦ (ha i).2⟩

/-! ### The winning strategy -/

/-- **A compact variant of Tkachuk's Theorem 5.49**, proved by adapting its proof. If `X` is
compact Hausdorff and some point `p` with a countable neighbourhood base lies in a set `F` without
isolated points, then Player P wins the discrete selection game on `C_p(X, [0, 1])`. -/
theorem isDiscretelyGSelective_of_crowded [CompactSpace X] [T2Space X] {p : X}
    [(𝓝 p).IsCountablyGenerated] {F : Set X} (hpF : p ∈ F)
    (hF : ∀ x ∈ F, ∀ U ∈ 𝓝 x, ∃ y ∈ U ∩ F, y ≠ x) :
    IsDiscretelyGSelective (CpUnitInterval X) := by
  classical
  obtain ⟨V, hVn, hVb, hVa, hVo⟩ := exists_open_antitone_basis p
  obtain ⟨E, hEc, hEF, hEV, hpE, hEd⟩ := exists_blocks hpF hF hVn hVb hVa hVo
  choose g Q hQ hgQ using
    fun U : {U : Set (CpUnitInterval X) // IsOpen U ∧ U.Nonempty} ↦ exists_center U
  have hstep : ∀ (W : Set X) (U : {U : Set (CpUnitInterval X) // IsOpen U ∧ U.Nonempty}),
      ∃ W' : Set X, Adequate F E W → Adequate F E W' ∧ W ⊆ W' ∧ Q U \ {p} ⊆ W' := by
    intro W U
    by_cases hW : Adequate F E W
    · obtain ⟨W', h⟩ := exists_adequate_union hF hVb hVa hVo hEV hW (hQ U).sdiff
        fun h ↦ h.2 (mem_singleton _)
      exact ⟨W', fun _ ↦ h⟩
    · exact ⟨W, fun h ↦ absurd h hW⟩
  choose step hstep using hstep
  have hans : ∀ (n : ℕ) (W : Set X) (U : {U : Set (CpUnitInterval X) // IsOpen U ∧ U.Nonempty}),
      ∃ f : CpUnitInterval X, (Adequate F E W ∧ Q U \ {p} ⊆ W) → f ∈ U.val ∧
        (∀ x ∈ blockUnion E 0 n W, (f.val x : ℝ) = 0) ∧
        ∀ x ∈ blockUnion E 1 n W, (f.val x : ℝ) = 1 := by
    intro n W U
    by_cases hW : Adequate F E W ∧ Q U \ {p} ⊆ W
    · have hAB : Disjoint (blockUnion E 0 n W) (blockUnion E 1 n W) := by
        refine disjoint_left.2 fun x hx hx' ↦ ?_
        simp only [blockUnion, mem_iUnion] at hx hx'
        obtain ⟨i, -, hxi, -⟩ := hx
        obtain ⟨j, -, hxj, -⟩ := hx'
        exact disjoint_left.1 (hEd (show 2 * i + 0 ≠ 2 * j + 1 by omega)) hxi hxj
      have hS : Disjoint (Q U) (blockUnion E 0 n W ∪ blockUnion E 1 n W) := by
        refine disjoint_left.2 fun x hxQ hx ↦ ?_
        have hx' : ∃ m, x ∈ E m \ W := by
          simp only [blockUnion, mem_union, mem_iUnion] at hx
          rcases hx with ⟨j, -, h⟩ | ⟨j, -, h⟩ <;> exact ⟨_, h⟩
        obtain ⟨m, hxE, hxW⟩ := hx'
        by_cases hxp : x = p
        · exact hpE m (hxp ▸ hxE)
        · exact hxW (hW.2 ⟨hxQ, hxp⟩)
      obtain ⟨f, hfS, hf0, hf1⟩ := exists_cp_eqOn (g U) (isClosed_blockUnion hEc 0 n hW.1.1)
        (isClosed_blockUnion hEc 1 n hW.1.1) (hQ U).isClosed hAB hS
      exact ⟨f, fun _ ↦ ⟨hgQ U f hfS, hf0, hf1⟩⟩
    · exact ⟨g U, fun h ↦ absurd h hW⟩
  choose ans hans using hans
  have hinv := histState_induction (s₀ := (∅ : Set X)) (step := step) (Adequate F E)
    (fun U W ↦ Q U \ {p} ⊆ W)
    ⟨isOpen_empty, fun m ↦ by simpa using hEF m⟩
    fun W U hW ↦ ⟨(hstep W U hW).1, (hstep W U hW).2.2⟩
  refine ⟨fun n h ↦ ans n (histState ∅ step n h) (h (Fin.last n)),
    fun n h ↦ (hans _ _ _ (hinv n h)).1, fun U ↦ ?_⟩
  -- the play against `U`
  set W : ℕ → Set X := fun n ↦ histState ∅ step n fun i ↦ U i.val with hW_def
  have hWa : ∀ n, Adequate F E (W n) := fun n ↦ (hinv n _).1
  have hWm : Monotone W := monotone_nat_of_le_succ fun n ↦
    (hstep (W n) (U (n + 1)) (hWa n)).2.1
  have hans' : ∀ n, (∀ x ∈ blockUnion E 0 n (W n), ((ans n (W n) (U n)).val x : ℝ) = 0) ∧
      ∀ x ∈ blockUnion E 1 n (W n), ((ans n (W n) (U n)).val x : ℝ) = 1 := fun n ↦
    (hans n (W n) (U n) (hinv n _)).2
  have hnonempty : ∀ m i, (E m \ W i).Nonempty := fun m i ↦ by
    obtain ⟨x, ⟨hxi, hxW⟩, -⟩ := (hWa i).2 m
    exact ⟨x, interior_subset hxi, fun h ↦ hxW (subset_closure h)⟩
  refine isClosed_and_isDiscrete_of_finite fun f ↦ ?_
  have hfc : Continuous fun x ↦ (f.val x : ℝ) := continuous_subtypeVal.comp f.property
  obtain ⟨N, hN⟩ := hVb _ (hfc.continuousAt.preimage_mem_nhds
    (Metric.ball_mem_nhds ((f.val p : ℝ)) (by norm_num : (0 : ℝ) < 1 / 8)))
  obtain ⟨a, haE, haW⟩ :=
    exists_mem_forall_notMem (hEc (2 * N)) hWm (fun i ↦ (hWa i).1) (hnonempty _)
  obtain ⟨b, hbE, hbW⟩ :=
    exists_mem_forall_notMem (hEc (2 * N + 1)) hWm (fun i ↦ (hWa i).1) (hnonempty _)
  have ev : ∀ x : X, Continuous fun h : CpUnitInterval X ↦ (h.val x : ℝ) := fun x ↦
    continuous_subtypeVal.comp ((continuous_apply x).comp continuous_subtypeVal)
  refine ⟨{h | dist (h.val a : ℝ) (f.val a) < 1 / 4} ∩ {h | dist (h.val b : ℝ) (f.val b) < 1 / 4},
    inter_mem ((ev a).continuousAt.preimage_mem_nhds (Metric.ball_mem_nhds _ (by norm_num)))
      ((ev b).continuousAt.preimage_mem_nhds (Metric.ball_mem_nhds _ (by norm_num))), ?_⟩
  refine ((finite_Iio N).image fun n ↦ ans n (W n) (U n)).subset ?_
  rintro _ ⟨⟨ha, hb⟩, ⟨i, rfl⟩⟩
  refine ⟨i, ?_, rfl⟩
  by_contra hi
  have hNi : N ∈ Finset.range (i + 1) := Finset.mem_range.2 (by simp at hi; omega)
  have ha0 := (hans' i).1 a (mem_biUnion hNi ⟨by simpa only [add_zero] using haE, haW i⟩)
  have hb1 := (hans' i).2 b (mem_biUnion hNi ⟨hbE, hbW i⟩)
  have hfa := hN (hEV _ haE |> hVa (by omega))
  have hfb := hN (hEV _ hbE |> hVa (by omega))
  simp only [mem_preimage, Metric.mem_ball, Real.dist_eq] at hfa hfb
  simp only [mem_ofPred_eq, Real.dist_eq] at ha hb
  change |((ans i (W i) (U i)).val a : ℝ) - _| < _ at ha
  change |((ans i (W i) (U i)).val b : ℝ) - _| < _ at hb
  rw [ha0] at ha
  rw [hb1] at hb
  rw [abs_lt] at ha hb hfa hfb
  linarith [ha.1, ha.2, hb.1, hb.2, hfa.1, hfa.2, hfb.1, hfb.2]

end TopologyByExample.OpenProblems.Solutions.TbeOp3187

end
end
end _Consolidated_016

-- Source: TbeOp4780.lean
section _Consolidated_017

/-!
# Resolution of `TBE-OP-4780` (`GeorgiouAlexandroffT0LargeIndExactKernelCard`)

Disproves `GeorgiouAlexandroffT0LargeIndExactKernelCard` (Georgiou–Hattori–Megaritis–Sereti,
QAGT 42(1), Question 3.38, p. 20), which asks whether for all positive integers `m, n` there exists
an Alexandroff `T₀`-space `X` with `Ind(X) = m` and exactly `n` closed subsets `F` satisfying
`Ind_F(X) = m`.

## Proof summary

No topological space `X` with `Ind(X) = 1` can have exactly `1` closed subset `F` with
`Ind_F(X) = 1` (the argument in fact shows that for every `m ≥ 1`, the number of closed sets with
`Ind_F(X) = m` is always at least `2`):

Since `Ind(X) = 1`, we have `¬ LargeInductiveDimLe 0 X`, so there exist a closed set `F` and an
open set `U ⊇ F` with no clopen separator `V` (`F ⊆ V ⊆ U`, `frontier V = ∅`). Then `F` belongs to
the maximal-`Ind` kernel. Consider the complementary closed set `F' = Uᶜ` inside the open set
`U' = Fᶜ`. Any clopen separator `V'` with `F' ⊆ V' ⊆ U'` would yield a clopen separator
`V = (V')ᶜ` with `F ⊆ V ⊆ U`, a contradiction; hence `F'` also belongs to the kernel. Moreover
`F ≠ F'` because `F ∩ F' = ∅` and `F ≠ ∅` (otherwise `V = ∅` separates `F` and `U`). Thus the
kernel has cardinality at least `2`, contradicting `n = 1`.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4780

open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.QagtPartQ3
open Set

/-- Negative resolution of `TBE-OP-4780`: no topological space with `Ind(X) = 1` has exactly one
closed subset `F` satisfying `Ind_F(X) = 1`. -/
theorem disproved : ¬ GeorgiouAlexandroffT0LargeIndExactKernelCard := by
  intro h
  obtain ⟨X, tX, _, _, ⟨_, hInd1, hnot0⟩, hcard⟩ := h 1 1 Nat.zero_lt_one Nat.zero_lt_one
  have hInd0_not : ¬ LargeInductiveDimLe 0 X := hnot0.resolve_left Nat.one_ne_zero
  unfold LargeInductiveDimLe at hInd0_not
  push Not at hInd0_not
  obtain ⟨F, U, hFc, hUo, hFU, hnoSep⟩ := hInd0_not
  let K : Set (Set X) := {A : Set X | IsClosed A ∧ LargeIndAtClosedLe 1 X A ∧
    ¬ LargeIndAtClosedLe 0 X A}
  have hFK : F ∈ K := by
    refine ⟨hFc, fun W hWo hFW ↦ ?_, fun h0 ↦ ?_⟩
    · obtain ⟨V, hVo, hFV, hVW, hfr⟩ := hInd1 F W hFc hWo hFW
      exact ⟨V, hVo, hFV, hVW, Or.inr ⟨Nat.zero_lt_one, hfr⟩⟩
    · obtain ⟨V, hVo, hFV, hVU, ⟨_, hfr⟩ | ⟨hpos, _⟩⟩ := h0 U hUo hFU
      · exact (hnoSep V hVo hFV hVU).ne_empty hfr
      · exact Nat.lt_irrefl 0 hpos
  let F' : Set X := Uᶜ
  have hF'c : IsClosed F' := hUo.isClosed_compl
  have hF'K : F' ∈ K := by
    refine ⟨hF'c, fun W hWo hF'W ↦ ?_, fun h0 ↦ ?_⟩
    · obtain ⟨V, hVo, hF'V, hVW, hfr⟩ := hInd1 F' W hF'c hWo hF'W
      exact ⟨V, hVo, hF'V, hVW, Or.inr ⟨Nat.zero_lt_one, hfr⟩⟩
    · obtain ⟨V', hV'o, hF'V', hV'Fc, ⟨_, hfr'⟩ | ⟨hpos, _⟩⟩ :=
        h0 Fᶜ hFc.isOpen_compl (compl_subset_compl.mpr hFU)
      · have hV'cl : IsClosed V' := by
          rw [← closure_subset_iff_isClosed]
          intro x hx
          by_contra hxV'
          have hmem : x ∈ frontier V' := ⟨hx, hV'o.interior_eq.symm ▸ hxV'⟩
          rw [hfr'] at hmem
          exact hmem
        have hnefr : (frontier V'ᶜ).Nonempty := hnoSep V'ᶜ hV'cl.isOpen_compl
          (fun x hxF hxV' ↦ hV'Fc hxV' hxF)
          (fun x hxV'c ↦ by by_contra hxU; exact hxV'c (hF'V' hxU))
        exact hnefr.ne_empty (by rw [frontier_compl, hfr'])
      · exact Nat.lt_irrefl 0 hpos
  have hne : F ≠ F' := by
    intro heq
    have hFemp : F = ∅ := by
      ext x
      simp only [mem_empty_iff_false, iff_false]
      intro hxF
      have hxU : x ∈ U := hFU hxF
      have hxF' : x ∈ F' := heq ▸ hxF
      exact hxF' hxU
    exact (hnoSep ∅ isOpen_empty (hFemp ▸ subset_rfl) (empty_subset U)).ne_empty frontier_empty
  let g : Bool → ↥K := fun b ↦ if b then ⟨F', hF'K⟩ else ⟨F, hFK⟩
  have hgInj : Function.Injective g := by
    intro b₁ b₂ hEq
    cases b₁ <;> cases b₂
    · rfl
    · exfalso
      exact hne (congrArg Subtype.val hEq)
    · exfalso
      exact hne (congrArg Subtype.val hEq).symm
    · rfl
  have h2le : (2 : Cardinal.{0}) ≤ Cardinal.mk ↥K := by
    calc (2 : Cardinal.{0}) = Cardinal.mk Bool := by simp
      _ ≤ Cardinal.mk ↥K := Cardinal.mk_le_of_injective hgInj
  have h1 : Cardinal.mk ↥K = (1 : Cardinal.{0}) := by simpa [K] using hcard
  rw [h1] at h2le
  exact not_le_of_gt (show (1 : Cardinal.{0}) < 2 by norm_num) h2le

end TopologyByExample.OpenProblems.Solutions.TbeOp4780

end
end _Consolidated_017
