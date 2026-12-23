/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import Mathlib.Data.Nat.Pairing
public import Mathlib.Topology.Compactness.SigmaCompact
public import Mathlib.Topology.ContinuousMap.Basic
public import Mathlib.Topology.MetricSpace.Bounded
public import Mathlib.Topology.Instances.Real.Lemmas
public import Mathlib.Topology.Separation.CompletelyRegular
public import Mathlib.Topology.UnitInterval
import Mathlib.Tactic.Linarith

/-!
# Fans coding their predecessors

We adapt the one-point construction in TbeOp0640, after A. G. Leiderman,
*Adequate families of sets and function spaces*, Comment. Math. Univ. Carolin.
29 (1988), 31–39, and M. Talagrand, *A new countably determined Banach space*,
Israel J. Math. 47 (1984), 75–80.

Each symbol in a sequence records both a natural label and a list of sequences.
In a fan at level d the d-labels are distinct and every member records all
members of smaller label in the corresponding slots of its d-symbol.
An elementary cylinder argument shows that the resulting space cannot be
a countable union of functionally bounded sets.

Codex (OpenAI GPT-6) wrote this file under the direction of Evgenii Pavlov,
adapting parts of TbeOp0640 written by Antigravity (Google Gemini 4 Neon) under
the same direction.
-/

@[expose] public noncomputable section

open Set Filter Function Topology TopologicalSpace

namespace TopologyByExample.CodedFans

/-- A symbol has room to record a label and a sequence of points. -/
abbrev Symbol := ℕ → ℕ

/-- The isolated points of the example. -/
abbrev Gamma := ℕ → Symbol

/-- The natural number labeling a point at level d. -/
def label (d : ℕ) (x : Gamma) : ℕ := x d 0

/-- The point recorded in slot i of the d-th symbol. -/
def slot (d i : ℕ) (x : Gamma) : Gamma :=
  fun j k => x d (Nat.pair i (Nat.pair j k) + 1)

/-- The pairwise condition on members of a fan. -/
def Compatible (d : ℕ) (x y : Gamma) : Prop :=
  (label d x = label d y → x = y) ∧
  (label d x < label d y → slot d (label d x) y = x)

/-- A set with injective labels whose members encode all their predecessors. -/
def IsFan (d : ℕ) (A : Set Gamma) : Prop :=
  ∀ x ∈ A, ∀ y ∈ A, Compatible d x y

/-- Fans with arbitrary splitting level. -/
def IsAdequateSet (A : Set Gamma) : Prop := ∃ d, IsFan d A

private lemma isAdequateSet_of_subsingleton {A : Set Gamma} (h : A.Subsingleton) :
    IsAdequateSet A := by
  refine ⟨0, fun x hx y hy => ?_⟩
  obtain rfl := h hx hy
  exact ⟨fun _ => rfl, fun hlt => (lt_irrefl _ hlt).elim⟩

/-- The ideal `ℐ` on `Γ`: subsets covered by finitely many adequate sets. -/
def InIdeal (S : Set Gamma) : Prop :=
  ∃ (q : ℕ) (A : Fin q → Set Gamma), (∀ i, IsAdequateSet (A i)) ∧ S ⊆ ⋃ i, A i

private lemma inIdeal_empty : InIdeal ∅ :=
  ⟨0, Fin.elim0, fun i => i.elim0, empty_subset _⟩

private lemma inIdeal_of_adequate {A : Set Gamma} (hA : IsAdequateSet A) : InIdeal A :=
  ⟨1, fun _ => A, fun _ => hA, fun _ hx => mem_iUnion.mpr ⟨0, hx⟩⟩

private lemma inIdeal_singleton (α : Gamma) : InIdeal {α} :=
  inIdeal_of_adequate (isAdequateSet_of_subsingleton subsingleton_singleton)

lemma inIdeal_mono {S T : Set Gamma} (hsub : S ⊆ T) (hT : InIdeal T) : InIdeal S := by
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

/-! ### 2. The space `X := Option Γ` and its basic properties -/

/-- The coded fan space with one non-isolated point `none`. -/
structure XSpace : Type where
  /-- An isolated sequence or the added point at infinity. -/
  val : Option Gamma

instance : TopologicalSpace XSpace where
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

lemma isOpen_XSpace_iff {U : Set XSpace} :
    IsOpen U ↔ (⟨none⟩ ∈ U → InIdeal {α : Gamma | ⟨some α⟩ ∉ U}) :=
  Iff.rfl

lemma isOpen_singleton_some (α : Gamma) : IsOpen ({⟨some α⟩} : Set XSpace) := by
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

instance : T1Space XSpace where
  t1 x := by
    rcases x with ⟨o⟩
    cases o with
    | none =>
      rw [← isOpen_compl_iff, isOpen_XSpace_iff]
      intro h
      exact False.elim (h rfl)
    | some α =>
      exact isClosed_singleton_some α

