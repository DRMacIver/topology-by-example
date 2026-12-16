/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ClosedRetracts
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.KCSquare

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
    simp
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
          simp [W]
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
    simp [avoidSet]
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
      simp [U]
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
      simpa [V] using hVi.symm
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
        simp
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
      simp [f, hb0]
    | col b n =>
      have hb0 : b ≠ 0 := hx
      simp [f, hb0]
  have hAclosed : IsClosed A := h.out A f hf_cont hf_mem hf_eqOn
  have hAcompl_open : IsOpen Aᶜ := hAclosed.isOpen_compl
  have h0Acompl : base 0 ∈ Aᶜ := by simp [A]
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
