/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

import all TopologyByExample.ForbiddenTriples.Games
public import TopologyByExample.Spaces.DuplicateBranchSpace
public import TopologyByExample.Spaces.OddEven
public import TopologyByExample.Spaces.UltrafilterCofinite
import all TopologyByExample.Spaces.UltrafilterCofinite
public import TopologyByExample.Theorems.CompleteProperties
import all TopologyByExample.Theorems.CoverGames
public import TopologyByExample.Theorems.CoverPairs
import TopologyByExample.Theorems.DimensionPairs
public import TopologyByExample.Theorems.FiniteHomotopyExamples
import all TopologyByExample.Theorems.LocalHomotopy
public import TopologyByExample.Theorems.SeparationMore

/-!
# `TopologyByExample.Spaces.LeafBundle004`

Sparse DAG bundle of 8 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Spaces.CocountableColumnSpace
section _Consolidated_001

/-!
# Cocountable column space

An uncountable cocountable set `F` (here `ℝ`) together with an isolated sequence `ℕ` converging to
each point of `F`. Open sets containing a point of `F` omit only countably many points of `F` and
contain a tail of the column above each point of `F` that they contain.

This space is semiregular and has KC square (hence is KC, weak Hausdorff, has unique sequential
limits, and is T₁), but is not sober, does not have countable tightness, and does not have closed
retracts.

This file was written by Gemini (Google's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample

/-- The cocountable column space: an uncountable base `ℝ` with an isolated column `ℕ` converging
to each base point. -/
inductive CocountableColumnSpace : Type
  /-- A base point in the cocountable subspace `ℝ`. -/
  | base : ℝ → CocountableColumnSpace
  /-- The `n`-th isolated point in the column above `a : ℝ`. -/
  | col : ℝ → ℕ → CocountableColumnSpace

namespace CocountableColumnSpace

instance : Nonempty CocountableColumnSpace := ⟨base 0⟩

/-- A set is open if whenever it meets the base, it omits only countably many base points and
contains a tail of the column above each base point it contains. -/
instance : TopologicalSpace CocountableColumnSpace where
  IsOpen U :=
    (∃ a, base a ∈ U) →
      {b : ℝ | base b ∉ U}.Countable ∧ ∀ b, base b ∈ U → ∀ᶠ n in atTop, col b n ∈ U
  isOpen_univ _ := ⟨by simp, fun _ _ ↦ Eventually.of_forall fun _ ↦ mem_univ _⟩
  isOpen_inter U V hU hV := by
    rintro ⟨a, haU, haV⟩
    obtain ⟨hUc, hUt⟩ := hU ⟨a, haU⟩
    obtain ⟨hVc, hVt⟩ := hV ⟨a, haV⟩
    refine ⟨?_, fun b ⟨hbU, hbV⟩ ↦ (hUt b hbU).and (hVt b hbV)⟩
    have hsub : {b : ℝ | base b ∉ U ∩ V} ⊆ {b : ℝ | base b ∉ U} ∪ {b : ℝ | base b ∉ V} := by
      intro b hb
      by_cases hbU : base b ∈ U
      · exact Or.inr fun hbV ↦ hb ⟨hbU, hbV⟩
      · exact Or.inl hbU
    exact (hUc.union hVc).mono hsub
  isOpen_sUnion S hS := by
    rintro ⟨a, U, hUS, haU⟩
    obtain ⟨hUc, _⟩ := hS U hUS ⟨a, haU⟩
    refine ⟨hUc.mono (show {b : ℝ | base b ∉ ⋃₀ S} ⊆ {b : ℝ | base b ∉ U} from
      fun b hb hbu ↦ hb ⟨U, hUS, hbu⟩), ?_⟩
    rintro b ⟨V, hVS, hbV⟩
    exact ((hS V hVS ⟨b, hbV⟩).2 b hbV).mono fun n hn ↦ ⟨V, hVS, hn⟩

theorem isOpen_iff {U : Set CocountableColumnSpace} :
    IsOpen U ↔
      (∃ a, base a ∈ U) →
        {b : ℝ | base b ∉ U}.Countable ∧ ∀ b, base b ∈ U → ∀ᶠ n in atTop, col b n ∈ U :=
  Iff.rfl

/-- Every column point is isolated. -/
theorem isOpen_singleton_col (b : ℝ) (n : ℕ) : IsOpen ({col b n} : Set CocountableColumnSpace) := by
  rw [isOpen_iff]
  rintro ⟨a, ha⟩
  exact absurd ha (by simp)

/-- Every column point is closed. -/
theorem isClosed_singleton_col (b : ℝ) (n : ℕ) :
    IsClosed ({col b n} : Set CocountableColumnSpace) := by
  rw [← isOpen_compl_iff, isOpen_iff]
  intro _
  refine ⟨by simp, fun c _ ↦ ?_⟩
  filter_upwards [eventually_gt_atTop n] with k hk hEq
  injection hEq with _ hkn
  omega

/-- Every base point is closed. -/
theorem isClosed_singleton_base (a : ℝ) : IsClosed ({base a} : Set CocountableColumnSpace) := by
  rw [← isOpen_compl_iff, isOpen_iff]
  intro _
  refine ⟨?_, fun _ _ ↦ Eventually.of_forall fun _ h ↦ by simp at h⟩
  have heq : {b : ℝ | base b ∉ ({base a} : Set CocountableColumnSpace)ᶜ} = {a} := by
    ext b
    simp only [mem_compl_iff, mem_singleton_iff, base.injEq, Decidable.not_not,
        ofPred_eq_eq_singleton]
  rw [heq]
  exact countable_singleton a

instance t1Space : T1Space CocountableColumnSpace where
  t1 x := by
    cases x with
    | base a => exact isClosed_singleton_base a
    | col b n => exact isClosed_singleton_col b n

/-- The cocountable column space is semiregular. -/
theorem semiregularSpace : SemiregularSpace CocountableColumnSpace := by
  rw [semiregularSpace_iff_isRegularOpen]
  refine TopologicalSpace.isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ h.isOpen) ?_
  intro x U hx hU
  cases x with
  | col b n =>
    refine ⟨{col b n}, ?_, mem_singleton _, singleton_subset_iff.mpr hx⟩
    rw [mem_ofPred_eq, isRegularOpen_iff, (isClosed_singleton_col b n).closure_eq,
      (isOpen_singleton_col b n).interior_eq]
  | base a =>
    obtain ⟨hC, htail⟩ := (isOpen_iff.mp hU) ⟨a, hx⟩
    let W : Set CocountableColumnSpace :=
      {y ∈ U | match y with
        | base _ => True
        | col b _ => base b ∈ U}
    have hWsub : W ⊆ U := fun _ hy ↦ hy.1
    have haW : base a ∈ W := ⟨hx, trivial⟩
    have hWopen : IsOpen W := by
      rw [isOpen_iff]
      intro _
      refine ⟨?_, fun b hb ↦ ?_⟩
      · have heq : {b : ℝ | base b ∉ W} = {b : ℝ | base b ∉ U} := by
          ext b
          simp only [mem_ofPred_eq, and_true, W]
        rw [heq]
        exact hC
      · exact (htail b hb.1).mono fun n hn ↦ ⟨hn, hb.1⟩
    refine ⟨W, ?_, haW, hWsub⟩
    rw [mem_ofPred_eq, isRegularOpen_iff]
    refine subset_antisymm ?_ (interior_maximal subset_closure hWopen)
    intro y hy
    cases y with
    | col b n =>
      have hmem : col b n ∈ closure W := interior_subset hy
      have := mem_closure_iff.mp hmem {col b n} (isOpen_singleton_col b n) (mem_singleton _)
      rcases this with ⟨z, rfl, hzW⟩
      exact hzW
    | base b =>
      have hInt : IsOpen (interior (closure W)) := isOpen_interior
      have htail' := (isOpen_iff.mp hInt ⟨b, hy⟩).2 b hy
      obtain ⟨n, hn⟩ := htail'.exists
      have hmem : col b n ∈ closure W := interior_subset hn
      have := mem_closure_iff.mp hmem {col b n} (isOpen_singleton_col b n) (mem_singleton _)
      rcases this with ⟨z, rfl, hzW⟩
      exact ⟨hzW.2, trivial⟩

/-- A helper open set omitting a countable set of base points and their columns. -/
private def avoidSet (C : Set ℝ) : Set CocountableColumnSpace :=
  {x | match x with
    | base b => b ∉ C
    | col b _ => b ∉ C}

private theorem isOpen_avoidSet {C : Set ℝ} (hC : C.Countable) : IsOpen (avoidSet C) := by
  rw [isOpen_iff]
  intro _
  refine ⟨?_, fun b hb ↦ Eventually.of_forall fun _ ↦ hb⟩
  have heq : {b : ℝ | base b ∉ avoidSet C} = C := by
    ext b
    simp only [avoidSet, mem_ofPred_eq, not_not, ofPred_mem_eq]
  rw [heq]
  exact hC

/-- Every compact subset of the cocountable column space meets the base in a finite set. -/
private theorem isCompact_base_finite {s : Set CocountableColumnSpace} (hs : IsCompact s) :
    {b : ℝ | base b ∈ s}.Finite := by
  by_contra hinf
  have hInf : {b : ℝ | base b ∈ s}.Infinite := hinf
  let emb := Set.Infinite.natEmbedding _ hInf
  let f : ℕ → ℝ := fun k ↦ (emb k).val
  have hf_inj : Function.Injective f := fun i j h ↦
    emb.injective (Subtype.ext h)
  have hf_mem : ∀ k, base (f k) ∈ s := fun k ↦ (emb k).property
  let A : Set ℝ := range f
  have hA : A.Countable := countable_range f
  let U : ℕ → Set CocountableColumnSpace := fun k ↦
    {x | match x with
      | base b => b ∉ A \ {f k}
      | col _ _ => True}
  have hUopen : ∀ k, IsOpen (U k) := fun k ↦ by
    rw [isOpen_iff]
    intro _
    refine ⟨?_, fun _ _ ↦ Eventually.of_forall fun _ ↦ trivial⟩
    have heq : {b : ℝ | base b ∉ U k} = A \ {f k} := by
      ext b
      simp only [Set.mem_sdiff, mem_singleton_iff, not_and, Decidable.not_not, mem_ofPred_eq,
          not_imp, U]
    rw [heq]
    exact hA.mono sdiff_subset
  have hcov : s ⊆ ⋃ k, U k := by
    intro x _
    cases x with
    | col b n => exact mem_iUnion.mpr ⟨0, trivial⟩
    | base b =>
      by_cases hb : b ∈ A
      · obtain ⟨k, rfl⟩ := hb
        exact mem_iUnion.mpr ⟨k, by simp [U]⟩
      · exact mem_iUnion.mpr ⟨0, fun h ↦ hb h.1⟩
  obtain ⟨t, ht⟩ := hs.elim_finite_subcover U hUopen hcov
  obtain ⟨k, hk⟩ := Infinite.exists_notMem_finset (α := ℕ) t
  have hfk : base (f k) ∈ s := hf_mem k
  have hmem := ht hfk
  simp only [mem_iUnion] at hmem
  obtain ⟨j, hj, hUj⟩ := hmem
  exact hUj ⟨⟨k, rfl⟩, fun hEq ↦ hk (hf_inj hEq ▸ hj)⟩

