/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.TkachukCpOpenProblems

/-!
# TBE-OP-0640 and TBE-OP-0840: Lindelöf non-`σ`-bounded space with `K`-analytic `C_p(X)`

This module disproves in ZFC both:
* **TBE-OP-0640** (`TkachukCpOpenProblems.LindelofCpKAnalyticImpliesSigmaCompact`, Tkachuk Vol. 2,
  Open Problem 4.1.5): whether every Lindelöf Tychonoff space `X` with `K`-analytic `C_p(X)` is
  `σ`-compact.
* **TBE-OP-0840** (`TkachukCpOpenProblems.CpKAnalyticFramedImpliesSigmaBounded`, Tkachuk Vol. 2,
  Open Problem 4.1.4): whether every Tychonoff space `X` whose `C_p(X)` is contained in a
  `K`-analytic subspace of `ℝ^X` is `σ`-bounded.

Both are disproved by a single unified counterexample following the adequate-family construction of
A. G. Leiderman (*Adequate families of sets and function spaces*, Comment. Math. Univ. Carolin.
29 (1988), no. 1, 31–39), building on M. Talagrand (*A new countably determined Banach space*,
Israel J. Math. 47 (1984), 75–80).

## Construction

Let `Γ := ℕ → ℕ`. Call `A ⊆ Γ` *adequate* if all distinct pairs in `A` have the same least
differing coordinate `Δ(α, β)` (equivalently, `A` has at most one point, or there is a common
prefix `s : List ℕ` of length `d` such that every `α ∈ A` extends `s` and `α ↦ α d` is injective
on `A`). Let `ℐ` be the ideal of finite unions of adequate sets, and equip `X := Option Γ` with
the topology in which every `some α` is isolated and a set `U ∋ none` is open iff
`{α | some α ∉ U} ∈ ℐ`.

1. `X` is zero-dimensional `T₁`, hence `T35Space X`, and every `S ∈ ℐ` is countable, hence
   `LindelofSpace X`.
2. A direct Baire-category recursion on `ℕ → ℕ` yields an adequate sequence inside any piece of a
   countable cover of `X`, refuting `IsSigmaBounded X` (and hence `SigmaCompactSpace X`).
3. Using a compact ambient product `W` containing `Icc (-1) 1`, `Γ → Icc (-1) 1`, indicator
   sequences in `Γ → Bool`, and `OnePoint ℕ`, an explicit `K_{σδ}` subset `Z ⊆ W` surjects
   continuously onto `CpSpace X`, proving `IsKAnalyticSpace (CpSpace X)`.

