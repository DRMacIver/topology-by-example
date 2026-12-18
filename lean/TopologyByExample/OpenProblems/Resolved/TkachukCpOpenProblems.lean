/-
Copyright (c) 2026 David R. MacIver, contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov, Lucas Wiman, Deklan Webster, David R. MacIver
-/
module

public import Mathlib.Analysis.Real.Cardinality
import Mathlib.Data.Fintype.Order
import Mathlib.Order.CompleteLatticeIntervals
public import Mathlib.SetTheory.Cardinal.Finsupp
import Mathlib.Topology.Algebra.Monoid
public import Mathlib.Topology.NatEmbedding
public import TopologyByExample.OpenProblems.Resolved.Helpers.GeneralLayer017
public import TopologyByExample.OpenProblems.TkachukCpOpenProblems
public import TopologyByExample.Theorems.Consolidated.GeneralLayer026
public import TopologyByExample.Theorems.CpOmegaOnePlusOne.NotLindelof

/-!
# Consolidated module `TopologyByExample.OpenProblems.Resolved.TkachukCpOpenProblems`

Consolidated from 23 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: CodedFans.lean
section _Consolidated_001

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
open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.TkachukCpOpenProblems

namespace TopologyByExample.OpenProblems.Solutions.CodedFans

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
lemma not_isSigmaBounded_XSpace : ¬ IsSigmaBounded XSpace := by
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

end TopologyByExample.OpenProblems.Solutions.CodedFans

end
end _Consolidated_001

-- Source: CpIntervalPseudocompact/BackForth.lean
section _Consolidated_002

/-!
# A back-and-forth lemma for pseudocomplete spaces

* `isPseudocomplete_of_polishSpace`: every Polish space is
  pseudocomplete in the sense of Oxtoby.
* `exists_eq_of_isPseudocomplete`: let `P` and `Q` be regular
  pseudocomplete spaces with `P` nonempty, and let `φ : P → Y` and `ψ : Q → Y` be continuous maps
  into a metrizable space such that the closure of the image of every nonempty open set has
  nonempty interior, and the range of `ψ` is dense. Then the images of `φ` and `ψ` meet.

The second result is proved by a standard back-and-forth argument of Baire type: one builds,
alternately in `P` and in `Q`, nested sequences of members of the two sequences of `π`-bases
witnessing pseudocompleteness, together with a sequence of open sets of `Y` whose diameters tend
to zero and which both images keep meeting densely. The points of the two intersections then have
the same image. The argument was written out here by the agents; no novelty is claimed. It
replaces the steps of the proof of Theorem 4.3 of A. V. Osipov's arXiv preprint
arXiv:2610.04487v1 that cite V. V. Tkachuk, RACSAM 115 (2021), Theorem 3.3, and results of
Banakh–Hryniv and Banakh–Gabriyelyan; those cited sources were not read.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

noncomputable section

open Set Metric Filter Topology

namespace TopologyByExample.CpIntervalPseudocompact

open OpenProblems.TkachukCpOpenProblems

/-- Every Polish space is pseudocomplete. -/
theorem isPseudocomplete_of_polishSpace {P : Type*} [TopologicalSpace P] [PolishSpace P] :
    IsPseudocomplete P := by
  let _ := TopologicalSpace.upgradeIsCompletelyMetrizable P
  refine ⟨fun n => {U | IsOpen U ∧ U.Nonempty ∧ ∃ x, U ⊆ ball x (1 / ((n : ℝ) + 1))},
    fun n => ⟨fun U hU => ⟨hU.1, hU.2.1⟩, fun V hV hne => ?_⟩, fun U hU hcl => ?_⟩
  · obtain ⟨x, hx⟩ := hne
    obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.1 hV x hx
    have hr : 0 < 1 / ((n : ℝ) + 1) := by positivity
    refine ⟨ball x (min ε (1 / ((n : ℝ) + 1))), ⟨isOpen_ball, ⟨x, mem_ball_self
      (lt_min hε hr)⟩, x, ball_subset_ball (min_le_right _ _)⟩,
      (ball_subset_ball (min_le_left _ _)).trans hball⟩
  · have hanti : Antitone U :=
      antitone_nat_of_succ_le fun n => subset_closure.trans (hcl n)
    choose x hx using fun n => (hU n).2.1
    choose c hc using fun n => (hU n).2.2
    have hdist : ∀ N n, N ≤ n → dist (x n) (x N) < 2 / ((N : ℝ) + 1) := by
      intro N n hNn
      have h1 := hc N (hanti hNn (hx n))
      have h2 := hc N (hx N)
      rw [mem_ball] at h1 h2
      calc dist (x n) (x N) ≤ dist (x n) (c N) + dist (x N) (c N) := dist_triangle_right _ _ _
        _ < 1 / ((N : ℝ) + 1) + 1 / ((N : ℝ) + 1) := add_lt_add h1 h2
        _ = 2 / ((N : ℝ) + 1) := by ring
    have hcauchy : CauchySeq x := by
      refine Metric.cauchySeq_iff'.2 fun ε hε => ?_
      obtain ⟨N, hN⟩ := exists_nat_one_div_lt (half_pos hε)
      refine ⟨N, fun n hn => (hdist N n hn).trans ?_⟩
      have h2 : 2 / ((N : ℝ) + 1) = 2 * (1 / ((N : ℝ) + 1)) := by ring
      linarith
    obtain ⟨a, ha⟩ := cauchySeq_tendsto_of_complete hcauchy
    refine ⟨a, mem_iInter.2 fun n => hcl n (mem_closure_of_tendsto ha ?_)⟩
    exact eventually_atTop.2 ⟨n + 1, fun m hm => hanti hm (hx m)⟩

section BackForth

variable {P Q Y : Type*} [TopologicalSpace P] [TopologicalSpace Q] [TopologicalSpace Y]

/-- A nonempty open set contained in the closure of `s` meets `s`. -/
lemma inter_nonempty_of_subset_closure {O s : Set Y} (hO : IsOpen O) (hne : O.Nonempty)
    (hsub : O ⊆ closure s) : (O ∩ s).Nonempty := by
  obtain ⟨y, hy⟩ := hne
  exact mem_closure_iff.1 (hsub hy) O hO hy