/-- Every compact subset has only finitely many points outside the columns above its base points. -/
private theorem isCompact_outside_finite {s : Set CocountableColumnSpace} (hs : IsCompact s) :
    {x ∈ s | ∀ b, base b ∈ s → x ≠ base b ∧ ∀ n, x ≠ col b n}.Finite := by
  let sOut : Set CocountableColumnSpace :=
    {x ∈ s | ∀ b, base b ∈ s → x ≠ base b ∧ ∀ n, x ≠ col b n}
  by_contra hinf
  have hInf : sOut.Infinite := hinf
  let emb := Set.Infinite.natEmbedding _ hInf
  let g : ℕ → CocountableColumnSpace := fun k ↦ (emb k).val
  have hg_inj : Function.Injective g := fun i j h ↦
    emb.injective (Subtype.ext h)
  have hg_mem : ∀ k, g k ∈ sOut := fun k ↦ (emb k).property
  have hg_col : ∀ k, ∃ b n, g k = col b n ∧ base b ∉ s := fun k ↦ by
    have hgk := hg_mem k
    cases hx : g k with
    | base b =>
      have hbs : base b ∈ s := hx ▸ hgk.1
      exact absurd hx (hgk.2 b hbs).1
    | col b n =>
      refine ⟨b, n, rfl, fun hbs ↦ (hgk.2 b hbs).2 n hx⟩
  let C : Set ℝ := {b : ℝ | ∃ k n, g k = col b n}
  have hC : C.Countable := by
    have hsub : C ⊆ range (fun k ↦ (hg_col k).choose) := by
      rintro b ⟨k, n, hgk⟩
      refine ⟨k, ?_⟩
      obtain ⟨n', hgk', _⟩ := (hg_col k).choose_spec
      have hEq := hgk'.symm.trans hgk
      injection hEq
    exact (countable_range _).mono hsub
  have hC_disj : ∀ b ∈ C, base b ∉ s := by
    rintro b ⟨k, n, hgk⟩ hbs
    exact ((hg_mem k).2 b hbs).2 n hgk
  let I := Option {x : CocountableColumnSpace // x ∈ s ∧ ∃ b ∈ C, ∃ n, x = col b n}
  let V : I → Set CocountableColumnSpace := fun i ↦
    match i with
    | none => avoidSet C
    | some y => {y.val}
  have hVopen : ∀ i, IsOpen (V i) := by
    intro i
    cases i with
    | none => exact isOpen_avoidSet hC
    | some y =>
      obtain ⟨_, b, _, n, hEq⟩ := y.property
      rw [show V (some y) = {col b n} by simp [V, hEq]]
      exact isOpen_singleton_col b n
  have hcov : s ⊆ ⋃ i, V i := by
    intro x hx
    cases x with
    | base b =>
      refine mem_iUnion.mpr ⟨none, fun hbC ↦ hC_disj b hbC hx⟩
    | col b n =>
      by_cases hbC : b ∈ C
      · exact mem_iUnion.mpr ⟨some ⟨col b n, hx, b, hbC, n, rfl⟩, mem_singleton _⟩
      · exact mem_iUnion.mpr ⟨none, hbC⟩
  obtain ⟨t, ht⟩ := hs.elim_finite_subcover V hVopen hcov
  have hfin : (range g).Finite := by
    refine (t.finite_toSet.image (fun i : I ↦ match i with
      | none => (base 0 : CocountableColumnSpace)
      | some y => y.val)).subset ?_
    rintro _ ⟨k, rfl⟩
    have hgk_s : g k ∈ s := (hg_mem k).1
    obtain ⟨b, n, hgk_eq, _⟩ := hg_col k
    have hbC : b ∈ C := ⟨k, n, hgk_eq⟩
    have hmem := ht hgk_s
    simp only [mem_iUnion] at hmem
    obtain ⟨i, hi, hVi⟩ := hmem
    cases i with
    | none =>
      rw [hgk_eq] at hVi
      exact absurd hbC hVi
    | some y =>
      refine ⟨some y, hi, ?_⟩
      simpa only using hVi.symm
  exact (infinite_range_of_injective hg_inj) hfin

/-- The cocountable column space has KC square. -/
theorem kcSquare : KCSquare CocountableColumnSpace := by
  rw [kcSquare_iff]
  intro s hs
  have hFfin : {b : ℝ | base b ∈ s}.Finite := isCompact_base_finite hs
  have hOfin : {x ∈ s | ∀ b, base b ∈ s → x ≠ base b ∧ ∀ n, x ≠ col b n}.Finite :=
    isCompact_outside_finite hs
  constructor
  · -- `IsClosed s`
    rw [← isOpen_compl_iff, isOpen_iff]
    intro _
    refine ⟨?_, fun b hb ↦ ?_⟩
    · have heq : {b : ℝ | base b ∉ sᶜ} = {b : ℝ | base b ∈ s} := by
        ext b
        simp only [mem_compl_iff, not_not, mem_ofPred_eq]
      rw [heq]
      exact hFfin.countable
    · have hsub : {n : ℕ | col b n ∈ s} ⊆
          (col b) ⁻¹' {x ∈ s | ∀ c, base c ∈ s → x ≠ base c ∧ ∀ m, x ≠ col c m} := by
        intro n hn
        refine ⟨hn, fun c hc ↦ ⟨by simp, fun m hEq ↦ ?_⟩⟩
        injection hEq with hbc _
        exact hb (hbc ▸ hc)
      have hfin : {n : ℕ | col b n ∈ s}.Finite :=
        (hOfin.preimage (fun _ _ _ _ h ↦ by injection h)).subset hsub
      obtain ⟨N, hN⟩ := hfin.bddAbove
      filter_upwards [eventually_gt_atTop N] with n hn hmem
      exact absurd (hN hmem) (not_le_of_gt hn)
  · -- `T2Space s`
    refine ⟨fun x y hxy ↦ ?_⟩
    have hval : x.val ≠ y.val := fun h ↦ hxy (Subtype.ext h)
    cases hx : x.val with
    | col b n =>
      refine ⟨Subtype.val ⁻¹' {col b n}, Subtype.val ⁻¹' ({col b n}ᶜ),
        (isOpen_singleton_col b n).preimage continuous_subtypeVal,
        (isClosed_singleton_col b n).isOpen_compl.preimage continuous_subtypeVal,
        by simp [hx], by simp [← hx, hval.symm], ?_⟩
      exact disjoint_compl_right.preimage Subtype.val
    | base a =>
      cases hy : y.val with
      | col b n =>
        refine ⟨Subtype.val ⁻¹' ({col b n}ᶜ), Subtype.val ⁻¹' {col b n},
          (isClosed_singleton_col b n).isOpen_compl.preimage continuous_subtypeVal,
          (isOpen_singleton_col b n).preimage continuous_subtypeVal,
          by simp [hx], by simp [hy], ?_⟩
        exact disjoint_compl_left.preimage Subtype.val
      | base b =>
        have hab : a ≠ b := fun h ↦ hval (by rw [hx, hy, h])
        let sF : Set ℝ := {c : ℝ | base c ∈ s}
        let sOut : Set CocountableColumnSpace :=
          {z ∈ s | ∀ c, base c ∈ s → z ≠ base c ∧ ∀ n, z ≠ col c n}
        let COut : Set ℝ := {c : ℝ | ∃ n, col c n ∈ sOut}
        have hCOut : COut.Countable := by
          have hsub : COut ⊆ (fun z : CocountableColumnSpace ↦ match z with
            | base c => c
            | col c _ => c) '' sOut := by
            rintro c ⟨n, hn⟩
            exact ⟨col c n, hn, rfl⟩
          exact (hOfin.countable.image _).mono hsub
        have ha_not_COut : a ∉ COut := by
          rintro ⟨n, hn⟩
          exact (hn.2 a (hx ▸ x.property)).2 n rfl
        have hb_not_COut : b ∉ COut := by
          rintro ⟨n, hn⟩
          exact (hn.2 b (hy ▸ y.property)).2 n rfl
        let Ua := avoidSet ((sF \ {a}) ∪ COut)
        let Ub := avoidSet ((sF \ {b}) ∪ COut)
        have hUa : IsOpen Ua := isOpen_avoidSet ((hFfin.countable.mono sdiff_subset).union hCOut)
        have hUb : IsOpen Ub := isOpen_avoidSet ((hFfin.countable.mono sdiff_subset).union hCOut)
        refine ⟨Subtype.val ⁻¹' Ua, Subtype.val ⁻¹' Ub,
          hUa.preimage continuous_subtypeVal, hUb.preimage continuous_subtypeVal, ?_, ?_, ?_⟩
        · change x.val ∈ Ua
          rw [hx]
          rintro (⟨_, hna⟩ | haC)
          · exact hna rfl
          · exact ha_not_COut haC
        · change y.val ∈ Ub
          rw [hy]
          rintro (⟨_, hnb⟩ | hbC)
          · exact hnb rfl
          · exact hb_not_COut hbC
        · rw [Set.disjoint_iff]
          rintro ⟨z, hz⟩ ⟨hza, hzb⟩
          cases z with
          | base c =>
            have hcF : c ∈ sF := hz
            have hca : c = a := by
              by_contra hne
              exact hza (Or.inl ⟨hcF, hne⟩)
            have hcb : c = b := by
              by_contra hne
              exact hzb (Or.inl ⟨hcF, hne⟩)
            exact hab (hca.symm.trans hcb)
          | col c n =>
            by_cases hcF : c ∈ sF
            · have hca : c = a := by
                by_contra hne
                exact hza (Or.inl ⟨hcF, hne⟩)
              have hcb : c = b := by
                by_contra hne
                exact hzb (Or.inl ⟨hcF, hne⟩)
              exact hab (hca.symm.trans hcb)
            · have hzOut : col c n ∈ sOut := by
                refine ⟨hz, fun d hd ↦ ⟨by simp, fun m hEq ↦ ?_⟩⟩
                injection hEq with hcd _
                exact hcF (hcd ▸ hd)
              exact hza (Or.inr ⟨n, hzOut⟩)

/-- The cocountable column space is not sober: the base `ℝ` is a closed irreducible subspace with
no generic point. -/
theorem not_soberSpace : ¬ SoberSpace CocountableColumnSpace := by
  intro h
  let F : Set CocountableColumnSpace := range base
  have hFclosed : IsClosed F := by
    rw [← isOpen_compl_iff, isOpen_iff]
    rintro ⟨a, ha⟩
    exact False.elim (ha ⟨a, rfl⟩)
  have hFirr : IsIrreducible F := by
    refine ⟨⟨base 0, 0, rfl⟩, fun U V hU hV ⟨_, ⟨a, rfl⟩, haU⟩ ⟨_, ⟨b, rfl⟩, hbV⟩ ↦ ?_⟩
    have hUc := (isOpen_iff.mp hU ⟨a, haU⟩).1
    have hVc := (isOpen_iff.mp hV ⟨b, hbV⟩).1
    have hnot : ({c : ℝ | base c ∉ U} ∪ {c : ℝ | base c ∉ V}) ≠ univ := by
      intro heq
      have hcnt : (univ : Set ℝ).Countable := heq ▸ hUc.union hVc
      exact not_countable (α := ℝ) (countable_univ_iff.mp hcnt)
    obtain ⟨c, hc⟩ : ∃ c : ℝ, c ∉ {c : ℝ | base c ∉ U} ∪ {c : ℝ | base c ∉ V} := by
      by_contra hall
      push Not at hall
      exact hnot (eq_univ_of_forall hall)
    simp only [mem_union, mem_ofPred_eq, not_or, not_not] at hc
    exact ⟨base c, ⟨c, rfl⟩, hc.1, hc.2⟩
  obtain ⟨x, hx⟩ := h.toQuasiSober.sober hFirr hFclosed
  have hEq : ({x} : Set CocountableColumnSpace) = F := by
    rw [← isClosed_singleton.closure_eq]
    exact hx
  have h0 : base 0 ∈ ({x} : Set CocountableColumnSpace) := hEq.symm ▸ ⟨0, rfl⟩
  have h1 : base 1 ∈ ({x} : Set CocountableColumnSpace) := hEq.symm ▸ ⟨1, rfl⟩
  have h01 : base 0 = base 1 := (mem_singleton_iff.mp h0).trans (mem_singleton_iff.mp h1).symm
  injection h01 with hEq01
  exact zero_ne_one hEq01

/-- The cocountable column space does not have countable tightness. -/
theorem not_countablyTightSpace : ¬ CountablyTightSpace CocountableColumnSpace := by
  intro h
  let A : Set CocountableColumnSpace := {x | ∃ b : ℝ, b ≠ 0 ∧ x = base b}
  have hcl : base 0 ∈ closure A := by
    rw [mem_closure_iff]
    intro U hU h0U
    have hUc := (isOpen_iff.mp hU ⟨0, h0U⟩).1
    have hnot : ({0} ∪ {b : ℝ | base b ∉ U}) ≠ univ := by
      intro heq
      have hcnt : (univ : Set ℝ).Countable := heq ▸ (countable_singleton 0).union hUc
      exact not_countable (α := ℝ) (countable_univ_iff.mp hcnt)
    obtain ⟨b, hb⟩ : ∃ b : ℝ, b ∉ ({0} ∪ {b : ℝ | base b ∉ U}) := by
      by_contra hall
      push Not at hall
      exact hnot (eq_univ_of_forall hall)
    simp only [mem_union, mem_singleton_iff, mem_ofPred_eq, not_or, not_not] at hb
    exact ⟨base b, hb.2, b, hb.1, rfl⟩
  obtain ⟨C, hCA, hCcnt, h0cl⟩ := h.out A (base 0) hcl
  let CF : Set ℝ := {b : ℝ | base b ∈ C}
  have hCFcnt : CF.Countable := hCcnt.preimage (fun _ _ h ↦ by injection h)
  have h0_not_CF : (0 : ℝ) ∉ CF := by
    intro h0C
    obtain ⟨b, hb0, hEq⟩ := hCA h0C
    injection hEq with hEq'
    exact hb0 hEq'.symm
  have hUopen : IsOpen (avoidSet CF) := isOpen_avoidSet hCFcnt
  obtain ⟨y, hyU, hyC⟩ := mem_closure_iff.mp h0cl (avoidSet CF) hUopen h0_not_CF
  obtain ⟨b, _, rfl⟩ := hCA hyC
  exact hyU hyC

/-- The cocountable column space does not have closed retracts: collapsing column `0` onto
column `1` retracts the space onto a non-closed subset. -/
theorem not_closedRetracts : ¬ ClosedRetracts CocountableColumnSpace := by
  intro h
  let f : CocountableColumnSpace → CocountableColumnSpace := fun x ↦
    match x with
    | base b => if b = 0 then base 1 else base b
    | col b n => if b = 0 then col 1 n else col b n
  let A : Set CocountableColumnSpace :=
    {x | match x with
      | base b => b ≠ 0
      | col b _ => b ≠ 0}
  have hf_cont : Continuous f := by
    rw [continuous_def]
    intro U hU
    rw [isOpen_iff]
    rintro ⟨a, ha⟩
    have hUbase : ∃ c, base c ∈ U := by
      by_cases ha0 : a = 0
      · exact ⟨1, by simpa [f, ha0] using ha⟩
      · exact ⟨a, by simpa [f, ha0] using ha⟩
    obtain ⟨hUc, hUt⟩ := isOpen_iff.mp hU hUbase
    refine ⟨?_, fun b hb ↦ ?_⟩
    · have hsub : {b : ℝ | base b ∉ f ⁻¹' U} ⊆ {0} ∪ {b : ℝ | base b ∉ U} := by
        intro b hb
        by_cases hb0 : b = 0
        · exact Or.inl hb0
        · exact Or.inr (by simpa [f, hb0] using hb)
      exact ((countable_singleton 0).union hUc).mono hsub
    · by_cases hb0 : b = 0
      · have h1 : base 1 ∈ U := by simpa [f, hb0] using hb
        exact (hUt 1 h1).mono fun n hn ↦ by simpa [f, hb0] using hn
      · have hbU : base b ∈ U := by simpa [f, hb0] using hb
        exact (hUt b hbU).mono fun n hn ↦ by simpa [f, hb0] using hn
  have hf_mem : ∀ x, f x ∈ A := by
    intro x
    cases x with
    | base b =>
      by_cases hb0 : b = 0 <;> simp [f, A, hb0]
    | col b n =>
      by_cases hb0 : b = 0 <;> simp [f, A, hb0]
  have hf_eqOn : EqOn f id A := by
    intro x hx
    cases x with
    | base b =>
      have hb0 : b ≠ 0 := hx
      simp only [hb0, ↓reduceIte, id_eq, f]
    | col b n =>
      have hb0 : b ≠ 0 := hx
      simp only [hb0, ↓reduceIte, id_eq, f]
  have hAclosed : IsClosed A := h.out A f hf_cont hf_mem hf_eqOn
  have hAcompl_open : IsOpen Aᶜ := hAclosed.isOpen_compl
  have h0Acompl : base 0 ∈ Aᶜ := by simp only [ne_eq, mem_compl_iff, mem_ofPred_eq,
      not_true_eq_false, not_false_eq_true, A]
  have hcnt := (isOpen_iff.mp hAcompl_open ⟨0, h0Acompl⟩).1
  have hnot : ({0} ∪ {b : ℝ | base b ∉ Aᶜ}) ≠ univ := by
    intro heq
    have hc : (univ : Set ℝ).Countable := heq ▸ (countable_singleton 0).union hcnt
    exact not_countable (α := ℝ) (countable_univ_iff.mp hc)
  apply hnot
  ext b
  simp only [mem_union, mem_singleton_iff, mem_ofPred_eq, mem_compl_iff, not_not, mem_univ,
    iff_true, A]
  tauto

end CocountableColumnSpace

end TopologyByExample

end
end _Consolidated_001

-- Source: TopologyByExample.Spaces.CofiniteEarring
section _Consolidated_002

/-!
# A Noetherian space that is not semilocally simply connected

Restricting the nonempty opens of the four-point circle earring to the
cofinite ones preserves all continuous maps from locally path connected
spaces, in particular contractions of loops.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.CofiniteEarring

open FiniteCircleEarring.Space

/-- The same underlying points as in the shrinking bouquet, with a coarser topology. -/
structure Space where
  /-- The underlying point in the original bouquet. -/
  val : FiniteCircleEarring.Space

instance : Nonempty Space := ⟨⟨hub⟩⟩

private theorem injective : Function.Injective Space.val := by
  rintro ⟨x⟩ ⟨y⟩
  exact congrArg Space.mk

instance : Countable Space := injective.countable

instance : Infinite Space :=
  Infinite.of_injective (fun x ↦ Space.mk x) (fun _ _ h ↦ congrArg Space.val h)

instance : TopologicalSpace Space where
  IsOpen U := IsOpen (Space.mk ⁻¹' U) ∧ (U.Nonempty → Uᶜ.Finite)
  isOpen_univ := by simp only [preimage_univ, isOpen_univ, univ_nonempty, compl_univ, finite_empty,
      imp_self, and_self]
  isOpen_inter U V hu hv := by
    refine ⟨hu.1.inter hv.1, fun h ↦ ?_⟩
    rw [compl_inter]
    exact (hu.2 h.left).union (hv.2 h.right)
  isOpen_sUnion S hs := by
    constructor
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hU ↦ (hs _ hU).1
    rintro ⟨x, U, hU, hx⟩
    exact ((hs _ hU).2 ⟨x, hx⟩).subset (compl_subset_compl.mpr (subset_sUnion_of_mem hU))

/-- The space has countably infinitely many points. -/
theorem countablyInfinite : Cardinal.mk Space = Cardinal.aleph0 := Cardinal.mk_eq_aleph0 _

private theorem continuous_from_cofinite : Continuous (@CofiniteTopology.of Space).symm := by
  apply continuous_def.mpr
  intro U hU
  refine CofiniteTopology.isOpen_iff.mpr fun ⟨x, hx⟩ ↦ ?_
  exact (hU.2 ⟨_, hx⟩).preimage (CofiniteTopology.of.symm.injective.injOn)

/-- All nonempty open sets are cofinite, so the space is Noetherian. -/
theorem noetherian : NoetherianSpace Space :=
  noetherianSpace_of_surjective _ continuous_from_cofinite CofiniteTopology.of.symm.surjective

/-- Any two nonempty open sets meet. -/
theorem hyperconnected : PreirreducibleSpace Space := by
  have ho : IsPreirreducible (univ : Set (CofiniteTopology Space)) :=
    PreirreducibleSpace.isPreirreducible_univ
  have h := ho.image _ continuous_from_cofinite.continuousOn
  rw [image_univ, CofiniteTopology.of.symm.surjective.range_eq] at h
  exact ⟨h⟩

private theorem continuous_mk : Continuous Space.mk :=
  continuous_def.mpr fun _ hU ↦ hU.1

/-- Paths in the original topology are still continuous. -/
theorem pathConnected : PathPreconnectedSpace Space := by
  have := FiniteCircleEarring.pathConnected
  have : PathConnectedSpace FiniteCircleEarring.Space := PathPreconnectedSpace.pathConnectedSpace
  exact ⟨fun x y ↦ (PathConnectedSpace.joined x.val y.val).map continuous_mk⟩

private def label : FiniteCircleEarring.Space → CofiniteTopology ℕ
  | hub => CofiniteTopology.of 0
  | left n | right n | tip n => CofiniteTopology.of n

private def off (V : Set (CofiniteTopology ℕ)) : Set Space :=
  {x | x.val ≠ hub ∧ label x.val ∈ V}

private theorem off_finite {V : Set (CofiniteTopology ℕ)} (hV : Vᶜ.Finite) :
    (off V)ᶜ.Finite := by
  let A := CofiniteTopology.of ⁻¹' Vᶜ
  have ha : A.Finite := hV.preimage CofiniteTopology.of.injective.injOn
  refine ((ha.image (Space.mk ∘ tip)).union
    ((ha.image (Space.mk ∘ left)).union (ha.image (Space.mk ∘ right)))).insert
      (Space.mk hub) |>.subset ?_
  rintro ⟨_ | n | n | n⟩ h
  · exact Or.inl rfl
  · exact Or.inr (Or.inl ⟨n, fun hn ↦ h ⟨by simp, hn⟩, rfl⟩)
  · exact Or.inr (Or.inr (Or.inl ⟨n, fun hn ↦ h ⟨by simp, hn⟩, rfl⟩))
  exact Or.inr (Or.inr (Or.inr ⟨n, fun hn ↦ h ⟨by simp, hn⟩, rfl⟩))

private theorem off_open {V : Set (CofiniteTopology ℕ)} (hV : IsOpen V) :
    IsOpen (off V) := by
  refine ⟨⟨fun n h ↦ ?_, ?_⟩, ?_⟩
  · rcases h with h | h
    · exact (h.1 rfl).elim
    exact ⟨⟨by simp, h.2⟩, by simp, h.2⟩
  · intro h
    exact (h.1 rfl).elim
  rintro ⟨x, hx⟩
  exact off_finite (CofiniteTopology.isOpen_iff.mp hV ⟨label x.val, hx.2⟩)

private theorem constant_branch {Z : Type*} [TopologicalSpace Z] [PathConnectedSpace Z]
    (f : C(Z, Space)) (hf : ∀ z, (f z).val ≠ hub) (z w : Z) :
    label (f z).val = label (f w).val := by
  have hc : Continuous (fun z ↦ label (f z).val) := by
    apply continuous_def.mpr
    intro V hV
    have he : (fun z ↦ label (f z).val) ⁻¹' V = f ⁻¹' off V := by
      ext x
      simp only [mem_preimage, off, ne_eq, preimage_ofPred_eq, hf, not_false_eq_true, true_and,
          mem_ofPred_eq]
    rw [he]
    exact (off_open hV).preimage f.continuous
  exact TotallyPathDisconnectedSpace.eq_of_joined _ _ ((PathConnectedSpace.joined z w).map hc)

/-- Continuous maps from locally path connected spaces remain continuous for
the original bouquet topology. -/
theorem lift {Z : Type*} [TopologicalSpace Z] [LocallyPathConnectedSpace Z] (f : C(Z, Space)) :
    Continuous (Space.val ∘ f) := by
  apply continuous_def.mpr
  intro U hU
  by_cases hu : hub ∈ U
  · have ho : IsOpen (Space.val ⁻¹' U) :=
      ⟨hU, fun _ ↦ (hU.2 hu).preimage injective.injOn⟩
    exact ho.preimage f.continuous
  apply isOpen_iff_mem_nhds.mpr
  intro z hz
  have hz' : (f z).val ≠ hub := fun he ↦ hu (he ▸ (show (f z).val ∈ U from hz))
  have hd := (off_open (isOpen_univ (X := CofiniteTopology ℕ))).preimage f.continuous
  obtain ⟨K, ⟨hk, hzk, hp⟩, hK⟩ := (isOpen_isPathConnected_basis z).mem_iff.mp
    (hd.mem_nhds (show z ∈ f ⁻¹' off univ from ⟨hz', trivial⟩))
  have := isPathConnected_iff_pathConnectedSpace.mp hp
  let g : C(K, Space) := ⟨fun x ↦ f x, f.continuous.comp continuous_subtypeVal⟩
  let n := label (f z).val
  let W := Space.val ⁻¹' U ∪ off {n}ᶜ
  have hw : IsOpen W := by
    refine ⟨hU.union (off_open (isOpen_compl_iff.mpr isClosed_singleton)).1, fun _ ↦ ?_⟩
    exact (off_finite (V := {n}ᶜ) (by simp)).subset (compl_subset_compl.mpr subset_union_right)
  refine Filter.mem_of_superset (Filter.inter_mem (hk.mem_nhds hzk)
    ((hw.preimage f.continuous).mem_nhds (show z ∈ f ⁻¹' W from Or.inl hz))) ?_
  rintro w ⟨hwk, hw⟩
  rcases hw with h | h
  · exact h
  have he := constant_branch g (fun x ↦ (hK x.property).1) ⟨w, hwk⟩ ⟨z, hzk⟩
  exact (h.2 he).elim

/-- A contraction of a small loop in the coarser space would also be
a contraction in the original topology. -/
theorem not_semiSimple : ¬LocalHomotopy.SemiSimple Space := by
  intro h
  apply FiniteCircleEarring.not_semiSimple
  intro x
  obtain ⟨V, hv, hc⟩ := h ⟨x⟩
  refine ⟨Space.mk ⁻¹' V, continuous_mk.continuousAt.preimage_mem_nhds hv, fun p hp ↦ ?_⟩
  obtain ⟨H⟩ := hc (p.map continuous_mk) hp
  have : LocallyPathConnectedSpace unitInterval := (convex_Icc (0 : ℝ) 1).locallyPathConnectedSpace
  exact ⟨{
    toFun := fun t ↦ (H t).val
    continuous_toFun := lift H.toContinuousMap
    map_zero_left := fun t ↦ congrArg Space.val (H.apply_zero t)
    map_one_left := fun t ↦ congrArg Space.val (H.apply_one t)
    prop' := fun t u hu ↦ congrArg Space.val (H.prop' t u hu)
  }⟩

end TopologyByExample.CofiniteEarring

end
end _Consolidated_002

-- Source: TopologyByExample.Spaces.CofinitePointExamples
section _Consolidated_003

/-!
# Countable compact core-compact spaces without local compactness

Adjoin a cofinite point to the countable branch space and to its Alexandroff
duplicate. Both spaces are compact, but only the second is Baire.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open TopologicalSpace

namespace TopologyByExample.CountableCoreExample

/-- The extension of the duplicate has two distinct points. -/
theorem duplicate_extension_nontrivial :
    Nontrivial (CofinitePoint (AlexandroffDuplicate Point)) := by
  have : Nonempty (AlexandroffDuplicate Point) := AlexandroffDuplicate.nonempty
  infer_instance

private theorem not_baire : ¬ BaireSpace Point := by
  intro h
  have hi : HasIsolatedPoint Point :=
    hasIsolatedPoint_of_countable_of_not_isMeagre_univ not_isMeagre_univ_of_baireSpace
  obtain ⟨x, hx⟩ := hi.exists_isOpen_singleton
  have he := interior_eq_empty (isCompact_singleton (x := x))
  rw [hx.interior_eq] at he
  exact (Set.singleton_nonempty _).ne_empty he

/-- The cofinite point over the branch space gives a non-Baire example. -/
theorem exists_compact_nonbaire : ∃ X : Type, ∃ _ : TopologicalSpace X,
    Countable X ∧ T1Space X ∧ CompactSpace X ∧ CoreCompactSpace X ∧
    ¬ LocallyCompactSpace X ∧ ¬ CoherentSpace X ∧ ¬ FirstCountableTopology X ∧ ¬ BaireSpace X :=
  ⟨CofinitePoint Point, inferInstance, inferInstance, CofinitePoint.t1Space_iff.mpr inferInstance,
    CofinitePoint.compactSpace, CofinitePoint.coreCompactSpace_iff.mpr inferInstance,
    fun h ↦ not_locallyCompactSpace (CofinitePoint.locallyCompactSpace_iff.mp h),
    fun h ↦ not_coherentSpace (CofinitePoint.reflectCoherentSpace h),
    fun h ↦ not_firstCountableTopology (CofinitePoint.reflectFirstCountable h),
    fun h ↦ not_baire (CofinitePoint.baireSpace_iff.mp h)⟩

/-- The cofinite point over the duplicate gives a Baire example. -/
theorem exists_compact_baire : ∃ X : Type, ∃ _ : TopologicalSpace X,
    Countable X ∧ T1Space X ∧ CompactSpace X ∧ CoreCompactSpace X ∧
    ¬ LocallyCompactSpace X ∧ ¬ CoherentSpace X ∧ ¬ FirstCountableTopology X ∧ BaireSpace X := by
  obtain ⟨X, t, hc, ht, hb, hcc, hl, _, hn, hf⟩ := exists_baire_counterexample
  exact ⟨CofinitePoint X, inferInstance, inferInstance, CofinitePoint.t1Space_iff.mpr ht,
    CofinitePoint.compactSpace, CofinitePoint.coreCompactSpace_iff.mpr hcc,
    fun h ↦ hl (CofinitePoint.locallyCompactSpace_iff.mp h),
    fun h ↦ hn (CofinitePoint.reflectCoherentSpace h),
    fun h ↦ hf (CofinitePoint.reflectFirstCountable h), CofinitePoint.baireSpace_iff.mpr hb⟩

end TopologyByExample.CountableCoreExample

end
end _Consolidated_003

-- Source: TopologyByExample.Spaces.CofiniteWhiskers
section _Consolidated_004

/-!
# A cofinite core with separate convergent sequences

Attaching isolated points to each member of a cofinite space gives regular open
separators while retaining a filtered family of compact saturated sets missing
its intersection.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

/-- The limit points and their respective sequences. -/
inductive CofiniteWhiskers
  | root (n : ℕ)
  | isolated (n k : ℕ)

namespace CofiniteWhiskers

instance : Nonempty CofiniteWhiskers := ⟨root 0⟩
instance : Nontrivial CofiniteWhiskers := ⟨root 0, isolated 0 0, by simp⟩

instance : TopologicalSpace CofiniteWhiskers where
  IsOpen U := ∀ n, root n ∈ U → root ⁻¹' U ∈ cofinite ∧ isolated n ⁻¹' U ∈ cofinite
  isOpen_univ := by simp only [mem_univ, preimage_univ, univ_mem, and_self, imp_self, implies_true]
  isOpen_inter U V hu hv n hn :=
    ⟨inter_mem (hu n hn.1).1 (hv n hn.2).1, inter_mem (hu n hn.1).2 (hv n hn.2).2⟩
  isOpen_sUnion S hs n hn := by
    obtain ⟨U, hu, hn⟩ := hn
    have h := subset_sUnion_of_mem hu
    exact ⟨mem_of_superset (hs U hu n hn).1 (preimage_mono h),
      mem_of_superset (hs U hu n hn).2 (preimage_mono h)⟩

private theorem clopen_point (n k : ℕ) : IsClopen {isolated n k} := by
  refine ⟨isOpen_compl_iff.mp ?_, fun _ h ↦ by simp at h⟩
  intro i _
  by_cases h : i = n <;> simp [preimage, h]

private def branch : CofiniteWhiskers → ℕ
  | root n | isolated n _ => n

private theorem regular {U : Set CofiniteWhiskers} (h : IsClopen U) : IsRegularOpen U := by
  rw [isRegularOpen_iff, h.1.closure_eq, h.2.interior_eq]

/-- The complement of any single branch separates all other roots from that root. -/
instance : SemiHausdorffSpace CofiniteWhiskers where
  out := by
    rintro (i | ⟨i, k⟩) (j | ⟨j, l⟩) hn
    · let U := {x | branch x ≠ j}
      have ho : IsOpen U := by
        intro n h
        have hne : n ≠ j := h
        simp only [preimage, branch, ne_eq, mem_ofPred_eq, mem_cofinite, compl_ne_eq_singleton,
            finite_singleton, hne, not_false_eq_true, ofPred_true, univ_mem, and_self, U]
      refine ⟨_, isRegularOpen_interior_closure U,
        interior_maximal subset_closure ho
          (show root i ∈ U from fun he ↦ hn (congrArg root he)), ?_⟩
      intro h
      obtain ⟨k, hk⟩ := Filter.nonempty_of_mem
        ((show IsOpen (interior (closure U)) from isOpen_interior) j h).2
      obtain ⟨x, hx, hxu⟩ := mem_closure_iff.mp (interior_subset
        (show isolated j k ∈ interior (closure U) from hk)) _ (clopen_point j k).2 rfl
      exact hxu (congrArg branch (show x = isolated j k from hx))
    · exact ⟨_, regular (clopen_point j l).compl, hn, fun h ↦ h rfl⟩
    · exact ⟨_, regular (clopen_point i k), rfl, Ne.symm hn⟩
    · exact ⟨_, regular (clopen_point i k), rfl, Ne.symm hn⟩

private theorem compact_root (S : Set ℕ) : IsCompact (root '' S) := by
  rcases S.eq_empty_or_nonempty with rfl | ⟨n, hn⟩
  · simp only [image_empty, finite_empty, Finite.isCompact]
  have ht : Tendsto root cofinite (𝓝 (root n)) := by
    intro U hu
    obtain ⟨V, hv, ho, hx⟩ := mem_nhds_iff.mp hu
    exact mem_of_superset (ho n hx).1 (preimage_mono hv)
  have hc := (ht.comp (Subtype.val_injective (p := (· ∈ S))).tendsto_cofinite
    ).isCompact_insert_range_of_cofinite
  simpa only [range_comp, Subtype.range_coe_subtype, ofPred_mem_eq,
      insert_eq_of_mem (mem_image_of_mem root hn)] using hc

/-- Cofinite subsets of the core give a counterexample to well-filteredness. -/
theorem not_wellFilteredSpace : ¬WellFilteredSpace CofiniteWhiskers := by
  have : T1Space CofiniteWhiskers := SemiHausdorffSpace.t1
  exact UltrafilterCofinite.not_wf root (fun _ _ ↦ root.inj) compact_root

end CofiniteWhiskers
end TopologyByExample

end
end _Consolidated_004

-- Source: TopologyByExample.Spaces.DeletedIntegerContinuum
section _Consolidated_005

/-!
# The continuum-sized deleted integer topology

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section
open Cardinal
namespace TopologyByExample.DeletedIntegerContinuum

/-- The deleted integer product model, with real-sized indiscrete blocks. -/
abbrev Space := ℕ × WithTopology ℝ ⊤

/-- A bijection between the discrete integers and the discrete naturals is a homeomorphism. -/
def integerNatHomeomorph : ℤ ≃ₜ ℕ where
  toEquiv := Equiv.intEquivNat
  continuous_toFun := continuous_of_discreteTopology
  continuous_invFun := continuous_of_discreteTopology

/-- The deleted integer presentation is homeomorphic to the real-block product model. -/
noncomputable def presentationHomeomorph :
    WithTopology DeletedInteger.Carrier deletedIntegerTopology ≃ₜ Space :=
  nonempty_homeomorph_deletedIntegerTopology.some.trans
    (integerNatHomeomorph.prodCongr NestedIntervalContinuum.indiscreteIntervalHomeomorph)

/-- The deleted integer topology has continuum cardinality. -/
theorem cardinality_continuum : CardinalityContinuum Space := by
  unfold CardinalityContinuum Space
  rw [mk_prod, mk_nat, mk_congr (WithTopology.equiv ℝ ⊤), mk_real,
    lift_aleph0, lift_continuum, aleph0_mul_continuum]

/-- The deleted integer topology is uncountable. -/
theorem not_countable : ¬ Countable Space := by
  intro h
  have hc := mk_le_aleph0 (α := Space)
  rw [show #Space = 𝔠 from cardinality_continuum] at hc
  exact (not_le_of_gt aleph0_lt_continuum) hc

end TopologyByExample.DeletedIntegerContinuum

end
end _Consolidated_005

-- Source: TopologyByExample.Spaces.LayerPsi
section _Consolidated_006

/-!
# A Ψ-space without clopen separation of zero sets

Each candidate separation of two level sets has its own convergent
sequence of pairs of adjacent points that violates the separation.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.LayerPsi

/-- A layer of index d has d+1 equal steps between the two distinguished heights. -/
def value (n : ℕ) : ℝ := (Nat.unpair n).2 / ((Nat.unpair n).1 + (1 : ℝ))

private theorem pair_value (d k : ℕ) : value (Nat.pair d k) = k / (d + (1 : ℝ)) := by
  simp only [value, Nat.unpair_pair]

/-- Binary colourings which put opposite colours at the two ends of each finite row. -/
def Colour := {f : ℕ → Bool // ∀ d, f (Nat.pair d 0) = true ∧
  f (Nat.pair d (d + 1)) = false}

private theorem step (f : Colour) (d : ℕ) : ∃ k ≤ d, f.val (Nat.pair d k) = true ∧
    f.val (Nat.pair d (k + 1)) = false := by
  by_contra hn
  have aux (k : ℕ) (hk : k ≤ d + 1) : f.val (Nat.pair d k) = true := by
    induction k with
    | zero => exact (f.property d).1
    | succ k ih =>
      cases he : f.val (Nat.pair d (k + 1)) with
      | true => rfl
      | false => exact (hn ⟨k, by omega, ih (by omega), he⟩).elim
  exact Bool.noConfusion ((aux _ le_rfl).symm.trans (f.property d).2)

/-- A sequence of pairs on the branch of a colouring, converging in height. -/
structure Track (f : Colour) where
  /-- Subsequence of prefix lengths. -/
  index : ℕ → ℕ
  /-- The lengths increase strictly. -/
  mono : StrictMono index
  /-- First points. -/
  red : ℕ → ℕ
  /-- Second points. -/
  blue : ℕ → ℕ
  /-- Both points are in their prescribed layer. -/
  row : ∀ n, (Nat.unpair (red n)).1 = Ellentuck.prefixCode f.val (index n) ∧
    (Nat.unpair (blue n)).1 = Ellentuck.prefixCode f.val (index n)
  /-- Consecutive positions in the finite row. -/
  adjacent : ∀ n, (Nat.unpair (red n)).2 ≤ (Nat.unpair (red n)).1 ∧
    (Nat.unpair (blue n)).2 = (Nat.unpair (red n)).2 + 1
  /-- The first point is red and the second blue. -/
  colours : ∀ n, f.val (red n) = true ∧ f.val (blue n) = false
  /-- Common limit of the two sequences of heights. -/
  level : ℝ
  /-- The red heights converge. -/
  red_limit : Tendsto (value ∘ red) atTop (𝓝 level)
  /-- The blue heights converge. -/
  blue_limit : Tendsto (value ∘ blue) atTop (𝓝 level)

/-- The two heights differ by a quantity tending to zero. Compactness yields a common limit. -/
theorem track_exists (f : Colour) : Nonempty (Track f) := by
  let d := Ellentuck.prefixCode f.val
  choose k hk hc using fun n ↦ step f (d n)
  let s (n : ℕ) := Nat.pair (d n) (k n)
  let t (n : ℕ) := Nat.pair (d n) (k n + 1)
  have hb (n : ℕ) : value (s n) ∈ Icc (0 : ℝ) 1 := by
    rw [show s n = _ from rfl, pair_value]
    refine ⟨by positivity, (div_le_one (by positivity : 0 < (d n : ℝ) + 1)).mpr ?_⟩
    exact_mod_cast (hk n).trans (Nat.le_succ _)
  obtain ⟨x, _, φ, hφ, hs⟩ := isCompact_Icc.tendsto_subseq hb
  have hd : Tendsto d atTop atTop := by
    rw [Nat.cofinite_eq_atTop.symm]
    exact (Ellentuck.prefixCode_injective f.val).tendsto_cofinite
  have ht : Tendsto (value ∘ (t ∘ φ)) atTop (𝓝 x) := by
    have h := hs.add ((tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ)).comp
      (hd.comp hφ.tendsto_atTop))
    rw [add_zero] at h
    exact h.congr fun n ↦ by simp only [pair_value, Function.comp_apply, one_div, Nat.cast_add,
        Nat.cast_one, add_div, s, t]
  exact ⟨φ, hφ, s ∘ φ, t ∘ φ, fun _ ↦ by simp [s, t, d],
    fun n ↦ by simpa [s, t] using hk (φ n), fun _ ↦ hc _, x, hs, ht⟩

/-- Fix one such sequence of pairs for each colouring. -/
def track (f : Colour) : Track f := Classical.choice (track_exists f)

/-- The subset of isolated points assigned to each colouring. -/
def points (f : Colour) : Set ℕ := range (track f).red ∪ range (track f).blue

private theorem layers_injective (f : Colour) :
    Function.Injective (Ellentuck.prefixCode f.val ∘ (track f).index) :=
  (Ellentuck.prefixCode_injective f.val).comp (track f).mono.injective

private theorem red_injective (f : Colour) : Function.Injective (track f).red := by
  intro n m h
  apply layers_injective f
  simpa only [Function.comp_apply, ← ((track f).row _).1] using
    congrArg (fun a ↦ (Nat.unpair a).1) h

private theorem blue_injective (f : Colour) : Function.Injective (track f).blue := by
  intro n m h
  apply layers_injective f
  simpa only [Function.comp_apply, ← ((track f).row _).2] using
    congrArg (fun a ↦ (Nat.unpair a).1) h

private theorem finite_exceptions (f : Colour) (U : Set ℕ)
    (hr : ∀ᶠ n in atTop, (track f).red n ∈ U)
    (hb : ∀ᶠ n in atTop, (track f).blue n ∈ U) : (points f \ U).Finite := by
  obtain ⟨k, hk⟩ := eventually_atTop.mp (hr.and hb)
  refine (((finite_Iio k).image (track f).red).union ((finite_Iio k).image
    (track f).blue)).subset ?_
  rintro x ⟨(⟨n, rfl⟩ | ⟨n, rfl⟩), hn⟩
  · exact .inl ⟨n, lt_of_not_ge fun he ↦ hn (hk n he).1, rfl⟩
  exact .inr ⟨n, lt_of_not_ge fun he ↦ hn (hk n he).2, rfl⟩

private theorem finite_inter {f g : Colour} (hfg : f ≠ g) :
    (points f ∩ points g).Finite := by
  obtain ⟨k, hk⟩ := Function.ne_iff.mp (show f.val ≠ g.val from fun h ↦ hfg (Subtype.ext h))
  have hn {n x : ℕ} (h : k < (track f).index n)
      (he : (Nat.unpair x).1 = Ellentuck.prefixCode f.val ((track f).index n)) :
      x ∉ points g := by
    rintro (⟨m, rfl⟩ | ⟨m, rfl⟩)
    · exact hk (Ellentuck.prefixCode_agree (he.symm.trans ((track g).row m).1) h)
    exact hk (Ellentuck.prefixCode_agree (he.symm.trans ((track g).row m).2) h)
  have hh := (track f).mono.tendsto_atTop.eventually (eventually_gt_atTop k)
  simpa using finite_exceptions f (points g)ᶜ
    (hh.mono fun n h ↦ hn h ((track f).row n).1)
    (hh.mono fun n h ↦ hn h ((track f).row n).2)

/-- The almost disjoint family of sets of pairs. -/
def family : Set (Set ℕ) := range points

/-- Each member is infinite and distinct members meet in a finite set. -/
theorem almost_disjoint : (∀ A ∈ family, A.Infinite) ∧
    family.Pairwise fun A B ↦ (A ∩ B).Finite := by
  constructor
  · rintro _ ⟨f, rfl⟩
    exact (infinite_range_of_injective (red_injective f)).mono subset_union_left
  rintro _ ⟨f, rfl⟩ _ ⟨g, rfl⟩ hn
  exact finite_inter (fun h ↦ hn (congrArg points h))

/-- The Ψ-space obtained by attaching a point for each chosen set of pairs. -/
abbrev Space := PsiSpace family

open PsiSpace

instance : Nontrivial Space := ⟨nat 0, nat 1, by simp⟩

instance : T2Space Space := t2Space almost_disjoint.2

instance : ZeroDimensionalSpace Space := zeroDimensionalSpace almost_disjoint.2

instance : SeparableSpace Space := separableSpace almost_disjoint.1

instance : LocallyCountableSpace Space := by
  constructor
  rintro (n | A)
  · exact ⟨_, (isOpen_singleton_nat n).mem_nhds rfl, countable_singleton _⟩
  exact ⟨_, (isOpen_basic A ∅).mem_nhds (mem_basic A ∅), (countable_singleton _).union
    ((to_countable _).image _)⟩

instance : PrespectralSpace Space := by
  constructor
  refine isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ h.1) ?_
  rintro (n | A) U hx hu
  · exact ⟨_, ⟨isOpen_singleton_nat n, isCompact_singleton⟩, rfl, singleton_subset_iff.mpr hx⟩
  obtain ⟨F, hf⟩ := exists_basic_subset hu hx
  exact ⟨_, ⟨isOpen_basic A F, isCompact_basic A F⟩, mem_basic A F, hf⟩

/-- The first derivative lies in the discrete subspace of added points. -/
theorem finite_rank : FiniteCantorBendixsonRankSpace Space := by
  have hn (n : ℕ) : nat n ∉ cbDerivedSet (univ : Set Space) := by
    intro h
    obtain ⟨_, hx, _, hx'⟩ := mem_closure_iff.mp h.2 _ (isOpen_singleton_nat n) rfl
    exact hx' hx
  refine ⟨2, eq_empty_iff_forall_notMem.mpr ?_⟩
  rintro (n | A) hx
  · exact hn n hx.1
  obtain ⟨(n | B), hm, hy, hy'⟩ :=
    mem_closure_iff.mp hx.2 _ (isOpen_basic A ∅) (mem_basic A ∅)
  · exact hn n hy
  exact hy' (congrArg PsiSpace.point (inr_mem_basic_iff.mp hm))

/-- The height on the isolated points extends to the limiting height on each added point. -/
def height : Space → ℝ
  | nat n => value n
  | point A => (track (Classical.choose A.property)).level

/-- Any neighbourhood of the assigned limiting height contains both tails. -/
theorem continuous_height : Continuous height := by
  refine continuous_def.mpr fun U hu ↦ isOpen_iff.mpr fun A ha ↦ ?_
  let f : Colour := Classical.choose A.property
  have he : points f = A.val := Classical.choose_spec A.property
  have ht := hu.mem_nhds (show (track f).level ∈ U from ha)
  rw [← he]
  exact finite_exceptions f _ ((track f).red_limit.eventually ht)
    ((track f).blue_limit.eventually ht)

/-- A putative clopen separator determines a colouring defeated by its own added point. -/
theorem not_strong : ¬ StronglyZeroDimensionalSpace Space := by
  classical
  intro h
  let A := height ⁻¹' {0}
  let B := (fun x ↦ height x - 1) ⁻¹' {0}
  have hd : Disjoint A B := disjoint_left.mpr fun _ ha hb ↦
    zero_ne_one ((show _ = (0 : ℝ) from ha).symm.trans (sub_eq_zero.mp hb))
  obtain ⟨U, hu, ha, hb⟩ := h.out A B ⟨_, continuous_height, rfl⟩
    ⟨_, continuous_height.sub continuous_const, rfl⟩ hd
  let f : Colour := ⟨fun n ↦ decide (nat n ∈ U), fun d ↦ by
    refine ⟨decide_eq_true (ha ?_), decide_eq_false (hb ?_)⟩
    · change value (Nat.pair d 0) = 0
      simp only [pair_value, CharP.cast_eq_zero, zero_div]
    change value (Nat.pair d (d + 1)) - 1 = 0
    rw [pair_value, Nat.cast_add, Nat.cast_one, div_self (by positivity), sub_self]⟩
  let p : family := ⟨points f, f, rfl⟩
  by_cases hp : point p ∈ U
  · have ht : (range (track f).blue).Finite := (isOpen_iff.mp hu.isOpen p hp).subset (by
      rintro _ ⟨n, rfl⟩
      exact ⟨.inr ⟨n, rfl⟩, of_decide_eq_false ((track f).colours n).2⟩)
    exact infinite_range_of_injective (blue_injective f) ht
  have ht : (range (track f).red).Finite :=
    (isOpen_iff.mp hu.isClosed.isOpen_compl p hp).subset (by
      rintro _ ⟨n, rfl⟩
      exact ⟨.inl ⟨n, rfl⟩, fun hn ↦ hn (of_decide_eq_true ((track f).colours n).1)⟩)
  exact infinite_range_of_injective (red_injective f) ht

end TopologyByExample.LayerPsi

end
end _Consolidated_006

-- Source: TopologyByExample.Spaces.PsiTwoLimit
section _Consolidated_007

/-!
# The two-limit Psi-type space `Ψ₂`

The space consists of isolated points `a_{m,k}` (private to column `m`), `b_{n,k}` (private to
row `n`), and `d_{m,n}` (shared by column `m` and row `n`), together with column limits `p_m`,
row limits `q_n`, and two top limits `c` (of the columns) and `r` (of the rows).

Every point has a neighbourhood base of compact open sets, so the space is locally compact (and
hence core-compact). The private points make the basic column/row sets and tails regular open,
giving semi-Hausdorff separation. However, `d_{n,n}` converges to both `c` and `r`, so the space
fails unique sequential limits, weak Hausdorffness (and hence CGWH), and closed retracts.

This file was written by Gemini (Google's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.SatW2PsiTwoLimit

/-- Points of the two-limit Psi-type space `Ψ₂`. -/
inductive Space where
  /-- Isolated point private to column `m`. -/
  | colPriv : ℕ → ℕ → Space
  /-- Isolated point private to row `n`. -/
  | rowPriv : ℕ → ℕ → Space
  /-- Isolated point shared by column `m` and row `n`. -/
  | diag : ℕ → ℕ → Space
  /-- Limit point of column `m`. -/
  | colLim : ℕ → Space
  /-- Limit point of row `n`. -/
  | rowLim : ℕ → Space
  /-- Limit point of the columns. -/
  | topCol : Space
  /-- Limit point of the rows. -/
  | topRow : Space
deriving DecidableEq

instance : Nonempty Space := ⟨.topCol⟩

instance : Nontrivial Space := ⟨⟨.topCol, .topRow, by decide⟩⟩

/-- The full `m`-th column `{p_m} ∪ {a_{m,k}} ∪ {d_{m,n}}`. -/
def colSet (m : ℕ) : Set Space :=
  {x | x = .colLim m ∨ (∃ k, x = .colPriv m k) ∨ (∃ n, x = .diag m n)}

/-- The full `n`-th row `{q_n} ∪ {b_{n,k}} ∪ {d_{m,n}}`. -/
def rowSet (n : ℕ) : Set Space :=
  {x | x = .rowLim n ∨ (∃ k, x = .rowPriv n k) ∨ (∃ m, x = .diag m n)}

/-- Basic neighbourhood `{c} ∪ ⋃_{m ≥ N} colSet m` of `c`. -/
def colTail (N : ℕ) : Set Space :=
  {x | x = .topCol ∨ ∃ m ≥ N, x ∈ colSet m}

/-- Basic neighbourhood `{r} ∪ ⋃_{n ≥ N} rowSet n` of `r`. -/
def rowTail (N : ℕ) : Set Space :=
  {x | x = .topRow ∨ ∃ n ≥ N, x ∈ rowSet n}

instance : TopologicalSpace Space where
  IsOpen U :=
    (∀ m, Space.colLim m ∈ U →
      {k | Space.colPriv m k ∉ U}.Finite ∧ {n | Space.diag m n ∉ U}.Finite) ∧
    (∀ n, Space.rowLim n ∈ U →
      {k | Space.rowPriv n k ∉ U}.Finite ∧ {m | Space.diag m n ∉ U}.Finite) ∧
    (Space.topCol ∈ U → ∃ N, colTail N ⊆ U) ∧
    (Space.topRow ∈ U → ∃ N, rowTail N ⊆ U)
  isOpen_univ :=
    ⟨fun _ _ ↦ ⟨by simp, by simp⟩, fun _ _ ↦ ⟨by simp, by simp⟩,
     fun _ ↦ ⟨0, subset_univ _⟩, fun _ ↦ ⟨0, subset_univ _⟩⟩
  isOpen_inter U V hU hV := by
    refine ⟨fun m ⟨hmU, hmV⟩ ↦ ?_, fun n ⟨hnU, hnV⟩ ↦ ?_,
            fun ⟨hU', hV'⟩ ↦ ?_, fun ⟨hU', hV'⟩ ↦ ?_⟩
    · have ⟨h1, h2⟩ := hU.1 m hmU
      have ⟨h3, h4⟩ := hV.1 m hmV
      refine ⟨(h1.union h3).subset fun k hk ↦ ?_, (h2.union h4).subset fun n hn ↦ ?_⟩
      · simp only [mem_inter_iff, not_and_or] at hk
        exact hk
      · simp only [mem_inter_iff, not_and_or] at hn
        exact hn
    · have ⟨h1, h2⟩ := hU.2.1 n hnU
      have ⟨h3, h4⟩ := hV.2.1 n hnV
      refine ⟨(h1.union h3).subset fun k hk ↦ ?_, (h2.union h4).subset fun m hm ↦ ?_⟩
      · simp only [mem_inter_iff, not_and_or] at hk
        exact hk
      · simp only [mem_inter_iff, not_and_or] at hm
        exact hm
    · obtain ⟨N₁, hN₁⟩ := hU.2.2.1 hU'
      obtain ⟨N₂, hN₂⟩ := hV.2.2.1 hV'
      refine ⟨max N₁ N₂, fun x hx ↦ ⟨hN₁ ?_, hN₂ ?_⟩⟩
      · rcases hx with rfl | ⟨m, hm, hxm⟩
        · exact Or.inl rfl
        · exact Or.inr ⟨m, (le_max_left _ _).trans hm, hxm⟩
      · rcases hx with rfl | ⟨m, hm, hxm⟩
        · exact Or.inl rfl
        · exact Or.inr ⟨m, (le_max_right _ _).trans hm, hxm⟩
    · obtain ⟨N₁, hN₁⟩ := hU.2.2.2 hU'
      obtain ⟨N₂, hN₂⟩ := hV.2.2.2 hV'
      refine ⟨max N₁ N₂, fun x hx ↦ ⟨hN₁ ?_, hN₂ ?_⟩⟩
      · rcases hx with rfl | ⟨n, hn, hxn⟩
        · exact Or.inl rfl
        · exact Or.inr ⟨n, (le_max_left _ _).trans hn, hxn⟩
      · rcases hx with rfl | ⟨n, hn, hxn⟩
        · exact Or.inl rfl
        · exact Or.inr ⟨n, (le_max_right _ _).trans hn, hxn⟩
  isOpen_sUnion S hS := by
    refine ⟨fun m ⟨U, hUS, hmU⟩ ↦ ?_, fun n ⟨U, hUS, hnU⟩ ↦ ?_,
            fun ⟨U, hUS, hU'⟩ ↦ ?_, fun ⟨U, hUS, hU'⟩ ↦ ?_⟩
    · have ⟨h1, h2⟩ := (hS U hUS).1 m hmU
      exact ⟨h1.subset fun k hk hU ↦ hk ⟨U, hUS, hU⟩, h2.subset fun n hn hU ↦ hn ⟨U, hUS, hU⟩⟩
    · have ⟨h1, h2⟩ := (hS U hUS).2.1 n hnU
      exact ⟨h1.subset fun k hk hU ↦ hk ⟨U, hUS, hU⟩, h2.subset fun m hm hU ↦ hm ⟨U, hUS, hU⟩⟩
    · obtain ⟨N, hN⟩ := (hS U hUS).2.2.1 hU'
      exact ⟨N, hN.trans (subset_sUnion_of_mem hUS)⟩
    · obtain ⟨N, hN⟩ := (hS U hUS).2.2.2 hU'
      exact ⟨N, hN.trans (subset_sUnion_of_mem hUS)⟩

/-- Predicate identifying the isolated points of `Space`. -/
def isIsolatedPt : Space → Prop
  | .colPriv _ _ => True
  | .rowPriv _ _ => True
  | .diag _ _ => True
  | _ => False

theorem isOpen_singleton_of_isIsolatedPt {x : Space} (hx : isIsolatedPt x) :
    IsOpen ({x} : Set Space) := by
  cases x <;> try exact hx.elim
  all_goals
    exact ⟨fun m hm ↦ (by cases hm), fun n hn ↦ (by cases hn),
           fun h ↦ (by cases h), fun h ↦ (by cases h)⟩

theorem mem_of_mem_closure_of_isIsolatedPt {x : Space} {S : Set Space}
    (hcl : x ∈ closure S) (hx : isIsolatedPt x) : x ∈ S := by
  obtain ⟨z, hz1, hz2⟩ := mem_closure_iff.mp hcl _ (isOpen_singleton_of_isIsolatedPt hx) rfl
  rw [mem_singleton_iff] at hz1
  exact hz1 ▸ hz2

theorem isClosed_singleton_of_isIsolatedPt {x : Space} (hx : isIsolatedPt x) :
    IsClosed ({x} : Set Space) := by
  rw [← isOpen_compl_iff]
  cases x with
  | colPriv m k =>
    refine ⟨fun m' _ ↦ ⟨?_, by simp⟩, fun n _ ↦ ⟨by simp, by simp⟩, ?_, ?_⟩
    · exact (finite_singleton k).subset fun j hj ↦ by
        simp only [mem_compl_iff, mem_singleton_iff, not_not] at hj
        exact (Space.colPriv.inj hj).2
    · refine fun _ ↦ ⟨m + 1, fun z hz hzx ↦ ?_⟩
      subst hzx
      rcases hz with h | ⟨m', hm', h1 | ⟨k', hk'⟩ | ⟨n', hn'⟩⟩
      · cases h
      · cases h1
      · have := (Space.colPriv.inj hk').1; omega
      · cases hn'
    · refine fun _ ↦ ⟨0, fun z hz hzx ↦ ?_⟩
      subst hzx
      rcases hz with h | ⟨n', -, h1 | ⟨k', hk'⟩ | ⟨m', hm'⟩⟩ <;> cases ‹_›
  | rowPriv n k =>
    refine ⟨fun m _ ↦ ⟨by simp, by simp⟩, fun n' _ ↦ ⟨?_, by simp⟩, ?_, ?_⟩
    · exact (finite_singleton k).subset fun j hj ↦ by
        simp only [mem_compl_iff, mem_singleton_iff, not_not] at hj
        exact (Space.rowPriv.inj hj).2
    · refine fun _ ↦ ⟨0, fun z hz hzx ↦ ?_⟩
      subst hzx
      rcases hz with h | ⟨m', -, h1 | ⟨k', hk'⟩ | ⟨n', hn'⟩⟩ <;> cases ‹_›
    · refine fun _ ↦ ⟨n + 1, fun z hz hzx ↦ ?_⟩
      subst hzx
      rcases hz with h | ⟨n', hn', h1 | ⟨k', hk'⟩ | ⟨m', hm'⟩⟩
      · cases h
      · cases h1
      · have := (Space.rowPriv.inj hk').1; omega
      · cases hm'
  | diag m n =>
    refine ⟨fun m' _ ↦ ⟨by simp, ?_⟩, fun n' _ ↦ ⟨by simp, ?_⟩, ?_, ?_⟩
    · exact (finite_singleton n).subset fun j hj ↦ by
        simp only [mem_compl_iff, mem_singleton_iff, not_not] at hj
        exact (Space.diag.inj hj).2
    · exact (finite_singleton m).subset fun i hi ↦ by
        simp only [mem_compl_iff, mem_singleton_iff, not_not] at hi
        exact (Space.diag.inj hi).1
    · refine fun _ ↦ ⟨m + 1, fun z hz hzx ↦ ?_⟩
      subst hzx
      rcases hz with h | ⟨m', hm', h1 | ⟨k', hk'⟩ | ⟨n', hn'⟩⟩
      · cases h
      · cases h1
      · cases hk'
      · have := (Space.diag.inj hn').1; omega
    · refine fun _ ↦ ⟨n + 1, fun z hz hzx ↦ ?_⟩
      subst hzx
      rcases hz with h | ⟨n', hn', h1 | ⟨k', hk'⟩ | ⟨m', hm'⟩⟩
      · cases h
      · cases h1
      · cases hk'
      · have := (Space.diag.inj hm').2; omega
  | _ => exact hx.elim

theorem isOpen_colSet (m : ℕ) : IsOpen (colSet m) := by
  refine ⟨fun m' hm' ↦ ?_, fun n hn ↦ ?_, fun h ↦ ?_, fun h ↦ ?_⟩
  · rcases hm' with h | ⟨k, hk⟩ | ⟨n, hn⟩
    · cases h
      exact ⟨by simp [colSet], by simp [colSet]⟩
    · cases hk
    · cases hn
  · rcases hn with h | ⟨k, hk⟩ | ⟨n', hn'⟩ <;> cases ‹_›
  · rcases h with h | ⟨k, hk⟩ | ⟨n', hn'⟩ <;> cases ‹_›
  · rcases h with h | ⟨k, hk⟩ | ⟨n', hn'⟩ <;> cases ‹_›

theorem isOpen_rowSet (n : ℕ) : IsOpen (rowSet n) := by
  refine ⟨fun m hm ↦ ?_, fun n' hn' ↦ ?_, fun h ↦ ?_, fun h ↦ ?_⟩
  · rcases hm with h | ⟨k, hk⟩ | ⟨m', hm'⟩ <;> cases ‹_›
  · rcases hn' with h | ⟨k, hk⟩ | ⟨m, hm⟩
    · cases h
      exact ⟨by simp [rowSet], by simp [rowSet]⟩
    · cases hk
    · cases hm
  · rcases h with h | ⟨k, hk⟩ | ⟨m', hm'⟩ <;> cases ‹_›
  · rcases h with h | ⟨k, hk⟩ | ⟨m', hm'⟩ <;> cases ‹_›

theorem isOpen_colTail (N : ℕ) : IsOpen (colTail N) := by
  refine ⟨fun m hm ↦ ?_, fun n hn ↦ ?_, fun _ ↦ ⟨N, subset_rfl⟩, fun h ↦ ?_⟩
  · rcases hm with h | ⟨m', hm', h1 | ⟨k, hk⟩ | ⟨n, hn⟩⟩
    · cases h
    · cases h1
      refine ⟨?_, ?_⟩
      · have : {k | Space.colPriv m k ∉ colTail N} = ∅ := by
          ext k; simp only [colTail, ge_iff_le, colSet, mem_ofPred_eq, reduceCtorEq,
              Space.colPriv.injEq, exists_and_left, ↓existsAndEq, and_true, exists_const, or_false,
              false_or, exists_eq_right', hm', or_true, not_true_eq_false, ofPred_false,
              mem_empty_iff_false]
        simp only [this, finite_empty]
      · have : {n | Space.diag m n ∉ colTail N} = ∅ := by
          ext n; simp only [colTail, ge_iff_le, colSet, mem_ofPred_eq, reduceCtorEq, exists_const,
              Space.diag.injEq, exists_and_left, ↓existsAndEq, and_true, false_or,
              exists_eq_right', hm', or_true, not_true_eq_false, ofPred_false, mem_empty_iff_false]
        simp only [this, finite_empty]
    · cases hk
    · cases hn
  · rcases hn with h | ⟨m', -, h1 | ⟨k, hk⟩ | ⟨n', hn'⟩⟩ <;> cases ‹_›
  · rcases h with h | ⟨m', -, h1 | ⟨k, hk⟩ | ⟨n', hn'⟩⟩ <;> cases ‹_›

theorem isOpen_rowTail (N : ℕ) : IsOpen (rowTail N) := by
  refine ⟨fun m hm ↦ ?_, fun n hn ↦ ?_, fun h ↦ ?_, fun _ ↦ ⟨N, subset_rfl⟩⟩
  · rcases hm with h | ⟨n', -, h1 | ⟨k, hk⟩ | ⟨m', hm'⟩⟩ <;> cases ‹_›
  · rcases hn with h | ⟨n', hn', h1 | ⟨k, hk⟩ | ⟨m, hm⟩⟩
    · cases h
    · cases h1
      refine ⟨?_, ?_⟩
      · have : {k | Space.rowPriv n k ∉ rowTail N} = ∅ := by
          ext k; simp only [rowTail, ge_iff_le, rowSet, mem_ofPred_eq, reduceCtorEq,
              Space.rowPriv.injEq, exists_and_left, ↓existsAndEq, and_true, exists_const, or_false,
              false_or, exists_eq_right', hn', or_true, not_true_eq_false, ofPred_false,
              mem_empty_iff_false]
        simp only [this, finite_empty]
      · have : {m | Space.diag m n ∉ rowTail N} = ∅ := by
          ext m; simp only [rowTail, ge_iff_le, rowSet, mem_ofPred_eq, reduceCtorEq, exists_const,
              Space.diag.injEq, exists_and_right, ↓existsAndEq, true_and, false_or,
              exists_eq_right', hn', or_true, not_true_eq_false, ofPred_false, mem_empty_iff_false]
        simp only [this, finite_empty]
    · cases hk
    · cases hm
  · rcases h with h | ⟨n', -, h1 | ⟨k, hk⟩ | ⟨m', hm'⟩⟩ <;> cases ‹_›

/-- Every subset of `colSet m` containing `colLim m` is compact. -/
theorem isCompact_colSub {m : ℕ} {S : Set Space} (hS : S ⊆ colSet m) (hlim : Space.colLim m ∈ S) :
    IsCompact S := by
  classical
  rw [isCompact_iff_finite_subcover]
  intro ι U hU hcov
  obtain ⟨i₀, hi₀⟩ := mem_iUnion.mp (hcov hlim)
  have ⟨hf1, hf2⟩ := (hU i₀).1 m hi₀
  have hdiff : (S \ U i₀).Finite := by
    refine ((hf1.image (Space.colPriv m)).union (hf2.image (Space.diag m))).subset ?_
    rintro x ⟨hxS, hxU⟩
    rcases hS hxS with rfl | ⟨k, rfl⟩ | ⟨n, rfl⟩
    · exact (hxU hi₀).elim
    · exact Or.inl ⟨k, hxU, rfl⟩
    · exact Or.inr ⟨n, hxU, rfl⟩
  have hc : IsCompact (S \ U i₀) := hdiff.isCompact
  obtain ⟨t, ht⟩ := hc.elim_finite_subcover U hU fun x hx ↦ hcov hx.1
  refine ⟨insert i₀ t, fun x hx ↦ ?_⟩
  by_cases hx0 : x ∈ U i₀
  · exact mem_iUnion₂.mpr ⟨i₀, Finset.mem_insert_self _ _, hx0⟩
  · obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp (ht ⟨hx, hx0⟩)
    exact mem_iUnion₂.mpr ⟨i, Finset.mem_insert_of_mem hi, hxi⟩

/-- Every subset of `rowSet n` containing `rowLim n` is compact. -/
theorem isCompact_rowSub {n : ℕ} {S : Set Space} (hS : S ⊆ rowSet n) (hlim : Space.rowLim n ∈ S) :
    IsCompact S := by
  classical
  rw [isCompact_iff_finite_subcover]
  intro ι U hU hcov
  obtain ⟨i₀, hi₀⟩ := mem_iUnion.mp (hcov hlim)
  have ⟨hf1, hf2⟩ := (hU i₀).2.1 n hi₀
  have hdiff : (S \ U i₀).Finite := by
    refine ((hf1.image (Space.rowPriv n)).union (hf2.image (fun m ↦ Space.diag m n))).subset ?_
    rintro x ⟨hxS, hxU⟩
    rcases hS hxS with rfl | ⟨k, rfl⟩ | ⟨m, rfl⟩
    · exact (hxU hi₀).elim
    · exact Or.inl ⟨k, hxU, rfl⟩
    · exact Or.inr ⟨m, hxU, rfl⟩
  have hc : IsCompact (S \ U i₀) := hdiff.isCompact
  obtain ⟨t, ht⟩ := hc.elim_finite_subcover U hU fun x hx ↦ hcov hx.1
  refine ⟨insert i₀ t, fun x hx ↦ ?_⟩
  by_cases hx0 : x ∈ U i₀
  · exact mem_iUnion₂.mpr ⟨i₀, Finset.mem_insert_self _ _, hx0⟩
  · obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp (ht ⟨hx, hx0⟩)
    exact mem_iUnion₂.mpr ⟨i, Finset.mem_insert_of_mem hi, hxi⟩

/-- Every basic neighbourhood `colTail N` of `c` is compact. -/
theorem isCompact_colTail (N : ℕ) : IsCompact (colTail N) := by
  classical
  rw [isCompact_iff_finite_subcover]
  intro ι U hU hcov
  obtain ⟨i₀, hi₀⟩ := mem_iUnion.mp (hcov (Or.inl rfl : Space.topCol ∈ colTail N))
  obtain ⟨M, hM⟩ := (hU i₀).2.2.1 hi₀
  have hrem : IsCompact (⋃ m ∈ Finset.Ico N M, colSet m) :=
    (Finset.Ico N M).isCompact_biUnion fun m _ ↦ isCompact_colSub subset_rfl (Or.inl rfl)
  have hsub : colTail N \ U i₀ ⊆ ⋃ m ∈ Finset.Ico N M, colSet m := by
    rintro x ⟨hxN, hxU⟩
    rcases hxN with rfl | ⟨m, hmN, hxm⟩
    · exact (hxU hi₀).elim
    · by_cases hmM : m < M
      · exact mem_iUnion₂.mpr ⟨m, Finset.mem_Ico.mpr ⟨hmN, hmM⟩, hxm⟩
      · exact (hxU (hM (Or.inr ⟨m, not_lt.mp hmM, hxm⟩))).elim
  obtain ⟨t, ht⟩ := hrem.elim_finite_subcover U hU fun x hx ↦ by
    obtain ⟨m, hm, hxm⟩ := mem_iUnion₂.mp hx
    exact hcov (Or.inr ⟨m, (Finset.mem_Ico.mp hm).1, hxm⟩)
  refine ⟨insert i₀ t, fun x hx ↦ ?_⟩
  by_cases hx0 : x ∈ U i₀
  · exact mem_iUnion₂.mpr ⟨i₀, Finset.mem_insert_self _ _, hx0⟩
  · obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp (ht (hsub ⟨hx, hx0⟩))
    exact mem_iUnion₂.mpr ⟨i, Finset.mem_insert_of_mem hi, hxi⟩

/-- Every basic neighbourhood `rowTail N` of `r` is compact. -/
theorem isCompact_rowTail (N : ℕ) : IsCompact (rowTail N) := by
  classical
  rw [isCompact_iff_finite_subcover]
  intro ι U hU hcov
  obtain ⟨i₀, hi₀⟩ := mem_iUnion.mp (hcov (Or.inl rfl : Space.topRow ∈ rowTail N))
  obtain ⟨M, hM⟩ := (hU i₀).2.2.2 hi₀
  have hrem : IsCompact (⋃ n ∈ Finset.Ico N M, rowSet n) :=
    (Finset.Ico N M).isCompact_biUnion fun n _ ↦ isCompact_rowSub subset_rfl (Or.inl rfl)
  have hsub : rowTail N \ U i₀ ⊆ ⋃ n ∈ Finset.Ico N M, rowSet n := by
    rintro x ⟨hxN, hxU⟩
    rcases hxN with rfl | ⟨n, hnN, hxn⟩
    · exact (hxU hi₀).elim
    · by_cases hnM : n < M
      · exact mem_iUnion₂.mpr ⟨n, Finset.mem_Ico.mpr ⟨hnN, hnM⟩, hxn⟩
      · exact (hxU (hM (Or.inr ⟨n, not_lt.mp hnM, hxn⟩))).elim
  obtain ⟨t, ht⟩ := hrem.elim_finite_subcover U hU fun x hx ↦ by
    obtain ⟨n, hn, hxn⟩ := mem_iUnion₂.mp hx
    exact hcov (Or.inr ⟨n, (Finset.mem_Ico.mp hn).1, hxn⟩)
  refine ⟨insert i₀ t, fun x hx ↦ ?_⟩
  by_cases hx0 : x ∈ U i₀
  · exact mem_iUnion₂.mpr ⟨i₀, Finset.mem_insert_self _ _, hx0⟩
  · obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp (ht (hsub ⟨hx, hx0⟩))
    exact mem_iUnion₂.mpr ⟨i, Finset.mem_insert_of_mem hi, hxi⟩

/-- Every point has a base of compact open neighbourhoods, so `Space` is locally compact. -/
instance locallyCompactSpace : LocallyCompactSpace Space := by
  refine ⟨fun x U hU ↦ ?_⟩
  obtain ⟨V, hVU, hVopen, hxV⟩ := mem_nhds_iff.mp hU
  cases x with
  | colPriv m k =>
    refine ⟨{Space.colPriv m k}, ?_, by simpa using hVU hxV, isCompact_singleton⟩
    exact (isOpen_singleton_of_isIsolatedPt (x := Space.colPriv m k) trivial).mem_nhds rfl
  | rowPriv n k =>
    refine ⟨{Space.rowPriv n k}, ?_, by simpa using hVU hxV, isCompact_singleton⟩
    exact (isOpen_singleton_of_isIsolatedPt (x := Space.rowPriv n k) trivial).mem_nhds rfl
  | diag m n =>
    refine ⟨{Space.diag m n}, ?_, by simpa using hVU hxV, isCompact_singleton⟩
    exact (isOpen_singleton_of_isIsolatedPt (x := Space.diag m n) trivial).mem_nhds rfl
  | colLim m =>
    refine ⟨colSet m ∩ V, ((isOpen_colSet m).inter hVopen).mem_nhds ⟨Or.inl rfl, hxV⟩,
      inter_subset_right.trans hVU, isCompact_colSub inter_subset_left ⟨Or.inl rfl, hxV⟩⟩
  | rowLim n =>
    refine ⟨rowSet n ∩ V, ((isOpen_rowSet n).inter hVopen).mem_nhds ⟨Or.inl rfl, hxV⟩,
      inter_subset_right.trans hVU, isCompact_rowSub inter_subset_left ⟨Or.inl rfl, hxV⟩⟩
  | topCol =>
    obtain ⟨N, hN⟩ := hVopen.2.2.1 hxV
    exact ⟨colTail N, (isOpen_colTail N).mem_nhds (Or.inl rfl), hN.trans hVU, isCompact_colTail N⟩
  | topRow =>
    obtain ⟨N, hN⟩ := hVopen.2.2.2 hxV
    exact ⟨rowTail N, (isOpen_rowTail N).mem_nhds (Or.inl rfl), hN.trans hVU, isCompact_rowTail N⟩

/-- `colSet m` is regular open. -/
theorem isRegularOpen_colSet (m : ℕ) : IsRegularOpen (colSet m) := by
  rw [isRegularOpen_iff]
  apply subset_antisymm _ (interior_maximal subset_closure (isOpen_colSet m))
  intro x hx
  have hcl : x ∈ closure (colSet m) := interior_subset hx
  cases x with
  | colPriv m' k => exact mem_of_mem_closure_of_isIsolatedPt hcl trivial
  | rowPriv n k => exact mem_of_mem_closure_of_isIsolatedPt hcl trivial
  | diag m' n => exact mem_of_mem_closure_of_isIsolatedPt hcl trivial
  | colLim m' =>
    obtain ⟨z, hz1, hz2⟩ := mem_closure_iff.mp hcl _ (isOpen_colSet m') (Or.inl rfl)
    have hm : m' = m := by
      rcases hz1 with rfl | ⟨k, rfl⟩ | ⟨n, rfl⟩ <;> rcases hz2 with h | ⟨k', h⟩ | ⟨n', h⟩ <;>
        simp_all
    exact Or.inl (congrArg Space.colLim hm)
  | rowLim n =>
    have hopen : IsOpen (interior (closure (colSet m))) := isOpen_interior
    obtain ⟨hf1, -⟩ := hopen.2.1 n hx
    obtain ⟨k, hk⟩ := Set.Infinite.nonempty (Set.infinite_univ.sdiff hf1)
    have hpriv : Space.rowPriv n k ∈ closure (colSet m) := by
      have : Space.rowPriv n k ∈ interior (closure (colSet m)) := by
        by_contra hnot
        exact hk.2 hnot
      exact interior_subset this
    have hmem := mem_of_mem_closure_of_isIsolatedPt hpriv trivial
    rcases hmem with h1 | ⟨k', h2⟩ | ⟨n', h3⟩ <;> cases ‹_›
  | topCol =>
    obtain ⟨z, hz1, hz2⟩ := mem_closure_iff.mp hcl _ (isOpen_colTail (m + 1)) (Or.inl rfl)
    rcases hz1 with rfl | ⟨m', hm', h1 | ⟨k, rfl⟩ | ⟨n, rfl⟩⟩
    · rcases hz2 with h | ⟨k, h⟩ | ⟨n, h⟩ <;> cases h
    · subst h1
      rcases hz2 with h | ⟨k, h⟩ | ⟨n, h⟩
      · have := Space.colLim.inj h; omega
      · cases h
      · cases h
    · rcases hz2 with h | ⟨k', h⟩ | ⟨n', h⟩
      · cases h
      · have := (Space.colPriv.inj h).1; omega
      · cases h
    · rcases hz2 with h | ⟨k', h⟩ | ⟨n', h⟩
      · cases h
      · cases h
      · have := (Space.diag.inj h).1; omega
  | topRow =>
    obtain ⟨N, hN⟩ := (isOpen_interior : IsOpen (interior (closure (colSet m)))).2.2.2 hx
    have hpriv : Space.rowPriv N 0 ∈ closure (colSet m) :=
      interior_subset (hN (Or.inr ⟨N, le_rfl, Or.inr (Or.inl ⟨0, rfl⟩)⟩))
    have hmem := mem_of_mem_closure_of_isIsolatedPt hpriv trivial
    rcases hmem with h1 | ⟨k', h2⟩ | ⟨n', h3⟩ <;> cases ‹_›

/-- `rowSet n` is regular open. -/
theorem isRegularOpen_rowSet (n : ℕ) : IsRegularOpen (rowSet n) := by
  rw [isRegularOpen_iff]
  apply subset_antisymm _ (interior_maximal subset_closure (isOpen_rowSet n))
  intro x hx
  have hcl : x ∈ closure (rowSet n) := interior_subset hx
  cases x with
  | colPriv m k => exact mem_of_mem_closure_of_isIsolatedPt hcl trivial
  | rowPriv n' k => exact mem_of_mem_closure_of_isIsolatedPt hcl trivial
  | diag m n' => exact mem_of_mem_closure_of_isIsolatedPt hcl trivial
  | rowLim n' =>
    obtain ⟨z, hz1, hz2⟩ := mem_closure_iff.mp hcl _ (isOpen_rowSet n') (Or.inl rfl)
    have hn : n' = n := by
      rcases hz1 with rfl | ⟨k, rfl⟩ | ⟨m, rfl⟩ <;> rcases hz2 with h | ⟨k', h⟩ | ⟨m', h⟩ <;>
        simp_all
    exact Or.inl (congrArg Space.rowLim hn)
  | colLim m =>
    have hopen : IsOpen (interior (closure (rowSet n))) := isOpen_interior
    obtain ⟨hf1, -⟩ := hopen.1 m hx
    obtain ⟨k, hk⟩ := Set.Infinite.nonempty (Set.infinite_univ.sdiff hf1)
    have hpriv : Space.colPriv m k ∈ closure (rowSet n) := by
      have : Space.colPriv m k ∈ interior (closure (rowSet n)) := by
        by_contra hnot
        exact hk.2 hnot
      exact interior_subset this
    have hmem := mem_of_mem_closure_of_isIsolatedPt hpriv trivial
    rcases hmem with h1 | ⟨k', h2⟩ | ⟨m', h3⟩ <;> cases ‹_›
  | topRow =>
    obtain ⟨z, hz1, hz2⟩ := mem_closure_iff.mp hcl _ (isOpen_rowTail (n + 1)) (Or.inl rfl)
    rcases hz1 with rfl | ⟨n', hn', h1 | ⟨k, rfl⟩ | ⟨m, rfl⟩⟩
    · rcases hz2 with h | ⟨k, h⟩ | ⟨m, h⟩ <;> cases h
    · subst h1
      rcases hz2 with h | ⟨k, h⟩ | ⟨m, h⟩
      · have := Space.rowLim.inj h; omega
      · cases h
      · cases h
    · rcases hz2 with h | ⟨k', h⟩ | ⟨m', h⟩
      · cases h
      · have := (Space.rowPriv.inj h).1; omega
      · cases h
    · rcases hz2 with h | ⟨k', h⟩ | ⟨m', h⟩
      · cases h
      · cases h
      · have := (Space.diag.inj h).2; omega
  | topCol =>
    obtain ⟨N, hN⟩ := (isOpen_interior : IsOpen (interior (closure (rowSet n)))).2.2.1 hx
    have hpriv : Space.colPriv N 0 ∈ closure (rowSet n) :=
      interior_subset (hN (Or.inr ⟨N, le_rfl, Or.inr (Or.inl ⟨0, rfl⟩)⟩))
    have hmem := mem_of_mem_closure_of_isIsolatedPt hpriv trivial
    rcases hmem with h1 | ⟨k', h2⟩ | ⟨m', h3⟩ <;> cases ‹_›

/-- `colTail N` is regular open. -/
theorem isRegularOpen_colTail (N : ℕ) : IsRegularOpen (colTail N) := by
  rw [isRegularOpen_iff]
  apply subset_antisymm _ (interior_maximal subset_closure (isOpen_colTail N))
  intro x hx
  have hcl : x ∈ closure (colTail N) := interior_subset hx
  cases x with
  | colPriv m k => exact mem_of_mem_closure_of_isIsolatedPt hcl trivial
  | rowPriv n k => exact mem_of_mem_closure_of_isIsolatedPt hcl trivial
  | diag m n => exact mem_of_mem_closure_of_isIsolatedPt hcl trivial
  | colLim m =>
    obtain ⟨z, hz1, hz2⟩ := mem_closure_iff.mp hcl _ (isOpen_colSet m) (Or.inl rfl)
    rcases hz2 with rfl | ⟨m', hm', h2⟩
    · rcases hz1 with h | ⟨k, h⟩ | ⟨n, h⟩ <;> cases h
    · have hm : m = m' := by
        rcases hz1 with rfl | ⟨k, rfl⟩ | ⟨n, rfl⟩ <;> rcases h2 with h | ⟨k', h⟩ | ⟨n', h⟩ <;>
          simp_all
      exact Or.inr ⟨m, hm ▸ hm', Or.inl rfl⟩
  | rowLim n =>
    have hopen : IsOpen (interior (closure (colTail N))) := isOpen_interior
    obtain ⟨hf1, -⟩ := hopen.2.1 n hx
    obtain ⟨k, hk⟩ := Set.Infinite.nonempty (Set.infinite_univ.sdiff hf1)
    have hpriv : Space.rowPriv n k ∈ closure (colTail N) := by
      have : Space.rowPriv n k ∈ interior (closure (colTail N)) := by
        by_contra hnot
        exact hk.2 hnot
      exact interior_subset this
    have hmem := mem_of_mem_closure_of_isIsolatedPt hpriv trivial
    rcases hmem with h | ⟨m', -, h1 | ⟨k', h2⟩ | ⟨n', h3⟩⟩ <;> cases ‹_›
  | topCol => exact Or.inl rfl
  | topRow =>
    obtain ⟨M, hM⟩ := (isOpen_interior : IsOpen (interior (closure (colTail N)))).2.2.2 hx
    have hpriv : Space.rowPriv M 0 ∈ closure (colTail N) :=
      interior_subset (hM (Or.inr ⟨M, le_rfl, Or.inr (Or.inl ⟨0, rfl⟩)⟩))
    have hmem := mem_of_mem_closure_of_isIsolatedPt hpriv trivial
    rcases hmem with h | ⟨m', -, h1 | ⟨k', h2⟩ | ⟨n', h3⟩⟩ <;> cases ‹_›

/-- `rowTail N` is regular open. -/
theorem isRegularOpen_rowTail (N : ℕ) : IsRegularOpen (rowTail N) := by
  rw [isRegularOpen_iff]
  apply subset_antisymm _ (interior_maximal subset_closure (isOpen_rowTail N))
  intro x hx
  have hcl : x ∈ closure (rowTail N) := interior_subset hx
  cases x with
  | colPriv m k => exact mem_of_mem_closure_of_isIsolatedPt hcl trivial
  | rowPriv n k => exact mem_of_mem_closure_of_isIsolatedPt hcl trivial
  | diag m n => exact mem_of_mem_closure_of_isIsolatedPt hcl trivial
  | rowLim n =>
    obtain ⟨z, hz1, hz2⟩ := mem_closure_iff.mp hcl _ (isOpen_rowSet n) (Or.inl rfl)
    rcases hz2 with rfl | ⟨n', hn', h2⟩
    · rcases hz1 with h | ⟨k, h⟩ | ⟨m, h⟩ <;> cases h
    · have hn : n = n' := by
        rcases hz1 with rfl | ⟨k, rfl⟩ | ⟨m, rfl⟩ <;> rcases h2 with h | ⟨k', h⟩ | ⟨m', h⟩ <;>
          simp_all
      exact Or.inr ⟨n, hn ▸ hn', Or.inl rfl⟩
  | colLim m =>
    have hopen : IsOpen (interior (closure (rowTail N))) := isOpen_interior
    obtain ⟨hf1, -⟩ := hopen.1 m hx
    obtain ⟨k, hk⟩ := Set.Infinite.nonempty (Set.infinite_univ.sdiff hf1)
    have hpriv : Space.colPriv m k ∈ closure (rowTail N) := by
      have : Space.colPriv m k ∈ interior (closure (rowTail N)) := by
        by_contra hnot
        exact hk.2 hnot
      exact interior_subset this
    have hmem := mem_of_mem_closure_of_isIsolatedPt hpriv trivial
    rcases hmem with h | ⟨n', -, h1 | ⟨k', h2⟩ | ⟨m', h3⟩⟩ <;> cases ‹_›
  | topRow => exact Or.inl rfl
  | topCol =>
    obtain ⟨M, hM⟩ := (isOpen_interior : IsOpen (interior (closure (rowTail N)))).2.2.1 hx
    have hpriv : Space.colPriv M 0 ∈ closure (rowTail N) :=
      interior_subset (hM (Or.inr ⟨M, le_rfl, Or.inr (Or.inl ⟨0, rfl⟩)⟩))
    have hmem := mem_of_mem_closure_of_isIsolatedPt hpriv trivial
    rcases hmem with h | ⟨n', -, h1 | ⟨k', h2⟩ | ⟨m', h3⟩⟩ <;> cases ‹_›

/-- `Space` is semi-Hausdorff. -/
instance semiHausdorffSpace : SemiHausdorffSpace Space := by
  constructor
  intro x y hxy
  by_cases hx : isIsolatedPt x
  · refine ⟨{x}, ?_, rfl, fun hy ↦ hxy hy.symm⟩
    rw [isRegularOpen_iff, (isClosed_singleton_of_isIsolatedPt hx).closure_eq,
      (isOpen_singleton_of_isIsolatedPt hx).interior_eq]
  · by_cases hy : isIsolatedPt y
    · refine ⟨({y} : Set Space)ᶜ, ?_, fun h ↦ hxy h, fun h ↦ h rfl⟩
      have hopen : IsOpen ({y} : Set Space)ᶜ :=
        (isClosed_singleton_of_isIsolatedPt hy).isOpen_compl
      have hclosed : IsClosed ({y} : Set Space)ᶜ :=
        (isOpen_singleton_of_isIsolatedPt hy).isClosed_compl
      rw [isRegularOpen_iff, hclosed.closure_eq, hopen.interior_eq]
    · cases x with
      | colPriv _ _ => exact hx.elim trivial
      | rowPriv _ _ => exact hx.elim trivial
      | diag _ _ => exact hx.elim trivial
      | colLim m =>
        refine ⟨colSet m, isRegularOpen_colSet m, Or.inl rfl, fun hy' ↦ ?_⟩
        rcases hy' with rfl | ⟨k, rfl⟩ | ⟨n, rfl⟩
        · exact hxy rfl
        · exact hy trivial
        · exact hy trivial
      | rowLim n =>
        refine ⟨rowSet n, isRegularOpen_rowSet n, Or.inl rfl, fun hy' ↦ ?_⟩
        rcases hy' with rfl | ⟨k, rfl⟩ | ⟨m, rfl⟩
        · exact hxy rfl
        · exact hy trivial
        · exact hy trivial
      | topCol =>
        cases y with
        | colPriv _ _ => exact hy.elim trivial
        | rowPriv _ _ => exact hy.elim trivial
        | diag _ _ => exact hy.elim trivial
        | colLim m =>
          refine ⟨colTail (m + 1), isRegularOpen_colTail (m + 1), Or.inl rfl, ?_⟩
          rintro (h | ⟨m', hm', h1 | ⟨k, h⟩ | ⟨n, h⟩⟩)
          · cases h
          · have := Space.colLim.inj h1; omega
          · cases h
          · cases h
        | rowLim n =>
          refine ⟨colTail 0, isRegularOpen_colTail 0, Or.inl rfl, ?_⟩
          rintro (h | ⟨m', -, h1 | ⟨k, h⟩ | ⟨n', h⟩⟩) <;> cases ‹_›
        | topCol => exact (hxy rfl).elim
        | topRow =>
          refine ⟨colTail 0, isRegularOpen_colTail 0, Or.inl rfl, ?_⟩
          rintro (h | ⟨m', -, h1 | ⟨k, h⟩ | ⟨n', h⟩⟩) <;> cases ‹_›
      | topRow =>
        cases y with
        | colPriv _ _ => exact hy.elim trivial
        | rowPriv _ _ => exact hy.elim trivial
        | diag _ _ => exact hy.elim trivial
        | rowLim n =>
          refine ⟨rowTail (n + 1), isRegularOpen_rowTail (n + 1), Or.inl rfl, ?_⟩
          rintro (h | ⟨n', hn', h1 | ⟨k, h⟩ | ⟨m, h⟩⟩)
          · cases h
          · have := Space.rowLim.inj h1; omega
          · cases h
          · cases h
        | colLim m =>
          refine ⟨rowTail 0, isRegularOpen_rowTail 0, Or.inl rfl, ?_⟩
          rintro (h | ⟨n', -, h1 | ⟨k, h⟩ | ⟨m', h⟩⟩) <;> cases ‹_›
        | topRow => exact (hxy rfl).elim
        | topCol =>
          refine ⟨rowTail 0, isRegularOpen_rowTail 0, Or.inl rfl, ?_⟩
          rintro (h | ⟨n', -, h1 | ⟨k, h⟩ | ⟨m', h⟩⟩) <;> cases ‹_›

/-- The diagonal sequence `n ↦ d_{n,n}` converges to both `c` and `r`. -/
theorem not_uniqueSequentialLimitsSpace : ¬ UniqueSequentialLimitsSpace Space := by
  intro h
  have hc : Tendsto (fun n ↦ Space.diag n n) atTop (𝓝 Space.topCol) := by
    rw [tendsto_nhds]
    intro U hU hcU
    obtain ⟨N, hN⟩ := hU.2.2.1 hcU
    exact Filter.eventually_atTop.mpr ⟨N, fun n hn ↦
      hN (Or.inr ⟨n, hn, Or.inr (Or.inr ⟨n, rfl⟩)⟩)⟩
  have hr : Tendsto (fun n ↦ Space.diag n n) atTop (𝓝 Space.topRow) := by
    rw [tendsto_nhds]
    intro U hU hrU
    obtain ⟨N, hN⟩ := hU.2.2.2 hrU
    exact Filter.eventually_atTop.mpr ⟨N, fun n hn ↦
      hN (Or.inr ⟨n, hn, Or.inr (Or.inr ⟨n, rfl⟩)⟩)⟩
  have heq : Space.topCol = Space.topRow := h.eq_of_tendsto hc hr
  cases heq

/-- `Space` is not weak Hausdorff: the continuous image of `OnePoint ℕ` sending `n ↦ d_{n,n}` and
`∞ ↦ c` has `r` in its closure. -/
theorem not_weakHausdorffSpace : ¬ WeakHausdorffSpace Space := by
  intro hw
  let f : OnePoint ℕ → Space := OnePoint.rec Space.topCol (fun n ↦ Space.diag n n)
  have hf : Continuous f := by
    rw [continuous_iff_continuousAt]
    intro x
    cases x with
    | coe n =>
      rw [ContinuousAt, tendsto_nhds]
      intro U _ hU
      have hopen : IsOpen ({(n : OnePoint ℕ)} : Set (OnePoint ℕ)) := by
        simpa [image_singleton] using
          OnePoint.isOpenEmbedding_coe.isOpenMap _ (isOpen_discrete ({n} : Set ℕ))
      filter_upwards [hopen.mem_nhds rfl] with y hy
      rw [mem_singleton_iff] at hy
      exact hy ▸ hU
    | infty =>
      rw [ContinuousAt, tendsto_nhds]
      intro U hU hUc
      obtain ⟨N, hN⟩ := hU.2.2.1 hUc
      let V : Set (OnePoint ℕ) := ((↑) '' (Finset.range N : Set ℕ))ᶜ
      have hVopen : IsOpen V := by
        rw [isOpen_compl_iff]
        exact ((Finset.finite_toSet (Finset.range N)).isCompact.image
          OnePoint.continuous_coe).isClosed
      have hVmem : (OnePoint.infty : OnePoint ℕ) ∈ V := by
        simp only [Finset.coe_range, mem_compl_iff, mem_image, mem_Iio, OnePoint.coe_ne_infty,
            and_false, exists_const, not_false_eq_true, V]
      filter_upwards [hVopen.mem_nhds hVmem] with y hy
      cases y with
      | infty => exact hUc
      | coe n =>
        have hn : N ≤ n := by
          by_contra hlt
          exact hy ⟨n, Finset.mem_range.mpr (not_le.mp hlt), rfl⟩
        exact hN (Or.inr ⟨n, hn, Or.inr (Or.inr ⟨n, rfl⟩)⟩)
  have hclosed : IsClosed (range f) := WeakHausdorffSpace.isClosed_range hf
  have hrcl : Space.topRow ∈ closure (range f) := by
    rw [mem_closure_iff]
    intro U hU hrU
    obtain ⟨N, hN⟩ := hU.2.2.2 hrU
    exact ⟨Space.diag N N, hN (Or.inr ⟨N, le_rfl, Or.inr (Or.inr ⟨N, rfl⟩)⟩),
      ⟨(N : OnePoint ℕ), rfl⟩⟩
  rw [hclosed.closure_eq] at hrcl
  rcases hrcl with ⟨x, hx⟩
  cases x <;> cases hx

/-- Retraction of `Space` onto `{d_{n,n}} ∪ {r}`. -/
def diagRetract : Space → Space
  | .colPriv m k => .diag (max m k) (max m k)
  | .rowPriv n k => .diag (max n k) (max n k)
  | .diag m n => .diag (max m n) (max m n)
  | .colLim _ => .topRow
  | .rowLim _ => .topRow
  | .topCol => .topRow
  | .topRow => .topRow

/-- `Space` fails closed retracts, witnessed by `diagRetract`. -/
theorem not_closedRetracts : ¬ ClosedRetracts Space := by
  intro hcr
  let A : Set Space := {x | x = .topRow ∨ ∃ n, x = .diag n n}
  have hcont : Continuous diagRetract := by
    rw [continuous_def]
    intro U hU
    refine ⟨fun m hm ↦ ?_, fun n hn ↦ ?_, fun hc ↦ ?_, fun hr ↦ ?_⟩
    · obtain ⟨N, hN⟩ := hU.2.2.2 hm
      refine ⟨(Finset.range N).finite_toSet.subset fun k hk ↦ ?_,
              (Finset.range N).finite_toSet.subset fun j hj ↦ ?_⟩
      · by_contra hlt
        have hkN : N ≤ max m k := le_trans (not_lt.mp (by simpa using hlt)) (le_max_right m k)
        exact hk (hN (Or.inr ⟨max m k, hkN, Or.inr (Or.inr ⟨max m k, rfl⟩)⟩))
      · by_contra hlt
        have hjN : N ≤ max m j := le_trans (not_lt.mp (by simpa using hlt)) (le_max_right m j)
        exact hj (hN (Or.inr ⟨max m j, hjN, Or.inr (Or.inr ⟨max m j, rfl⟩)⟩))
    · obtain ⟨N, hN⟩ := hU.2.2.2 hn
      refine ⟨(Finset.range N).finite_toSet.subset fun k hk ↦ ?_,
              (Finset.range N).finite_toSet.subset fun m hm ↦ ?_⟩
      · by_contra hlt
        have hkN : N ≤ max n k := le_trans (not_lt.mp (by simpa using hlt)) (le_max_right n k)
        exact hk (hN (Or.inr ⟨max n k, hkN, Or.inr (Or.inr ⟨max n k, rfl⟩)⟩))
      · by_contra hlt
        have hmN : N ≤ max m n := le_trans (not_lt.mp (by simpa using hlt)) (le_max_left m n)
        exact hm (hN (Or.inr ⟨max m n, hmN, Or.inr (Or.inr ⟨max m n, rfl⟩)⟩))
    · obtain ⟨N, hN⟩ := hU.2.2.2 hc
      refine ⟨N, fun x hx ↦ ?_⟩
      rcases hx with rfl | ⟨m, hm, rfl | ⟨k, rfl⟩ | ⟨n, rfl⟩⟩
      · exact hc
      · exact hc
      · exact hN (Or.inr ⟨max m k, hm.trans (le_max_left m k), Or.inr (Or.inr ⟨max m k, rfl⟩)⟩)
      · exact hN (Or.inr ⟨max m n, hm.trans (le_max_left m n), Or.inr (Or.inr ⟨max m n, rfl⟩)⟩)
    · obtain ⟨N, hN⟩ := hU.2.2.2 hr
      refine ⟨N, fun x hx ↦ ?_⟩
      rcases hx with rfl | ⟨n, hn, rfl | ⟨k, rfl⟩ | ⟨m, rfl⟩⟩
      · exact hr
      · exact hr
      · exact hN (Or.inr ⟨max n k, hn.trans (le_max_left n k), Or.inr (Or.inr ⟨max n k, rfl⟩)⟩)
      · exact hN (Or.inr ⟨max m n, hn.trans (le_max_right m n), Or.inr (Or.inr ⟨max m n, rfl⟩)⟩)
  have hmem : ∀ x, diagRetract x ∈ A := by
    intro x
    cases x <;> simp [diagRetract, A]
  have heq : EqOn diagRetract id A := by
    intro x hx
    rcases hx with rfl | ⟨n, rfl⟩ <;> simp [diagRetract]
  have hclosed : IsClosed A := hcr.out A diagRetract hcont hmem heq
  have hccl : Space.topCol ∈ closure A := by
    rw [mem_closure_iff]
    intro U hU hcU
    obtain ⟨N, hN⟩ := hU.2.2.1 hcU
    exact ⟨Space.diag N N, hN (Or.inr ⟨N, le_rfl, Or.inr (Or.inr ⟨N, rfl⟩)⟩), Or.inr ⟨N, rfl⟩⟩
  rw [hclosed.closure_eq] at hccl
  rcases hccl with h | ⟨n, h⟩ <;> cases h

end TopologyByExample.SatW2PsiTwoLimit

end
end _Consolidated_007

-- Source: TopologyByExample.Spaces.UltrafilterLevels
section _Consolidated_008

/-!
# Iterated levels of free ultrafilters

At the next level every free ultrafilter on a level acquires a limit. Conversely, any
map from a level to a compact Hausdorff space extends continuously over the levels above it.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.UltrafilterLevels
noncomputable section

/-- The interval used at the bottom level. -/
abbrev J := Icc (0 : ℝ) 5

instance : Nonempty J := ⟨⟨0, by norm_num⟩⟩

/-- Each new level consists of the free ultrafilters on the previous one. -/
def Level : ℕ → Type
  | 0 => J
  | n + 1 => {p : Ultrafilter (Level n) // (p : Filter (Level n)) ≤ cofinite}

/-- The disjoint union of all levels. -/
def Space := Σ n, Level n

/-- Inclusion of one level. -/
def inc (n : ℕ) (x : Level n) : Space := ⟨n, x⟩

/-- The ultrafilter represented by a point at a positive level. -/
def filterAt (n : ℕ) (p : Level (n + 1)) : Ultrafilter (Level n) := p.val

instance : TopologicalSpace Space where
  IsOpen U := ∀ n (p : Level (n + 1)), inc (n + 1) p ∈ U → inc n ⁻¹' U ∈ filterAt n p
  isOpen_univ _ _ _ := univ_mem
  isOpen_inter _ _ hu hv n p h := inter_mem (hu n p h.1) (hv n p h.2)
  isOpen_sUnion _ hu n p h := by
    obtain ⟨U, hU, h⟩ := mem_sUnion.mp h
    exact mem_of_superset (hu _ hU n p h) (preimage_mono (subset_sUnion_of_mem hU))

/-- Distinct points are closed since all the ultrafilters used are free. -/
instance : T1Space Space where
  t1 x := by
    apply isOpen_compl_iff.mp
    intro n p _
    have hi : Function.Injective (inc n) := by
      intro a b h
      exact eq_of_heq (Sigma.mk.inj h).2
    exact p.property (show inc n ⁻¹' {x}ᶜ ∈ cofinite from
      mem_cofinite.mpr (by
        rw [preimage_compl, compl_compl]
        exact (finite_singleton _).preimage hi.injOn))

/-- Each level can be covered by finitely many members of every open cover. -/
theorem relative_level (n : ℕ) (U : Set (Set Space)) (hU : CoverGames.Legal .point U) :
    ∃ V ⊆ U, V.Finite ∧ range (inc n) ⊆ ⋃₀ V := by
  let O (u : U) := {p : Ultrafilter (Level n) | inc n ⁻¹' u.val ∈ p}
  have hc : univ ⊆ ⋃ u, O u := by
    intro p _
    rcases p.le_cofinite_or_eq_pure with h | ⟨x, rfl⟩
    · let y : Level (n + 1) := ⟨p, h⟩
      obtain ⟨u, hu, hmu⟩ := hU.2.2.2 {inc (n + 1) y} ⟨_, rfl⟩
      exact mem_iUnion.mpr ⟨⟨u, hu⟩, (hU.2.1 _ hu) n y (hmu (mem_singleton _))⟩
    · obtain ⟨u, hu, hmu⟩ := hU.2.2.2 {inc n x} ⟨_, rfl⟩
      exact mem_iUnion.mpr ⟨⟨u, hu⟩, Ultrafilter.mem_pure.mpr (hmu (mem_singleton _))⟩
  obtain ⟨s, hs⟩ := isCompact_univ.elim_finite_subcover O
    (fun _ ↦ ultrafilter_isOpen_basic _) hc
  refine ⟨Subtype.val '' (s : Set U), image_subset_iff.mpr (fun u _ ↦ u.property),
    s.finite_toSet.image _, ?_⟩
  rintro _ ⟨x, rfl⟩
  obtain ⟨u, hu, hm⟩ := mem_iUnion₂.mp (hs (mem_univ (pure x)))
  exact mem_sUnion.mpr ⟨u.val, mem_image_of_mem _ hu, Ultrafilter.mem_pure.mp hm⟩

/-- The countable union of the levels is σ-relatively compact. -/
theorem relative : CoverGames.SigmaRelative Space := by
  refine ⟨fun n ↦ range (inc n), eq_univ_of_forall ?_, relative_level⟩
  rintro ⟨n, x⟩
  exact mem_iUnion.mpr ⟨n, mem_range_self x⟩

private def tail (n : ℕ) := {x : Space | n ≤ x.1}

private theorem closed_tail (n : ℕ) : IsClosed (tail n) := by
  apply isOpen_compl_iff.mp
  intro k p h
  change ¬n ≤ k + 1 at h
  exact mem_of_superset univ_mem fun _ _ hn ↦ h (Nat.le_succ_of_le hn)

private def step {k : ℕ} (g : Level k → J) (p : Level (k + 1)) : J :=
  ((filterAt k p).map g).lim

private def liftMap (n : ℕ) (f : Level n → J) (x : Space) : J :=
  if h : n ≤ x.1 then
    Nat.leRecOn (motive := fun k ↦ Level k → J) h (fun {_} ↦ step) f x.2
  else Classical.arbitrary J

private theorem atLevel (n : ℕ) (f : Level n → J) (x : Level n) :
    liftMap n f (inc n x) = f x := by
  simp only [liftMap, inc, Std.le_refl, ↓reduceDIte, Nat.leRecOn_self]

private theorem lift_cont (n : ℕ) (f : Level n → J) :
    ContinuousOn (liftMap n f) (tail n) := by
  refine continuousOn_iff'.mpr fun s hs ↦
    ⟨liftMap n f ⁻¹' s ∪ (tail n)ᶜ, ?_, by simp [union_inter_distrib_right]⟩
  intro k p hp
  by_cases h : n ≤ k
  · let g := Nat.leRecOn (motive := fun k ↦ Level k → J) h (fun {_} ↦ step) f
    have he : liftMap n f (inc (k + 1) p) = step g p := by
      simp only [liftMap, inc, Nat.le_succ_of_le h, dite_true, Nat.leRecOn_succ h, g]
    have hm : step g p ∈ s := he ▸ hp.resolve_right (fun hh ↦ hh (Nat.le_succ_of_le h))
    have hu : g ⁻¹' s ∈ filterAt k p :=
      ((filterAt k p).map g).le_nhds_lim (hs.mem_nhds hm)
    refine mem_of_superset hu fun y hy ↦ Or.inl ?_
    change liftMap n f (inc k y) ∈ s
    rw [liftMap, dite_eq_left (show n ≤ (inc k y).1 from h)]
    exact hy
  · exact mem_of_superset univ_mem fun _ _ ↦ Or.inr h

instance : Uncountable J := by
  refine ⟨fun hc ↦ ?_⟩
  have h := Cardinal.mk_le_aleph0 (α := J)
  rw [Cardinal.mk_Icc_real (by norm_num : (0 : ℝ) < 5)] at h
  exact Cardinal.aleph0_lt_continuum.not_ge h

private theorem down {K : Set Space} (hK : IsCompact K) (n : ℕ)
    (hf : (K ∩ tail (n + 1)).Finite) : (K ∩ tail n).Finite := by
  classical
  let D := inc n ⁻¹' K
  suffices D.Finite by
    apply ((this.image (inc n)).union hf).subset
    rintro ⟨m, x⟩ ⟨hx, hm⟩
    change n ≤ m at hm
    rcases hm.eq_or_lt with rfl | h
    · exact Or.inl ⟨x, hx, rfl⟩
    · exact Or.inr ⟨hx, h⟩
  by_contra hi
  let u (j : ℕ) := ((Set.Infinite.natEmbedding D hi) j).val
  have hu : Function.Injective u :=
    Subtype.val_injective.comp (Set.Infinite.natEmbedding D hi).injective
  let f := denseSeq J ∘ Function.invFun u
  let F := liftMap n f
  have hc : IsCompact (F '' (K ∩ tail n)) :=
    (hK.inter_right (closed_tail n)).image_of_continuousOn
      ((lift_cont n f).mono inter_subset_right)
  have hd : range (denseSeq J) ⊆ F '' (K ∩ tail n) := by
    rintro _ ⟨j, rfl⟩
    refine ⟨inc n (u j), ⟨((Set.Infinite.natEmbedding D hi) j).property, Nat.le_refl n⟩, ?_⟩
    exact (atLevel n f _).trans (congrArg (denseSeq J) (Function.leftInverse_invFun hu j))
  apply not_countable_univ (α := J)
  apply ((countable_range (denseSeq J)).union (hf.image F).countable).mono
  intro z _
  obtain ⟨⟨k, x⟩, ⟨hx, hk⟩, rfl⟩ :=
    closure_minimal hd hc.isClosed (denseRange_denseSeq J z)
  change n ≤ k at hk
  rcases hk.eq_or_lt with rfl | h
  · exact Or.inl ⟨Function.invFun u x, (atLevel _ f x).symm⟩
  · exact Or.inr ⟨_, ⟨hx, h⟩, rfl⟩

/-- Compact sets are finite, by descending induction on their levels. -/
theorem anticompact : AnticompactSpace Space := by
  classical
  constructor
  intro K hK
  obtain ⟨s, hs⟩ := hK.elim_finite_subcover (fun n ↦ (tail n)ᶜ)
    (fun n ↦ (closed_tail n).isOpen_compl)
    (fun x _ ↦ mem_iUnion.mpr ⟨x.1 + 1, Nat.not_succ_le_self x.1⟩)
  let N := s.sup id
  have he : (K ∩ tail N).Finite := by
    apply finite_empty.subset
    rintro x ⟨hx, hn⟩
    obtain ⟨m, hm, hl⟩ := mem_iUnion₂.mp (hs hx)
    exact (hl (le_trans (Finset.le_sup (f := id) hm) hn)).elim
  have hb : (K ∩ tail 0).Finite :=
    Nat.decreasingInduction (motive := fun k _ ↦ (K ∩ tail k).Finite)
      (fun k _ ↦ down hK k) he (Nat.zero_le N)
  exact hb.subset fun x hx ↦ ⟨hx, Nat.zero_le _⟩

/-- A continuous real-valued map covers the whole interval from zero to five. -/
theorem interval : ∃ f : Space → ℝ, Continuous f ∧ Icc 0 5 ⊆ range f := by
  have hc := lift_cont 0 id
  rw [show tail 0 = univ from eq_univ_of_forall fun _ ↦ Nat.zero_le _, continuousOn_univ] at hc
  refine ⟨fun x ↦ (liftMap 0 id x).val, continuous_subtypeVal.comp hc, fun x hx ↦ ?_⟩
  exact ⟨inc 0 ⟨x, hx⟩, congrArg Subtype.val (atLevel 0 id ⟨x, hx⟩)⟩

/-- Failure of the Rothberger selection principle. -/
theorem not_rothberger : ¬CoverGames.Wins .point .one .sequence Space := by
  obtain ⟨_, hf, hr⟩ := interval
  exact CoverGames.not_rothberger_of_interval hf hr

/-- The index of the level containing a point. -/
def height (x : Space) : ℕ := x.1

/-- The relatively compact subsets are precisely those of bounded height. -/
theorem bounded (A : Set Space) :
    (∀ U : Set (Set Space), CoverGames.Legal .point U →
      ∃ V ⊆ U, V.Finite ∧ A ⊆ ⋃₀ V) ↔ ∃ n : ℕ, ∀ x ∈ A, height x < n := by
  classical
  constructor
  · intro h
    let O (n : ℕ) := (tail n)ᶜ
    have ho : CoverGames.Legal .point (range O) := by
      refine ⟨range_nonempty _, ?_, fun h ↦ (h rfl).elim, ?_⟩
      · rintro _ ⟨n, rfl⟩
        exact (closed_tail _).isOpen_compl
      rintro _ ⟨x, rfl⟩
      exact ⟨_, mem_range_self (x.1 + 1), singleton_subset_iff.mpr (Nat.not_succ_le_self _)⟩
    obtain ⟨V, hv, hf, hc⟩ := h _ ho
    choose! k hk using fun v (h : v ∈ V) ↦ hv h
    obtain ⟨n, hn⟩ := (hf.image k).bddAbove
    refine ⟨n, fun x hx ↦ ?_⟩
    obtain ⟨v, hv, hm⟩ := mem_sUnion.mp (hc hx)
    rw [← hk v hv] at hm
    exact lt_of_lt_of_le (lt_of_not_ge hm) (hn (mem_image_of_mem k hv))
  · rintro ⟨n, hn⟩ U hU
    choose W hs hf hc using fun i ↦ relative_level i U hU
    refine ⟨⋃ i ∈ Finset.range n, W i, iUnion₂_subset (fun i _ ↦ hs i),
      (Finset.range n).finite_toSet.biUnion fun i _ ↦ hf i, ?_⟩
    rintro ⟨m, x⟩ hx
    obtain ⟨v, hv, hm⟩ := mem_sUnion.mp (hc m (mem_range_self x))
    exact mem_sUnion.mpr ⟨v, mem_iUnion₂.mpr ⟨m, Finset.mem_range.mpr (hn _ hx), hv⟩, hm⟩

theorem not_countable : ¬Countable Space := by
  intro hc
  have hi : Function.Injective (inc 0) := fun _ _ h ↦ eq_of_heq (Sigma.mk.inj h).2
  exact (inferInstance : Uncountable J).not_countable hi.countable

instance : Nontrivial Space := by
  by_contra! he
  exact not_countable inferInstance

open CoverGames

/-- The Markov k-Menger property holds without even the k-Rothberger selection principle. -/
theorem separation : Wins .compact .fin .current Space ∧ ¬Wins .compact .one .sequence Space := by
  have := anticompact
  have := relative
  exact ⟨markovK_of_anticompact_relative, fun h ↦ not_rothberger (rothberger_of_omega
    ((ForbiddenTriples.anticompact_games Space anticompact _ _).mpr h))⟩

/-- This relatively hemicompact space is not hemicompact. -/
theorem not_hemi : ¬CompactTests.Hemicompact Space := by
  intro h
  have := CompactTests.hemi_sigma (X := Space)
  have := anticompact
  exact not_countable (AnticompactSpace.countable (X := Space))

end
end TopologyByExample.UltrafilterLevels

end
end _Consolidated_008