instance : CompletelyRegularSpace XSpace where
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

instance : T35Space XSpace := ⟨⟩

/-- In some member of every countable cover one can prescribe the whole next
symbol after a suitable fixed initial segment. -/
private lemma exists_rich_piece (E : ℕ → Set Gamma) (hcov : ⋃ n, E n = univ) :
    ∃ (n : ℕ) (s : List Symbol), ∀ m : Symbol, ∃ α ∈ E n,
      (∀ i (hi : i < s.length), α i = s[i]) ∧ α s.length = m := by
  by_contra hno
  push Not at hno
  choose nxt hnxt using hno
  let pref : ℕ → List Symbol := Nat.rec [] (fun n s => s ++ [nxt n s])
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

private def record (n : ℕ) (g : (i : ℕ) → i < n → Gamma) : Symbol
  | 0 => n
  | k + 1 =>
    if hi : (Nat.unpair k).1 < n then
      g (Nat.unpair k).1 hi (Nat.unpair (Nat.unpair k).2).1 (Nat.unpair (Nat.unpair k).2).2
    else 0

private lemma exists_fan_in_countable_cover (E : ℕ → Set Gamma) (hcov : ⋃ n, E n = univ) :
    ∃ (n d : ℕ) (seq : ℕ → Gamma), (∀ m, seq m ∈ E n) ∧
      (∀ m, label d (seq m) = m) ∧ IsFan d (range seq) := by
  obtain ⟨n, s, hs⟩ := exists_rich_piece E hcov
  let pick (m : ℕ) (g : (i : ℕ) → i < m → Gamma) := (hs (record m g)).choose
  let seq (m : ℕ) : Gamma := Nat.strongRecOn m pick
  have hseq (m : ℕ) : seq m ∈ E n ∧
      seq m s.length = record m (fun i _ => seq i) := by
    have he : seq m = pick m (fun i _ => seq i) := Nat.strongRecOn_eq pick m
    rw [he]
    have H := (hs (record m (fun i _ => seq i))).choose_spec
    exact ⟨H.1, H.2.2⟩
  have hl (m : ℕ) : label s.length (seq m) = m := by
    rw [label, (hseq m).2]
    rfl
  refine ⟨n, s.length, seq, fun m => (hseq m).1, hl, ?_⟩
  rintro _ ⟨i, rfl⟩ _ ⟨j, rfl⟩
  rw [Compatible, hl, hl]
  refine ⟨fun h => congrArg seq h, fun hij => ?_⟩
  funext a b
  simp only [slot, (hseq j).2, record, Nat.unpair_pair, hij, ↓reduceDIte]

/-- Every countable cover has a member carrying an unbounded continuous function. -/
lemma not_isSigmaBounded_XSpace :
    ¬ ∃ B : ℕ → Set XSpace, (⋃ n, B n = univ) ∧
      ∀ n, ∀ f : C(XSpace, ℝ), ∃ M : ℝ, ∀ x ∈ B n, |f x| ≤ M := by
  classical
  rintro ⟨B, hcov, hbd⟩
  let E : ℕ → Set Gamma := fun n => {α : Gamma | (⟨some α⟩ : XSpace) ∈ B n}
  have hEcov : ⋃ n, E n = univ := by
    ext α
    simp only [mem_iUnion, mem_ofPred_eq, mem_univ, iff_true, E]
    have hmem : (⟨some α⟩ : XSpace) ∈ ⋃ n, B n := hcov.symm ▸ mem_univ _
    exact mem_iUnion.mp hmem
  obtain ⟨n, d, seq, hseq_mem, hseq_val, hf⟩ := exists_fan_in_countable_cover E hEcov
  let C : Set Gamma := range seq
  have hC_ideal : InIdeal C := inIdeal_of_adequate ⟨d, hf⟩
  let fFun : XSpace → ℝ := fun x =>
    match x.val with
    | none => 0
    | some α => if α ∈ C then (label d α : ℝ) else 0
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

/-- The coded fan space is not σ-compact. -/
lemma not_sigmaCompactSpace_XSpace : ¬ SigmaCompactSpace XSpace := by
  intro hsc
  apply not_isSigmaBounded_XSpace
  refine ⟨compactCovering XSpace, iUnion_compactCovering XSpace, fun n f => ?_⟩
  have hcomp : IsCompact (f '' compactCovering XSpace n) :=
    (isCompact_compactCovering XSpace n).image f.continuous
  rcases hcomp.isBounded.subset_closedBall (0 : ℝ) with ⟨M, hM⟩
  refine ⟨M, fun x hx => ?_⟩
  have hmem : f x ∈ Metric.closedBall (0 : ℝ) M := hM (mem_image_of_mem f hx)
  simpa only [Metric.mem_closedBall, Real.dist_eq, sub_zero] using hmem

end TopologyByExample.CodedFans