omit [TopologicalSpace P] in
/-- If a nonempty open set `O` lies in the closure of `f '' V`, then `V` meets `f ⁻¹' O`. -/
lemma inter_preimage_nonempty {f : P → Y} {V : Set P} {O : Set Y} (hO : IsOpen O)
    (hne : O.Nonempty) (hsub : O ⊆ closure (f '' V)) : (V ∩ f ⁻¹' O).Nonempty := by
  obtain ⟨y, hyO, v, hv, rfl⟩ := inter_nonempty_of_subset_closure hO hne hsub
  exact ⟨v, hv, hyO⟩

/-- In a regular space, a family of nonempty open sets that is a `π`-base has a member whose
closure lies in any given nonempty open set. -/
lemma exists_mem_closure_subset [RegularSpace P] {B : Set (Set P)}
    (hB : ∀ V : Set P, IsOpen V → V.Nonempty → ∃ U ∈ B, U ⊆ V) {G : Set P} (hG : IsOpen G)
    (hne : G.Nonempty) : ∃ U ∈ B, closure U ⊆ G := by
  obtain ⟨x, hx⟩ := hne
  obtain ⟨t, ht, htc, htG⟩ := exists_mem_nhds_isClosed_subset (hG.mem_nhds hx)
  obtain ⟨U, hUB, hU⟩ := hB (interior t) isOpen_interior ⟨x, mem_interior_iff_mem_nhds.2 ht⟩
  exact ⟨U, hUB, (closure_mono (hU.trans interior_subset)).trans (htc.closure_subset.trans htG)⟩

omit [TopologicalSpace P] in
/-- If `f '' V ⊆ O`, and the interior of the closure of `f '' V` is nonempty,
then that interior meets `O` in a nonempty open set. -/
lemma interior_closure_inter_nonempty {f : P → Y} {V : Set P} {O : Set Y}
    (hVO : f '' V ⊆ O) (hne : (interior (closure (f '' V))).Nonempty) :
    (interior (closure (f '' V)) ∩ O).Nonempty :=
  inter_nonempty_of_subset_closure isOpen_interior hne
    (interior_subset.trans (closure_mono hVO))

/-- The metric version of `exists_eq_of_isPseudocomplete`. -/
theorem exists_eq_of_isPseudocomplete_of_metricSpace {M : Type*} [MetricSpace M]
    [RegularSpace P] [RegularSpace Q] [Nonempty P] (hP : IsPseudocomplete P)
    (hQ : IsPseudocomplete Q) {φ : P → M} {ψ : Q → M} (hφ : Continuous φ) (hψ : Continuous ψ)
    (sdφ : ∀ V : Set P, IsOpen V → V.Nonempty → (interior (closure (φ '' V))).Nonempty)
    (sdψ : ∀ W : Set Q, IsOpen W → W.Nonempty → (interior (closure (ψ '' W))).Nonempty)
    (hψd : Dense (Set.range ψ)) : ∃ p q, φ p = ψ q := by
  obtain ⟨BP, hBP, hBPc⟩ := hP
  obtain ⟨BQ, hBQ, hBQc⟩ := hQ
  -- The invariant at stage `n`.
  let Inv : ℕ → Set P × Set Q × Set M → Prop := fun n t =>
    t.1 ∈ BP n ∧ t.2.1 ∈ BQ n ∧ IsOpen t.2.2 ∧ t.2.2.Nonempty ∧
      t.2.2 ⊆ closure (φ '' t.1) ∧ t.2.2 ⊆ closure (ψ '' t.2.1)
  -- The relation between consecutive stages.
  let Rel : ℕ → Set P × Set Q × Set M → Set P × Set Q × Set M → Prop := fun n t t' =>
    closure t'.1 ⊆ t.1 ∧ closure t'.2.1 ⊆ t.2.1 ∧ φ '' t'.1 ⊆ t.2.2 ∧ ψ '' t'.2.1 ⊆ t.2.2 ∧
      ∃ y, t'.2.2 ⊆ ball y (1 / ((n : ℝ) + 1))
  have init : ∃ t, Inv 0 t := by
    obtain ⟨V, hVB, -⟩ := (hBP 0).2 univ isOpen_univ univ_nonempty
    obtain ⟨hVo, hVne⟩ := (hBP 0).1 V hVB
    set O₁ := interior (closure (φ '' V))
    have hO₁ : (ψ ⁻¹' O₁).Nonempty := by
      obtain ⟨-, ⟨q, rfl⟩, hq⟩ := hψd.exists_mem_open isOpen_interior (sdφ V hVo hVne)
      exact ⟨q, hq⟩
    obtain ⟨W, hWB, hWsub⟩ := (hBQ 0).2 _ (isOpen_interior.preimage hψ) hO₁
    obtain ⟨hWo, hWne⟩ := (hBQ 0).1 W hWB
    have hWO : ψ '' W ⊆ O₁ := image_subset_iff.2 hWsub
    refine ⟨(V, W, interior (closure (ψ '' W)) ∩ O₁), hVB, hWB,
      isOpen_interior.inter isOpen_interior,
      interior_closure_inter_nonempty hWO (sdψ W hWo hWne),
      inter_subset_right.trans interior_subset, inter_subset_left.trans interior_subset⟩
  have step : ∀ n t, Inv n t → ∃ t', Inv (n + 1) t' ∧ Rel n t t' := by
    rintro n ⟨V, W, O⟩ ⟨hVB, hWB, hOo, hOne, hOV, hOW⟩
    obtain ⟨V', hV'B, hV'cl⟩ := exists_mem_closure_subset (hBP (n + 1)).2
      (hVB |> (hBP n).1 V |>.1 |>.inter (hOo.preimage hφ))
      (inter_preimage_nonempty hOo hOne hOV)
    obtain ⟨hV'o, hV'ne⟩ := (hBP (n + 1)).1 V' hV'B
    have hV'O : φ '' V' ⊆ O :=
      image_subset_iff.2 (subset_closure.trans (hV'cl.trans inter_subset_right))
    set O₁ := interior (closure (φ '' V'))
    obtain ⟨y, hy⟩ := interior_closure_inter_nonempty hV'O (sdφ V' hV'o hV'ne)
    have hr : 0 < 1 / ((n : ℝ) + 1) := by positivity
    set O₂ := O₁ ∩ O ∩ ball y (1 / ((n : ℝ) + 1))
    have hO₂o : IsOpen O₂ := (isOpen_interior.inter hOo).inter isOpen_ball
    have hO₂ne : O₂.Nonempty := ⟨y, hy, mem_ball_self hr⟩
    have hO₂O : O₂ ⊆ O := inter_subset_left.trans inter_subset_right
    obtain ⟨W', hW'B, hW'cl⟩ := exists_mem_closure_subset (hBQ (n + 1)).2
      (hWB |> (hBQ n).1 W |>.1 |>.inter (hO₂o.preimage hψ))
      (inter_preimage_nonempty hO₂o hO₂ne (hO₂O.trans hOW))
    obtain ⟨hW'o, hW'ne⟩ := (hBQ (n + 1)).1 W' hW'B
    have hW'O : ψ '' W' ⊆ O₂ :=
      image_subset_iff.2 (subset_closure.trans (hW'cl.trans inter_subset_right))
    refine ⟨(V', W', interior (closure (ψ '' W')) ∩ O₂), ⟨hV'B, hW'B,
      isOpen_interior.inter hO₂o,
      interior_closure_inter_nonempty hW'O (sdψ W' hW'o hW'ne),
      inter_subset_right.trans (inter_subset_left.trans (inter_subset_left.trans
        interior_subset)),
      inter_subset_left.trans interior_subset⟩,
      hV'cl.trans inter_subset_left, hW'cl.trans inter_subset_left, hV'O,
      hW'O.trans hO₂O, y, inter_subset_right.trans inter_subset_right⟩
  -- Build the sequence of stages.
  let next : ∀ n, {t // Inv n t} → {t // Inv (n + 1) t} := fun n s =>
    ⟨Classical.choose (step n s.val s.property),
      (Classical.choose_spec (step n s.val s.property)).1⟩
  let seq : ∀ n, {t // Inv n t} := fun n =>
    Nat.rec ⟨Classical.choose init, Classical.choose_spec init⟩ next n
  have hrel : ∀ n, Rel n (seq n).val (seq (n + 1)).val := fun n =>
    (Classical.choose_spec (step n (seq n).val (seq n).property)).2
  obtain ⟨p, hp⟩ := hBPc (fun n => (seq n).val.1) (fun n => (seq n).property.1)
    fun n => (hrel n).1
  obtain ⟨q, hq⟩ := hBQc (fun n => (seq n).val.2.1) (fun n => (seq n).property.2.1)
    fun n => (hrel n).2.1
  rw [mem_iInter] at hp hq
  refine ⟨p, q, eq_of_forall_dist_le fun ε hε => ?_⟩
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt (half_pos hε)
  obtain ⟨y, hy⟩ := (hrel n).2.2.2.2
  have h1 : φ p ∈ ball y (1 / ((n : ℝ) + 1)) :=
    hy ((hrel (n + 1)).2.2.1 (mem_image_of_mem φ (hp (n + 2))))
  have h2 : ψ q ∈ ball y (1 / ((n : ℝ) + 1)) :=
    hy ((hrel (n + 1)).2.2.2.1 (mem_image_of_mem ψ (hq (n + 2))))
  rw [mem_ball] at h1 h2
  linarith [dist_triangle_right (φ p) (ψ q) y]

/-- Let `P` and `Q` be regular pseudocomplete spaces, `P` nonempty, and let `φ : P → Y` and
`ψ : Q → Y` be continuous maps into a metrizable space such that the closure of the image of each
nonempty open set has nonempty interior. If the range of `ψ` is dense, then some point of `P` and
some point of `Q` have the same image. -/
theorem exists_eq_of_isPseudocomplete [RegularSpace P] [RegularSpace Q]
    [TopologicalSpace.MetrizableSpace Y] [Nonempty P] (hP : IsPseudocomplete P)
    (hQ : IsPseudocomplete Q) {φ : P → Y} {ψ : Q → Y} (hφ : Continuous φ) (hψ : Continuous ψ)
    (sdφ : ∀ V : Set P, IsOpen V → V.Nonempty → (interior (closure (φ '' V))).Nonempty)
    (sdψ : ∀ W : Set Q, IsOpen W → W.Nonempty → (interior (closure (ψ '' W))).Nonempty)
    (hψd : Dense (Set.range ψ)) : ∃ p q, φ p = ψ q := by
  let _ := TopologicalSpace.metrizableSpaceMetric Y
  exact exists_eq_of_isPseudocomplete_of_metricSpace hP hQ hφ hψ sdφ sdψ hψd

end BackForth

end TopologyByExample.CpIntervalPseudocompact

end
end
end _Consolidated_002

-- Source: SigmaTightness/Support.lean
section _Consolidated_003

/-!
# Countable coordinate dependence on the Σ-product

Every continuous real-valued function on the countable-support subspace of the Cantor cube of
weight ω₁ depends on some countable initial segment. If this fails at a fixed positive error,
choose pairs whose values stay separated and whose coordinates agree on the supports of all
earlier pairs. The pairs lie in a single compact face. At a cluster point of the sequence
the two components agree on every coordinate, contradicting separation of the values.

This file was written by Codex (OpenAI’s GPT-6) under the direction of Evgenii Pavlov.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Solutions.SigmaTightness

/-- Coordinate set of the cube, the countable ordinals. -/
abbrev I := OmegaOne
/-- The ambient Cantor cube. -/
abbrev Cube := I → Bool
/-- The subspace of points taking the value true only countably often. -/
abbrev X := {z : Cube // {i | z i = true}.Countable}

/-- The countable-support cube truncated to an initial segment. -/
def truncate (b : I) (p : Cube) : X :=
  ⟨fun i ↦ if i ≤ b then p i else false, (OmegaOne.countable_Iic b).mono (by
    intro i hi
    by_contra h
    simp [show ¬i ≤ b from h] at hi)⟩

/-- Truncation preserves coordinates up to the specified bound. -/
@[simp] theorem truncate_of_le {b i : I} (p : Cube) (hi : i ≤ b) :
    (truncate b p).val i = p i := by simp only [truncate, Bool.ite_false_right, hi, decide_true,
        Bool.true_and]

/-- The countable cube on an initial segment as a face of the full Σ-product. -/
def face (b : I) (p : Iic b → Bool) : X :=
  ⟨fun i ↦ if hi : i ≤ b then p ⟨i, hi⟩ else false, (OmegaOne.countable_Iic b).mono (by
    intro i hi
    by_contra h
    simp [show ¬i ≤ b from h] at hi)⟩

/-- Extending each face point by zero is continuous. -/
theorem continuous_face (b : I) : Continuous (face b) := by
  apply Continuous.subtype_mk
  apply continuous_pi
  intro i
  by_cases hi : i ≤ b
  · simpa only [hi, ↓reduceDIte] using (continuous_apply (⟨i, hi⟩ : Iic b) (A := fun _ ↦ Bool))
  · simp only [hi, ↓reduceDIte]
    exact continuous_const

/-- Some initial segment contains every nonzero coordinate. -/
theorem mem_face (x : X) : ∃ b : I, ∀ i, b < i → x.val i = false := by
  obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable x.property
  exact ⟨b, fun i hi ↦ Bool.eq_false_iff.mpr (fun h ↦ hi.not_ge (hb h))⟩


private theorem control (f : CpSpace X) {ε : ℝ} (hε : 0 < ε) :
    ∃ b : I, ∀ x y : X, EqOn x.val y.val (Iic b) → dist (f.val x) (f.val y) < ε := by
  classical
  by_contra! bad
  choose u v huv hdist using bad
  choose bu hu using fun b ↦ mem_face (u b)
  choose bv hv using fun b ↦ mem_face (v b)
  let b : ℕ → I := Nat.rec ⊥ (fun _ t ↦ max t (max (bu t) (bv t)))
  have mono : Monotone b := monotone_nat_of_le_succ (fun _ ↦ le_max_left _ _)
  obtain ⟨B, hB⟩ := OmegaOne.bddAbove_of_countable (countable_range b)
  let Z := Iic B → Bool
  let seq (n : ℕ) : Z × Z :=
    (fun i ↦ (u (b n)).val i.val, fun i ↦ (v (b n)).val i.val)
  obtain ⟨z, hz⟩ : ∃ z, MapClusterPt z atTop seq := exists_clusterPt_of_compactSpace _
  have eu (n : ℕ) : face B (seq n).1 = u (b n) := by
    apply Subtype.ext
    funext i
    by_cases hi : i ≤ B
    · simp only [face, dite_eq_ite, Bool.ite_false_right, hi, decide_true, Bool.true_and, seq]
    · have hlt : bu (b n) ≤ b (n + 1) := (le_max_left _ _).trans (le_max_right _ _)
      simp [face, hi, hu _ i (lt_of_le_of_lt (hlt.trans (hB ⟨n + 1, rfl⟩)) (lt_of_not_ge hi))]
  have ev (n : ℕ) : face B (seq n).2 = v (b n) := by
    apply Subtype.ext
    funext i
    by_cases hi : i ≤ B
    · simp only [face, dite_eq_ite, Bool.ite_false_right, hi, decide_true, Bool.true_and, seq]
    · have hlt : bv (b n) ≤ b (n + 1) := (le_max_right _ _).trans (le_max_right _ _)
      simp [face, hi, hv _ i (lt_of_le_of_lt (hlt.trans (hB ⟨n + 1, rfl⟩)) (lt_of_not_ge hi))]
  have eq : z.1 = z.2 := by
    funext i
    have cl : IsClosed {w : Z × Z | w.1 i = w.2 i} :=
      isClosed_eq ((continuous_apply i).comp continuous_fst)
        ((continuous_apply i).comp continuous_snd)
    refine cl.mem_of_mapClusterPt hz ?_
    rcases Classical.em (∃ m : ℕ, (i : Iic B).val ≤ b m) with h | h
    · obtain ⟨m, hm⟩ := h
      filter_upwards [eventually_ge_atTop m] with n hn
      exact huv _ (hm.trans (mono hn))
    · push Not at h
      apply Eventually.of_forall
      intro n
      have hlu : bu (b n) ≤ b (n + 1) := (le_max_left _ _).trans (le_max_right _ _)
      have hlv : bv (b n) ≤ b (n + 1) := (le_max_right _ _).trans (le_max_right _ _)
      exact (hu _ _ (hlu.trans_lt (h (n+1)))).trans (hv _ _ (hlv.trans_lt (h (n+1)))).symm
  have cl : IsClosed {w : Z × Z | ε ≤ dist (f.val (face B w.1)) (f.val (face B w.2))} :=
    isClosed_le continuous_const (((f.property.comp (continuous_face B)).comp continuous_fst).dist
      ((f.property.comp (continuous_face B)).comp continuous_snd))
  have h := cl.mem_of_mapClusterPt hz (Eventually.of_forall (fun n ↦ by
    change ε ≤ dist (f.val (face B (seq n).1)) (f.val (face B (seq n).2))
    rw [eu, ev]
    exact hdist _))
  change ε ≤ dist (f.val (face B z.1)) (f.val (face B z.2)) at h
  simp only [eq, dist_self, hε.not_ge] at h

/-- Every continuous real-valued function on the Σ-product is determined by countably
many coordinates. -/
theorem exists_support (f : CpSpace X) :
    ∃ S : Set I, S.Countable ∧ ∀ x y : X, EqOn x.val y.val S → f.val x = f.val y := by
  choose b hb using fun n : ℕ ↦ control f (show (0 : ℝ) < 1 / (n + 1) by positivity)
  refine ⟨⋃ n, Iic (b n), countable_iUnion (fun n ↦ OmegaOne.countable_Iic (b n)), ?_⟩
  intro x y h
  apply eq_of_forall_dist_le
  intro ε hε
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt hε
  exact (hb n x y (h.mono (subset_iUnion (fun k ↦ Iic (b k)) n))).le.trans hn.le

end TopologyByExample.OpenProblems.Solutions.SigmaTightness

end
end _Consolidated_003

-- Source: TbeOp0306/Structure.lean
section _Consolidated_004

/-!
# Pointwise function spaces in analytic spaces

A separable metrizable parameter space for the pointwise function space produces
a countable separating family on the domain and a countable network there.
Separation in the ambient space supplies a continuous test for each evaluation.
Only its behavior on large values and close to zero is prescribed.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.AnalyticHost

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]

/-- Continuous real-valued separators on a completely regular space. -/
public theorem separator [CompletelyRegularSpace X] (x : X) {K : Set X}
    (hk : IsClosed K) (hx : x ∉ K) :
    ∃ f : X → ℝ, Continuous f ∧ f x = 1 ∧ ∀ y ∈ K, f y = 0 := by
  obtain ⟨g, hg, h₀, h₁⟩ := CompletelyRegularSpace.completely_regular x K hk hx
  refine ⟨fun y ↦ 1 - (g y : ℝ), continuous_const.sub
    (continuous_subtypeVal.comp hg), by simp only [h₀, Icc.coe_zero, sub_zero], fun y hy ↦ ?_⟩
  simp only [h₁ hy, Pi.one_apply, Icc.coe_one, sub_self]

/-- Pointwise evaluation is continuous at each fixed argument. -/
public theorem continuous_eval (x : X) : Continuous (fun f : CpSpace X ↦ f.val x) :=
  (continuous_apply x).comp continuous_subtypeVal

/-- The restrictions of the parameter map to codes for the embedded subspace. -/
public theorem parameter {q : (ℕ → ℕ) → Y} (hq : Continuous q) (hs : Surjective q)
    {e : CpSpace X → Y} (he : IsEmbedding e) :
    ∃ (S : Set (ℕ → ℕ)) (r : S → CpSpace X), Continuous r ∧ Surjective r := by
  let S := q ⁻¹' range e
  let f : S → range e := fun a ↦ ⟨q a, a.property⟩
  have hf : Continuous f := (hq.comp continuous_subtypeVal).subtype_mk _
  have hsf : Surjective f := by
    rintro ⟨y, hy⟩
    obtain ⟨a, rfl⟩ := hs y
    exact ⟨⟨a, hy⟩, rfl⟩
  let g := he.toHomeomorph.symm
  exact ⟨S, g ∘ f, g.continuous.comp hf, g.surjective.comp hsf⟩

variable [T35Space X]

/-- A countable family of functions separating a point from any finite set. -/
@[expose] public def Separates (v : ℕ → X → ℝ) : Prop :=
  ∀ x : X, ∀ F : Finset X, ∃ j, 1 ≤ v j x ∧ ∀ y ∈ F, y ≠ x → v j y = 0

/-- Obtain cutoffs by using a dense sequence and clipping small values to zero. -/
public theorem cutoffs {S : Type} [TopologicalSpace S] [SecondCountableTopology S]
    {r : S → CpSpace X} (hr : Continuous r) (hs : Surjective r) :
    ∃ v : ℕ → X → ℝ, (∀ j, Continuous (v j)) ∧ Separates v := by
  classical
  have : Nonempty S := ⟨(hs ⟨fun _ ↦ 0, continuous_const⟩).choose⟩
  let d := r ∘ denseSeq S
  have hd : DenseRange d := hs.denseRange.comp (denseRange_denseSeq _) hr
  refine ⟨fun j y ↦ max (4 * (d j).val y - 2) 0, fun j ↦
    ((continuous_const.mul (d j).property).sub continuous_const).max continuous_const, ?_⟩
  intro x F
  obtain ⟨g, hg, h₁, h₀⟩ := separator x (F.erase x).finite_toSet.isClosed (by simp)
  have ho : IsOpen ({f : CpSpace X | 3 / 4 < f.val x} ∩
      ⋂ y ∈ F.erase x, {f : CpSpace X | f.val y < 1 / 2}) :=
    (isOpen_lt continuous_const (continuous_eval x)).inter
      (isOpen_biInter_finset fun y _ ↦ isOpen_lt (continuous_eval y) continuous_const)
  obtain ⟨j, hj, hj'⟩ := hd.exists_mem_open ho
    ⟨⟨g, hg⟩, show (3 : ℝ) / 4 < g x by rw [h₁]; norm_num,
      mem_iInter₂.mpr fun y hy ↦ show g y < 1 / 2 by rw [h₀ y hy]; norm_num⟩
  refine ⟨j, le_max_of_le_left ?_, fun y hy hne ↦ max_eq_right ?_⟩
  · change (3 : ℝ) / 4 < (d j).val x at hj
    linarith
  · have hh : (d j).val y < 1 / 2 := mem_iInter₂.mp hj' y (Finset.mem_erase.mpr ⟨hne, hy⟩)
    linarith

/-- A countable network on the domain suffices to extract a countable subcover
of any subset. Here network members test positivity on a whole parameter neighborhood. -/
public theorem all_lindelof {S : Type} [TopologicalSpace S] [SecondCountableTopology S]
    {r : S → CpSpace X} (hr : Continuous r) (hs : Surjective r) (s : Set X) :
    IsLindelof s := by
  classical
  let N := fun B : Set S ↦ {x : X | ∀ z ∈ B, 0 < (r z).val x}
  have hn (x : X) (U : Set X) (ho : IsOpen U) (hx : x ∈ U) :
      ∃ B ∈ countableBasis S, x ∈ N B ∧ N B ⊆ U := by
    obtain ⟨g, hg, h₁, h₀⟩ := separator x ho.isClosed_compl (fun h ↦ h hx)
    obtain ⟨z, hz⟩ := hs ⟨g, hg⟩
    have hopen : IsOpen {t | 0 < (r t).val x} :=
      isOpen_lt continuous_const ((continuous_eval x).comp hr)
    have hmem : 0 < (r z).val x := by rw [hz]; exact zero_lt_one.trans_eq h₁.symm
    obtain ⟨B, hb, hzb, hsub⟩ :=
      (isBasis_countableBasis S).exists_subset_of_mem_open hmem hopen
    refine ⟨B, hb, fun t ht ↦ hsub ht, fun y hy ↦ ?_⟩
    by_contra h
    have hp := hy z hzb
    rw [hz] at hp
    exact (h₀ y h).not_gt hp
  refine isLindelof_iff_countable_subcover.mpr fun {ι} U ho hc ↦ ?_
  let T := {B ∈ countableBasis S | ∃ i, N B ⊆ U i}
  have ht : T.Countable := (countable_countableBasis S).mono fun _ h ↦ h.1
  let := ht.to_subtype
  choose i hi using fun B : T ↦ B.property.2
  refine ⟨range i, countable_range i, fun x hx ↦ ?_⟩
  obtain ⟨j, hj⟩ := mem_iUnion.mp (hc hx)
  obtain ⟨B, hb, hxb, hsub⟩ := hn x _ (ho j) hj
  let t : T := ⟨B, hb, j, hsub⟩
  exact mem_iUnion₂.mpr ⟨i t, mem_range_self _, hi t hxb⟩

omit [T35Space X] in
/-- A test on the host separates large evaluations from the origin. The finite
set comes from continuity of the test restricted to the embedded space. -/
public theorem evaluation_test [T35Space Y] {e : CpSpace X → Y} (he : IsEmbedding e) (x : X) :
    ∃ (u : Y → ℝ) (F : Finset X), Continuous u ∧
      (∀ f : CpSpace X, 1 ≤ f.val x → u (e f) = 0) ∧
      ∀ f : CpSpace X, (∀ y ∈ F, f.val y = 0) → 3 / 4 < u (e f) := by
  let z : CpSpace X := ⟨fun _ ↦ 0, continuous_const⟩
  obtain ⟨O, ho, hO⟩ := he.isInducing.isOpen_iff.mp
    (isOpen_lt (continuous_eval x) (continuous_const (y := (1 : ℝ))))
  have hz : e z ∈ O := by
    change z ∈ e ⁻¹' O
    rw [hO]
    exact zero_lt_one
  obtain ⟨u, hu, h₁, h₀⟩ := separator (e z) ho.isClosed_compl (fun h ↦ h hz)
  have hv : IsOpen {f : CpSpace X | 3 / 4 < u (e f)} :=
    isOpen_lt continuous_const (hu.comp he.continuous)
  have hmem : z ∈ {f : CpSpace X | 3 / 4 < u (e f)} := by
    simp only [mem_ofPred_eq, h₁]
    norm_num
  obtain ⟨V, hV, hr⟩ := isOpen_induced_iff.mp hv
  obtain ⟨F, W, hw, hs⟩ := isOpen_pi_iff.mp hV z.val ((Set.ext_iff.mp hr z).mpr hmem)
  refine ⟨u, F, hu, fun f hf ↦ h₀ _ ?_, fun f hf ↦ ?_⟩
  · intro h
    have : f ∈ e ⁻¹' O := h
    rw [hO] at this
    exact hf.not_gt this
  · change f ∈ {f : CpSpace X | 3 / 4 < u (e f)}
    rw [← hr]
    refine hs (mem_pi.mpr fun y hy ↦ ?_)
    rw [hf y hy]
    exact (hw y hy).2

end TopologyByExample.OpenProblems.AnalyticHost

end _Consolidated_004

-- Source: TbeOp0640.lean
section _Consolidated_005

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
      ext u; simp only [PSlice, ne_eq, mem_ofPred_eq, mem_iInter]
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
        ext w; simp only [mem_ofPred_eq, mem_iInter]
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
        have : {w : WSpace | True} = univ := by ext; simp only [ofPred_true, mem_univ]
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

end
end _Consolidated_005

-- Source: TbeOp0838/OpenSupport.lean
section _Consolidated_006

/-!
# Countably many coordinates detecting open sets up to closure

At each step project the open set onto the coordinates retained so far. Pick a
countable dense subset of that projection, lift its members, and adjoin finite
supports for open boxes about the lifts. The union of the resulting coordinate
sets detects membership up to closure.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Topology TopologicalSpace Filter Function
open scoped unitInterval
namespace TopologyByExample.OpenProblems.Solutions.TbeOp0838

variable {J A : Type} [TopologicalSpace A] [SecondCountableTopology A]

/-- Enlarge a countable set of coordinates, keeping enough boxes in the open set
to meet every finitely specified open condition on the old coordinates that it meets. -/
private theorem enlarge_open {O : Set (J → A)} (ho : IsOpen O)
    (D : Set J) (hd : D.Countable) :
    ∃ B : Set J, B.Countable ∧ D ⊆ B ∧
      ∀ (y : J → A), y ∈ O → ∀ (F : Finset J) (u : J → Set A),
        (∀ j ∈ F, j ∈ D → IsOpen (u j) ∧ y j ∈ u j) →
        ∃ z : J → A, (∀ j ∈ F, j ∈ D → z j ∈ u j) ∧
          ∀ v, EqOn v z B → v ∈ O := by
  classical
  have := hd.to_subtype
  let π : (J → A) → D → A := fun z j ↦ z j
  obtain ⟨E, he, hE, he'⟩ := exists_countable_dense_subset (π '' O)
  have := he.to_subtype
  choose z hz hπ using fun e : E ↦ hE e.property
  choose G V hV hG using fun e : E ↦ isOpen_pi_iff.mp ho _ (hz e)
  refine ⟨D ∪ ⋃ e : E, (G e : Set J),
    hd.union (countable_iUnion fun e ↦ (G e).finite_toSet.countable),
    subset_union_left, ?_⟩
  intro y hy F u hu
  let H : Set D := {j | j.val ∈ F}
  have hh : H.Finite := F.finite_toSet.preimage Subtype.val_injective.injOn
  have hopen : IsOpen (H.pi fun j ↦ u j.val) :=
    isOpen_set_pi hh fun j hj ↦ (hu j hj j.property).1
  have hy' : π y ∈ H.pi (fun j ↦ u j.val) :=
    fun j hj ↦ (hu j hj j.property).2
  obtain ⟨f, hf, hfe⟩ := mem_closure_iff.mp
    (he' (mem_image_of_mem π hy)) _ hopen hy'
  let e : E := ⟨f, hfe⟩
  refine ⟨z e, ?_, fun v hv ↦ hG e ?_⟩
  · intro j hj hD
    have h : π (z e) ∈ H.pi (fun j ↦ u j.val) := (hπ e).symm ▸ hf
    exact h ⟨j, hD⟩ hj
  · intro j hj
    rw [hv (Or.inr (mem_iUnion.mpr ⟨e, hj⟩))]
    exact (hV e j hj).2

/-- Agreement with a point of an open set on a suitable countable set of
coordinates puts the other point in the closure. -/
theorem support_open {O : Set (J → A)} (ho : IsOpen O) :
    ∃ D : Set J, D.Countable ∧ ∀ y ∈ O, ∀ z, EqOn z y D → z ∈ closure O := by
  classical
  let C := {D : Set J // D.Countable}
  choose B hc he hb using fun s : C ↦ enlarge_open ho s s.property
  let s : ℕ → C := Nat.rec ⟨∅, countable_empty⟩ fun _ a ↦ ⟨B a, hc a⟩
  let F : ℕ → Set J := fun n ↦ (s n).val
  have hmono : Monotone F := monotone_nat_of_le_succ fun n ↦ he (s n)
  let D := ⋃ n, F n
  refine ⟨D, countable_iUnion fun n ↦ (s n).property, ?_⟩
  intro y hy z hzy
  rw [mem_closure_iff]
  intro W hw hz
  obtain ⟨G, u, hu, hG⟩ := isOpen_pi_iff.mp hw z hz
  obtain ⟨n, hn⟩ := hmono.directed_le.exists_mem_subset_of_finset_subset_biUnion
    (s := G.filter (· ∈ D)) (fun j hj ↦ (Finset.mem_filter.mp hj).2)
  obtain ⟨v, hv, hv'⟩ := hb (s n) y hy G u (by
    intro j hj hd
    have hd' : j ∈ D := mem_iUnion.mpr ⟨n, hd⟩
    rw [← hzy hd']
    exact hu j hj)
  refine ⟨D.piecewise v z, hG ?_, hv' _ ?_⟩
  · intro j hj
    by_cases hd : j ∈ D
    · rw [piecewise_eq_of_mem _ _ _ hd]
      exact hv j hj (hn (Finset.mem_filter.mpr ⟨hj, hd⟩))
    rw [piecewise_eq_of_notMem _ _ _ hd]
    exact (hu j hj).2
  · intro j hj
    have h : j ∈ D := mem_iUnion.mpr ⟨n + 1, hj⟩
    exact piecewise_eq_of_mem _ _ _ h

end TopologyByExample.OpenProblems.Solutions.TbeOp0838

end
end _Consolidated_006

-- Source: TbeOp1450.lean
section _Consolidated_007

/-!
# TBE-OP-1450: the double arrow does not embed in `C_p(Y)` for Lindelöf `Y`

Sakai (1992). We refute `CountablyTightEmbedsInCpOfLindelof` with the double arrow space.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1450

open TopologyByExample TopologyByExample.OpenProblems.TkachukCpOpenProblems

section General

variable {D : Type} [CompleteLinearOrder D] [TopologicalSpace D] [OrderTopology D]

/-- In a complete linear order, a continuous `g` which maps `[c, d]` into `A0 ∪ A1`, with `g c ∈ A0`
and `g d ∈ A1`, has a jump `a ⋖ b` in `[c, d]` with `g a ∈ A0`, `g b ∈ A1`. -/
theorem exists_jump (g : D → ℝ) (hg : Continuous g) {A0 A1 : Set ℝ} (h0 : IsClosed A0)
    (h1 : IsClosed A1) (hdisj : Disjoint A0 A1) {c d : D} (hcd : c ≤ d)
    (hall : ∀ p ∈ Icc c d, g p ∈ A0 ∪ A1) (hc : g c ∈ A0) (hd : g d ∈ A1) :
    ∃ a b, a ⋖ b ∧ c ≤ a ∧ b ≤ d ∧ g a ∈ A0 ∧ g b ∈ A1 := by
  set K := Icc c d ∩ g ⁻¹' A1 with hK
  have hKc : IsClosed K := isClosed_Icc.inter (h1.preimage hg)
  have hKne : K.Nonempty := ⟨d, ⟨hcd, le_rfl⟩, hd⟩
  set b := sInf K
  have hbK : b ∈ K := hKc.sInf_mem hKne
  have hcb : c < b := by
    refine lt_of_le_of_ne hbK.1.1 ?_
    intro h
    have : g b ∈ A0 := h ▸ hc
    exact hdisj.ne_of_mem this hbK.2 rfl
  set L := Icc c b ∩ g ⁻¹' A0
  have hLc : IsClosed L := isClosed_Icc.inter (h0.preimage hg)
  have hLne : L.Nonempty := ⟨c, ⟨le_rfl, hcb.le⟩, hc⟩
  set a := sSup L
  have haL : a ∈ L := hLc.sSup_mem hLne
  have hab : a < b := by
    refine lt_of_le_of_ne haL.1.2 ?_
    intro h
    exact hdisj.ne_of_mem haL.2 (h ▸ hbK.2) rfl
  refine ⟨a, b, ⟨hab, fun z haz hzb ↦ ?_⟩, haL.1.1, hbK.1.2, haL.2, hbK.2⟩
  have hzcd : z ∈ Icc c d := ⟨haL.1.1.trans haz.le, hzb.le.trans hbK.1.2⟩
  have hzK : z ∉ K := fun hz ↦ (csInf_le (OrderBot.bddBelow K) hz).not_gt hzb
  have hz0 : g z ∈ A0 := by
    rcases hall z hzcd with h | h
    · exact h
    · exact absurd ⟨hzcd, h⟩ hzK
  have : z ≤ a := le_sSup ⟨⟨hzcd.1, hzb.le⟩, hz0⟩
  exact this.not_gt haz

omit [TopologicalSpace D] [OrderTopology D] in
/-- The jump is determined. -/
theorem jump_unique (F : D → ℝ) {A0 A1 : Set ℝ} {c d a b a' b' : D} (hab : a ⋖ b)
    (hab' : a' ⋖ b') (hca : c ≤ a) (hbd : b ≤ d)
    (hF0 : ∀ p ∈ Icc c a', F p ∈ A0) (hF1 : ∀ p ∈ Icc b' d, F p ∈ A1)
    (ha : F a ∉ A1) (hb : F b ∉ A0) : a = a' := by
  have ha'b : a' < b := by
    by_contra h
    exact hb (hF0 b ⟨hca.trans hab.1.le, not_lt.1 h⟩)
  have ha'a : a' ≤ a := hab.le_of_lt ha'b
  rcases ha'a.lt_or_eq with h | h
  · have : b' ≤ a := hab'.ge_of_gt h
    exact absurd (hF1 a ⟨this, hab.1.le.trans hbd⟩) ha
  · exact h.symm

end General

/-- First countable spaces are countably tight. -/
theorem countablyTight_of_firstCountable {X : Type} [TopologicalSpace X]
    [FirstCountableTopology X] : CountablyTightSpace X :=
  ⟨fun A x hx ↦ by
    obtain ⟨u, hu, hlim⟩ := mem_closure_iff_seq_limit.1 hx
    exact ⟨range u, range_subset_iff.2 hu, countable_range u,
      mem_closure_of_tendsto hlim (Eventually.of_forall fun n ↦ mem_range_self n)⟩⟩

namespace DA

open DoubleArrow

theorem exists_between_lower {x : unitInterval} (hx : 0 < x) {l : DoubleArrow}
    (hl : l < lower x hx) : ∃ z, l < z ∧ z < lower x hx := by
  induction l using DoubleArrow.induction with
  | lower y hy =>
    obtain ⟨w, hyw, hwx⟩ := exists_between (lower_lt_lower.1 hl)
    exact ⟨lower w (hy.trans hyw), lower_lt_lower.2 hyw, lower_lt_lower.2 hwx⟩
  | upper y hy =>
    obtain ⟨w, hyw, hwx⟩ := exists_between (upper_lt_lower.1 hl)
    exact ⟨lower w (unitInterval.nonneg'.trans_lt hyw), upper_lt_lower.2 hyw,
      lower_lt_lower.2 hwx⟩

theorem exists_between_upper {x : unitInterval} (hx : x < 1) {u : DoubleArrow}
    (hu : upper x hx < u) : ∃ z, upper x hx < z ∧ z < u := by
  induction u using DoubleArrow.induction with
  | lower y hy =>
    obtain ⟨w, hxw, hwy⟩ := exists_between (upper_lt_lower.1 hu)
    exact ⟨upper w (hwy.trans_le unitInterval.le_one'), upper_lt_upper.2 hxw,
      upper_lt_lower.2 hwy⟩
  | upper y hy =>
    obtain ⟨w, hxw, hwy⟩ := exists_between (upper_lt_upper.1 hu)
    exact ⟨upper w (hwy.trans hy), upper_lt_upper.2 hxw, upper_lt_upper.2 hwy⟩

/-- The set of `x ∈ (0, 1)` is uncountable. -/
theorem not_countable_Ioo : ¬ {x : unitInterval | 0 < x ∧ x < 1}.Countable := by
  intro h
  have hu : (univ : Set unitInterval).Countable := by
    refine ((h.union ((countable_singleton (1 : unitInterval)).insert 0))).mono fun x _ ↦ ?_
    rcases (unitInterval.nonneg' (t := x)).lt_or_eq with h0 | rfl
    · rcases (unitInterval.le_one' (t := x)).lt_or_eq with h1 | rfl
      · exact .inl ⟨h0, h1⟩
      · exact .inr (.inr rfl)
    · exact .inr (.inl rfl)
  have := countable_proj_preimage hu
  rw [preimage_univ, countable_univ_iff] at this
  exact DoubleArrow.not_countable this

end DA

/-- Countable family of pairs of closed rays. -/
def Pairs : Set (Set ℝ × Set ℝ) :=
  range (fun rs : ℚ × ℚ ↦ (Iic (rs.1 : ℝ), Ici (rs.2 : ℝ))) ∪
    range (fun rs : ℚ × ℚ ↦ (Ici (rs.2 : ℝ), Iic (rs.1 : ℝ)))

theorem countable_pairs : Pairs.Countable :=
  (countable_range _).union (countable_range _)

theorem exists_pair_lt {u v : ℝ} (h : u < v) : ∃ r s : ℚ, (r : ℝ) < s ∧ u < r ∧ (s : ℝ) < v := by
  obtain ⟨r, hur, hr⟩ := exists_rat_btwn (show u < (u + v) / 2 by linarith)
  obtain ⟨s, hs, hsv⟩ := exists_rat_btwn (show (u + v) / 2 < v by linarith)
  exact ⟨r, s, hr.trans hs, hur, hsv⟩

theorem exists_pair {u v : ℝ} (h : u ≠ v) : ∃ P ∈ Pairs, IsClosed P.1 ∧ IsClosed P.2 ∧
    Disjoint P.1 P.2 ∧ ∃ V0 V1 : Set ℝ, IsOpen V0 ∧ IsOpen V1 ∧ V0 ⊆ P.1 ∧ V1 ⊆ P.2 ∧
      u ∈ V0 ∧ v ∈ V1 := by
  rcases h.lt_or_gt with h | h
  · obtain ⟨r, s, hrs, hur, hsv⟩ := exists_pair_lt h
    refine ⟨(Iic (r : ℝ), Ici (s : ℝ)), .inl ⟨(r, s), rfl⟩, isClosed_Iic, isClosed_Ici,
      Iic_disjoint_Ici.2 (not_le.2 hrs), Iio (r : ℝ), Ioi (s : ℝ), isOpen_Iio, isOpen_Ioi,
      Iio_subset_Iic_self, Ioi_subset_Ici_self, hur, hsv⟩
  · obtain ⟨r, s, hrs, hvr, hsu⟩ := exists_pair_lt h
    refine ⟨(Ici (s : ℝ), Iic (r : ℝ)), .inr ⟨(r, s), rfl⟩, isClosed_Ici, isClosed_Iic,
      (Iic_disjoint_Ici.2 (not_le.2 hrs)).symm, Ioi (s : ℝ), Iio (r : ℝ), isOpen_Ioi, isOpen_Iio,
      Ioi_subset_Ici_self, Iio_subset_Iic_self, hsu, hvr⟩

section Main

open DoubleArrow

variable {Y : Type} [TopologicalSpace Y]

/-- `y` witnesses the code `κ = (A0, A1, c, d)` at the jump over `x`. -/
def Good (φ : Y → DoubleArrow → ℝ) (κ : Set ℝ × Set ℝ × DoubleArrow × DoubleArrow)
    (x : unitInterval) (y : Y) : Prop :=
  ∃ (h0 : 0 < x) (h1 : x < 1), κ.2.2.1 ≤ lower x h0 ∧ upper x h1 ≤ κ.2.2.2 ∧
    (∀ p ∈ Icc κ.2.2.1 (lower x h0), φ y p ∈ κ.1) ∧
    (∀ p ∈ Icc (upper x h1) κ.2.2.2, φ y p ∈ κ.2.1)

/-- The admissible codes. -/
def Codes (Q : Set DoubleArrow) : Set (Set ℝ × Set ℝ × DoubleArrow × DoubleArrow) :=
  {κ | (κ.1, κ.2.1) ∈ Pairs ∧ IsClosed κ.1 ∧ IsClosed κ.2.1 ∧ Disjoint κ.1 κ.2.1 ∧
    κ.2.2.1 ∈ Q ∧ κ.2.2.2 ∈ Q}

theorem countable_codes {Q : Set DoubleArrow} (hQ : Q.Countable) : (Codes Q).Countable := by
  refine ((countable_pairs.prod (hQ.prod hQ)).image
    (fun z : (Set ℝ × Set ℝ) × DoubleArrow × DoubleArrow ↦ (z.1.1, z.1.2, z.2.1, z.2.2))).mono ?_
  rintro ⟨A0, A1, c, d⟩ ⟨hP, -, -, -, hc, hd⟩
  exact ⟨((A0, A1), (c, d)), ⟨hP, hc, hd⟩, rfl⟩

omit [TopologicalSpace Y] in
/-- Every jump is witnessed by some code. -/
theorem exists_code (φ : Y → DoubleArrow → ℝ) (hφ : ∀ y, Continuous (φ y))
    (hsep : ∀ p q, p ≠ q → ∃ y, φ y p ≠ φ y q) {Q : Set DoubleArrow} (hQ : Dense Q)
    {x : unitInterval} (h0 : 0 < x) (h1 : x < 1) : ∃ κ ∈ Codes Q, ∃ y, Good φ κ x y := by
  obtain ⟨y, hy⟩ := hsep (lower x h0) (upper x h1) lower_ne_upper
  obtain ⟨P, hP, hc0, hc1, hdisj, V0, V1, hV0, hV1, hV0P, hV1P, hu, hv⟩ := exists_pair hy
  obtain ⟨l, hl, hlU⟩ := exists_Ioc_subset_of_mem_nhds
    (((hV0.preimage (hφ y)).mem_nhds hu)) ⟨upper 0 zero_lt_one, upper_lt_lower.2 h0⟩
  obtain ⟨z, hlz, hzx⟩ := DA.exists_between_lower h0 hl
  obtain ⟨c, ⟨hlc, hcx⟩, hcQ⟩ := hQ.inter_open_nonempty (Ioo l (lower x h0)) isOpen_Ioo
    ⟨z, hlz, hzx⟩
  obtain ⟨u, hu', huU⟩ := exists_Ico_subset_of_mem_nhds
    (((hV1.preimage (hφ y)).mem_nhds hv)) ⟨lower 1 zero_lt_one, upper_lt_lower.2 h1⟩
  obtain ⟨z', hxz', hz'u⟩ := DA.exists_between_upper h1 hu'
  obtain ⟨d, ⟨hxd, hdu⟩, hdQ⟩ := hQ.inter_open_nonempty (Ioo (upper x h1) u) isOpen_Ioo
    ⟨z', hxz', hz'u⟩
  refine ⟨(P.1, P.2, c, d), ⟨hP, hc0, hc1, hdisj, hcQ, hdQ⟩, y, h0, h1, hcx.le, hxd.le,
    fun p hp ↦ hV0P (hlU ⟨hlc.trans_le hp.1, hp.2⟩),
    fun p hp ↦ hV1P (huU ⟨hp.1, hp.2.trans_lt hdu⟩)⟩

/-- Every point of `Y` has a neighbourhood meeting at most one fibre of a code. -/
theorem exists_nhds (φ : Y → DoubleArrow → ℝ) (hφ : ∀ y, Continuous (φ y))
    (hφ' : ∀ p, Continuous fun y ↦ φ y p) {κ : Set ℝ × Set ℝ × DoubleArrow × DoubleArrow}
    (hc0 : IsClosed κ.1) (hc1 : IsClosed κ.2.1) (hdisj : Disjoint κ.1 κ.2.1) (y0 : Y) :
    ∃ W ∈ 𝓝 y0, {x | ∃ y ∈ W, Good φ κ x y}.Subsingleton := by
  obtain ⟨A0, A1, c, d⟩ := κ
  dsimp only at hc0 hc1 hdisj
  have hopen : ∀ (p : DoubleArrow) (A : Set ℝ), IsClosed A → IsOpen {y | φ y p ∉ A} :=
    fun p A hA ↦ hA.isOpen_compl.preimage (hφ' p)
  -- every good witness maps `[c, d]` into `A0 ∪ A1`
  have hgood_all : ∀ x y, Good φ (A0, A1, c, d) x y → ∀ p ∈ Icc c d, φ y p ∈ A0 ∪ A1 := by
    rintro x y ⟨h0, h1, hc, hd, hA0, hA1⟩ p hp
    by_cases hpx : p ≤ lower x h0
    · exact .inl (hA0 p ⟨hp.1, hpx⟩)
    · exact .inr (hA1 p ⟨(lower_covBy_upper (hx := h0) (hx' := h1)).ge_of_gt (not_le.1 hpx), hp.2⟩)
  by_cases hcd : c ≤ d
  swap
  · refine ⟨univ, univ_mem, fun x hx ↦ ?_⟩
    obtain ⟨y, -, h0, h1, hc, hd, -⟩ := hx
    exact absurd (hc.trans ((lower_covBy_upper (hx' := h1)).1.le.trans hd)) hcd
  by_cases hall : ∀ p ∈ Icc c d, φ y0 p ∈ A0 ∪ A1
  swap
  · push Not at hall
    obtain ⟨p, hp, hpA⟩ := hall
    refine ⟨_, (hopen p _ (hc0.union hc1)).mem_nhds hpA, fun x hx ↦ ?_⟩
    obtain ⟨y, hyW, hy⟩ := hx
    exact absurd (hgood_all x y hy p hp) hyW
  by_cases hc : φ y0 c ∈ A0
  swap
  · refine ⟨_, (hopen c _ hc0).mem_nhds hc, fun x hx ↦ ?_⟩
    obtain ⟨y, hyW, h0, h1, hcx, -, hA0, -⟩ := hx
    exact absurd (hA0 c ⟨le_rfl, hcx⟩) hyW
  by_cases hd : φ y0 d ∈ A1
  swap
  · refine ⟨_, (hopen d _ hc1).mem_nhds hd, fun x hx ↦ ?_⟩
    obtain ⟨y, hyW, h0, h1, -, hdx, -, hA1⟩ := hx
    exact absurd (hA1 d ⟨hdx, le_rfl⟩) hyW
  obtain ⟨a, b, hab, hca, hbd, ha, hb⟩ := exists_jump (φ y0) (hφ y0) hc0 hc1 hdisj hcd hall hc hd
  refine ⟨{y | φ y a ∉ A1} ∩ {y | φ y b ∉ A0},
    ((hopen a _ hc1).inter (hopen b _ hc0)).mem_nhds
      ⟨fun h ↦ hdisj.ne_of_mem ha h rfl, fun h ↦ hdisj.ne_of_mem h hb rfl⟩, ?_⟩
  have key : ∀ x ∈ {x | ∃ y ∈ {y | φ y a ∉ A1} ∩ {y | φ y b ∉ A0}, Good φ (A0, A1, c, d) x y},
      x = proj a := by
    rintro x ⟨y, ⟨hya, hyb⟩, h0, h1, hcx, hdx, hA0, hA1⟩
    have := jump_unique (φ y) hab (lower_covBy_upper (hx' := h1)) hca hbd hA0 hA1 hya hyb
    rw [this, proj_lower]
  exact fun x hx x' hx' ↦ (key x hx).trans (key x' hx').symm

/-- The core: no Lindelöf `Y` carries a point-separating family of continuous functions on the
double arrow which is continuous in `y` at each point. -/
theorem core [LindelofSpace Y] (φ : Y → DoubleArrow → ℝ) (hφ : ∀ y, Continuous (φ y))
    (hφ' : ∀ p, Continuous fun y ↦ φ y p) (hsep : ∀ p q, p ≠ q → ∃ y, φ y p ≠ φ y q) :
    False := by
  obtain ⟨Q, hQc, hQd⟩ := exists_countable_dense DoubleArrow
  -- every fibre is countable
  have hfib : ∀ κ ∈ Codes Q, {x | ∃ y, Good φ κ x y}.Countable := by
    rintro κ ⟨-, hc0, hc1, hdisj, -, -⟩
    choose W hW hZ using exists_nhds φ hφ hφ' hc0 hc1 hdisj
    obtain ⟨t, htc, htU⟩ := LindelofSpace.elim_nhds_subcover W hW
    refine (htc.biUnion fun y0 _ ↦ (hZ y0).countable).mono ?_
    rintro x ⟨y, hy⟩
    have : y ∈ ⋃ y0 ∈ t, W y0 := htU ▸ mem_univ y
    obtain ⟨y0, hy0, hyW⟩ := mem_iUnion₂.1 this
    exact mem_iUnion₂.2 ⟨y0, hy0, y, hyW, hy⟩
  apply DA.not_countable_Ioo
  refine ((countable_codes hQc).biUnion hfib).mono ?_
  rintro x ⟨h0, h1⟩
  obtain ⟨κ, hκ, hx⟩ := exists_code φ hφ hsep hQd h0 h1
  exact mem_iUnion₂.2 ⟨κ, hκ, hx⟩

end Main

/-- **TBE-OP-1450 is false** (Sakai 1992): the double arrow space is Tychonoff and first
countable, hence countably tight, but embeds in no `C_p(Y)` with `Y` Lindelöf. -/
public theorem disproved : ¬ CountablyTightEmbedsInCpOfLindelof := by
  intro H
  obtain ⟨Y, tY, e, -, hL, he⟩ :=
    H DoubleArrow inferInstance countablyTight_of_firstCountable
  refine core (Y := Y) (fun y p ↦ (e p).val y) (fun y ↦ ?_) (fun p ↦ (e p).property)
    (fun p q hpq ↦ ?_)
  · exact (continuous_apply y).comp (continuous_subtypeVal.comp he.continuous)
  · have : (e p).val ≠ (e q).val := fun h ↦ hpq (he.injective (Subtype.ext h))
    exact Function.ne_iff.1 this

end TopologyByExample.OpenProblems.Solutions.TbeOp1450

end _Consolidated_007

-- Source: TbeOp1454.lean
section _Consolidated_008

/-!
# If `C_p(C_p(X))` is a Whyburn space, then `X` is finite

Problem TBE-OP-1454 asks: if `X` is a Tychonoff space and `C_p(C_p(X))` is a Whyburn space,
must `X` be finite? The answer is yes: for an infinite Tychonoff space `X`, the space
`C_p(C_p(X))` is not Whyburn (`not_isWhyburnSpace_cpCp_of_infinite`).

Write `c_r` for the constant function `r` on `C_p(X)` and `a n = 2^{-(n+1)}`, and put
`ramp a t = a + (1 - a) min(1, t)`. The common core (`false_of_isWhyburnSpace`): let `A` be a
subset of `C_p(C_p(X))` with `c_{a n} ∈ cl A \ A` for every `n` and `c_0 ∉ A`. Since
`c_{a n} → c_0`, the point `c_0` lies in `cl A \ A`, so a Whyburn space gives `B ⊆ A` with
`cl B \ B = {c_0}`; then no `c_{a n}` lies in `cl B`. If some `g ∈ C_p(X)` satisfies
`H(g) = 1` for every `H ∈ B`, then `{H : H(g) < 1/2}` is a neighbourhood of `c_0` missing `B`,
a contradiction. It remains to choose `A` and, for each such `B`, the function `g`.

* If `x ∈ X` is not isolated, take `A = {H_{y,n} : y ≠ x}` with
  `H_{y,n}(φ) = ramp (a n) (|φ(y) - φ(x)| / a n)`. The map `y ↦ H_{y,n}` is continuous and sends
  `x` to `c_{a n}`, so `c_{a n} ∈ cl A`; its preimage `U_n` of the complement of `cl B` is an
  open neighbourhood of `x`. With `u_n : X → [0, 1]` continuous, `u_n(x) = 0` and `u_n = 1` off
  `U_n`, the function `g = Σ a n u_n` works.
* If every point is isolated, fix distinct points `x_n` and take
  `A` the set of all `H_{m,n}`, where `H_{m,n}(φ) = ramp (a n) (max(0, |φ(x_n)| - m))`. As `m → ∞`,
  `H_{m,n} → c_{a n}`, so `H_{m,n} ∉ cl B` for `m ≥ M_n`; the function `g` with
  `g(x_n) = M_n + 1` and `g = 0` elsewhere works.

## References and sources

* E. Murtinová, "On (weakly) Whyburn spaces", *Topology and its Applications* 155 (2008),
  2211–2215, Theorem 3 and Proposition 4 (read, in the author's manuscript), which answers
  Problem 4.3 of V. V. Tkachuk and I. V. Yaschenko, "Almost closed sets and topologies they
  determine", *Comment. Math. Univ. Carolin.* 42 (2001), 395–405 (listed as Open Problem 4.2.2
  in Tkachuk's `C_p`-theory problem book, vol. 2). Murtinová's definition of Whyburn spaces
  (`B ⊆ A` with `cl B \ A = {z}`) is equivalent to the one used here.

The proof follows the two cases of Murtinová's proof (a discrete space; a space with a
non-isolated point); the explicit functions used in each case and the series witness were
proposed by an AI model (OpenAI's Codex, GPT-6.2 Astra) asked for help on this problem, and
checked by the agents and by Lean. Not checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

noncomputable section

open Set Filter Topology
open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.TkachukCpOpenProblems

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1454

/-- Evaluation at a point is continuous on `C_p(Y)`. -/
theorem continuous_cpEval {Y : Type*} [TopologicalSpace Y] (y : Y) :
    Continuous fun φ : CpSpace Y => φ.val y :=
  (continuous_apply y).comp continuous_subtypeVal

/-- The constant function with value `r`, as a point of `C_p(Y)`. -/
def cpConst (Y : Type*) [TopologicalSpace Y] (r : ℝ) : CpSpace Y :=
  ⟨fun _ => r, continuous_const⟩

@[simp] theorem cpConst_apply {Y : Type*} [TopologicalSpace Y] (r : ℝ) (y : Y) :
    (cpConst Y r).val y = r := rfl

/-- Pointwise convergence in `C_p(Y)`. -/
theorem tendsto_cpSpace {Y ι : Type*} [TopologicalSpace Y] {l : Filter ι} {f : ι → CpSpace Y}
    {g : CpSpace Y} (h : ∀ y, Tendsto (fun i => (f i).val y) l (𝓝 (g.val y))) :
    Tendsto f l (𝓝 g) :=
  tendsto_subtype_rng.2 (tendsto_pi_nhds.2 h)

/-- The interpolation `a + (1 - a) min(1, t)`. -/
def ramp (a t : ℝ) : ℝ := a + (1 - a) * min 1 t

theorem ramp_zero (a : ℝ) : ramp a 0 = a := by simp only [ramp, zero_le_one, inf_of_le_right,
    mul_zero, add_zero]

theorem ramp_of_one_le {a t : ℝ} (h : 1 ≤ t) : ramp a t = 1 := by
  simp only [ramp, min_eq_left h, mul_one, add_sub_cancel]

theorem continuous_ramp (a : ℝ) : Continuous (ramp a) := by
  unfold ramp
  fun_prop

/-- The weights `2^{-(n+1)}`. -/
def wt (n : ℕ) : ℝ := (1 / 2 : ℝ) ^ (n + 1)

theorem wt_pos (n : ℕ) : 0 < wt n := by unfold wt; positivity

theorem wt_lt_one (n : ℕ) : wt n < 1 := by
  unfold wt
  exact pow_lt_one₀ (by norm_num) (by norm_num) (Nat.succ_ne_zero n)

theorem summable_wt : Summable wt :=
  (summable_nat_add_iff 1).mpr summable_geometric_two

theorem tendsto_wt : Tendsto wt atTop (𝓝 0) :=
  (tendsto_pow_atTop_nhds_zero_of_lt_one (by norm_num) (by norm_num)).comp
    (tendsto_add_atTop_nat 1)

variable {X : Type*} [TopologicalSpace X]

/-- The common core of both cases: a set `A ⊆ C_p(C_p(X))` with `c_{a n} ∈ cl A \ A` for all
`n` and `c_0 ∉ A`, such that every `B ⊆ A` avoiding the closure points `c_{a n}` is sent to `1`
by evaluation at some `g ∈ C_p(X)`, contradicts the Whyburn property. -/
theorem false_of_isWhyburnSpace (hW : IsWhyburnSpace (CpSpace (CpSpace X)))
    (A : Set (CpSpace (CpSpace X)))
    (hcl : ∀ n, cpConst (CpSpace X) (wt n) ∈ closure A)
    (hnA : ∀ n, cpConst (CpSpace X) (wt n) ∉ A) (h0A : cpConst (CpSpace X) 0 ∉ A)
    (hg : ∀ B ⊆ A, (∀ n, cpConst (CpSpace X) (wt n) ∉ closure B) →
      ∃ g : CpSpace X, ∀ H ∈ B, H.val g = 1) : False := by
  have hT : Tendsto (fun n => cpConst (CpSpace X) (wt n)) atTop
      (𝓝 (cpConst (CpSpace X) 0)) := by
    exact tendsto_cpSpace fun _ => tendsto_wt
  have h0 : cpConst (CpSpace X) 0 ∈ closure A := by
    simpa only [isClosed_closure,
        IsClosed.closure_eq] using mem_closure_of_tendsto hT (Eventually.of_forall hcl)
  obtain ⟨B, hBA, hB⟩ := hW A _ ⟨h0, h0A⟩
  have h0B : cpConst (CpSpace X) 0 ∈ closure B := by
    have : cpConst (CpSpace X) 0 ∈ closure B \ B := hB ▸ mem_singleton _
    exact this.1
  have hnB : ∀ n, cpConst (CpSpace X) (wt n) ∉ closure B := by
    intro n hn
    have h : cpConst (CpSpace X) (wt n) ∈ closure B \ B := ⟨hn, fun h => hnA n (hBA h)⟩
    rw [hB, mem_singleton_iff] at h
    exact (wt_pos n).ne' (congrArg (fun H : CpSpace (CpSpace X) => H.val (cpConst X 0)) h)
  obtain ⟨g, hg⟩ := hg B hBA hnB
  have hU : IsOpen {H : CpSpace (CpSpace X) | H.val g < 1 / 2} :=
    isOpen_lt (continuous_cpEval g) continuous_const
  obtain ⟨H, hHU, hHB⟩ := mem_closure_iff.1 h0B _ hU (by
    change (0 : ℝ) < 1 / 2
    norm_num)
  have h' : H.val g < 1 / 2 := hHU
  rw [hg H hHB] at h'
  norm_num at h'

/-! ### A non-isolated point -/

/-- `H_{y,n}(φ) = ramp (a n) (|φ(y) - φ(x)| / a n)`. -/
def hump (x y : X) (n : ℕ) : CpSpace (CpSpace X) :=
  ⟨fun φ => ramp (wt n) (|φ.val y - φ.val x| / wt n),
    (continuous_ramp _).comp
      (((continuous_cpEval y).sub (continuous_cpEval x)).abs.div_const _)⟩

theorem hump_apply (x y : X) (n : ℕ) (φ : CpSpace X) :
    (hump x y n).val φ = ramp (wt n) (|φ.val y - φ.val x| / wt n) := rfl

theorem continuous_hump (x : X) (n : ℕ) : Continuous fun y => hump x y n := by
  apply Continuous.subtype_mk
  refine continuous_pi fun φ => ?_
  exact (continuous_ramp _).comp ((φ.property.sub continuous_const).abs.div_const _)

theorem hump_self (x : X) (n : ℕ) : hump x x n = cpConst (CpSpace X) (wt n) := by
  apply Subtype.ext
  funext φ
  simp only [hump_apply, sub_self, abs_zero, zero_div, ramp_zero, cpConst_apply]

theorem hump_apply_eq_one {x y : X} {n : ℕ} {φ : CpSpace X}
    (h : wt n ≤ |φ.val y - φ.val x|) : (hump x y n).val φ = 1 :=
  ramp_of_one_le ((one_le_div (wt_pos n)).2 h)

/-- If a Tychonoff space has a non-isolated point, `C_p(C_p(X))` is not Whyburn. -/
theorem false_of_nonisolated [T35Space X] (hW : IsWhyburnSpace (CpSpace (CpSpace X))) (x : X)
    [(𝓝[≠] x).NeBot] : False := by
  refine false_of_isWhyburnSpace hW {H | ∃ y, y ≠ x ∧ ∃ n, H = hump x y n} ?_ ?_ ?_ ?_
  · intro n
    have hx : x ∈ closure {x}ᶜ := by rw [closure_compl_singleton]; trivial
    have h := image_closure_subset_closure_image (continuous_hump x n) (mem_image_of_mem _ hx)
    rw [hump_self] at h
    refine closure_mono ?_ h
    rintro _ ⟨y, hy, rfl⟩
    exact ⟨y, hy, n, rfl⟩
  · rintro n ⟨y, hy, m, hm⟩
    obtain ⟨f, hf, hfx, hfy⟩ := CompletelyRegularSpace.completely_regular x {y}
      isClosed_singleton (by simpa only [mem_singleton_iff, ne_eq, eq_comm] using hy)
    let φ : CpSpace X := ⟨fun z => f z, continuous_subtypeVal.comp hf⟩
    have h1 : (hump x y m).val φ = 1 :=
      hump_apply_eq_one (by simp [φ, hfx, hfy rfl, (wt_lt_one m).le])
    have h := congrArg (fun H : CpSpace (CpSpace X) => H.val φ) hm
    rw [cpConst_apply, h1] at h
    exact (wt_lt_one n).ne h
  · rintro ⟨y, -, m, hm⟩
    have h := congrArg (fun H : CpSpace (CpSpace X) => H.val (cpConst X 0)) hm
    simp only [cpConst_apply, hump_apply, sub_self, abs_zero, zero_div, ramp_zero] at h
    exact (wt_pos m).ne h
  · intro B hBA hnB
    have hU : ∀ n, IsOpen ((fun y => hump x y n) ⁻¹' (closure B)ᶜ) := fun n =>
      isClosed_closure.isOpen_compl.preimage (continuous_hump x n)
    have hxU : ∀ n, x ∉ ((fun y => hump x y n) ⁻¹' (closure B)ᶜ)ᶜ := fun n h => by
      simp only [mem_compl_iff, mem_preimage, hump_self, not_not] at h
      exact hnB n h
    choose u hu hux hu1 using fun n =>
      CompletelyRegularSpace.completely_regular x _ (hU n).isClosed_compl (hxU n)
    have hnn : ∀ n y, 0 ≤ wt n * (u n y : ℝ) := fun n y =>
      mul_nonneg (wt_pos n).le (unitInterval.nonneg (u n y))
    have hle : ∀ n y, wt n * (u n y : ℝ) ≤ wt n := fun n y =>
      mul_le_of_le_one_right (wt_pos n).le (unitInterval.le_one (u n y))
    let gf : X → ℝ := fun y => ∑' n, wt n * (u n y : ℝ)
    have gc : Continuous gf :=
      continuous_tsum (fun n => continuous_const.mul (continuous_subtypeVal.comp (hu n)))
        summable_wt (fun n y => by rw [Real.norm_eq_abs, abs_of_nonneg (hnn n y)]; exact hle n y)
    refine ⟨⟨gf, gc⟩, ?_⟩
    rintro _ hH
    obtain ⟨y, -, n, rfl⟩ := hBA hH
    apply hump_apply_eq_one
    have hgx : gf x = 0 := by simp only [hux, Icc.coe_zero, mul_zero, tsum_zero, gf]
    have huy : (u n y : ℝ) = 1 := by
      have hy : y ∈ ((fun y => hump x y n) ⁻¹' (closure B)ᶜ)ᶜ := by
        simpa only [preimage_compl, compl_compl, mem_preimage] using subset_closure hH
      simpa only [Icc.coe_eq_one, Pi.one_apply, Icc.coe_one] using congrArg Subtype.val (hu1 n hy)
    have hgy : wt n ≤ gf y := by
      have h := Summable.le_tsum (f := fun k => wt k * (u k y : ℝ))
        (Summable.of_nonneg_of_le (hnn · y) (hle · y) summable_wt) n (fun j _ => hnn j y)
      simpa only [ge_iff_le, huy, mul_one] using h
    change wt n ≤ |gf y - gf x|
    rw [hgx, sub_zero]
    exact hgy.trans (le_abs_self _)

/-! ### A discrete space -/

/-- `H_{m,n}(φ) = ramp (a n) (max(0, |φ(e n)| - m))`. -/
def step (e : ℕ → X) (m n : ℕ) : CpSpace (CpSpace X) :=
  ⟨fun φ => ramp (wt n) (max 0 (|φ.val (e n)| - m)),
    (continuous_ramp _).comp
      (continuous_const.max ((continuous_cpEval _).abs.sub continuous_const))⟩

theorem step_apply (e : ℕ → X) (m n : ℕ) (φ : CpSpace X) :
    (step e m n).val φ = ramp (wt n) (max 0 (|φ.val (e n)| - m)) := rfl

theorem tendsto_step (e : ℕ → X) (n : ℕ) :
    Tendsto (fun m => step e m n) atTop (𝓝 (cpConst (CpSpace X) (wt n))) := by
  refine tendsto_cpSpace fun φ => tendsto_const_nhds.congr' ?_
  filter_upwards [eventually_ge_atTop ⌈|φ.val (e n)|⌉₊] with m hm
  have h : |φ.val (e n)| ≤ m := (Nat.le_ceil _).trans (by exact_mod_cast hm)
  simp only [cpConst_apply, step_apply, max_eq_left (sub_nonpos.2 h), ramp_zero]

/-- If every point of an infinite space is isolated, `C_p(C_p(X))` is not Whyburn. -/
theorem false_of_discrete [Infinite X] (hW : IsWhyburnSpace (CpSpace (CpSpace X)))
    (hd : ∀ x : X, IsOpen {x}) : False := by
  have : DiscreteTopology X := discreteTopology_iff_isOpen_singleton.2 hd
  set e := Infinite.natEmbedding X
  refine false_of_isWhyburnSpace hW (range fun p : ℕ × ℕ => step e p.1 p.2) ?_ ?_ ?_ ?_
  · intro n
    exact mem_closure_of_tendsto (tendsto_step e n) (Eventually.of_forall fun m => ⟨(m, n), rfl⟩)
  · rintro n ⟨⟨m, k⟩, hm⟩
    have h := congrArg (fun H : CpSpace (CpSpace X) => H.val (cpConst X ((m : ℝ) + 1))) hm
    rw [step_apply, cpConst_apply, abs_of_nonneg (by positivity), add_sub_cancel_left,
      max_eq_right zero_le_one, ramp_of_one_le le_rfl, cpConst_apply] at h
    exact (wt_lt_one n).ne' h
  · rintro ⟨⟨m, k⟩, hm⟩
    have h := congrArg (fun H : CpSpace (CpSpace X) => H.val (cpConst X 0)) hm
    simp only [step_apply, cpConst_apply, abs_zero, zero_sub] at h
    rw [max_eq_left (by simp only [Left.neg_nonpos_iff, Nat.cast_nonneg]), ramp_zero] at h
    exact (wt_pos k).ne' h
  · intro B hBA hnB
    have hev : ∀ n, ∃ M : ℕ, ∀ m ≥ M, step e m n ∉ closure B := fun n =>
      eventually_atTop.1
        ((tendsto_step e n).eventually (isClosed_closure.isOpen_compl.mem_nhds (hnB n)))
    choose M hM using hev
    let gf : X → ℝ := Function.extend e (fun n => (M n : ℝ) + 1) 0
    refine ⟨⟨gf, continuous_of_discreteTopology⟩, ?_⟩
    rintro _ hH
    obtain ⟨⟨m, n⟩, rfl⟩ := hBA hH
    have hmM : m < M n := by
      by_contra h
      exact hM n m (not_lt.1 h) (subset_closure hH)
    apply ramp_of_one_le
    have hg : gf (e n) = M n + 1 := e.injective.extend_apply _ _ _
    change 1 ≤ max 0 (|gf (e n)| - m)
    rw [hg, abs_of_nonneg (by positivity)]
    refine le_max_of_le_right ?_
    have : (m : ℝ) + 1 ≤ M n := by exact_mod_cast hmM
    linarith

/-- For an infinite Tychonoff space `X`, the space `C_p(C_p(X))` is not a Whyburn space. -/
theorem not_isWhyburnSpace_cpCp_of_infinite (X : Type*) [TopologicalSpace X] [T35Space X]
    [Infinite X] : ¬ IsWhyburnSpace (CpSpace (CpSpace X)) := by
  intro hW
  by_cases h : ∃ x : X, (𝓝[≠] x).NeBot
  · obtain ⟨x, hx⟩ := h
    exact false_of_nonisolated hW x
  · exact false_of_discrete hW fun x =>
      (isOpen_singleton_iff_punctured_nhds x).2 (not_neBot.1 fun hx => h ⟨x, hx⟩)

end TopologyByExample.OpenProblems.Solutions.TbeOp1454

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1454

/-- If `C_p(C_p(X))` is a Whyburn space for a Tychonoff space `X`, then `X` is finite. -/
theorem proved : TopologyByExample.OpenProblems.TkachukCpOpenProblems.CpCpWhyburnImpliesFinite := by
  intro X _ _ hW
  by_contra hfin
  have := not_finite_iff_infinite.1 hfin
  exact TopologyByExample.OpenProblems.Solutions.TbeOp1454.not_isWhyburnSpace_cpCp_of_infinite X hW

end TopologyByExample.OpenProblems.Solutions.TbeOp1454

end

end
end _Consolidated_008

-- Source: TbeOp1471.lean
section _Consolidated_009

/-!
# Cosmic images of real powers in countably tight compact spaces

For the cosmicity part of Tkachuk's Problem 4.5 in *Condensations of Cp(X) onto
σ-compact spaces*, restrict the map to each bounded cube. Its image is a countably tight
dyadic compactum, hence metrizable by the Arhangel'skiĭ–Ponomarev theorem. Compactness then
gives countably many determining coordinates on each cube. Their union determines the map
on the whole power by coordinatewise truncation. Its image has a countable network.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace Function
open TopologyByExample.CompactHausdorff

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1471

private theorem metric_depends {I D Y : Type} [TopologicalSpace D] [CompactSpace D]
    [T2Space D] [MetricSpace Y] {f : (I → D) → Y} (hf : Continuous f) :
    ∃ S : Set I, S.Countable ∧ ∀ x y, EqOn x y S → f x = f y := by
  classical
  let W (i : I) := {p : (I → D) × (I → D) | p.1 i ≠ p.2 i}
  have hw (i : I) : IsOpen (W i) :=
    isOpen_ne_fun ((continuous_apply i).comp continuous_fst)
      ((continuous_apply i).comp continuous_snd)
  have hfin (ε : ℝ) (hε : 0 < ε) : ∃ F : Finset I, ∀ x y, EqOn x y F → dist (f x) (f y) < ε := by
    let B := {p : (I → D) × (I → D) | ε ≤ dist (f p.1) (f p.2)}
    have hc : IsCompact B := (isClosed_le continuous_const
      ((hf.comp continuous_fst).dist (hf.comp continuous_snd))).isCompact
    have hcov : B ⊆ ⋃ i, W i := by
      intro p hp
      by_contra hn
      have he : p.1 = p.2 := funext fun i ↦ by
        by_contra hi
        exact hn (mem_iUnion.mpr ⟨i, hi⟩)
      change ε ≤ dist (f p.1) (f p.2) at hp
      rw [he, dist_self] at hp
      exact hε.not_ge hp
    obtain ⟨F, hF⟩ := hc.elim_finite_subcover W hw hcov
    refine ⟨F, fun x y he ↦ lt_of_not_ge fun hn ↦ ?_⟩
    obtain ⟨i, hi, hne⟩ := mem_iUnion₂.mp (hF (show (x,y) ∈ B from hn))
    exact hne (he hi)
  choose F hF using fun n : ℕ ↦ hfin (1 / (n + 1)) (by positivity)
  refine ⟨⋃ n, (F n : Set I), countable_iUnion fun n ↦ (F n).countable_toSet, ?_⟩
  intro x y he
  apply eq_of_forall_dist_le
  intro ε hε
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt hε
  exact ((hF n x y (he.mono (subset_iUnion (fun k ↦ (F k : Set I)) n))).trans hn).le

private theorem tight_subtype {K : Type} [TopologicalSpace K] [h : CountablyTightSpace K]
    (S : Set K) : CountablyTightSpace S := ⟨fun A x hx ↦ by
  rw [closure_subtype] at hx
  obtain ⟨C, hCA, hc, hxC⟩ := h.out _ _ hx
  refine ⟨Subtype.val ⁻¹' C, ?_, hc.preimage Subtype.val_injective, ?_⟩
  · intro a ha
    obtain ⟨b, hb, he⟩ := hCA ha
    exact (Subtype.ext he : b = a) ▸ hb
  · rw [closure_subtype, image_preimage_eq_of_subset]
    · exact hxC
    · exact hCA.trans (image_subset_range _ _)⟩

private theorem cube_depends {I D K : Type} [TopologicalSpace D] [Nonempty D]
    [CompactSpace D] [MetrizableSpace D] [TopologicalSpace K] [T2Space K]
    [CountablyTightSpace K] {f : (I → D) → K} (hf : Continuous f) :
    ∃ S : Set I, S.Countable ∧ ∀ x y, EqOn x y S → f x = f y := by
  have hD : DyadicSpace D := compact_metrizable_dyadic
  obtain ⟨_, _, hempty | ⟨J, g, hg, hgs⟩⟩ := hD.out
  · exact (hempty.false (Classical.arbitrary D)).elim
  let q (b : I × J → Bool) (i : I) := g (fun j ↦ b (i,j))
  have hq : Continuous q := continuous_pi fun i ↦
    hg.comp (continuous_pi fun j ↦ continuous_apply (i,j))
  have hqs : Surjective q := by
    intro x
    choose b hb using fun i ↦ hgs (x i)
    exact ⟨fun p ↦ b p.1 p.2, funext hb⟩
  let : CompactSpace (range f) := isCompact_iff_compactSpace.mp (isCompact_range hf)
  let : DyadicSpace (range f) := ⟨inferInstance, inferInstance,
    Or.inr ⟨I × J, rangeFactorization f ∘ q, hf.rangeFactorization.comp hq,
      rangeFactorization_surjective.comp hqs⟩⟩
  let := tight_subtype (range f)
  let : MetrizableSpace (range f) := dyadic_countableTightness_metrizable
  let := metrizableSpaceMetric (range f)
  obtain ⟨S, hS, h⟩ := metric_depends hf.rangeFactorization
  exact ⟨S, hS, fun x y he ↦ congrArg Subtype.val (h x y he)⟩

private abbrev Box (n : ℕ) := Icc (-(n : ℝ)) n

private def cut (n : ℕ) (x : ℝ) : Box n :=
  ⟨max (-n : ℝ) (min n x), le_max_left _ _,
    max_le (by linarith [Nat.cast_nonneg (α := ℝ) n]) (min_le_left _ _)⟩

private theorem cut_tendsto {I : Type} (x : I → ℝ) :
    Tendsto (fun n : ℕ ↦ fun i ↦ (cut n (x i) : ℝ)) atTop (𝓝 x) := by
  apply tendsto_pi_nhds.mpr
  intro i
  obtain ⟨N, hN⟩ := exists_nat_ge |x i|
  apply tendsto_nhds_of_eventually_eq
  filter_upwards [eventually_ge_atTop N] with n hn
  have hh : |x i| ≤ (n : ℝ) := hN.trans (by exact_mod_cast hn)
  exact max_eq_right (by simpa only [min_eq_right (abs_le.mp hh).2] using (abs_le.mp hh).1) |>.trans
    (min_eq_right (abs_le.mp hh).2)

/-- Every continuous image of a real power inside a countably tight compact Hausdorff space
has a countable network. -/
theorem proved : TkachukCpOpenProblems.RealPowerImageInCountablyTightCompactIsCosmic := by
  classical
  intro I K _ f hK hT hct hf
  let g (n : ℕ) (x : I → Box n) := f (fun i ↦ (x i : ℝ))
  have hc (n : ℕ) : Continuous (g n) :=
    hf.comp (continuous_pi fun i ↦ continuous_subtypeVal.comp (continuous_apply i))
  have hne (n : ℕ) : Nonempty (Box n) := ⟨cut n 0⟩
  choose S hS hdet using fun n ↦ cube_depends (hc n)
  let T : Set I := ⋃ n, S n
  have hT' : T.Countable := countable_iUnion hS
  have := hT'.to_subtype
  let ext (x : T → ℝ) (i : I) := if h : i ∈ T then x ⟨i,h⟩ else 0
  have he : Continuous ext := by
    apply continuous_pi
    intro i
    by_cases h : i ∈ T
    · simpa [ext, h] using (continuous_apply (⟨i,h⟩ : T) (A := fun _ ↦ ℝ))
    · simpa [ext, h] using (continuous_const : Continuous (fun _ : T → ℝ ↦ (0 : ℝ)))
  have hsame (x : I → ℝ) : f (ext fun i ↦ x i) = f x := by
    let y := ext fun i ↦ x i
    have hn (n : ℕ) : g n (fun i ↦ cut n (y i)) = g n (fun i ↦ cut n (x i)) := by
      apply hdet n
      intro i hi
      have hit : i ∈ T := subset_iUnion S n hi
      simp only [dite_eq_ite, hit, ↓reduceIte, y, ext]
    exact tendsto_nhds_unique (hf.continuousAt.tendsto.comp (cut_tendsto y))
      ((hf.continuousAt.tendsto.comp (cut_tendsto x)).congr (fun n ↦ (hn n).symm))
  let q : (T → ℝ) → range f := rangeFactorization f ∘ ext
  have hq : Continuous q := hf.rangeFactorization.comp he
  have hqs : Surjective q := by
    rintro ⟨_, x, rfl⟩
    exact ⟨fun i ↦ x i, Subtype.ext (hsame x)⟩
  obtain ⟨b, hb, -, hbase⟩ := exists_countable_basis (T → ℝ)
  refine ⟨inferInstance, inferInstance, (fun U ↦ q '' U) '' b, hb.image _, ?_⟩
  intro U hU z hz
  obtain ⟨x, rfl⟩ := hqs z
  obtain ⟨V, hV, hx, hVU⟩ := hbase.exists_subset_of_mem_open hz (hU.preimage hq)
  exact ⟨_, mem_image_of_mem _ hV, mem_image_of_mem q hx, image_subset_iff.mpr hVU⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp1471

end
end _Consolidated_009

-- Source: TbeOp1900.lean
section _Consolidated_010

/-!
# Extension from countable subspaces of a pseudocompact space

An infinite Hausdorff space contains a copy of the natural numbers. The unbounded
real-valued function on this copy given by its enumeration cannot extend to a continuous
function on a pseudocompact space. This proves the unbounded-domain catalogue statements
formerly associated with TBE-OP-1900 and TBE-OP-2318. The bounded-domain variants
are settled by Mykhaylyuk, *Continuous extension of functions from countable sets* (2017).

This file was written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1900

open Set Topology TkachukCpOpenProblems

/-- All real functions on countable subspaces can extend over a pseudocompact
Hausdorff space only if it is finite. -/
theorem proved :
    ∀ (X : Type) [TopologicalSpace X], T35Space X → PseudocompactSpace X →
      (∀ A : Set X, A.Countable → ∃ φ : CpSpace A → CpSpace X,
        Continuous φ ∧ ∀ (f : CpSpace A) (a : A), (φ f).val a.val = f.val a) → Finite X := by
  intro X _ hX hPC hExt
  classical
  by_contra hfin
  let : Infinite X := not_finite_iff_infinite.mp hfin
  obtain ⟨u, hu⟩ := exists_topology_isEmbedding_nat X
  let e := hu.toHomeomorph
  let f : CpSpace (range u) :=
    ⟨fun a ↦ (e.symm a : ℝ), (continuous_of_discreteTopology.comp e.symm.continuous)⟩
  obtain ⟨φ, hφ⟩ := hExt (range u) (countable_range u)
  obtain ⟨b, hb⟩ := (hPC.bddAbove_and_bddBelow_range ⟨(φ f).val, (φ f).property⟩).1
  obtain ⟨n, hn⟩ := exists_nat_gt b
  have heq := hφ.2 f (e n)
  have hle := hb (mem_range_self (f := (φ f).val) (e n).val)
  rw [heq] at hle
  exact hn.not_ge (by simpa only [Homeomorph.symm_apply_apply, f] using hle)

end TopologyByExample.OpenProblems.Solutions.TbeOp1900

end
end _Consolidated_010

-- Source: TbeOp2318.lean
section _Consolidated_011

/-!
# Resolution of TBE-OP-2318

This file was written by Claude (Anthropic's AI model) and extended with the sibling
corollary by Antigravity (Google's AI model), working under the direction of David R. MacIver,
who reviews it and is responsible for it.
-/

open Set Filter Function Topology TopologicalSpace
open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.TkachukCpOpenProblems

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2318

/-- Core: an infinite Hausdorff pseudocompact space has a countable set admitting no continuous
extender `C*_p(A) → C_p(X)`. Stated positively: continuous extenders from all countable sets plus
pseudocompactness and T2 force finiteness. Linearity is not used. -/
theorem finite_of_continuousExtender (X : Type) [TopologicalSpace X] [T2Space X]
    (hpc : PseudocompactSpace X)
    (hext : ∀ A : Set X, A.Countable → ∃ φ : boundedCpSet A → CpSpace X, IsContinuousExtender φ) :
    Finite X := by
  by_contra hfin
  have : Infinite X := not_finite_iff_infinite.mp hfin
  obtain ⟨a, ha⟩ := exists_topology_isEmbedding_nat X
  have hinj : Injective a := ha.injective
  set A : Set X := range a with hA
  have : DiscreteTopology A := ha.toHomeomorph.symm.isEmbedding.discreteTopology
  obtain ⟨φ, hφc, hφe⟩ := hext A (countable_range a)
  -- the test functions
  let y : ℕ → boundedCpSet A := fun n =>
    ⟨⟨fun z => Set.indicator (a '' {k | n < k}) (fun _ => (1 : ℝ)) z.val,
        continuous_of_discreteTopology⟩, by
      refine ⟨1, fun z ↦ ?_⟩
      simp only [Set.indicator]
      split <;> norm_num⟩
  let y0 : boundedCpSet A := ⟨⟨fun _ => 0, continuous_const⟩, ⟨0, by simp⟩⟩
  have hy : ∀ n k, (y n).val.val ⟨a k, mem_range_self k⟩ = if n < k then 1 else 0 := by
    intro n k
    simp only [y, Set.indicator, hinj.mem_set_image, mem_ofPred_eq]
  let h : ℕ → X → ℝ := fun n x => (φ (y n)).val x - (φ y0).val x
  have hcont : ∀ n, Continuous (h n) := fun n => (φ (y n)).property.sub (φ y0).property
  have hval : ∀ n k, h n (a k) = if n < k then 1 else 0 := by
    intro n k
    have h1 := hφe (y n) ⟨a k, mem_range_self k⟩
    have h2 := hφe y0 ⟨a k, mem_range_self k⟩
    simp only [h, h1, h2, hy, y0, sub_zero]
  -- pointwise convergence to 0
  have htend : ∀ x, Tendsto (fun n => h n x) atTop (𝓝 0) := by
    intro x
    have hy_t : Tendsto y atTop (𝓝 y0) := by
      have hCp : IsInducing (fun g : CpSpace A => g.val) := ⟨rfl⟩
      have hbounded : IsInducing (Subtype.val : boundedCpSet A → CpSpace A) := ⟨rfl⟩
      have hind : IsInducing (fun g : boundedCpSet A => g.val.val) := hCp.comp hbounded
      rw [hind.tendsto_nhds_iff, tendsto_pi_nhds]
      rintro ⟨z, k, rfl⟩
      apply tendsto_atTop_of_eventually_const (i₀ := k)
      intro n hn
      have := hy n k
      exact this.trans (ite_eq_right (by omega))
    have h1 : Tendsto (fun n => φ (y n)) atTop (𝓝 (φ y0)) :=
      (hφc.tendsto y0).comp hy_t
    have h2 : Continuous fun g : CpSpace X => g.val x :=
      (continuous_apply x).comp (continuous_subtypeVal (p := fun f : X → ℝ => Continuous f))
    have h3 := (h2.tendsto (φ y0)).comp h1
    have := h3.sub_const ((φ y0).val x)
    simpa only [comp_apply, sub_self] using this
  -- bump functions
  let p : ℕ → X → ℝ := fun n x =>
    max 0 (2 / 3 - h n x) * ∏ k ∈ Finset.range n, max 0 (h k x - 5 / 6)
  have hpcont : ∀ n, Continuous (p n) := by
    intro n
    refine (continuous_const.max (continuous_const.sub (hcont n))).mul ?_
    exact continuous_finsetProd _ fun k _ => continuous_const.max ((hcont k).sub continuous_const)
  have hpan : ∀ n, p n (a n) = 2 / 3 * (1 / 6) ^ n := by
    intro n
    simp only [p, hval, lt_irrefl, ite_false]
    rw [Finset.prod_congr rfl (g := fun _ => (1 / 6 : ℝ))]
    · simp; norm_num
    · intro k hk
      rw [Finset.mem_range] at hk
      rw [ite_eq_left hk]; norm_num
  have hpam : ∀ n m, m ≠ n → p n (a m) = 0 := by
    intro n m hmn
    rcases lt_or_gt_of_ne hmn with hlt | hgt
    · simp only [p]
      apply mul_eq_zero_of_right
      apply Finset.prod_eq_zero (i := m) (Finset.mem_range.mpr hlt)
      rw [hval, ite_eq_right (lt_irrefl m)]; norm_num
    · simp only [p]
      apply mul_eq_zero_of_left
      rw [hval, ite_eq_left hgt]; norm_num
  have hqpos : ∀ n : ℕ, (0 : ℝ) < 2 / 3 * (1 / 6) ^ n := fun n => by positivity
  let g : ℕ → X → ℝ := fun n x => ((n : ℝ) / (2 / 3 * (1 / 6) ^ n)) * p n x
  have hgcont : ∀ n, Continuous (g n) := fun n => continuous_const.mul (hpcont n)
  -- local finiteness
  have hlf : LocallyFinite fun n => support (g n) := by
    intro x0
    obtain ⟨N, hN⟩ := eventually_atTop.mp
      ((tendsto_order.1 (htend x0)).2 (1 / 2) (by norm_num))
    refine ⟨{x | h N x < 1 / 2}, ((hcont N).isOpen_preimage _ isOpen_Iio).mem_nhds (hN N le_rfl),
      ?_⟩
    apply (finite_Iic N).subset
    rintro n ⟨x, hxs, hxW⟩
    simp only [mem_Iic]
    by_contra hnN
    push Not at hnN
    apply hxs
    simp only [g, p]
    apply mul_eq_zero_of_right
    apply mul_eq_zero_of_right
    apply Finset.prod_eq_zero (i := N) (Finset.mem_range.mpr hnN)
    have : h N x < 1 / 2 := hxW
    apply max_eq_left
    linarith
  let F : C(X, ℝ) := ⟨fun x => ∑ᶠ n, g n x, continuous_finsum hgcont hlf⟩
  have hF : ∀ n, F (a n) = n := by
    intro n
    change ∑ᶠ m, g m (a n) = n
    rw [finsum_eq_single _ n]
    · simp only [g, hpan]
      field_simp [(hqpos n).ne']
    · intro m hm
      simp only [g, hpam m n (Ne.symm hm), mul_zero]
  obtain ⟨B, hB⟩ := (hpc.bddAbove_and_bddBelow_range F).1
  obtain ⟨n, hn⟩ := exists_nat_gt B
  have := hB (mem_range_self (a n))
  rw [hF] at this
  linarith

/-- Verified resolution of TBE-OP-2318. -/
public theorem proved : PseudocompactCountableLinearExtenderImpliesFinite := by
  intro X _ hT35 hpc hext
  have := hT35
  exact finite_of_continuousExtender X hpc fun A hA =>
    let ⟨φ, hφ⟩ := hext A hA
    ⟨φ, hφ.1⟩

/-- Resolution of TBE-OP-1900: the same proof without linearity shows that a pseudocompact
Tychonoff space whose countable subsets all admit continuous extenders is finite. -/
public theorem proved_continuousExtender :
    PseudocompactCountableContinuousExtenderImpliesFinite :=
  fun X _ _ hpc hext => finite_of_continuousExtender X hpc hext

end TopologyByExample.OpenProblems.Solutions.TbeOp2318

end _Consolidated_011

-- Source: TbeOp2760.lean
section _Consolidated_012

/-!
# TBE-OP-2760: a `σ`-metacompact `C_p(X)` need not be Lindelöf

Problem TBE-OP-2760 (V. V. Tkachuk, *A `C_p`-Theory Problem Book. Special Features of Function
Spaces*, Springer 2014, Open Problem 4.5.12) asks: if `C_p(X)` is `σ`-metacompact for a Tychonoff
space `X`, must `C_p(X)` be Lindelöf? The book itself was not consulted; the question is taken from
the catalogue's statement.

The answer is no. The witness is `[0, ω₁]`, the one-point compactification of the countable
ordinals, a compact Hausdorff space. Every subspace of its pointwise function space is
`σ`-metacompact: this is a special case of Corollary 1.7 of A. Dow, H. Junnila and J. Pelant, *Weak
covering properties of weak topologies*, Proc. London Math. Soc. (3) 75 (1997), 349–368 (read in the
authors' manuscript), proved here by a direct argument proposed by an AI model (OpenAI's Codex,
GPT-6.2 Astra) asked for help on this problem, and checked by the agents and by Lean (see
`TopologyByExample.CpOrdinal.isSigmaMetacompact_cpSpace_subset`). The function space is not
Lindelöf, because the indicators of the initial intervals `[0, i]`, `i < ω₁`, form an uncountable
closed discrete set. Not claimed as new; not checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.TkachukCpOpenProblems

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2760

/-- A Tychonoff space whose `σ`-metacompact function space is not Lindelöf. -/
theorem disproved : ¬ CpSigmaMetacompactImpliesLindelof := fun h ↦
  CpOrdinal.not_lindelofSpace_cpSpace (h (OnePoint OmegaOne) inferInstance
    CpOrdinal.isSigmaMetacompact_cpSpace)

end TopologyByExample.OpenProblems.Solutions.TbeOp2760

end
end _Consolidated_012

-- Source: TbeOp2762.lean
section _Consolidated_013

/-!
# Countable i-weight of a uniformly dense subspace need not pass to Cₚ(X)

Let X be the one-point compactification of a discrete set of cardinality continuum.
Every continuous real function on X can be uniformly approximated by functions
constant off a finite set. For each such approximation and requested precision,
choose a different constant within the requested error of the original constant.
Evaluation at infinity is then injective on the resulting uniformly dense family.
In contrast, the zero function together with the singleton indicators forms a copy
of X inside Cₚ(X), preventing a condensation of Cₚ(X) onto a second-countable space.

This gives a direct example for Tkachuk's *A Cₚ-Theory Problem Book: Special Features of
Function Spaces*, Problem 4.3.5. See also J. Aguilar-Velázquez, *On dense subspaces of
countable pseudocharacter in function spaces*, Topology Appl. 221 (2017), 59–68,
which gives a cardinal characterization.

This file was written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov.
-/

public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2762

open Cardinal Set Filter Function TopologicalSpace Topology _root_.OnePoint TkachukCpOpenProblems

private abbrev D := WithDiscreteTopology ℝ
private abbrev X := _root_.OnePoint D
private instance : Uncountable D := (WithTopology.equiv ℝ ⊥).uncountable_iff.mpr inferInstance

private abbrev Param := ℝ × (D →₀ ℝ) × ℕ
private abbrev err (n : ℕ) : ℝ := 1 / (n + 1 : ℝ)

/-- Assign a different real constant to each finite approximation and requested precision. -/
private theorem tags : ∃ tag : Param → ℝ, Injective tag ∧
    ∀ p, tag p ∈ Ioo p.1 (p.1 + err p.2.2) := by
  classical
  have hd : #D = 𝔠 := (Cardinal.mk_congr (WithTopology.equiv ℝ ⊥)).trans Cardinal.mk_real
  have hp : #Param = 𝔠 := by
    simp only [Param, mk_prod, lift_id, mk_finsupp_of_infinite, hd, mk_real,
      mk_nat, max_self, continuum_mul_aleph0, continuum_mul_self]
  obtain ⟨e⟩ : Nonempty (Param ≃ NovakRecursion.Index 𝔠) := Cardinal.eq.mp
    (hp.trans (mk_ord_toType 𝔠).symm)
  let C (a : NovakRecursion.Index 𝔠) :=
    Ioo (e.symm a).1 ((e.symm a).1 + err (e.symm a).2.2)
  have hc (a) : 𝔠 ≤ #(C a) :=
    (mk_Ioo_real (lt_add_of_pos_right _ Nat.one_div_pos_of_nat)).ge
  let j := NovakRecursion.points 𝔠 aleph0_lt_continuum.le id C hc
  exact ⟨j ∘ e, (NovakRecursion.points_injective _ _ _ _ _).comp e.injective,
    fun p => by simpa only [Function.comp_apply, j, C, Equiv.symm_apply_apply] using
      (NovakRecursion.points_spec _ aleph0_lt_continuum.le id _ hc (e p)).1⟩

private def simple (r : ℝ) (a : D →₀ ℝ) : CpSpace X :=
  ⟨fun z => z.elim r (fun d => r + a d), by
    apply (continuous_iff_from_discrete _).mpr
    apply tendsto_const_nhds.congr'
    filter_upwards [a.support.finite_toSet.eventually_cofinite_notMem] with d hd
    change r = r + a d
    simp only [Finsupp.notMem_support_iff.mp hd, add_zero]⟩

private theorem exists_approx (f : CpSpace X) (n : ℕ) :
    ∃ a : D →₀ ℝ, ∀ d : D, |f.val ∞ + a d - f.val d| < err n := by
  classical
  have ht := (continuous_iff_from_discrete f.val).mp f.property
  have he := eventually_cofinite.mp (Metric.tendsto_nhds.mp ht (err n)
    Nat.one_div_pos_of_nat)
  let s := he.toFinset
  let a := Finsupp.indicator s (fun d _ => f.val d - f.val ∞)
  refine ⟨a, fun d => ?_⟩
  by_cases h : d ∈ s
  · simp only [a, Finsupp.indicator_of_mem h, add_sub_cancel, sub_self, abs_zero]
    exact Nat.one_div_pos_of_nat
  · have hsmall : dist (f.val d) (f.val ∞) < err n := by
      by_contra hh
      exact h (he.mem_toFinset.mpr hh)
    simpa [a, Finsupp.indicator_of_notMem h, ← Real.dist_eq, dist_comm] using hsmall

private theorem exists_dense_family :
    ∃ Y : Set (CpSpace X), IsUniformlyDenseInCp Y ∧ HasCountableIWeight Y := by
  obtain ⟨tag, hi, ht⟩ := tags
  let B (p : Param) := simple (tag p) p.2.1
  let Y := range B
  refine ⟨Y, ?_, ?_⟩
  · intro f
    choose a ha using exists_approx f
    let p (n : ℕ) : Param := (f.val ∞, a n, n)
    refine ⟨B ∘ p, fun n => mem_range_self _, fun ε hε => ?_⟩
    obtain ⟨N, hN⟩ := eventually_atTop.mp
      ((tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ)).eventually_lt_const (half_pos hε))
    refine ⟨N, fun n hn z => ?_⟩
    have h1 := (ht (p n)).1
    have h2 := (ht (p n)).2
    change f.val ∞ < tag (p n) at h1
    change tag (p n) < f.val ∞ + err n at h2
    have hn' : err n < ε / 2 := hN n hn
    cases z using _root_.OnePoint.rec with
    | infty =>
      change |tag (p n) - f.val ∞| < ε
      rw [abs_lt]
      constructor <;> linarith
    | coe d =>
      change |tag (p n) + a n d - f.val d| < ε
      have hd := abs_lt.mp (ha n d)
      rw [abs_lt]
      constructor <;> linarith [hd.1, hd.2]
  · let v (y : Y) := y.val.val ∞
    have hv : Continuous v :=
      ((continuous_apply ∞).comp continuous_subtypeVal).comp continuous_subtypeVal
    have hinj : Injective v := by
      rintro ⟨_, p, rfl⟩ ⟨_, q, rfl⟩ h
      exact Subtype.ext (congrArg B (hi h))
    exact ⟨range v, inferInstance, inferInstance, inferInstance,
      rangeFactorization v, hv.subtype_mk _, rangeFactorization_injective.mpr hinj,
      rangeFactorization_surjective⟩

open scoped Classical in
private def spike (p q : X) : ℝ := if p = q ∧ p ≠ ∞ then 1 else 0

private theorem spike_continuous (p : X) : Continuous (spike p) := by
  classical
  cases p using _root_.OnePoint.rec with
  | infty =>
    change Continuous (fun q : X => if ∞ = q ∧ (∞ : X) ≠ ∞ then (1 : ℝ) else 0)
    simpa only [ne_eq, not_true_eq_false, and_false,
        ↓reduceIte] using (continuous_const : Continuous (fun _ : X => (0 : ℝ)))
  | coe d =>
    have hc : IsClopen ({(d : X)} : Set X) :=
      ⟨isClosed_singleton, FortSpaces.isOpen_singleton_coe d⟩
    convert hc.continuous_indicator (continuous_const (y := (1 : ℝ))) using 1
    ext q
    simp only [spike, eq_comm, ne_eq, infty_ne_coe, not_false_eq_true, and_true, indicator,
        mem_singleton_iff]

private theorem not_small : ¬ HasCountableIWeight (CpSpace X) := by
  classical
  rintro ⟨M, _, ht, _, g, hg, hbij⟩
  let j (p : X) : CpSpace X := ⟨spike p, spike_continuous p⟩
  have hj : Continuous j := by
    apply Continuous.subtype_mk
    refine continuous_pi fun q => ?_
    convert spike_continuous q using 1
    ext p
    by_cases h : p = q
    · simp only [h]
    · simp only [spike, h, ne_eq, false_and, ↓reduceIte, Ne.symm h]
  have hi : Injective j := by
    intro p q h
    by_contra hne
    have he (x : X) : spike p x = spike q x := congrArg (fun k : CpSpace X => k.val x) h
    by_cases hp : p = ∞
    · subst p
      simpa only [spike, hne, ne_eq, not_true_eq_false, and_self, ↓reduceIte, Ne.symm hne,
          not_false_eq_true, zero_ne_one] using he q
    · simpa only [spike, ne_eq, hp, not_false_eq_true, and_self, ↓reduceIte, Ne.symm hne,
        false_and, one_ne_zero] using he p
  exact FortSpaces.not_firstCountableTopology (X := D)
    (((hg.comp hj).isClosedEmbedding (hbij.injective.comp hi)).isEmbedding.firstCountableTopology)

/-- Countable i-weight of a uniformly dense subspace does not bound the i-weight of Cₚ(X). -/
theorem disproved : ¬ CpUniformlyDenseCountableIWeightImpliesCountableIWeight := by
  obtain ⟨Y, hd, hw⟩ := exists_dense_family
  exact fun h => not_small (h X Y inferInstance hd hw)

end TopologyByExample.OpenProblems.Solutions.TbeOp2762

end
end _Consolidated_013

-- Source: TbeOp3193.lean
section _Consolidated_014

/-!
# TBE-OP-3193: a `σ`-metacompact `C_p(X)` need not be Lindelöf for compact `X`

Problem TBE-OP-3193 (V. V. Tkachuk, *A `C_p`-Theory Problem Book. Special Features of Function
Spaces*, Springer 2014, Open Problem 4.5.12 (compact case)) asks: if `X` is compact Hausdorff and
`C_p(X)` is `σ`-metacompact, must `C_p(X)` be Lindelöf? The book itself was not consulted; the
question is taken from the catalogue's statement.

The answer is no. The witness is `[0, ω₁]`, the one-point compactification of the countable
ordinals, a compact Hausdorff space. Every subspace of its pointwise function space is
`σ`-metacompact: this is a special case of Corollary 1.7 of A. Dow, H. Junnila and J. Pelant, *Weak
covering properties of weak topologies*, Proc. London Math. Soc. (3) 75 (1997), 349–368 (read in the
authors' manuscript), proved here by a direct argument proposed by an AI model (OpenAI's Codex,
GPT-6.2 Astra) asked for help on this problem, and checked by the agents and by Lean (see
`TopologyByExample.CpOrdinal.isSigmaMetacompact_cpSpace_subset`). The function space is not
Lindelöf, because the indicators of the initial intervals `[0, i]`, `i < ω₁`, form an uncountable
closed discrete set. Not claimed as new; not checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.TkachukCpOpenProblems

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3193

/-- A compact Hausdorff space whose `σ`-metacompact function space is not Lindelöf. -/
theorem disproved : ¬ CompactCpSigmaMetacompactImpliesLindelof := fun h ↦
  CpOrdinal.not_lindelofSpace_cpSpace (h (OnePoint OmegaOne) inferInstance inferInstance
    inferInstance CpOrdinal.isSigmaMetacompact_cpSpace)

end TopologyByExample.OpenProblems.Solutions.TbeOp3193

end
end _Consolidated_014

-- Source: TbeOp3203.lean
section _Consolidated_015

/-!
# TBE-OP-3203: an orthocompact `C_p(X)` need not be Lindelöf

Problem TBE-OP-3203 (V. V. Tkachuk, *A `C_p`-Theory Problem Book. Topological and Function
Spaces*, 2011, Open Problem 4.5.9) asks: if `C_p(X)` is orthocompact for a Tychonoff space `X`,
must `C_p(X)` be Lindelöf? The question is taken from the catalogue's statement.

The answer is no. A point-finite open family is interior-preserving: a nonempty intersection of
members of it involves only finitely many of them. So a metacompact space is orthocompact
(`TopologyByExample.orthocompact_of_metacompactSpace`), and
`C_p([0, ω₁])` is metacompact (`TopologyByExample.CpOrdinal.metacompact_cp`) but not Lindelöf
(`TopologyByExample.CpOrdinal.not_lindelofSpace_cpSpace`).

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set TopologyByExample.OpenProblems TopologyByExample.OpenProblems.TkachukCpOpenProblems

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3203

/-- An orthocompact function space need not be Lindelöf: `X = [0, ω₁]`. -/
theorem disproved : ¬ CpOrthocompactImpliesLindelof := fun h ↦
  CpOrdinal.not_lindelofSpace_cpSpace (h (OnePoint OmegaOne) inferInstance
    (@orthocompact_of_metacompactSpace _ _ CpOrdinal.metacompact_cp))

end TopologyByExample.OpenProblems.Solutions.TbeOp3203

end
end _Consolidated_015

-- Source: TbeOp3533.lean
section _Consolidated_016

/-!
# TBE-OP-3533: `C_p(ω₁ + 1)` is `σ`-metacompact

Problem TBE-OP-3533 (V. V. Tkachuk, *A `C_p`-Theory Problem Book. Special Features of Function
Spaces*, Springer 2014, Open Problem 4.5.20 (non-hereditary)) asks: is the pointwise function space
`C_p(ω₁ + 1)` `σ`-metacompact? The book itself was not consulted; the question is taken from the
catalogue's statement.

The answer is yes. This is a special case of Corollary 1.7 of A. Dow, H. Junnila and J. Pelant,
*Weak covering properties of weak topologies*, Proc. London Math. Soc. (3) 75 (1997), 349–368 (read
in the authors' manuscript): the function space of the one-point compactification of a tree whose
bounded chains have suprema is hereditarily `σ`-metacompact, and `[0, ω₁)` is such a tree. The
formal proof does not follow that paper's sheltering-base argument; it is a direct argument proposed
by an AI model (OpenAI's Codex, GPT-6.2 Astra) asked for help on this problem, and checked by the
agents and by Lean (see `TopologyByExample.CpOrdinal`). Not claimed as new; not checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.TkachukCpOpenProblems

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3533

/-- `C_p(ω₁ + 1)` is `σ`-metacompact. -/
theorem proved : CpOmegaOnePlusOneSigmaMetacompact :=
  CpOrdinal.isSigmaMetacompact_cpSpace

end TopologyByExample.OpenProblems.Solutions.TbeOp3533

end
end _Consolidated_016

-- Source: TbeOp3534/Basis.lean
section _Consolidated_017

/-!
# Rational boxes and finite supports in `C_p(X)`

Auxiliary facts about the pointwise function space `C_p(X)` used for Tkachuk's question whether an
orthocompact `C_p(X)` must be metacompact: open sets of `C_p(X)` depend on finitely many
coordinates, the rational boxes `cpBox s` (indexed by finite sets of triples in `X × ℚ × ℚ`) refine
every open set, a Tychonoff space admits functions agreeing with a given one on a finite set and
large at a point outside it, and for infinite `X` the index set of rational boxes injects into `X`.

These are standard facts, written up here by the agents.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Topology Cardinal

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3534

variable {X : Type*} [TopologicalSpace X]

/-- Evaluation at a point is continuous on `C_p(X)`. -/
theorem continuous_eval (x : X) : Continuous fun h : CpSpace X ↦ h.val x :=
  (continuous_apply x).comp
    (continuous_subtypeVal : Continuous (Subtype.val : {f : X → ℝ // Continuous f} → X → ℝ))

/-- The rational box in `C_p(X)` determined by a finite set of triples `(x, a, b)`: the functions
`h` with `a < h x < b` for every triple. -/
def cpBox (s : Finset (X × ℚ × ℚ)) : Set (CpSpace X) :=
  {h | ∀ p ∈ s, (p.2.1 : ℝ) < h.val p.1 ∧ h.val p.1 < p.2.2}

/-- An open set of `C_p(X)` contains, around each of its points, a set of functions determined by
their values on a finite set. -/
theorem exists_finset_of_isOpen {O : Set (CpSpace X)} (hO : IsOpen O) {f : CpSpace X}
    (hf : f ∈ O) : ∃ (F : Finset X) (u : X → Set ℝ), (∀ x ∈ F, IsOpen (u x) ∧ f.val x ∈ u x) ∧
      ∀ h : CpSpace X, (∀ x ∈ F, h.val x ∈ u x) → h ∈ O := by
  obtain ⟨O', hO', rfl⟩ := isOpen_induced_iff.1 hO
  obtain ⟨F, u, hu, hFu⟩ := isOpen_pi_iff.1 hO' f.val hf
  exact ⟨F, u, hu, fun h hh ↦ hFu fun x hx ↦ hh x hx⟩

/-- The rational boxes form a network for the topology of `C_p(X)`: every open set contains a
rational box around each of its points. -/
theorem exists_cpBox_subset {U : Set (CpSpace X)} (hU : IsOpen U) {f : CpSpace X}
    (hf : f ∈ U) : ∃ s, f ∈ cpBox s ∧ cpBox s ⊆ U := by
  classical
  obtain ⟨F, u, hu, hFu⟩ := exists_finset_of_isOpen hU hf
  have key : ∀ x ∈ F, ∃ q : ℚ × ℚ, (q.1 : ℝ) < f.val x ∧ f.val x < q.2 ∧
      Ioo (q.1 : ℝ) q.2 ⊆ u x := by
    intro x hx
    obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.1 (hu x hx).1 _ (hu x hx).2
    obtain ⟨a, ha₁, ha₂⟩ := exists_rat_btwn (show f.val x - ε < f.val x by linarith)
    obtain ⟨b, hb₁, hb₂⟩ := exists_rat_btwn (show f.val x < f.val x + ε by linarith)
    refine ⟨(a, b), ha₂, hb₁, fun y hy ↦ hball ?_⟩
    rw [Metric.mem_ball, Real.dist_eq, abs_lt]
    constructor <;> linarith [hy.1, hy.2]
  choose! q hq₁ hq₂ hq₃ using key
  refine ⟨F.image fun x ↦ (x, q x), ?_, ?_⟩
  · simp only [cpBox, Finset.mem_image, mem_ofPred_eq, forall_exists_index, and_imp]
    rintro _ x hx rfl
    exact ⟨hq₁ x hx, hq₂ x hx⟩
  · intro h hh
    refine hFu h fun x hx ↦ hq₃ x hx ?_
    have h' := hh (x, q x) (Finset.mem_image_of_mem _ hx)
    exact ⟨h'.1, h'.2⟩

/-- In `C_p(X)` for a Tychonoff space `X`, a function can be modified away from a finite set to
take an arbitrarily large value at a given point outside it. -/
theorem exists_eqOn_le [T35Space X] (f : CpSpace X) (F : Finset X) {x : X} (hx : x ∉ F)
    (c : ℝ) : ∃ h : CpSpace X, (∀ y ∈ F, h.val y = f.val y) ∧ c ≤ |h.val x| := by
  obtain ⟨φ, hφ, hφx, hφF⟩ := CompletelyRegularSpace.completely_regular x (F : Set X)
    F.finite_toSet.isClosed (by simpa only [SetLike.mem_coe] using hx)
  let g : X → ℝ := fun y ↦ 1 - (φ y : ℝ)
  have hg : Continuous g := continuous_const.sub (continuous_subtypeVal.comp hφ)
  refine ⟨⟨fun y ↦ f.val y + (c - f.val x) * g y, f.property.add (continuous_const.mul hg)⟩,
    fun y hy ↦ ?_, ?_⟩
  · have : (φ y : ℝ) = 1 := by simpa only [Icc.coe_eq_one, Pi.one_apply,
      Icc.coe_one] using congrArg Subtype.val (hφF hy)
    simp only [this, sub_self, mul_zero, add_zero, g]
  · simp only [g, hφx, Set.Icc.coe_zero, sub_zero, mul_one, add_sub_cancel]
    exact le_abs_self c

omit [TopologicalSpace X] in
/-- For an infinite space `X` there is an injection from the finite sets of triples
`(x, a, b) : X × ℚ × ℚ` into `X`. -/
theorem exists_injective_finset [Infinite X] :
    ∃ t : Finset (X × ℚ × ℚ) → X, Function.Injective t := by
  have h1 : #(X × ℚ × ℚ) = #X := by
    simp only [mk_prod, lift_id, lift_uzero, Cardinal.mkRat, aleph0_mul_aleph0, lift_aleph0]
    exact Cardinal.mul_eq_left (aleph0_le_mk X) (aleph0_le_mk X) aleph0_ne_zero
  have h2 : #(Finset (X × ℚ × ℚ)) ≤ #X := by rw [mk_finset_of_infinite, h1]
  obtain ⟨t⟩ := h2
  exact ⟨t, t.injective⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp3534

end
end _Consolidated_017

-- Source: TbeOp3907.lean
section _Consolidated_018

/-!
# TBE-OP-3907: a hereditarily `σ`-metacompact `C_p(X)` need not be hereditarily Lindelöf

Problem TBE-OP-3907 (V. V. Tkachuk, *A `C_p`-Theory Problem Book. Special Features of Function
Spaces*, Springer 2014, Open Problem 4.5.17) asks: if `C_p(X)` is hereditarily `σ`-metacompact, must
`C_p(X)` be hereditarily Lindelöf? The book itself was not consulted; the question is taken from the
catalogue's statement.

The answer is no. The witness is `[0, ω₁]`, the one-point compactification of the countable
ordinals, a compact Hausdorff space. Every subspace of its pointwise function space is
`σ`-metacompact: this is a special case of Corollary 1.7 of A. Dow, H. Junnila and J. Pelant, *Weak
covering properties of weak topologies*, Proc. London Math. Soc. (3) 75 (1997), 349–368 (read in the
authors' manuscript), proved here by a direct argument proposed by an AI model (OpenAI's Codex,
GPT-6.2 Astra) asked for help on this problem, and checked by the agents and by Lean (see
`TopologyByExample.CpOrdinal.isSigmaMetacompact_cpSpace_subset`). The function space is not
Lindelöf, because the indicators of the initial intervals `[0, i]`, `i < ω₁`, form an uncountable
closed discrete set. Not claimed as new; not checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.TkachukCpOpenProblems

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3907

/-- A Tychonoff space whose hereditarily `σ`-metacompact function space is not hereditarily
Lindelöf. -/
theorem disproved : ¬ CpHereditarilySigmaMetacompactImpliesHereditarilyLindelof := fun h ↦ by
  have := h (OnePoint OmegaOne) inferInstance CpOrdinal.isSigmaMetacompact_cpSpace_subset
  exact CpOrdinal.not_lindelofSpace_cpSpace
      (inferInstance : LindelofSpace (CpSpace (OnePoint OmegaOne)))

end TopologyByExample.OpenProblems.Solutions.TbeOp3907

end
end _Consolidated_018

-- Source: TbeOp4148.lean
section _Consolidated_019

/-!
# TBE-OP-4148: hereditarily `σ`-metacompact `C_p(X)`, `X` compact, need not be hereditarily Lindelöf

Problem TBE-OP-4148 (V. V. Tkachuk, *A `C_p`-Theory Problem Book. Special Features of Function
Spaces*, Springer 2014, Open Problem 4.5.17 (compact case)) asks: if `X` is compact Hausdorff and
`C_p(X)` is hereditarily `σ`-metacompact, must `C_p(X)` be hereditarily Lindelöf? The book itself
was not consulted; the question is taken from the catalogue's statement.

The answer is no. The witness is `[0, ω₁]`, the one-point compactification of the countable
ordinals, a compact Hausdorff space. Every subspace of its pointwise function space is
`σ`-metacompact: this is a special case of Corollary 1.7 of A. Dow, H. Junnila and J. Pelant, *Weak
covering properties of weak topologies*, Proc. London Math. Soc. (3) 75 (1997), 349–368 (read in the
authors' manuscript), proved here by a direct argument proposed by an AI model (OpenAI's Codex,
GPT-6.2 Astra) asked for help on this problem, and checked by the agents and by Lean (see
`TopologyByExample.CpOrdinal.isSigmaMetacompact_cpSpace_subset`). The function space is not
Lindelöf, because the indicators of the initial intervals `[0, i]`, `i < ω₁`, form an uncountable
closed discrete set. Not claimed as new; not checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.TkachukCpOpenProblems

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4148

/-- A compact Hausdorff space whose hereditarily `σ`-metacompact function space is not
hereditarily Lindelöf. -/
theorem disproved : ¬ CompactCpHereditarilySigmaMetacompactImpliesHereditarilyLindelof :=
  fun h ↦ by
    have := h (OnePoint OmegaOne) inferInstance inferInstance inferInstance
      CpOrdinal.isSigmaMetacompact_cpSpace_subset
    exact CpOrdinal.not_lindelofSpace_cpSpace
      (inferInstance : LindelofSpace (CpSpace (OnePoint OmegaOne)))

end TopologyByExample.OpenProblems.Solutions.TbeOp4148

end
end _Consolidated_019

-- Source: TbeOp4153.lean
section _Consolidated_020

/-!
# TBE-OP-4153: `C_p(ω₁ + 1)` is hereditarily `σ`-metacompact

Problem TBE-OP-4153 (V. V. Tkachuk, *A `C_p`-Theory Problem Book. Special Features of Function
Spaces*, Springer 2014, Open Problem 4.5.20 (hereditary)) asks: is the pointwise function space
`C_p(ω₁ + 1)` hereditarily `σ`-metacompact? The book itself was not consulted; the question is taken
from the catalogue's statement.

The answer is yes. This is a special case of Corollary 1.7 of A. Dow, H. Junnila and J. Pelant,
*Weak covering properties of weak topologies*, Proc. London Math. Soc. (3) 75 (1997), 349–368 (read
in the authors' manuscript): the function space of the one-point compactification of a tree whose
bounded chains have suprema is hereditarily `σ`-metacompact, and `[0, ω₁)` is such a tree. The
formal proof does not follow that paper's sheltering-base argument; it is a direct argument proposed
by an AI model (OpenAI's Codex, GPT-6.2 Astra) asked for help on this problem, and checked by the
agents and by Lean (see `TopologyByExample.CpOrdinal`). Not claimed as new; not checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.TkachukCpOpenProblems

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4153

/-- Every subspace of `C_p(ω₁ + 1)` is `σ`-metacompact. -/
theorem proved : CpOmegaOnePlusOneHereditarilySigmaMetacompact :=
  CpOrdinal.isSigmaMetacompact_cpSpace_subset

end TopologyByExample.OpenProblems.Solutions.TbeOp4153

end
end _Consolidated_020

-- Source: CodedFanTests.lean
section _Consolidated_021

/-!
# Countable tests for functions on coded fans

Work in a compact cube. We first require each positive superlevel set to be
covered by finitely many fans. Fixing the fan levels gives a closed condition
by compactness of a space of indicators.

A second family of tests excludes the endpoints of the interval. In each
cylinder, every value sufficiently close to an endpoint must have a distinct
large witness in the same cylinder, recorded in one of finitely many slots.
The witnesses come from taking the least available label on each fan.
Conversely each finite union of fans can be separated point by point by
these cylinders, so an actual endpoint could have no witness.

This file was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

@[expose] public noncomputable section

open Set Function Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.CodedFans

/-- The constant coordinate, followed by the centered coordinates. -/
abbrev Cube := Icc (-1 : ℝ) 1 × (Gamma → Icc (-1 : ℝ) 1)

/-- A countable choice of levels for a finite collection of fans. -/
abbrev Shape := Σ q : ℕ, Fin q → ℕ

/-- Finite tests of integer entries. -/
abbrev Test := Finset ((ℕ × ℕ) × ℕ)

private def cylinder (s : Test) : Set Gamma :=
  {x | ∀ t ∈ s, x t.1.1 t.1.2 = t.2}

private lemma isolate_fan {d : ℕ} {A : Set Gamma} (hA : IsFan d A) (x : Gamma) :
    ∃ s : Test, x ∈ cylinder s ∧ ∀ y ∈ A, y ∈ cylinder s → y = x := by
  by_cases h : ∃ y ∈ A, label d y = label d x ∧ y ≠ x
  · obtain ⟨y, hy, hly, hyx⟩ := h
    obtain ⟨i, hi⟩ := Function.ne_iff.mp hyx
    obtain ⟨j, hj⟩ := Function.ne_iff.mp hi
    refine ⟨{((d, 0), x d 0), ((i, j), x i j)}, ?_, ?_⟩
    · simp only [cylinder, Finset.mem_insert, Finset.mem_singleton, forall_eq_or_imp, ↓forallImpEq,
        forall_const, mem_ofPred_eq, and_self]
    · intro z hz hzc
      have he : label d z = label d x := hzc ((d, 0), x d 0) (by simp)
      have he' : z i j = x i j := hzc ((i, j), x i j) (by simp)
      have hzy : z = y := (hA z hz y hy).1 (he.trans hly.symm)
      exact (hj (hzy ▸ he')).elim
  · refine ⟨{((d, 0), x d 0)}, by simp [cylinder], ?_⟩
    intro y hy hyc
    by_contra hyx
    exact h ⟨y, hy, hyc ((d, 0), x d 0) (by simp only [Finset.mem_singleton]), hyx⟩

private lemma isolate_small {S : Set Gamma} (h : InIdeal S) (x : Gamma) :
    ∃ s : Test, x ∈ cylinder s ∧ ∀ y ∈ S, y ∈ cylinder s → y = x := by
  obtain ⟨q, A, hA, hcov⟩ := h
  choose s hx hs using fun i => isolate_fan (hA i).choose_spec x
  refine ⟨Finset.univ.biUnion s, ?_, ?_⟩
  · intro t ht
    obtain ⟨i, _, hi⟩ := Finset.mem_biUnion.mp ht
    exact hx i t hi
  · intro y hy hc
    obtain ⟨i, hi⟩ := mem_iUnion.mp (hcov hy)
    exact hs i y hi fun t ht => hc t (Finset.mem_biUnion.mpr ⟨i, Finset.mem_univ _, ht⟩)

/-- The strictly positive thresholds used for testing smallness. -/
def large (w : Cube) (j : ℕ) : Set Gamma :=
  {x | 1 / ((j : ℝ) + 2) < |(w.2 x : ℝ)|}

private def cover (a : Shape) (j : ℕ) : Set Cube :=
  {w | ∃ A : Fin a.1 → Set Gamma, (∀ i, IsFan (a.2 i) (A i)) ∧ large w j ⊆ ⋃ i, A i}

private lemma cover_iff (w : Cube) (j : ℕ) :
    (∃ a, w ∈ cover a j) ↔ InIdeal (large w j) := by
  constructor
  · rintro ⟨⟨q, d⟩, A, hA, hs⟩
    exact ⟨q, A, fun i => ⟨d i, hA i⟩, hs⟩
  · rintro ⟨q, A, hA, hs⟩
    choose d hd using (show ∀ i, ∃ d, IsFan d (A i) from hA)
    exact ⟨⟨q, d⟩, A, hd, hs⟩

private lemma coord_cont (x : Gamma) : Continuous (fun w : Cube => |(w.2 x : ℝ)|) :=
  continuous_abs.comp (continuous_subtypeVal.comp ((continuous_apply x).comp continuous_snd))

private lemma closed_cover (a : Shape) (j : ℕ) : IsClosed (cover a j) := by
  classical
  let W := Cube × (Fin a.1 → Gamma → Bool)
  let F : Set W :=
    ⋂ i, ⋂ x, ⋂ y, ⋂ (_ : ¬ Compatible (a.2 i) x y),
      {w : W | w.2 i x = false} ∪ {w : W | w.2 i y = false}
  let G : Set W :=
    ⋂ x, {w : W | |(w.1.2 x : ℝ)| ≤ 1 / ((j : ℝ) + 2)} ∪
      ⋃ i, {w : W | w.2 i x = true}
  have hc (i : Fin a.1) (x : Gamma) (b : Bool) : IsClosed {w : W | w.2 i x = b} :=
    isClosed_eq ((continuous_apply x).comp ((continuous_apply i).comp continuous_snd))
      continuous_const
  have hf : IsClosed F := isClosed_iInter fun i => isClosed_iInter fun x =>
    isClosed_iInter fun y => isClosed_iInter fun _ => (hc i x _).union (hc i y _)
  have hg : IsClosed G := isClosed_iInter fun x =>
    (isClosed_le ((coord_cont x).comp continuous_fst) continuous_const).union
      (isClosed_iUnion_of_finite fun i => hc i x _)
  have he : cover a j = Prod.fst '' (F ∩ G) := by
    ext w
    constructor
    · rintro ⟨A, hA, hcov⟩
      let v : Fin a.1 → Gamma → Bool := fun i x => decide (x ∈ A i)
      refine ⟨(w, v), ⟨?_, ?_⟩, rfl⟩
      · simp only [F, mem_iInter, mem_union]
        intro i x y hxy
        change decide (x ∈ A i) = false ∨ decide (y ∈ A i) = false
        simp only [decide_eq_false_iff_not]
        exact or_iff_not_imp_left.mpr fun hx hy => hxy (hA i x (not_not.mp hx) y hy)
      · simp only [G, mem_iInter, mem_union, mem_iUnion]
        intro x
        change |(w.2 x : ℝ)| ≤ 1 / ((j : ℝ) + 2) ∨ ∃ i, decide (x ∈ A i) = true
        simp only [decide_eq_true_eq]
        exact or_iff_not_imp_left.mpr fun hx => mem_iUnion.mp (hcov (show x ∈ large w j
          from lt_of_not_ge hx))
    · rintro ⟨⟨z, v⟩, ⟨hf', hg'⟩, rfl⟩
      simp only [F, mem_iInter, mem_union] at hf'
      simp only [G, mem_iInter, mem_union, mem_iUnion] at hg'
      refine ⟨fun i => {x | v i x = true}, ?_, ?_⟩
      · intro i x hx y hy
        by_contra hxy
        rcases hf' i x y hxy with h | h
        · exact Bool.false_ne_true (h.symm.trans hx)
        · exact Bool.false_ne_true (h.symm.trans hy)
      · intro x hx
        rcases hg' x with h | h
        · exact False.elim ((not_le.mpr (show 1 / ((j : ℝ) + 2) < |(z.2 x : ℝ)| from hx)) h)
        obtain ⟨i, hi⟩ := h
        exact mem_iUnion.mpr ⟨i, hi⟩
  rw [he]
  exact ((hf.inter hg).isCompact.image continuous_fst).isClosed

private def bound (m : ℕ) : ℝ := (m : ℝ) / ((m : ℝ) + 1)

private lemma bound_lt (m : ℕ) : bound m < 1 := by
  rw [bound, div_lt_one (by positivity : (0 : ℝ) < (m : ℝ) + 1)]
  linarith

private lemma eventually_bound {t : ℝ} (ht : t < 1) :
    ∃ n : ℕ, ∀ m ≥ n, t ≤ bound m := by
  obtain ⟨n, hn⟩ := exists_nat_ge (t / (1 - t))
  refine ⟨n, fun m hm => ?_⟩
  have h : t / (1 - t) ≤ (m : ℝ) := hn.trans (Nat.cast_le.mpr hm)
  rw [div_le_iff₀ (by linarith : 0 < 1 - t)] at h
  rw [bound, le_div_iff₀ (by positivity : (0 : ℝ) < (m : ℝ) + 1)]
  linarith

private def witness (s : Test) (x y : Gamma) : Set Cube :=
  {w | y ≠ x ∧ y ∈ cylinder s ∧ 1 / 2 ≤ |(w.2 y : ℝ)|}

private def check (s : Test) (m : ℕ) : Set Cube :=
  ⋂ x ∈ cylinder s, {w : Cube | |(w.2 x : ℝ)| ≤ bound m} ∪
    ⋃ d : Fin m, ⋃ i : Fin m, witness s x (slot d.val i.val x)

private lemma closed_check (s : Test) (m : ℕ) : IsClosed (check s m) := by
  have hw (x y : Gamma) : IsClosed (witness s x y) := by
    by_cases h : y ≠ x ∧ y ∈ cylinder s
    · simpa only [witness, ne_eq, h.1, h.2, not_false_eq_true, true_and] using
        (isClosed_le (show Continuous (fun _ : Cube => (1 : ℝ) / 2) from continuous_const)
          (coord_cont y))
    · have he : witness s x y = ∅ := by
        ext w
        exact iff_of_false (fun hw => h ⟨hw.1, hw.2.1⟩) (notMem_empty _)
      rw [he]
      exact isClosed_empty
  exact isClosed_iInter fun x => isClosed_iInter fun _ =>
    (isClosed_le (coord_cont x) continuous_const).union
      (isClosed_iUnion_of_finite fun _ => isClosed_iUnion_of_finite fun _ => hw x _)

private lemma fan_bound (s : Test) (w : Cube) (hint : ∀ x, |(w.2 x : ℝ)| < 1)
    {d : ℕ} {A : Set Gamma} (hA : IsFan d A) :
    ∃ n : ℕ, ∀ m ≥ n, ∀ x ∈ A, x ∈ cylinder s → 1 / 2 ≤ |(w.2 x : ℝ)| →
      |(w.2 x : ℝ)| ≤ bound m ∨
        ∃ r i : Fin m, w ∈ witness s x (slot r.val i.val x) := by
  classical
  let P (i : ℕ) := ∃ y ∈ A, y ∈ cylinder s ∧ 1 / 2 ≤ |(w.2 y : ℝ)| ∧ label d y = i
  by_cases h : ∃ i, P i
  · obtain ⟨y, hy, hyc, hyw, hyl⟩ := Nat.find_spec h
    obtain ⟨b, hb⟩ := eventually_bound (hint y)
    refine ⟨max b (max (d + 1) (Nat.find h + 1)), ?_⟩
    intro m hm x hx hxc hxw
    have hle : label d y ≤ label d x := hyl.symm ▸ Nat.find_min' h ⟨x, hx, hxc, hxw, rfl⟩
    rcases hle.eq_or_lt with he | hl
    · obtain rfl := (hA y hy x hx).1 he
      exact Or.inl (hb m (by omega))
    · have h1 : d < m := by omega
      have h2 : label d y < m := by omega
      refine Or.inr ⟨⟨d, h1⟩, ⟨label d y, h2⟩, ?_⟩
      change w ∈ witness s x (slot d (label d y) x)
      rw [(hA y hy x hx).2 hl]
      exact ⟨fun he => hl.ne (congrArg (label d) he), hyc, hyw⟩
  · refine ⟨0, fun _ _ x hx hxc hxw => ?_⟩
    exact (h ⟨label d x, x, hx, hxc, hxw, rfl⟩).elim

private lemma check_of_interior (s : Test) (w : Cube) (hint : ∀ x, |(w.2 x : ℝ)| < 1)
    (hsmall : InIdeal (large w 1)) : ∃ m, w ∈ check s m := by
  obtain ⟨q, A, hA, hcov⟩ := hsmall
  choose b hb using fun i => fan_bound s w hint (hA i).choose_spec
  obtain ⟨c, hc⟩ := eventually_bound (show (1 : ℝ) / 2 < 1 by norm_num)
  let m := max c (Finset.univ.sup b)
  refine ⟨m, ?_⟩
  simp only [check, mem_iInter, mem_union, mem_iUnion]
  intro x hx
  rcases le_or_gt |(w.2 x : ℝ)| (1 / 2) with h | h
  · exact Or.inl (h.trans (hc m (le_max_left _ _)))
  · have hs : x ∈ large w 1 := by
      change 1 / ((1 : ℕ) + 2 : ℝ) < |(w.2 x : ℝ)|
      exact lt_trans (by norm_num : (1 : ℝ) / ((1 : ℕ) + 2 : ℝ) < 1 / 2) h
    obtain ⟨i, hi⟩ := mem_iUnion.mp (hcov hs)
    exact hb i m ((Finset.le_sup (f := b) (Finset.mem_univ i)).trans (le_max_right _ _))
      x hi hx h.le

private lemma interior_of_check (w : Cube) (h : ∀ s, ∃ m, w ∈ check s m)
    (hsmall : InIdeal (large w 1)) (x : Gamma) : |(w.2 x : ℝ)| < 1 := by
  obtain ⟨s, hx, hs⟩ := isolate_small hsmall x
  obtain ⟨m, hm⟩ := h s
  simp only [check, mem_iInter, mem_union, mem_iUnion] at hm
  rcases hm x hx with hle | ⟨r, i, hne, hy, hhalf⟩
  · exact hle.trans_lt (bound_lt m)
  · apply False.elim
    apply hne
    refine hs _ ?_ hy
    exact lt_of_lt_of_le (by norm_num : (1 : ℝ) / ((1 : ℕ) + 2 : ℝ) < 1 / 2) hhalf

/-- The desired range of the embedding into the compact cube. -/
def Good : Set Cube :=
  {w | |(w.1 : ℝ)| < 1 ∧ (∀ x, |(w.2 x : ℝ)| < 1) ∧ ∀ j, InIdeal (large w j)}

/-- Membership is given by countably many countable unions of compact sets. -/
theorem good_presentation :
    ∃ E : ℕ → ℕ → Set Cube, (∀ n m, IsCompact (E n m)) ∧ Good = ⋂ n, ⋃ m, E n m := by
  classical
  obtain ⟨p, hp⟩ := exists_surjective_nat (ℕ × Test)
  obtain ⟨r, hr⟩ := exists_surjective_nat (Shape × ℕ × ℕ)
  let E (n m : ℕ) :=
    cover (r m).1 (p n).1 ∩ check (p n).2 (r m).2.1 ∩
      {w : Cube | |(w.1 : ℝ)| ≤ bound (r m).2.2}
  refine ⟨E, fun n m => ?_, ?_⟩
  · have hc : Continuous (fun w : Cube => |(w.1 : ℝ)|) :=
      continuous_abs.comp (continuous_subtypeVal.comp continuous_fst)
    exact (((closed_cover _ _).inter (closed_check _ _)).inter
      (isClosed_le hc continuous_const)).isCompact
  · ext w
    simp only [Good, mem_iInter, mem_iUnion]
    constructor
    · rintro ⟨h₀, h₁, h₂⟩ n
      obtain ⟨a, ha⟩ := (cover_iff w (p n).1).mpr (h₂ _)
      obtain ⟨k, hk⟩ := check_of_interior (p n).2 w h₁ (h₂ 1)
      obtain ⟨b, hb⟩ := eventually_bound h₀
      obtain ⟨m, hm⟩ := hr (a, k, b)
      refine ⟨m, ?_⟩
      unfold E
      rw [hm]
      exact ⟨⟨ha, hk⟩, hb b le_rfl⟩
    · intro h
      have small (j : ℕ) : InIdeal (large w j) := by
        obtain ⟨n, hn⟩ := hp (j, ∅)
        obtain ⟨m, hm⟩ := h n
        have hc : w ∈ cover (r m).1 (p n).1 := hm.1.1
        rw [hn] at hc
        exact (cover_iff w j).mp ⟨_, hc⟩
      obtain ⟨m, hm⟩ := h 0
      have hb : |(w.1 : ℝ)| ≤ bound (r m).2.2 := hm.2
      refine ⟨hb.trans_lt (bound_lt _), interior_of_check w ?_ (small 1), small⟩
      intro s
      obtain ⟨n, hn⟩ := hp (0, s)
      obtain ⟨k, hk⟩ := h n
      have hc : w ∈ check (p n).2 (r k).2.1 := hk.1.2
      rw [hn] at hc
      exact ⟨_, hc⟩

end TopologyByExample.OpenProblems.Solutions.CodedFans

end
end _Consolidated_021

-- Source: TbeOp0639/Space.lean
section _Consolidated_022

/-!
# A space constructed from a bounding scale

The construction uses initial segments as in the Franklin–Rajagopalan space. Here the
initial segments on a countable grid are the regions below the graphs of a bounding
scale, and each column has its own limit point. Every open set containing a tail of the
ordinal part has all but finitely many column limits in its closure.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Filter Topology Cardinal Order
open TopologyByExample.CardinalCharacteristics

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0639

/-- The initial ordinal of the bounding number. -/
abbrev Index := BoundingIndex

/-- The scale used for the construction. -/
def height := exists_bounding_scale.choose

theorem height_mono (a : Index) : StrictMono (height a) :=
  exists_bounding_scale.choose_spec.1 a

theorem height_lt {a b : Index} (h : a < b) : ∀ᶠ n in atTop, height a n < height b n :=
  exists_bounding_scale.choose_spec.2.1 a b h

theorem height_unbounded : CardinalCharacteristics.IsUnbounded (range height) :=
  exists_bounding_scale.choose_spec.2.2

scoped instance : Infinite Index :=
  infinite_iff.mpr (by rw [cardinal_boundingIndex]; exact aleph0_lt_boundingNumber.le)

/-- The least level of the bounding scale. -/
scoped instance : OrderBot Index where
  bot := wellFounded_lt.min Set.univ univ_nonempty
  bot_le _ := not_lt.mp (wellFounded_lt.not_lt_min Set.univ (mem_univ _))

scoped instance : NoMaxOrder Index where
  exists_gt i := by
    by_contra! h
    apply height_unbounded
    refine ⟨height i, ?_⟩
    rintro _ ⟨a, rfl⟩
    rcases (h a).eq_or_lt with rfl | ha
    · exact Eventually.of_forall fun _ => le_rfl
    exact (height_lt ha).mono fun _ hn => hn.le

/-- Give the levels of the scale their order topology. -/
scoped instance : TopologicalSpace Index := Preorder.topology Index

scoped instance : OrderTopology Index := ⟨rfl⟩

scoped instance : CompactSpace (WithTop Index) := by
  let : ConditionallyCompleteLinearOrderBot Index :=
    WellFoundedLT.conditionallyCompleteLinearOrderBot _
  exact compactSpace_of_completeLinearOrder

/-- A family indexed by fewer than the bounding number of elements is bounded. -/
theorem bound {D : Type} (h : #D < CardinalCharacteristics.boundingNumber) (f : D → Index) :
    ∃ a, ∀ d, f d < a := by
  obtain ⟨g, hg⟩ := isEventuallyBounded_of_cardinal_lt
    (mk_range_le.trans_lt h : #(range fun d => height (f d)) < _)
  by_contra! hc
  apply height_unbounded
  refine ⟨g, ?_⟩
  rintro _ ⟨a, rfl⟩
  obtain ⟨d, hd⟩ := hc (succ a)
  filter_upwards [height_lt (succ_le_iff.mp hd), hg _ (mem_range_self d)] with n hn hn'
  exact hn.le.trans hn'

/-- Every sequence of indices has a supremum in the index set. -/
theorem sequence_sup (f : ℕ → Index) : ∃ a, IsLUB (range f) a := by
  obtain ⟨a, ha⟩ := bound (mk_le_aleph0.trans_lt aleph0_lt_boundingNumber) f
  refine exists_isLUB_and_exists_isGLB_of_wellFoundedLT.1 _ (range_nonempty f) ⟨a, ?_⟩
  rintro _ ⟨n, rfl⟩
  exact (ha n).le

/-- A grid with a limit point for each column and one point for each level of the scale. -/
inductive X
  | cell (n m : ℕ)
  | tip (n : ℕ)
  | level (a : Index)

open X

/-- The clopen tests are the single cells, the columns, and the initial segments.
A level test includes the parts of all columns up to its graph. -/
def test : X → X → ℝ
  | cell n m, cell j k => if n = j ∧ m = k then 1 else 0
  | cell n _, tip j => if n = j then 1 else 0
  | cell n m, level a => if m ≤ height a n then 1 else 0
  | tip n, tip j => if n = j then 1 else 0
  | level b, level a => if b ≤ a then 1 else 0
  | _, _ => 0

instance : TopologicalSpace X := TopologicalSpace.induced test inferInstance

theorem test_injective : Function.Injective test := by
  have hcell (n m : ℕ) (y : X) (h : test (cell n m) = test y) : cell n m = y := by
    have he := congrFun h (cell n m)
    cases y with
    | cell j k => simpa only [cell.injEq, test, and_self, ↓reduceIte, eq_comm, left_eq_ite_iff,
        not_and, zero_ne_one, imp_false, not_imp, Decidable.not_not] using he
    | _ => simp [test] at he
  intro x y h
  cases x with
  | cell n m => exact hcell n m y h
  | tip n =>
    cases y with
    | cell j k => exact (hcell j k _ h.symm).symm
    | _ => simpa [test, eq_comm] using congrFun h (tip n)
  | level a =>
    cases y with
    | cell j k => exact (hcell j k _ h.symm).symm
    | tip n => simpa only [reduceCtorEq, test, ↓reduceIte, zero_ne_one] using congrFun h (tip n)
    | level b =>
      apply congrArg level
      exact le_antisymm (by simpa [test] using congrFun h (level b))
        (by simpa [test] using congrFun h (level a))

instance : T35Space X := (show IsEmbedding test from ⟨⟨rfl⟩, test_injective⟩).t35Space

theorem test_continuous (x : X) : Continuous (fun y => test y x) :=
  (continuous_apply x).comp (continuous_induced_dom (f := test))

theorem open_initial (a : Index) : IsOpen (Iic a) := by
  rw [show Iic a = Iio (succ a) from by ext; simp only [mem_Iic, Iio_succ]]
  exact isOpen_Iio

theorem level_continuous : Continuous level := by
  apply continuous_induced_rng.mpr
  apply continuous_pi
  rintro (_ | _ | a)
  · exact continuous_const
  · exact continuous_const
  exact IsClopen.continuous_indicator (s := Iic a) ⟨isClosed_Iic, open_initial a⟩
    (continuous_const (y := (1 : ℝ)))

/-- The levels cannot be covered by countably many of the initial segments. -/
theorem not_lindelof : ¬LindelofSpace X := by
  intro hl
  let U (x : X) := {y | 0 < test y x}
  have ho (x : X) : IsOpen (U x) := isOpen_lt continuous_const (test_continuous x)
  have hu : Set.univ ⊆ ⋃ x, U x := by
    intro x _
    exact mem_iUnion.mpr ⟨x, by cases x <;> simp [U, test]⟩
  obtain ⟨s, hs, hc⟩ := isLindelof_iff_countable_subcover.mp hl.isLindelof_univ U ho hu
  let : Countable s := hs.to_subtype
  let p : X → Index
    | level a => a
    | _ => ⊥
  obtain ⟨b, hb⟩ := bound (mk_le_aleph0.trans_lt aleph0_lt_boundingNumber) (fun x : s => p x)
  obtain ⟨x, hx, he⟩ := mem_iUnion₂.mp (hc (mem_univ (level b)))
  have h := hb ⟨x, hx⟩
  cases x with
  | level a => simp only [test, mem_ofPred_eq, (show a < b from h).not_ge, ↓reduceIte,
      lt_self_iff_false, U] at he
  | _ => simp [U, test] at he

theorem not_countablyTight : ¬CountablyTightSpace (CpSpace X) :=
  fun h => not_lindelof (lindelofSpace_of_countablyTight_cp h)

theorem tendsto_tip (n : ℕ) : Tendsto (cell n) atTop (𝓝 (tip n)) := by
  apply (show IsInducing test from ⟨rfl⟩).tendsto_nhds_iff.mpr
  apply tendsto_pi_nhds.mpr
  intro x
  apply EventuallyEq.tendsto
  cases x with
  | cell j k =>
    filter_upwards [eventually_gt_atTop k] with m hm
    simp only [Function.comp_apply, test, hm.ne', and_false, ↓reduceIte]
  | tip j => exact Eventually.of_forall fun m => rfl
  | level a =>
    filter_upwards [eventually_gt_atTop (height a n)] with m hm
    simp only [Function.comp_apply, test, hm.not_ge, ↓reduceIte]

/-- Convergence to a level is read off by comparison with every graph. -/
theorem tendsto_level (a : Index) (n m : ℕ → ℕ) (hn : Tendsto n atTop atTop)
    (hm : ∀ b, ∀ᶠ k in atTop, m k ≤ height b (n k) ↔ a ≤ b) :
    Tendsto (fun k => cell (n k) (m k)) atTop (𝓝 (level a)) := by
  apply (show IsInducing test from ⟨rfl⟩).tendsto_nhds_iff.mpr
  apply tendsto_pi_nhds.mpr
  intro x
  apply EventuallyEq.tendsto
  cases x with
  | cell j l =>
    filter_upwards [hn.eventually (eventually_gt_atTop j)] with k hk
    simp only [Function.comp_apply, test, hk.ne', false_and, ↓reduceIte]
  | tip j =>
    filter_upwards [hn.eventually (eventually_gt_atTop j)] with k hk
    simp only [Function.comp_apply, test, hk.ne', ↓reduceIte]
  | level b =>
    filter_upwards [hm b] with k hk
    simp only [Function.comp_apply, test, hk]

/-- The graph of a scale member converges to its level. -/
theorem tendsto_graph (a : Index) :
    Tendsto (fun n => cell n (height a n)) atTop (𝓝 (level a)) := by
  apply tendsto_level a id (height a) tendsto_id
  intro b
  rcases lt_trichotomy a b with h | rfl | h
  · filter_upwards [height_lt h] with n hn using iff_of_true hn.le h.le
  · exact Eventually.of_forall fun _ => iff_of_true le_rfl le_rfl
  filter_upwards [height_lt h] with n hn using iff_of_false hn.not_ge h.not_ge

/-- An open neighbourhood of an ordinal tail has almost all column limits in its closure. -/
theorem tips_in_closure {U : Set X} (ho : IsOpen U) (h : ∀ᶠ a in atTop, level a ∈ U) :
    ∀ᶠ n in atTop, tip n ∈ closure U := by
  obtain ⟨a, ha⟩ := eventually_atTop.1 h
  by_contra hbad
  choose n hn htip using frequently_atTop.mp (not_eventually.mp hbad)
  have hn' : Tendsto n atTop atTop := tendsto_atTop_mono hn tendsto_id
  have hex (k : ℕ) : ∃ m, height a (n k) < m ∧ cell (n k) m ∉ U := by
    obtain ⟨m, hm, hm'⟩ := ((eventually_gt_atTop (height a (n k))).and
      ((tendsto_tip (n k)).eventually
        (isClosed_closure.isOpen_compl.mem_nhds (htip k)))).exists
    exact ⟨m, hm, fun hin => hm' (subset_closure hin)⟩
  choose m hm hU using hex
  let S := {b | ∃ᶠ k in atTop, m k ≤ height b (n k)}
  have hS : S.Nonempty := by
    by_contra hnone
    apply height_unbounded
    refine ⟨m, ?_⟩
    rintro _ ⟨b, rfl⟩
    have hnS : b ∉ S := fun hb => hnone ⟨b, hb⟩
    filter_upwards [not_frequently.mp hnS] with k hk
    exact ((height_mono b).monotone (hn k)).trans (lt_of_not_ge hk).le
  let b := wellFounded_lt.min S hS
  obtain ⟨p, hp, hhit⟩ := frequently_iff_seq_forall.mp
    (show b ∈ S from wellFounded_lt.min_mem S hS)
  have hnp := hn'.comp hp
  have hab : a ≤ b := by
    by_contra! hba
    obtain ⟨k, hk⟩ := (hnp.eventually (height_lt hba)).exists
    exact (hm (p k)).not_ge ((hhit k).trans hk.le)
  have ht : Tendsto (fun k => cell (n (p k)) (m (p k))) atTop (𝓝 (level b)) := by
    apply tendsto_level b (n ∘ p) (m ∘ p) hnp
    intro c
    rcases lt_trichotomy b c with hbc | rfl | hcb
    · filter_upwards [hnp.eventually (height_lt hbc)] with k hk
      exact iff_of_true ((hhit k).trans hk.le) hbc.le
    · exact Eventually.of_forall fun k => iff_of_true (hhit k) le_rfl
    have hnc : c ∉ S := fun hc => wellFounded_lt.not_lt_min S hc hcb
    filter_upwards [hp.eventually (not_frequently.mp hnc)] with k hk
    exact iff_of_false hk hcb.not_ge
  obtain ⟨k, hk⟩ := (ht.eventually (ho.mem_nhds (ha b hab))).exists
  exact hU (p k) hk

/-- Two disjoint closed sets cannot both contain cofinally many levels. -/
theorem tail_dichotomy {f : Index → ℝ} (hf : Continuous f) {r s : ℝ} (hrs : r < s) :
    (∀ᶠ i in atTop, f i < s) ∨ (∀ᶠ i in atTop, r < f i) := by
  by_contra! hc
  choose lo hlo hlo' using frequently_atTop.mp hc.2
  choose hi hhi hhi' using frequently_atTop.mp hc.1
  let a : ℕ → Index := fun n => Nat.rec (lo ⊥) (fun _ x => lo (hi x)) n
  have ha (n : ℕ) : a n ≤ hi (a n) := hhi _
  have hb (n : ℕ) : hi (a n) ≤ a (n+1) := hlo _
  have hm := monotone_nat_of_le_succ fun n => (ha n).trans (hb n)
  obtain ⟨b, hsup⟩ := sequence_sup a
  have ht := tendsto_atTop_isLUB hm hsup
  have ht' := tendsto_atTop_isLUB (f := fun n => hi (a n))
    (monotone_nat_of_le_succ fun n => (hb n).trans (ha (n+1))) (a := b) (by
      constructor
      · rintro _ ⟨n, rfl⟩
        exact (hb n).trans (hsup.1 (mem_range_self (n+1)))
      · intro y hy
        apply hsup.2
        rintro _ ⟨n, rfl⟩
        exact (ha n).trans (hy (mem_range_self n)))
  have hlow : f b ≤ r := isClosed_Iic.mem_of_tendsto (hf.continuousAt.tendsto.comp ht)
    (Eventually.of_forall fun n => by cases n <;> exact hlo' _)
  have hhigh : s ≤ f b := isClosed_Ici.mem_of_tendsto (hf.continuousAt.tendsto.comp ht')
    (Eventually.of_forall fun _ => hhi' _)
  exact hrs.not_ge (hhigh.trans hlow)

end TopologyByExample.OpenProblems.Solutions.TbeOp0639

end
end _Consolidated_022

-- Source: TbeOp1901.lean
section _Consolidated_023

/-!
# Nonmetrizable images of functions on a singleton

Evaluation at the unique point maps the one-coordinate real product and the function
space on a singleton continuously onto the real line. Thus a nonmetrizable real-line
image in a countably tight compact Hausdorff space refutes all four metrizability
assertions. These are the metrizability parts of Tkachuk's Problems 4.1, 4.2, 4.4 and
4.5 in *Condensations of Cp(X) onto σ-compact spaces* (2009).

This file was written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1901

open Set Function Topology TopologicalSpace TkachukCpOpenProblems

private abbrev evaluation : CpSpace Unit → ℝ := fun u ↦ u.val ()

private theorem continuous_evaluation : Continuous evaluation :=
  (continuous_apply ()).comp continuous_subtypeVal

private theorem surjective_evaluation : Surjective evaluation :=
  fun x ↦ ⟨⟨fun _ ↦ x, continuous_const⟩, rfl⟩

/-- A singleton index suffices to disprove metrizability for real powers. -/
theorem disproved : ¬ RealPowerImageInCountablyTightCompactIsMetrizable := by
  obtain ⟨K, _, f, hK, hHaus, ht, hf, hn⟩ := RealImage.exists_counterexample
  intro h
  let e : (Unit → ℝ) → ℝ := fun x ↦ x ()
  have he : Surjective e := fun t ↦ ⟨fun _ ↦ t, rfl⟩
  have hm := h Unit K (f ∘ e) hK hHaus ht (hf.comp (continuous_apply ()))
  exact hn (he.range_comp f ▸ hm)

/-- Metrizability also fails for maps whose domain is an arbitrary pointwise function space. -/
theorem disproved_cp : ¬ CpImageInCountablyTightCompactIsMetrizable := by
  obtain ⟨K, _, f, hK, hHaus, ht, hf, hn⟩ := RealImage.exists_counterexample
  intro h
  have hm := h Unit K (f ∘ evaluation) inferInstance hK hHaus ht (hf.comp continuous_evaluation)
  exact hn (surjective_evaluation.range_comp f ▸ hm)

/-- A one-point compact domain suffices in the compact-domain version. -/
theorem disproved_compact_cp : ¬ CompactCpImageInCountablyTightCompactIsMetrizable := by
  obtain ⟨K, _, f, hK, hHaus, ht, hf, hn⟩ := RealImage.exists_counterexample
  intro h
  have hm := h Unit K (f ∘ evaluation) inferInstance inferInstance inferInstance
    hK hHaus ht (hf.comp continuous_evaluation)
  exact hn (surjective_evaluation.range_comp f ▸ hm)

/-- The one-point function space is Lindelöf as it is second countable. -/
theorem disproved_lindelof_cp : ¬ LindelofCpImageInCountablyTightCompactIsMetrizable := by
  obtain ⟨K, _, f, hK, hHaus, ht, hf, hn⟩ := RealImage.exists_counterexample
  intro h
  have : SecondCountableTopology (CpSpace Unit) :=
    inferInstanceAs (SecondCountableTopology {g : Unit → ℝ // Continuous g})
  have hm := h Unit K (f ∘ evaluation) inferInstance inferInstance hK hHaus ht
    (hf.comp continuous_evaluation)
  exact hn (surjective_evaluation.range_comp f ▸ hm)

end TopologyByExample.OpenProblems.Solutions.TbeOp1901

end
end _Consolidated_023