This file was written by Antigravity (Google's AI model) working under the direction of
Evgenii Pavlov.
-/

@[expose] public noncomputable section

open Set Filter Function Topology TopologicalSpace
open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.TkachukCpOpenProblems

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0640

private abbrev Gamma : Type := ℕ → ℕ

/-! ### 1. Adequate family of fan-sets on `Γ = ℕ → ℕ` -/

open Classical in
private def firstDiff (α β : Gamma) : ℕ :=
  if h : α ≠ β then Nat.find (Function.ne_iff.mp h) else 0

private lemma firstDiff_eq_find {α β : Gamma} (h : α ≠ β) :
    firstDiff α β = Nat.find (Function.ne_iff.mp h) := by
  unfold firstDiff
  split_ifs
  rfl

private lemma firstDiff_spec {α β : Gamma} (h : α ≠ β) :
    α (firstDiff α β) ≠ β (firstDiff α β) := by
  rw [firstDiff_eq_find h]
  exact Nat.find_spec (Function.ne_iff.mp h)

private lemma firstDiff_min {α β : Gamma} (h : α ≠ β) {j : ℕ} (hj : j < firstDiff α β) :
    α j = β j := by
  rw [firstDiff_eq_find h] at hj
  exact not_not.mp (Nat.find_min (Function.ne_iff.mp h) hj)

private lemma firstDiff_comm (α β : Gamma) : firstDiff α β = firstDiff β α := by
  by_cases h : α = β
  · subst h; rfl
  · have h' : β ≠ α := Ne.symm h
    apply le_antisymm
    · by_contra hlt
      push Not at hlt
      exact firstDiff_spec h' (firstDiff_min h hlt).symm
    · by_contra hlt
      push Not at hlt
      exact firstDiff_spec h (firstDiff_min h' hlt).symm

private lemma firstDiff_eq_of_prefix {α β : Gamma} {d : ℕ}
    (hpre : ∀ j < d, α j = β j) (hne : α d ≠ β d) :
    firstDiff α β = d := by
  have h : α ≠ β := fun heq => hne (congrFun heq d)
  apply le_antisymm
  · rw [firstDiff_eq_find h]
    exact Nat.find_le hne
  · by_contra hlt
    push Not at hlt
    exact firstDiff_spec h (hpre _ hlt)

/-- A subset of `Γ` is adequate (a fan-set) if all distinct pairs share the same least differing
coordinate. -/
private def IsAdequateSet (A : Set Gamma) : Prop :=
  ∀ α ∈ A, ∀ β ∈ A, ∀ γ ∈ A, α ≠ β → β ≠ γ → α ≠ γ → firstDiff α β = firstDiff β γ

private lemma isAdequateSet_of_subsingleton {A : Set Gamma} (h : A.Subsingleton) :
    IsAdequateSet A :=
  fun _ hα _ hβ _ _ hne _ _ => (hne (h hα hβ)).elim

private lemma isAdequateSet_of_fan {A : Set Gamma} {s : List ℕ}
    (hpre : ∀ α ∈ A, ∀ i (hi : i < s.length), α i = s[i])
    (hinj : ∀ α ∈ A, ∀ β ∈ A, α ≠ β → α s.length ≠ β s.length) :
    IsAdequateSet A := by
  intro α hα β hβ γ hγ h1 h2 _
  have h1' : firstDiff α β = s.length :=
    firstDiff_eq_of_prefix (fun j hj => (hpre α hα j hj).trans (hpre β hβ j hj).symm)
      (hinj α hα β hβ h1)
  have h2' : firstDiff β γ = s.length :=
    firstDiff_eq_of_prefix (fun j hj => (hpre β hβ j hj).trans (hpre γ hγ j hj).symm)
      (hinj β hβ γ hγ h2)
  exact h1'.trans h2'.symm

private lemma isAdequateSet_iff_subsingleton_or_fan {A : Set Gamma} :
    IsAdequateSet A ↔
      A.Subsingleton ∨
        ∃ s : List ℕ,
          (∀ α ∈ A, ∀ i (hi : i < s.length), α i = s[i]) ∧
          (∀ α ∈ A, ∀ β ∈ A, α ≠ β → α s.length ≠ β s.length) := by
  constructor
  · intro hA
    by_cases hsub : A.Subsingleton
    · exact Or.inl hsub
    · right
      rw [Set.not_subsingleton_iff] at hsub
      rcases hsub with ⟨α₀, hα₀, β₀, hβ₀, hne₀⟩
      let d : ℕ := firstDiff α₀ β₀
      let s : List ℕ := List.ofFn (fun i : Fin d => α₀ i.val)
      have hslen : s.length = d := List.length_ofFn
      refine ⟨s, ?_, ?_⟩
      · intro γ hγ i hi
        have hid : i < d := hslen ▸ hi
        have hsget : s[i] = α₀ i := by
          simp only [s, List.getElem_ofFn]
        rw [hsget]
        by_cases hγα : γ = α₀
        · rw [hγα]
        · by_cases hγβ : γ = β₀
          · rw [hγβ]; exact (firstDiff_min hne₀ hid).symm
          · have hfd : firstDiff γ α₀ = d := hA γ hγ α₀ hα₀ β₀ hβ₀ hγα hne₀ hγβ
            exact firstDiff_min hγα (hfd.symm ▸ hid)
      · intro γ₁ hγ₁ γ₂ hγ₂ hne
        rw [hslen]
        have hfd : firstDiff γ₁ γ₂ = d := by
          by_cases h1 : γ₁ = α₀
          · rw [h1] at hne ⊢
            by_cases h2 : γ₂ = β₀
            · rw [h2]
            · have hstep := hA γ₂ hγ₂ α₀ hα₀ β₀ hβ₀ (Ne.symm hne) hne₀ h2
              rw [firstDiff_comm] at hstep
              exact hstep
          · by_cases h2 : γ₂ = α₀
            · rw [h2]
              by_cases h1b : γ₁ = β₀
              · rw [h1b]; exact firstDiff_comm β₀ α₀
              · exact hA γ₁ hγ₁ α₀ hα₀ β₀ hβ₀ h1 hne₀ h1b
            · have hd1 : firstDiff γ₁ α₀ = d := by
                by_cases h1b : γ₁ = β₀
                · rw [h1b]; exact firstDiff_comm β₀ α₀
                · exact hA γ₁ hγ₁ α₀ hα₀ β₀ hβ₀ h1 hne₀ h1b
              have hstep := hA γ₂ hγ₂ γ₁ hγ₁ α₀ hα₀ (Ne.symm hne) h1 h2
              rw [firstDiff_comm] at hstep
              exact hstep.trans hd1
        have hspec := firstDiff_spec hne
        rwa [hfd] at hspec
  · rintro (hsub | ⟨s, hpre, hinj⟩)
    · exact isAdequateSet_of_subsingleton hsub
    · exact isAdequateSet_of_fan hpre hinj

private lemma isAdequateSet_countable {A : Set Gamma} (hA : IsAdequateSet A) : A.Countable := by
  rcases isAdequateSet_iff_subsingleton_or_fan.mp hA with hsub | ⟨s, _, hinj⟩
  · exact hsub.countable
  · have : Countable A := Function.Injective.countable (f := fun x : A => x.val s.length)
      fun x y heq => by
        apply Subtype.ext
        by_contra hne
        exact hinj x.val x.property y.val y.property hne heq
    exact Set.to_countable A

/-- The closed compact subset `K_𝒜 ⊆ (Γ → Bool)` of indicators of adequate sets. -/
private def KAdeq : Set (Gamma → Bool) :=
  {u : Gamma → Bool | IsAdequateSet {α : Gamma | u α = true}}

private lemma isClosed_KAdeq : IsClosed KAdeq := by
  have heq : KAdeq =
      ⋂ (α : Gamma) (β : Gamma) (γ : Gamma)
        (_ : α ≠ β) (_ : β ≠ γ) (_ : α ≠ γ) (_ : firstDiff α β ≠ firstDiff β γ),
        {u : Gamma → Bool | u α = false ∨ u β = false ∨ u γ = false} := by
    ext u
    simp only [KAdeq, IsAdequateSet, mem_ofPred_eq, mem_iInter]
    constructor
    · intro hu α β γ h1 h2 h3 hfd
      by_contra hnot
      push Not at hnot
      rcases hnot with ⟨hα, hβ, hγ⟩
      have hα' : u α = true := Bool.eq_true_of_not_eq_false hα
      have hβ' : u β = true := Bool.eq_true_of_not_eq_false hβ
      have hγ' : u γ = true := Bool.eq_true_of_not_eq_false hγ
      exact hfd (hu α hα' β hβ' γ hγ' h1 h2 h3)
    · intro hu α hα β hβ γ hγ h1 h2 h3
      by_contra hfd
      rcases hu α β γ h1 h2 h3 hfd with h | h | h
      · exact Bool.false_ne_true (h.symm.trans hα)
      · exact Bool.false_ne_true (h.symm.trans hβ)
      · exact Bool.false_ne_true (h.symm.trans hγ)
  rw [heq]
  refine isClosed_iInter fun α => isClosed_iInter fun β => isClosed_iInter fun γ =>
    isClosed_iInter fun _ => isClosed_iInter fun _ => isClosed_iInter fun _ =>
    isClosed_iInter fun _ => ?_
  have hc : ∀ δ : Gamma, IsClosed {u : Gamma → Bool | u δ = false} := fun δ =>
    isClosed_eq (continuous_apply δ) continuous_const
  exact ((hc α).union ((hc β).union (hc γ)))

private lemma isCompact_KAdeq : IsCompact KAdeq :=
  isClosed_KAdeq.isCompact

/-- Compact sets `L_q ⊆ (Γ → Bool)` of indicators of unions of `q` adequate sets. -/
private def LSet (q : ℕ) : Set (Gamma → Bool) :=
  range (fun v : Fin q → KAdeq => fun α : Gamma => decide (∃ i : Fin q, (v i).val α = true))

private lemma isCompact_LSet (q : ℕ) : IsCompact (LSet q) := by
  have : CompactSpace KAdeq := isCompact_iff_compactSpace.mp isCompact_KAdeq
  have hcont : Continuous
      (fun v : Fin q → KAdeq => fun α : Gamma => decide (∃ i : Fin q, (v i).val α = true)) := by
    refine continuous_pi fun α => ?_
    have h1 : Continuous (fun v : Fin q → KAdeq => fun i : Fin q => (v i).val α) :=
      continuous_pi fun i =>
        (continuous_apply α).comp (continuous_subtypeVal.comp (continuous_apply i))
    have h2 : Continuous (fun w : Fin q → Bool => decide (∃ i : Fin q, w i = true)) :=
      continuous_of_discreteTopology
    exact h2.comp h1
  exact isCompact_range hcont

private lemma isClosed_LSet (q : ℕ) : IsClosed (LSet q) :=
  (isCompact_LSet q).isClosed

/-- The ideal `ℐ` on `Γ`: subsets covered by finitely many adequate sets. -/
private def InIdeal (S : Set Gamma) : Prop :=
  ∃ (q : ℕ) (A : Fin q → Set Gamma), (∀ i, IsAdequateSet (A i)) ∧ S ⊆ ⋃ i, A i

private lemma inIdeal_empty : InIdeal ∅ :=
  ⟨0, Fin.elim0, fun i => i.elim0, empty_subset _⟩

private lemma inIdeal_of_adequate {A : Set Gamma} (hA : IsAdequateSet A) : InIdeal A :=
  ⟨1, fun _ => A, fun _ => hA, fun _ hx => mem_iUnion.mpr ⟨0, hx⟩⟩

private lemma inIdeal_singleton (α : Gamma) : InIdeal {α} :=
  inIdeal_of_adequate (isAdequateSet_of_subsingleton subsingleton_singleton)

private lemma inIdeal_mono {S T : Set Gamma} (hsub : S ⊆ T) (hT : InIdeal T) : InIdeal S := by
  rcases hT with ⟨q, A, hA, hcov⟩
  exact ⟨q, A, hA, hsub.trans hcov⟩

private lemma inIdeal_union {S T : Set Gamma} (hS : InIdeal S) (hT : InIdeal T) :
    InIdeal (S ∪ T) := by
  rcases hS with ⟨q₁, A₁, hA₁, hcov₁⟩
  rcases hT with ⟨q₂, A₂, hA₂, hcov₂⟩
  refine ⟨q₁ + q₂, Fin.addCases A₁ A₂, ?_, ?_⟩
  · intro i
    refine Fin.addCases (fun j => ?_) (fun j => ?_) i
    · simpa only [Fin.addCases_left] using hA₁ j
    · simpa only [Fin.addCases_right] using hA₂ j
  · rintro α (hα | hα)
    · rcases mem_iUnion.mp (hcov₁ hα) with ⟨j, hj⟩
      refine mem_iUnion.mpr ⟨Fin.castAdd q₂ j, ?_⟩
      simpa only [Fin.addCases_left] using hj
    · rcases mem_iUnion.mp (hcov₂ hα) with ⟨j, hj⟩
      refine mem_iUnion.mpr ⟨Fin.natAdd q₁ j, ?_⟩
      simpa only [Fin.addCases_right] using hj

private lemma inIdeal_countable {S : Set Gamma} (hS : InIdeal S) : S.Countable := by
  rcases hS with ⟨q, A, hA, hcov⟩
  exact (countable_iUnion fun i => isAdequateSet_countable (hA i)).mono hcov

private lemma inIdeal_of_LSet {q : ℕ} {u : Gamma → Bool} (hu : u ∈ LSet q) :
    InIdeal {α : Gamma | u α = true} := by
  rcases hu with ⟨v, rfl⟩
  refine ⟨q, fun i => {α : Gamma | (v i).val α = true}, fun i => (v i).property, ?_⟩
  intro α hα
  simp only [mem_ofPred_eq, decide_eq_true_eq] at hα
  rcases hα with ⟨i, hi⟩
  exact mem_iUnion.mpr ⟨i, hi⟩

private lemma exists_LSet_of_inIdeal {S : Set Gamma} (hS : InIdeal S) :
    ∃ (q : ℕ) (u : Gamma → Bool), u ∈ LSet q ∧ ∀ α ∈ S, u α = true := by
  classical
  rcases hS with ⟨q, A, hA, hcov⟩
  let v : Fin q → KAdeq := fun i =>
    ⟨fun α => decide (α ∈ A i), by
      have heq : {α : Gamma | decide (α ∈ A i) = true} = A i := by
        ext α; simp only [mem_ofPred_eq, decide_eq_true_eq]
      change IsAdequateSet {α : Gamma | decide (α ∈ A i) = true}
      rw [heq]
      exact hA i⟩
  refine ⟨q, fun α => decide (∃ i : Fin q, (v i).val α = true), ⟨v, rfl⟩, ?_⟩
  intro α hα
  rcases mem_iUnion.mp (hcov hα) with ⟨i, hi⟩
  simp only [decide_eq_true_eq, v]
  exact ⟨i, hi⟩

/-! ### 2. The space `X := Option Γ` and its basic properties -/

/-- The Leiderman–Talagrand space `X = Option (ℕ → ℕ)` with one non-isolated point `none`. -/
private structure XSpace : Type where
  val : Option Gamma

private instance : TopologicalSpace XSpace where
  IsOpen U := ⟨none⟩ ∈ U → InIdeal {α : Gamma | ⟨some α⟩ ∉ U}
  isOpen_univ _ := by
    simpa only [mem_univ, not_true_eq_false, ofPred_false] using inIdeal_empty
  isOpen_inter U V hU hV hmem := by
    have hsub : {α : Gamma | ⟨some α⟩ ∉ U ∩ V} ⊆
        {α : Gamma | ⟨some α⟩ ∉ U} ∪ {α : Gamma | ⟨some α⟩ ∉ V} := by
      intro α hα
      simp only [mem_ofPred_eq, mem_inter_iff, not_and_or] at hα
      exact hα
    exact inIdeal_mono hsub (inIdeal_union (hU hmem.1) (hV hmem.2))
  isOpen_sUnion 𝒮 h𝒮 hmem := by
    rcases mem_sUnion.mp hmem with ⟨U, hU𝒮, hUmem⟩
    have hsub : {α : Gamma | ⟨some α⟩ ∉ ⋃₀ 𝒮} ⊆ {α : Gamma | ⟨some α⟩ ∉ U} :=
      fun _ hα hnot => hα (mem_sUnion.mpr ⟨U, hU𝒮, hnot⟩)
    exact inIdeal_mono hsub (h𝒮 U hU𝒮 hUmem)

private lemma isOpen_XSpace_iff {U : Set XSpace} :
    IsOpen U ↔ (⟨none⟩ ∈ U → InIdeal {α : Gamma | ⟨some α⟩ ∉ U}) :=
  Iff.rfl

private lemma isOpen_singleton_some (α : Gamma) : IsOpen ({⟨some α⟩} : Set XSpace) := by
  rw [isOpen_XSpace_iff]
  intro h
  simp only [mem_singleton_iff, XSpace.mk.injEq, reduceCtorEq] at h

private lemma isClosed_singleton_some (α : Gamma) : IsClosed ({⟨some α⟩} : Set XSpace) := by
  rw [← isOpen_compl_iff, isOpen_XSpace_iff]
  intro _
  have heq : {β : Gamma | ⟨some β⟩ ∉ ({⟨some α⟩} : Set XSpace)ᶜ} = {α} := by
    ext β
    simp only [mem_ofPred_eq, mem_compl_iff, not_not, mem_singleton_iff, XSpace.mk.injEq,
      Option.some.injEq]
  rw [heq]
  exact inIdeal_singleton α

private lemma isClopen_of_isOpen_mem_none {U : Set XSpace} (hU : IsOpen U) (hnone : ⟨none⟩ ∈ U) :
    IsClopen U := by
  refine ⟨?_, hU⟩
  rw [← isOpen_compl_iff, isOpen_XSpace_iff]
  intro h
  exact False.elim (h hnone)

private instance : T1Space XSpace where
  t1 x := by
    rcases x with ⟨o⟩
    cases o with
    | none =>
      rw [← isOpen_compl_iff, isOpen_XSpace_iff]
      intro h
      exact False.elim (h rfl)
    | some α =>
      exact isClosed_singleton_some α

private instance : CompletelyRegularSpace XSpace where
  completely_regular := by
    intro x F hF hx
    have hFc : IsOpen Fᶜ := hF.isOpen_compl
    have hxFc : x ∈ Fᶜ := hx
    have hclop : ∃ V : Set XSpace, IsClopen V ∧ x ∈ V ∧ V ⊆ Fᶜ := by
      rcases x with ⟨o⟩
      cases o with
      | none =>
        exact ⟨Fᶜ, isClopen_of_isOpen_mem_none hFc hxFc, hxFc, Subset.rfl⟩
      | some α =>
        refine ⟨{⟨some α⟩}, ⟨isClosed_singleton_some α, isOpen_singleton_some α⟩, rfl, ?_⟩
        exact singleton_subset_iff.mpr hxFc
    rcases hclop with ⟨V, hVclop, hxV, hVF⟩
    classical
    let f : XSpace → unitInterval := fun y => if y ∈ V then 0 else 1
    have hf : Continuous f := by
      refine continuous_def.mpr fun W _ => ?_
      have h1 : f ⁻¹' W =
          (if (0 : unitInterval) ∈ W then V else ∅) ∪
          (if (1 : unitInterval) ∈ W then Vᶜ else ∅) := by
        ext y
        by_cases hy : y ∈ V <;> simp [f, hy]
      rw [h1]
      refine IsOpen.union ?_ ?_
      · split_ifs
        · exact hVclop.2
        · exact isOpen_empty
      · split_ifs
        · exact hVclop.1.isOpen_compl
        · exact isOpen_empty
    refine ⟨f, hf, ?_, ?_⟩
    · simp only [f, hxV, ↓reduceIte]
    · intro y hyF
      have hyV : y ∉ V := fun hyV => hVF hyV hyF
      simp only [f, hyV, ↓reduceIte, Pi.one_apply]

private instance : T35Space XSpace := ⟨⟩

private lemma lindelofSpace_XSpace : LindelofSpace XSpace := by
  refine ⟨isLindelof_iff_countable_subcover.mpr ?_⟩
  intro ι U hU hcov
  have hnone_mem : (⟨none⟩ : XSpace) ∈ ⋃ i, U i := hcov (mem_univ _)
  rcases mem_iUnion.mp hnone_mem with ⟨i₀, hi₀⟩
  have hideal : InIdeal {α : Gamma | ⟨some α⟩ ∉ U i₀} :=
    (isOpen_XSpace_iff.mp (hU i₀)) hi₀
  have hcnt : {α : Gamma | ⟨some α⟩ ∉ U i₀}.Countable := inIdeal_countable hideal
  choose g hg using fun α : Gamma => mem_iUnion.mp (hcov (mem_univ (⟨some α⟩ : XSpace)))
  let t : Set ι := insert i₀ (g '' {α : Gamma | ⟨some α⟩ ∉ U i₀})
  refine ⟨t, (hcnt.image g).insert i₀, ?_⟩
  intro x _
  rcases x with ⟨o⟩
  cases o with
  | none =>
    exact mem_iUnion₂.mpr ⟨i₀, mem_insert _ _, hi₀⟩
  | some α =>
    by_cases hα : (⟨some α⟩ : XSpace) ∈ U i₀
    · exact mem_iUnion₂.mpr ⟨i₀, mem_insert _ _, hα⟩
    · exact mem_iUnion₂.mpr ⟨g α, mem_insert_of_mem _ (mem_image_of_mem g hα), hg α⟩

/-! ### 3. Refutation of `IsSigmaBounded XSpace` (and `SigmaCompactSpace XSpace`) -/

/-- Direct Baire-category recursion on `ℕ → ℕ`: in any countable cover of `ℕ → ℕ`, some piece
contains a fan-set of sequences sharing a finite prefix and taking every value at the next
coordinate. -/
private lemma exists_fan_in_countable_cover (E : ℕ → Set Gamma) (hcov : ⋃ n, E n = univ) :
    ∃ (n : ℕ) (s : List ℕ), ∀ m : ℕ, ∃ α ∈ E n,
      (∀ i (hi : i < s.length), α i = s[i]) ∧ α s.length = m := by
  by_contra hno
  push Not at hno
  choose nxt hnxt using hno
  let pref : ℕ → List ℕ := Nat.rec [] (fun n s => s ++ [nxt n s])
  have hlen : ∀ n, (pref n).length = n := by
    intro n
    induction n with
    | zero => rfl
    | succ n ih => simp [pref, ih]
  have hget : ∀ n i (hi : i < n), (pref n)[i]'(by rw [hlen]; exact hi) = nxt i (pref i) := by
    intro n
    induction n with
    | zero => intro i hi; exact (Nat.not_lt_zero i hi).elim
    | succ n ih =>
      intro i hi
      by_cases hin : i < n
      · have h1 : i < (pref n).length := by rw [hlen]; exact hin
        simp only [pref, List.getElem_append_left h1]
        exact ih i hin
      · have hieq : i = n := Nat.le_antisymm (Nat.lt_succ_iff.mp hi) (Nat.not_lt.mp hin)
        subst hieq
        have h1 : ¬ i < (pref i).length := by rw [hlen]; exact lt_irrefl i
        simp only [pref, List.getElem_append_right (Nat.not_lt.mp h1), hlen, Nat.sub_self,
          List.getElem_cons_zero]
  let α : Gamma := fun i => nxt i (pref i)
  have hmem : α ∈ ⋃ n, E n := hcov.symm ▸ mem_univ α
  rcases mem_iUnion.mp hmem with ⟨n, hn⟩
  refine hnxt n (pref n) α hn ?_ ?_
  · intro i hi
    have hin : i < n := hlen n ▸ hi
    exact (hget n i hin).symm
  · rw [hlen]

private lemma not_isSigmaBounded_XSpace : ¬ IsSigmaBounded XSpace := by
  classical
  rintro ⟨B, hcov, hbd⟩
  let E : ℕ → Set Gamma := fun n => {α : Gamma | (⟨some α⟩ : XSpace) ∈ B n}
  have hEcov : ⋃ n, E n = univ := by
    ext α
    simp only [mem_iUnion, mem_ofPred_eq, mem_univ, iff_true, E]
    have hmem : (⟨some α⟩ : XSpace) ∈ ⋃ n, B n := hcov.symm ▸ mem_univ _
    exact mem_iUnion.mp hmem
  rcases exists_fan_in_countable_cover E hEcov with ⟨n, s, hfan⟩
  choose seq hseq_mem hseq_pre hseq_val using hfan
  let C : Set Gamma := range seq
  have hC_adeq : IsAdequateSet C := by
    refine isAdequateSet_of_fan (s := s) ?_ ?_
    · rintro α ⟨m, rfl⟩ i hi
      exact hseq_pre m i hi
    · rintro α ⟨m₁, rfl⟩ β ⟨m₂, rfl⟩ hne
      rw [hseq_val m₁, hseq_val m₂]
      intro hm
      exact hne (congrArg seq hm)
  have hC_ideal : InIdeal C := inIdeal_of_adequate hC_adeq
  let fFun : XSpace → ℝ := fun x =>
    match x.val with
    | none => 0
    | some α => if α ∈ C then (α s.length : ℝ) else 0
  have hf_cont : Continuous fFun := by
    rw [continuous_iff_continuousAt]
    intro x
    rcases x with ⟨o⟩
    cases o with
    | some α =>
      have hnhds : ({⟨some α⟩} : Set XSpace) ∈ 𝓝 (⟨some α⟩ : XSpace) :=
        (isOpen_singleton_some α).mem_nhds rfl
      rw [ContinuousAt, tendsto_iff_forall_eventually_mem]
      intro U hU
      filter_upwards [hnhds] with y hy
      rw [mem_singleton_iff.mp hy]
      exact mem_of_mem_nhds hU
    | none =>
      let V : Set XSpace := {y : XSpace | ∀ α ∈ C, y ≠ ⟨some α⟩}
      have hVopen : IsOpen V := by
        rw [isOpen_XSpace_iff]
        intro _
        refine inIdeal_mono (fun α hα => ?_) hC_ideal
        simp only [mem_ofPred_eq, V, not_forall, not_not] at hα
        rcases hα with ⟨β, hβC, heq⟩
        have hαβ : α = β := Option.some.inj (XSpace.mk.inj heq)
        exact hαβ ▸ hβC
      have hVnhds : V ∈ 𝓝 (⟨none⟩ : XSpace) :=
        hVopen.mem_nhds (fun α _ h => Option.some_ne_none α (XSpace.mk.inj h).symm)
      rw [ContinuousAt, tendsto_iff_forall_eventually_mem]
      intro U hU
      filter_upwards [hVnhds] with y hy
      have hfy : fFun y = fFun ⟨none⟩ := by
        rcases y with ⟨o⟩
        cases o with
        | none => rfl
        | some α =>
          have hαC : α ∉ C := fun h => hy α h rfl
          simp only [fFun, hαC, ↓reduceIte]
      rw [hfy]
      exact mem_of_mem_nhds hU
  rcases hbd n ⟨fFun, hf_cont⟩ with ⟨M, hM⟩
  rcases exists_nat_gt M with ⟨m, hm⟩
  have hle : |fFun ⟨some (seq m)⟩| ≤ M := hM ⟨some (seq m)⟩ (hseq_mem m)
  have hmemC : seq m ∈ C := mem_range_self m
  have hval : fFun ⟨some (seq m)⟩ = (m : ℝ) := by
    simp only [fFun, hmemC, ↓reduceIte, hseq_val m]
  rw [hval, abs_of_nonneg (Nat.cast_nonneg m)] at hle
  linarith

private lemma not_sigmaCompactSpace_XSpace : ¬ SigmaCompactSpace XSpace := by
  intro hsc
  apply not_isSigmaBounded_XSpace
  refine ⟨compactCovering XSpace, iUnion_compactCovering XSpace, fun n f => ?_⟩
  have hcomp : IsCompact (f '' compactCovering XSpace n) :=
    (isCompact_compactCovering XSpace n).image f.continuous
  rcases hcomp.isBounded.subset_closedBall (0 : ℝ) with ⟨M, hM⟩
  refine ⟨M, fun x hx => ?_⟩
  have hmem : f x ∈ Metric.closedBall (0 : ℝ) M := hM (mem_image_of_mem f hx)
  simpa only [Metric.mem_closedBall, Real.dist_eq, sub_zero] using hmem

/-! ### 4. General `K_{σδ}` criterion via `StoneCech` -/

/-- Any `K_{σδ}` subset `Z` of a compact Hausdorff space `W` satisfies `IsKSigmaDeltaSpace ↥Z`. -/
private lemma isKSigmaDeltaSpace_of_compact_ambient {W : Type} [TopologicalSpace W]
    [CompactSpace W] [T2Space W] {Z : Set W} {E : ℕ → ℕ → Set W}
    (hE : ∀ n m, IsCompact (E n m)) (hZ : Z = ⋂ n, ⋃ m, E n m) :
    IsKSigmaDeltaSpace ↥Z := by
  have : T35Space W := inferInstance
  have : T35Space ↥Z := inferInstance
  refine ⟨inferInstance, ?_⟩
  let β : StoneCech ↥Z → W :=
    stoneCechExtend (continuous_subtypeVal : Continuous (Subtype.val : ↥Z → W))
  have hβcont : Continuous β := continuous_stoneCechExtend continuous_subtypeVal
  refine ⟨fun n m => β ⁻¹' (E n m), fun n m => ((hE n m).isClosed.preimage hβcont).isCompact, ?_⟩
  ext p
  simp only [mem_range, mem_iInter, mem_iUnion, mem_preimage]
  constructor
  · rintro ⟨z, rfl⟩ n
    have hz : z.val ∈ ⋂ n, ⋃ m, E n m := hZ ▸ z.property
    rcases mem_iUnion.mp (mem_iInter.mp hz n) with ⟨m, hm⟩
    refine ⟨m, ?_⟩
    simpa only [β, stoneCechExtend_stoneCechUnit] using hm
  · intro hp
    have hβZ : β p ∈ Z := by
      rw [hZ]
      exact mem_iInter.mpr fun n => mem_iUnion.mpr (hp n)
    let z : ↥Z := ⟨β p, hβZ⟩
    refine ⟨z, ?_⟩
    by_contra hne
    rcases t2_separation hne with ⟨V, U, hV, hU, hzV, hpU, hdisj⟩
    have hopenZ : IsOpen (stoneCechUnit ⁻¹' V) := hV.preimage continuous_stoneCechUnit
    rw [isOpen_induced_iff] at hopenZ
    rcases hopenZ with ⟨W₀, hW₀open, hW₀eq⟩
    have hzW₀ : z.val ∈ W₀ := by
      have : z ∈ Subtype.val ⁻¹' W₀ := hW₀eq ▸ hzV
      exact this
    have hOopen : IsOpen (U ∩ β ⁻¹' W₀) := hU.inter (hW₀open.preimage hβcont)
    have hpO : p ∈ U ∩ β ⁻¹' W₀ := ⟨hpU, hzW₀⟩
    rcases denseRange_stoneCechUnit.exists_mem_open hOopen ⟨p, hpO⟩ with ⟨w, hwO⟩
    have hwW₀ : w.val ∈ W₀ := by
      have : β (stoneCechUnit w) ∈ W₀ := hwO.2
      simpa only [β, stoneCechExtend_stoneCechUnit] using this
    have hwV : stoneCechUnit w ∈ V := by
      have : w ∈ Subtype.val ⁻¹' W₀ := hwW₀
      rw [hW₀eq] at this
      exact this
    exact Set.disjoint_left.mp hdisj hwV hwO.1

/-! ### 5. Explicit `K_{σδ}` space surjecting onto `CpSpace XSpace` -/

/-- Closed compact slices `P t ⊆ (Γ → Bool)` covering `KAdeq`. -/
private def PSlice : Option (List ℕ) → Set (Gamma → Bool)
  | none => {u : Gamma → Bool | ∀ α β : Gamma, α ≠ β → u α = false ∨ u β = false}
  | some s =>
      {u : Gamma → Bool |
        (∀ α : Gamma, u α = true → ∀ i (hi : i < s.length), α i = s[i]) ∧
        (∀ α β : Gamma, α ≠ β → α s.length = β s.length → u α = false ∨ u β = false)}

private lemma isClosed_PSlice (t : Option (List ℕ)) : IsClosed (PSlice t) := by
  have hc : ∀ δ : Gamma, IsClosed {u : Gamma → Bool | u δ = false} := fun δ =>
    isClosed_eq (continuous_apply δ) continuous_const
  cases t with
  | none =>
    have heq : PSlice none =
        ⋂ (α : Gamma) (β : Gamma) (_ : α ≠ β),
          {u : Gamma → Bool | u α = false ∨ u β = false} := by
      ext u; simp [PSlice]
    rw [heq]
    exact isClosed_iInter fun α => isClosed_iInter fun β => isClosed_iInter fun _ =>
      (hc α).union (hc β)
  | some s =>
    have heq : PSlice (some s) =
        (⋂ (α : Gamma) (i : ℕ) (hi : i < s.length) (_ : α i ≠ s[i]),
          {u : Gamma → Bool | u α = false}) ∩
        (⋂ (α : Gamma) (β : Gamma) (_ : α ≠ β) (_ : α s.length = β s.length),
          {u : Gamma → Bool | u α = false ∨ u β = false}) := by
      ext u
      simp only [PSlice, mem_ofPred_eq, mem_inter_iff, mem_iInter]
      constructor
      · rintro ⟨h1, h2⟩
        refine ⟨fun α i hi hne => ?_, h2⟩
        by_contra hnot
        exact hne (h1 α (Bool.eq_true_of_not_eq_false hnot) i hi)
      · rintro ⟨h1, h2⟩
        refine ⟨fun α hα i hi => ?_, h2⟩
        by_contra hne
        exact Bool.false_ne_true ((h1 α i hi hne).symm.trans hα)
    rw [heq]
    refine IsClosed.inter ?_ ?_
    · exact isClosed_iInter fun α => isClosed_iInter fun i => isClosed_iInter fun hi =>
        isClosed_iInter fun _ => hc α
    · exact isClosed_iInter fun α => isClosed_iInter fun β => isClosed_iInter fun _ =>
        isClosed_iInter fun _ => (hc α).union (hc β)

open Classical in
private lemma exists_PSlice_of_isAdequateSet {A : Set Gamma} (hA : IsAdequateSet A) :
    ∃ t : Option (List ℕ), (fun α : Gamma => decide (α ∈ A)) ∈ PSlice t := by
  rcases isAdequateSet_iff_subsingleton_or_fan.mp hA with hsub | ⟨s, hpre, hinj⟩
  · refine ⟨none, fun α β hne => ?_⟩
    by_cases hα : α ∈ A
    · right
      have hβ : β ∉ A := fun hβ => hne (hsub hα hβ)
      exact decide_eq_false hβ
    · left
      exact decide_eq_false hα
  · refine ⟨some s, ?_, ?_⟩
    · intro α hα i hi
      exact hpre α (of_decide_eq_true hα) i hi
    · intro α β hne heq
      by_cases hα : α ∈ A
      · right
        have hβ : β ∉ A := fun hβ => hinj α hα β hβ hne heq
        exact decide_eq_false hβ
      · left
        exact decide_eq_false hα

private abbrev WSpace : Type :=
  Icc (-1 : ℝ) 1 × (Gamma → Icc (-1 : ℝ) 1) × (ℕ → Gamma → Bool) × (ℕ → Gamma → Bool) × OnePoint ℕ

private def enumList : ℕ → List (Option (List ℕ)) :=
  Classical.choose (exists_surjective_nat (List (Option (List ℕ))))

private lemma enumList_surjective : Surjective enumList :=
  Classical.choose_spec (exists_surjective_nat (List (Option (List ℕ))))

/-- Closed building blocks `EBlock k n q ⊆ WSpace`. -/
private def EBlock (k n q : ℕ) : Set WSpace :=
  {w : WSpace |
    w.2.2.2.2 = (k : OnePoint ℕ) ∧
    match n with
    | 0 =>
        (∀ i : Fin (enumList k).length, w.2.2.1 i.val ∈ PSlice ((enumList k)[i.val])) ∧
        (∀ α : Gamma, (∀ i : Fin (enumList k).length, w.2.2.1 i.val α = false) →
          |(w.2.1 α : ℝ)| ≤ (1 : ℝ) / 2) ∧
        |(w.1 : ℝ)| ≤ (q : ℝ) / ((q : ℝ) + 1)
    | n' + 1 =>
        if n' % 2 = 0 then
          let j := n' / 2
          w.2.2.2.1 j ∈ LSet q ∧
          ∀ α : Gamma, w.2.2.2.1 j α = false → |(w.2.1 α : ℝ)| ≤ 1 / ((j : ℝ) + 2)
        else
          let p := n' / 2
          let i := (Nat.unpair p).1
          let r := (Nat.unpair p).2
          match (enumList k)[i]? with
          | none => True
          | some none =>
              ∀ α : Gamma, w.2.2.1 i α = true → |(w.2.1 α : ℝ)| ≤ (q : ℝ) / ((q : ℝ) + 1)
          | some (some s) =>
              ∀ α : Gamma, w.2.2.1 i α = true → α s.length = r →
                |(w.2.1 α : ℝ)| ≤ (q : ℝ) / ((q : ℝ) + 1)}

private lemma isClosed_EBlock (k n q : ℕ) : IsClosed (EBlock k n q) := by
  have hc_o : IsClosed {w : WSpace | w.2.2.2.2 = (k : OnePoint ℕ)} :=
    isClosed_eq
      (continuous_snd.comp (continuous_snd.comp (continuous_snd.comp continuous_snd)))
      continuous_const
  have hc_c : ∀ R : ℝ, IsClosed {w : WSpace | |(w.1 : ℝ)| ≤ R} := fun R =>
    isClosed_le (continuous_abs.comp (continuous_subtypeVal.comp continuous_fst)) continuous_const
  have hc_u : ∀ (α : Gamma) (R : ℝ), IsClosed {w : WSpace | |(w.2.1 α : ℝ)| ≤ R} := fun α R =>
    isClosed_le
      (continuous_abs.comp (continuous_subtypeVal.comp ((continuous_apply α).comp
        (continuous_fst.comp continuous_snd))))
      continuous_const
  have hc_b : ∀ (i : ℕ) (α : Gamma) (v : Bool), IsClosed {w : WSpace | w.2.2.1 i α = v} :=
    fun i α v =>
      isClosed_eq
        ((continuous_apply α).comp ((continuous_apply i).comp
          (continuous_fst.comp (continuous_snd.comp continuous_snd))))
        continuous_const
  have hc_a : ∀ (j : ℕ) (α : Gamma) (v : Bool), IsClosed {w : WSpace | w.2.2.2.1 j α = v} :=
    fun j α v =>
      isClosed_eq
        ((continuous_apply α).comp ((continuous_apply j).comp
          (continuous_fst.comp (continuous_snd.comp (continuous_snd.comp continuous_snd)))))
        continuous_const
  cases n with
  | zero =>
    have hsplit : EBlock k 0 q =
        {w : WSpace | w.2.2.2.2 = (k : OnePoint ℕ)} ∩
        ({w : WSpace | ∀ i : Fin (enumList k).length,
          w.2.2.1 i.val ∈ PSlice ((enumList k)[i.val])} ∩
        ({w : WSpace | ∀ α : Gamma, (∀ i : Fin (enumList k).length, w.2.2.1 i.val α = false) →
          |(w.2.1 α : ℝ)| ≤ (1 : ℝ) / 2} ∩
        {w : WSpace | |(w.1 : ℝ)| ≤ (q : ℝ) / ((q : ℝ) + 1)})) := by
      ext w; rfl
    rw [hsplit]
    refine hc_o.inter (IsClosed.inter ?_ (IsClosed.inter ?_ (hc_c _)))
    · have heq :
          {w : WSpace | ∀ i : Fin (enumList k).length,
            w.2.2.1 i.val ∈ PSlice ((enumList k)[i.val])} =
          ⋂ i : Fin (enumList k).length,
            {w : WSpace | w.2.2.1 i.val ∈ PSlice ((enumList k)[i.val])} := by
        ext w; simp
      rw [heq]
      refine isClosed_iInter fun i => (isClosed_PSlice ((enumList k)[i.val])).preimage ?_
      exact (continuous_apply i.val).comp (continuous_fst.comp (continuous_snd.comp continuous_snd))
    · have heq :
          {w : WSpace | ∀ α : Gamma, (∀ i : Fin (enumList k).length, w.2.2.1 i.val α = false) →
            |(w.2.1 α : ℝ)| ≤ (1 : ℝ) / 2} =
          ⋂ α : Gamma,
            (⋃ i : Fin (enumList k).length, {w : WSpace | w.2.2.1 i.val α = true}) ∪
            {w : WSpace | |(w.2.1 α : ℝ)| ≤ (1 : ℝ) / 2} := by
        ext w
        simp only [mem_ofPred_eq, mem_iInter, mem_union, mem_iUnion]
        refine forall_congr' fun α => ?_
        constructor
        · intro h
          by_cases hex : ∃ i : Fin (enumList k).length, w.2.2.1 i.val α = true
          · exact Or.inl hex
          · push Not at hex
            exact Or.inr (h fun i => Bool.eq_false_of_not_eq_true (hex i))
        · rintro (⟨i, hi⟩ | hle) hall
          · exact False.elim (Bool.false_ne_true ((hall i).symm.trans hi))
          · exact hle
      rw [heq]
      refine isClosed_iInter fun α => IsClosed.union ?_ (hc_u α _)
      exact isClosed_iUnion_of_finite fun i => hc_b i.val α true
  | succ n' =>
    by_cases hpar : n' % 2 = 0
    · have hsplit : EBlock k (n' + 1) q =
          {w : WSpace | w.2.2.2.2 = (k : OnePoint ℕ)} ∩
          ({w : WSpace | w.2.2.2.1 (n' / 2) ∈ LSet q} ∩
          {w : WSpace | ∀ α : Gamma, w.2.2.2.1 (n' / 2) α = false →
            |(w.2.1 α : ℝ)| ≤ 1 / (((n' / 2 : ℕ) : ℝ) + 2)}) := by
        ext w; simp only [EBlock, hpar, ite_true, mem_ofPred_eq, mem_inter_iff]
      rw [hsplit]
      refine hc_o.inter (IsClosed.inter ?_ ?_)
      · exact (isClosed_LSet q).preimage
          ((continuous_apply (n' / 2)).comp
            (continuous_fst.comp (continuous_snd.comp (continuous_snd.comp continuous_snd))))
      · have heq :
            {w : WSpace | ∀ α : Gamma, w.2.2.2.1 (n' / 2) α = false →
              |(w.2.1 α : ℝ)| ≤ 1 / (((n' / 2 : ℕ) : ℝ) + 2)} =
            ⋂ α : Gamma,
              {w : WSpace | w.2.2.2.1 (n' / 2) α = true} ∪
              {w : WSpace | |(w.2.1 α : ℝ)| ≤ 1 / (((n' / 2 : ℕ) : ℝ) + 2)} := by
          ext w
          simp only [mem_ofPred_eq, mem_iInter, mem_union]
          refine forall_congr' fun α => ?_
          constructor
          · intro h
            cases hval : w.2.2.2.1 (n' / 2) α
            · exact Or.inr (h hval)
            · exact Or.inl rfl
          · rintro (ht | hle) hf
            · exact False.elim (Bool.false_ne_true (hf.symm.trans ht))
            · exact hle
        rw [heq]
        exact isClosed_iInter fun α => (hc_a (n' / 2) α true).union (hc_u α _)
    · have hsplit : EBlock k (n' + 1) q =
          {w : WSpace | w.2.2.2.2 = (k : OnePoint ℕ)} ∩
          {w : WSpace |
            match (enumList k)[(Nat.unpair (n' / 2)).1]? with
            | none => True
            | some none =>
                ∀ α : Gamma, w.2.2.1 (Nat.unpair (n' / 2)).1 α = true →
                  |(w.2.1 α : ℝ)| ≤ (q : ℝ) / ((q : ℝ) + 1)
            | some (some s) =>
                ∀ α : Gamma, w.2.2.1 (Nat.unpair (n' / 2)).1 α = true →
                  α s.length = (Nat.unpair (n' / 2)).2 →
                  |(w.2.1 α : ℝ)| ≤ (q : ℝ) / ((q : ℝ) + 1)} := by
        ext w; simp only [EBlock, hpar, ite_false, mem_ofPred_eq, mem_inter_iff]
      rw [hsplit]
      refine hc_o.inter ?_
      cases hget : (enumList k)[(Nat.unpair (n' / 2)).1]? with
      | none =>
        have : {w : WSpace | True} = univ := by ext; simp
        rw [this]; exact isClosed_univ
      | some t =>
        cases t with
        | none =>
          have heq :
              {w : WSpace | ∀ α : Gamma, w.2.2.1 (Nat.unpair (n' / 2)).1 α = true →
                |(w.2.1 α : ℝ)| ≤ (q : ℝ) / ((q : ℝ) + 1)} =
              ⋂ α : Gamma,
                {w : WSpace | w.2.2.1 (Nat.unpair (n' / 2)).1 α = false} ∪
                {w : WSpace | |(w.2.1 α : ℝ)| ≤ (q : ℝ) / ((q : ℝ) + 1)} := by
            ext w
            simp only [mem_ofPred_eq, mem_iInter, mem_union]
            refine forall_congr' fun α => ?_
            constructor
            · intro h
              cases hval : w.2.2.1 (Nat.unpair (n' / 2)).1 α
              · exact Or.inl rfl
              · exact Or.inr (h hval)
            · rintro (hf | hle) ht
              · exact False.elim (Bool.false_ne_true (hf.symm.trans ht))
              · exact hle
          rw [heq]
          exact isClosed_iInter fun α => (hc_b _ α false).union (hc_u α _)
        | some s =>
          have heq :
              {w : WSpace | ∀ α : Gamma, w.2.2.1 (Nat.unpair (n' / 2)).1 α = true →
                α s.length = (Nat.unpair (n' / 2)).2 →
                |(w.2.1 α : ℝ)| ≤ (q : ℝ) / ((q : ℝ) + 1)} =
              ⋂ (α : Gamma) (_ : α s.length = (Nat.unpair (n' / 2)).2),
                {w : WSpace | w.2.2.1 (Nat.unpair (n' / 2)).1 α = false} ∪
                {w : WSpace | |(w.2.1 α : ℝ)| ≤ (q : ℝ) / ((q : ℝ) + 1)} := by
            ext w
            simp only [mem_ofPred_eq, mem_iInter, mem_union]
            refine forall_congr' fun α => ?_
            constructor
            · intro h hlen
              cases hval : w.2.2.1 (Nat.unpair (n' / 2)).1 α
              · exact Or.inl rfl
              · exact Or.inr (h hval hlen)
            · intro h ht hlen
              rcases h hlen with hf | hle
              · exact False.elim (Bool.false_ne_true (hf.symm.trans ht))
              · exact hle
          rw [heq]
          exact isClosed_iInter fun α => isClosed_iInter fun _ => (hc_b _ α false).union (hc_u α _)

private def ZSet : Set WSpace :=
  ⋂ n : ℕ, ⋃ m : ℕ, EBlock (Nat.unpair m).1 n (Nat.unpair m).2

private lemma isKSigmaDeltaSpace_ZSet : IsKSigmaDeltaSpace ↥ZSet :=
  isKSigmaDeltaSpace_of_compact_ambient
    (E := fun n m => EBlock (Nat.unpair m).1 n (Nat.unpair m).2)
    (fun _ _ => (isClosed_EBlock _ _ _).isCompact)
    rfl

private lemma mem_ZSet_iff {w : WSpace} :
    w ∈ ZSet ↔ ∀ n : ℕ, ∃ k q : ℕ, w ∈ EBlock k n q := by
  simp only [ZSet, mem_iInter, mem_iUnion]
  refine forall_congr' fun n => ?_
  constructor
  · rintro ⟨m, hm⟩
    exact ⟨(Nat.unpair m).1, (Nat.unpair m).2, hm⟩
  · rintro ⟨k, q, h⟩
    refine ⟨Nat.pair k q, ?_⟩
    simpa only [Nat.unpair_pair] using h

private lemma ZSet_abs_c_lt_one (z : ↥ZSet) : |(z.val.1 : ℝ)| < 1 := by
  rcases (mem_ZSet_iff.mp z.property 0) with ⟨k, q, _, _, _, hle⟩
  have hq : (q : ℝ) / ((q : ℝ) + 1) < 1 := by
    rw [div_lt_one (by positivity : (0 : ℝ) < (q : ℝ) + 1)]
    linarith
  exact lt_of_le_of_lt hle hq

private lemma ZSet_abs_u_lt_one (z : ↥ZSet) (α : Gamma) : |(z.val.2.1 α : ℝ)| < 1 := by
  rcases (mem_ZSet_iff.mp z.property 0) with ⟨k, _, ho, _, hsmall, _⟩
  by_cases hex : ∃ i : Fin (enumList k).length, z.val.2.2.1 i.val α = true
  · rcases hex with ⟨i, hi⟩
    cases ht : (enumList k)[i.val] with
    | none =>
      let n := 2 * Nat.pair i.val 0 + 2
      rcases (mem_ZSet_iff.mp z.property n) with ⟨k', q', ho', hcond⟩
      have hkk' : k' = k := OnePoint.coe_injective (ho'.symm.trans ho)
      subst hkk'
      have hpar : ¬ (2 * Nat.pair i.val 0 + 1) % 2 = 0 := by omega
      have hdiv : (2 * Nat.pair i.val 0 + 1) / 2 = Nat.pair i.val 0 := by omega
      simp only [n, hpar, ite_false, hdiv, Nat.unpair_pair,
        List.getElem?_eq_getElem i.isLt, ht] at hcond
      have hle := hcond α hi
      have hq : (q' : ℝ) / ((q' : ℝ) + 1) < 1 := by
        rw [div_lt_one (by positivity : (0 : ℝ) < (q' : ℝ) + 1)]
        linarith
      exact lt_of_le_of_lt hle hq
    | some s =>
      let r := α s.length
      let n := 2 * Nat.pair i.val r + 2
      rcases (mem_ZSet_iff.mp z.property n) with ⟨k', q', ho', hcond⟩
      have hkk' : k' = k := OnePoint.coe_injective (ho'.symm.trans ho)
      subst hkk'
      have hpar : ¬ (2 * Nat.pair i.val r + 1) % 2 = 0 := by omega
      have hdiv : (2 * Nat.pair i.val r + 1) / 2 = Nat.pair i.val r := by omega
      simp only [n, hpar, ite_false, hdiv, Nat.unpair_pair,
        List.getElem?_eq_getElem i.isLt, ht] at hcond
      have hle := hcond α hi rfl
      have hq : (q' : ℝ) / ((q' : ℝ) + 1) < 1 := by
        rw [div_lt_one (by positivity : (0 : ℝ) < (q' : ℝ) + 1)]
        linarith
      exact lt_of_le_of_lt hle hq
  · push Not at hex
    have hle := hsmall α (fun i => Bool.eq_false_of_not_eq_true (hex i))
    linarith

private lemma ZSet_small_off_ideal (z : ↥ZSet) (j : ℕ) :
    ∃ q : ℕ, z.val.2.2.2.1 j ∈ LSet q ∧
      ∀ α : Gamma, z.val.2.2.2.1 j α = false → |(z.val.2.1 α : ℝ)| ≤ 1 / ((j : ℝ) + 2) := by
  rcases (mem_ZSet_iff.mp z.property (2 * j + 1)) with ⟨_, q, _, hcond⟩
  have hpar : (2 * j) % 2 = 0 := by omega
  have hdiv : (2 * j) / 2 = j := by omega
  simp only [hpar, ite_true, hdiv] at hcond
  exact ⟨q, hcond⟩

/-! ### 6. Homeomorphism `ℝ ≃ (-1, 1)` and continuous surjection `↥ZSet → CpSpace XSpace` -/

private def tau (t : ℝ) : ℝ := t / (1 + |t|)

private def tauInv (v : ℝ) : ℝ := v / (1 - |v|)

private lemma tau_abs_lt_one (t : ℝ) : |tau t| < 1 := by
  have hpos : 0 < 1 + |t| := by positivity
  rw [tau, abs_div, abs_of_pos hpos, div_lt_one hpos]
  linarith

private lemma tau_mem_Icc (t : ℝ) : tau t ∈ Icc (-1 : ℝ) 1 := by
  have h := abs_lt.mp (tau_abs_lt_one t)
  exact ⟨le_of_lt h.1, le_of_lt h.2⟩

private lemma tauInv_tau (t : ℝ) : tauInv (tau t) = t := by
  have hpos : 0 < 1 + |t| := by positivity
  have habs : |tau t| = |t| / (1 + |t|) := by
    rw [tau, abs_div, abs_of_pos hpos]
  rw [tauInv, habs, tau]
  have h1 : 1 - |t| / (1 + |t|) = 1 / (1 + |t|) := by field_simp; ring
  rw [h1]
  field_simp

private lemma abs_tau_le_of_abs_le {t : ℝ} {q : ℕ} (h : |t| ≤ (q : ℝ)) :
    |tau t| ≤ (q : ℝ) / ((q : ℝ) + 1) := by
  have hpos1 : 0 < 1 + |t| := by positivity
  have hpos2 : 0 < (q : ℝ) + 1 := by positivity
  rw [tau, abs_div, abs_of_pos hpos1, div_le_div_iff₀ hpos1 hpos2]
  nlinarith

private lemma abs_tau_le_inv {t : ℝ} {j : ℕ} (h : |t| ≤ 1 / ((j : ℝ) + 1)) :
    |tau t| ≤ 1 / ((j : ℝ) + 2) := by
  have hpos1 : 0 < 1 + |t| := by positivity
  have hpos2 : 0 < (j : ℝ) + 2 := by positivity
  have hpos3 : 0 < (j : ℝ) + 1 := by positivity
  rw [tau, abs_div, abs_of_pos hpos1, div_le_div_iff₀ hpos1 hpos2]
  have h1 : |t| * ((j : ℝ) + 1) ≤ 1 := by rwa [le_div_iff₀ hpos3] at h
  linarith

private lemma abs_tauInv_le_of_abs_le {v : ℝ} {j : ℕ} (h : |v| ≤ 1 / ((j : ℝ) + 2)) :
    |tauInv v| ≤ 1 / ((j : ℝ) + 1) := by
  have hpos2 : 0 < (j : ℝ) + 2 := by positivity
  have hpos1 : 0 < (j : ℝ) + 1 := by positivity
  have hv1 : |v| < 1 := by
    have : 1 / ((j : ℝ) + 2) < 1 := by
      rw [div_lt_one hpos2]
      linarith
    exact lt_of_le_of_lt h this
  have hden : 0 < 1 - |v| := by linarith
  rw [tauInv, abs_div, abs_of_pos hden, div_le_div_iff₀ hden hpos1]
  have h1 : |v| * ((j : ℝ) + 2) ≤ 1 := by rwa [le_div_iff₀ hpos2] at h
  linarith

private def piFun (z : ↥ZSet) (x : XSpace) : ℝ :=
  match x.val with
  | none => tauInv (z.val.1 : ℝ)
  | some α => tauInv (z.val.1 : ℝ) + tauInv (z.val.2.1 α : ℝ)

private lemma continuous_piFun (z : ↥ZSet) : Continuous (piFun z) := by
  rw [continuous_iff_continuousAt]
  intro x
  rcases x with ⟨o⟩
  cases o with
  | some α =>
    have hnhds : ({⟨some α⟩} : Set XSpace) ∈ 𝓝 (⟨some α⟩ : XSpace) :=
      (isOpen_singleton_some α).mem_nhds rfl
    rw [ContinuousAt, tendsto_iff_forall_eventually_mem]
    intro U hU
    filter_upwards [hnhds] with y hy
    rw [mem_singleton_iff.mp hy]
    exact mem_of_mem_nhds hU
  | none =>
    rw [ContinuousAt, Metric.tendsto_nhds]
    intro ε hε
    rcases exists_nat_one_div_lt hε with ⟨j, hj⟩
    rcases ZSet_small_off_ideal z j with ⟨q, hL, hsmall⟩
    let V : Set XSpace :=
      {y : XSpace | match y.val with | none => True | some α => z.val.2.2.2.1 j α = false}
    have hVopen : IsOpen V := by
      rw [isOpen_XSpace_iff]
      intro _
      have heq : {α : Gamma | ⟨some α⟩ ∉ V} = {α : Gamma | z.val.2.2.2.1 j α = true} := by
        ext α
        simp only [mem_ofPred_eq, V, Bool.not_eq_false]
      rw [heq]
      exact inIdeal_of_LSet hL
    have hVnhds : V ∈ 𝓝 (⟨none⟩ : XSpace) := hVopen.mem_nhds trivial
    filter_upwards [hVnhds] with y hy
    rcases y with ⟨o⟩
    cases o with
    | none => simpa only [dist_self] using hε
    | some α =>
      have hdist : dist (piFun z ⟨some α⟩) (piFun z ⟨none⟩) = |tauInv (z.val.2.1 α : ℝ)| := by
        simp only [piFun, Real.dist_eq, add_sub_cancel_left]
      rw [hdist]
      have h1 := abs_tauInv_le_of_abs_le (hsmall α hy)
      exact lt_of_le_of_lt h1 hj

private def piMap (z : ↥ZSet) : CpSpace XSpace :=
  ⟨piFun z, continuous_piFun z⟩

private lemma continuous_piMap : Continuous piMap := by
  refine Continuous.subtype_mk (continuous_pi fun x => ?_) _
  have hc_cont : Continuous (fun z : ↥ZSet => tauInv (z.val.1 : ℝ)) := by
    refine Continuous.div (continuous_subtypeVal.comp (continuous_fst.comp continuous_subtypeVal))
      (continuous_const.sub (continuous_abs.comp
        (continuous_subtypeVal.comp (continuous_fst.comp continuous_subtypeVal)))) ?_
    intro z
    exact ne_of_gt (sub_pos.mpr (ZSet_abs_c_lt_one z))
  rcases x with ⟨o⟩
  cases o with
  | none => exact hc_cont
  | some α =>
    refine hc_cont.add ?_
    refine Continuous.div
      (continuous_subtypeVal.comp ((continuous_apply α).comp
        (continuous_fst.comp (continuous_snd.comp continuous_subtypeVal))))
      (continuous_const.sub (continuous_abs.comp
        (continuous_subtypeVal.comp ((continuous_apply α).comp
          (continuous_fst.comp (continuous_snd.comp continuous_subtypeVal)))))) ?_
    intro z
    exact ne_of_gt (sub_pos.mpr (ZSet_abs_u_lt_one z α))

private lemma surjective_piMap : Surjective piMap := by
  classical
  intro f
  let c : Icc (-1 : ℝ) 1 := ⟨tau (f.val ⟨none⟩), tau_mem_Icc _⟩
  let u : Gamma → Icc (-1 : ℝ) 1 := fun α =>
    ⟨tau (f.val ⟨some α⟩ - f.val ⟨none⟩), tau_mem_Icc _⟩
  have hideal_tol : ∀ j : ℕ,
      InIdeal {α : Gamma | 1 / ((j : ℝ) + 1) < |f.val ⟨some α⟩ - f.val ⟨none⟩|} := by
    intro j
    let U : Set XSpace := {x : XSpace | |f.val x - f.val ⟨none⟩| < 1 / ((j : ℝ) + 1)}
    have hUopen : IsOpen U :=
      isOpen_lt (continuous_abs.comp (f.property.sub continuous_const)) continuous_const
    have hUnone : (⟨none⟩ : XSpace) ∈ U := by
      simp only [U, mem_ofPred_eq, sub_self, abs_zero]
      positivity
    have hI := (isOpen_XSpace_iff.mp hUopen) hUnone
    refine inIdeal_mono (fun α hα => ?_) hI
    simp only [mem_ofPred_eq, U, not_lt]
    exact le_of_lt hα
  have hchoose_a : ∀ j : ℕ, ∃ q : ℕ, ∃ aj : Gamma → Bool,
      aj ∈ LSet q ∧ ∀ α : Gamma, aj α = false → |(u α : ℝ)| ≤ 1 / ((j : ℝ) + 2) := by
    intro j
    rcases exists_LSet_of_inIdeal (hideal_tol j) with ⟨q, aj, hL, hcov⟩
    refine ⟨q, aj, hL, fun α hfalse => ?_⟩
    have hle : |f.val ⟨some α⟩ - f.val ⟨none⟩| ≤ 1 / ((j : ℝ) + 1) := by
      by_contra hgt
      push Not at hgt
      exact Bool.false_ne_true (hfalse.symm.trans (hcov α hgt))
    exact abs_tau_le_inv hle
  choose q_a a ha_L ha_small using hchoose_a
  rcases hideal_tol 0 with ⟨m, B, hB_adeq, hB_cov⟩
  choose tB htB using fun i : Fin m => exists_PSlice_of_isAdequateSet (hB_adeq i)
  let tList : List (Option (List ℕ)) := List.ofFn tB
  rcases enumList_surjective tList with ⟨k, hk⟩
  have hlen_k : (enumList k).length = m := by rw [hk]; exact List.length_ofFn
  let b : ℕ → Gamma → Bool := fun i α =>
    if hi : i < m then decide (α ∈ B ⟨i, hi⟩) else false
  have hb_eq : ∀ (i : ℕ) (hi : i < m) (α : Gamma), b i α = decide (α ∈ B ⟨i, hi⟩) := by
    intro i hi α
    simp only [b, hi, ↓reduceDIte]
  let w : WSpace := (c, u, b, a, (k : OnePoint ℕ))
  have hwZ : w ∈ ZSet := by
    rw [mem_ZSet_iff]
    intro n
    cases n with
    | zero =>
      rcases exists_nat_ge |f.val ⟨none⟩| with ⟨q₀, hq₀⟩
      refine ⟨k, q₀, rfl, ?_, ?_, ?_⟩
      · intro i
        have him : i.val < m := hlen_k ▸ i.isLt
        have hget : (enumList k)[i.val] = tB ⟨i.val, him⟩ := by
          simp only [hk, tList, List.getElem_ofFn]
        rw [hget]
        have hbi : b i.val = fun α => decide (α ∈ B ⟨i.val, him⟩) :=
          funext fun α => hb_eq i.val him α
        change b i.val ∈ PSlice (tB ⟨i.val, him⟩)
        rw [hbi]
        exact htB ⟨i.val, him⟩
      · intro α hall
        have hle : |f.val ⟨some α⟩ - f.val ⟨none⟩| ≤ 1 := by
          by_contra hgt
          push Not at hgt
          have hmem :
              α ∈ {β : Gamma | 1 / ((0 : ℕ) + 1 : ℝ) < |f.val ⟨some β⟩ - f.val ⟨none⟩|} := by
            simpa only [mem_ofPred_eq, Nat.cast_zero, zero_add, div_one] using hgt
          rcases mem_iUnion.mp (hB_cov hmem) with ⟨j, hj⟩
          have hj' : j.val < (enumList k).length := hlen_k.symm ▸ j.isLt
          have hfalse : b j.val α = false := hall ⟨j.val, hj'⟩
          rw [hb_eq j.val j.isLt α, decide_eq_false_iff_not] at hfalse
          exact hfalse hj
        have h1 : |tau (f.val ⟨some α⟩ - f.val ⟨none⟩)| ≤ 1 / (((0 : ℕ) : ℝ) + 2) :=
          abs_tau_le_inv (by simpa only [Nat.cast_zero, zero_add, div_one] using hle)
        simpa only [w, u, Nat.cast_zero, zero_add] using h1
      · exact abs_tau_le_of_abs_le hq₀
    | succ n' =>
      by_cases hpar : n' % 2 = 0
      · refine ⟨k, q_a (n' / 2), rfl, ?_⟩
        simp only [hpar, ite_true]
        exact ⟨ha_L (n' / 2), ha_small (n' / 2)⟩
      · let p := n' / 2
        let i := (Nat.unpair p).1
        let r := (Nat.unpair p).2
        cases hget : (enumList k)[i]? with
        | none =>
          refine ⟨k, 0, rfl, ?_⟩
          simp only [hpar, ite_false]
          change match (enumList k)[i]? with
            | none => True
            | some none => _
            | some (some _) => _
          rw [hget]
          trivial
        | some t =>
          have hi_lt : i < (enumList k).length := by
            by_contra hge
            rw [List.getElem?_eq_none (Nat.not_lt.mp hge)] at hget
            cases hget
          have him : i < m := hlen_k ▸ hi_lt
          have ht_eq : t = tB ⟨i, him⟩ := by
            rw [List.getElem?_eq_getElem hi_lt] at hget
            have h1 : (enumList k)[i] = t := Option.some.inj hget
            have h2 : (enumList k)[i] = tB ⟨i, him⟩ := by simp only [hk, tList, List.getElem_ofFn]
            exact h1.symm.trans h2
          cases t with
          | none =>
            have hP := htB ⟨i, him⟩
            rw [← ht_eq] at hP
            by_cases hex : ∃ α : Gamma, b i α = true
            · rcases hex with ⟨α₀, hα₀⟩
              rcases exists_nat_ge |f.val ⟨some α₀⟩ - f.val ⟨none⟩| with ⟨q, hq⟩
              refine ⟨k, q, rfl, ?_⟩
              simp only [hpar, ite_false]
              change match (enumList k)[i]? with
                | none => True
                | some none => ∀ α : Gamma, b i α = true → |(u α : ℝ)| ≤ (q : ℝ) / ((q : ℝ) + 1)
                | some (some _) => _
              rw [hget]
              intro α hα
              have hαeq : α = α₀ := by
                by_contra hne
                rcases hP α α₀ hne with h1 | h2
                · rw [hb_eq i him α] at hα
                  exact Bool.false_ne_true (h1.symm.trans hα)
                · rw [hb_eq i him α₀] at hα₀
                  exact Bool.false_ne_true (h2.symm.trans hα₀)
              subst hαeq
              exact abs_tau_le_of_abs_le hq
            · push Not at hex
              refine ⟨k, 0, rfl, ?_⟩
              simp only [hpar, ite_false]
              change match (enumList k)[i]? with
                | none => True
                | some none => ∀ α : Gamma, b i α = true →
                    |(u α : ℝ)| ≤ ((0 : ℕ) : ℝ) / (((0 : ℕ) : ℝ) + 1)
                | some (some _) => _
              rw [hget]
              intro α hα
              exact False.elim (hex α hα)
          | some s =>
            have hP := htB ⟨i, him⟩
            rw [← ht_eq] at hP
            by_cases hex : ∃ α : Gamma, b i α = true ∧ α s.length = r
            · rcases hex with ⟨α₀, hα₀, hα₀r⟩
              rcases exists_nat_ge |f.val ⟨some α₀⟩ - f.val ⟨none⟩| with ⟨q, hq⟩
              refine ⟨k, q, rfl, ?_⟩
              simp only [hpar, ite_false]
              change match (enumList k)[i]? with
                | none => True
                | some none => _
                | some (some s') => ∀ α : Gamma, b i α = true → α s'.length = r →
                    |(u α : ℝ)| ≤ (q : ℝ) / ((q : ℝ) + 1)
              rw [hget]
              intro α hα hαr
              have hαeq : α = α₀ := by
                by_contra hne
                rcases hP.2 α α₀ hne (hαr.trans hα₀r.symm) with h1 | h2
                · rw [hb_eq i him α] at hα
                  exact Bool.false_ne_true (h1.symm.trans hα)
                · rw [hb_eq i him α₀] at hα₀
                  exact Bool.false_ne_true (h2.symm.trans hα₀)
              subst hαeq
              exact abs_tau_le_of_abs_le hq
            · push Not at hex
              refine ⟨k, 0, rfl, ?_⟩
              simp only [hpar, ite_false]
              change match (enumList k)[i]? with
                | none => True
                | some none => _
                | some (some s') => ∀ α : Gamma, b i α = true → α s'.length = r →
                    |(u α : ℝ)| ≤ ((0 : ℕ) : ℝ) / (((0 : ℕ) : ℝ) + 1)
              rw [hget]
              intro α hα hαr
              exact False.elim (hex α hα hαr)
  refine ⟨⟨w, hwZ⟩, Subtype.ext (funext fun x => ?_)⟩
  rcases x with ⟨o⟩
  cases o with
  | none =>
    simp only [piMap, piFun, w, c, tauInv_tau]
  | some α =>
    simp only [piMap, piFun, w, c, u, tauInv_tau, add_sub_cancel]

private lemma isKAnalyticSpace_cpSpace_XSpace : IsKAnalyticSpace (CpSpace XSpace) := by
  have hT35 : T35Space (CpSpace XSpace) :=
    inferInstanceAs (T35Space {f : XSpace → ℝ // Continuous f})
  exact ⟨hT35, ↥ZSet, inferInstance, piMap, isKSigmaDeltaSpace_ZSet,
    continuous_piMap, surjective_piMap⟩

/-! ### 7. Main theorems -/

/-- **TBE-OP-0640 (Disproved):** There exists a Lindelöf Tychonoff space `X` whose pointwise
function space `C_p(X)` is `K`-analytic, yet `X` is not `σ`-compact. -/
theorem disproved : ¬ TkachukCpOpenProblems.LindelofCpKAnalyticImpliesSigmaCompact := by
  intro h
  exact not_sigmaCompactSpace_XSpace
    (h XSpace inferInstance lindelofSpace_XSpace isKAnalyticSpace_cpSpace_XSpace)

/-- **TBE-OP-0840 (Disproved):** There exists a Tychonoff space `X` whose `C_p(X)` is contained
in a `K`-analytic subspace of `ℝ^X` (namely `C_p(X)` itself), yet `X` is not `σ`-bounded. -/
theorem disproved_0840 : ¬ TkachukCpOpenProblems.CpKAnalyticFramedImpliesSigmaBounded := by
  intro h
  exact not_isSigmaBounded_XSpace
    (h XSpace inferInstance ⟨{f : XSpace → ℝ | Continuous f}, Subset.rfl,
      isKAnalyticSpace_cpSpace_XSpace⟩)

end TopologyByExample.OpenProblems.Solutions.TbeOp0640
