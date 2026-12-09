/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0381.Spec
public import TopologyByExample.OpenProblems.Solutions.TbeOp0381.Closure
public import Mathlib.Data.Finset.Sum

/-!
# Construction of the closure sets of Balogh's reflection argument

Given choice data `D`, we build the countable sets of stages `MI ⊆ NI` and of columns `A` of
`Models D`. They play the roles of countable elementary submodels `M ∈ N` in Balogh's argument;
here they are obtained as countable closures (`exists_countable_closed`) of subsets of `I ⊕ C`
under explicitly chosen operations.

The reflection property (Balogh's Lemma 4.2) rests on a Δ-system argument. For a finite set `s`
of stages, `s₁ ⊆ s` and a level `k`, consider the columns `α` whose chosen neighbourhood at level
`k` contains `s` and lies on the side prescribed by `s₁` at the stages of `s`, and fix a maximal
family of such columns whose *petals* (the binary stages of the neighbourhood outside `s`) are
pairwise disjoint. The small model contains this family whenever it is countable; the large model
contains, for each finite set of its stages, a column of the family whose petal avoids the small
model and that finite set, whenever there is one. A column above `A` shows that the relevant
family is uncountable, which yields the reflected columns one at a time.

## Main results

* `TopologyByExample.ScreenableDowker.exists_models`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

noncomputable section

open Set Function

namespace TopologyByExample.ScreenableDowker

variable {C I : Type}

/-- In an uncountable family of pairwise disjoint sets, some member misses a given countable
set. -/
private theorem exists_disjoint_of_not_countable {ι κ : Type*} {K : Set ι} {f : ι → Set κ}
    (hu : ¬ K.Countable) (hp : K.PairwiseDisjoint f) {X : Set κ} (hX : X.Countable) :
    ∃ a ∈ K, Disjoint (f a) X := by
  classical
  by_contra! h
  have witness (a : K) : ∃ c : X, c.val ∈ f a.val := by
    obtain ⟨c, hc, hcX⟩ := not_disjoint_iff_nonempty_inter.mp (h a a.property)
    exact ⟨⟨c, hcX⟩, hc⟩
  choose w hw using witness
  have inj : Injective w := by
    intro a b hab
    by_contra hne
    exact disjoint_left.mp (hp a.property b.property (Subtype.coe_injective.ne hne))
      (hw a) (hab.symm ▸ hw b)
  let _ : Countable X := hX.to_subtype
  exact hu (countable_coe_iff.mp (inj.countable : Countable K))

/-! ### Separating requests by traces -/

section trace

variable [LinearOrder C]

omit [LinearOrder C] in
/-- A point of a symmetric difference lying in a column of `A` separates the parts of the two
sets in the columns of `A`. -/
private theorem inter_cols_ne {S S' : Set (C × ℕ)} {y : C × ℕ} (hy : ¬ (y ∈ S ↔ y ∈ S')) {A : Set C}
    (hA : y.1 ∈ A) : S ∩ {x | x.1 ∈ A} ≠ S' ∩ {x | x.1 ∈ A} := by
  intro h
  apply hy
  have := Set.ext_iff.1 h y
  simpa [hA] using this

omit [LinearOrder C] in
/-- Two different sets differ at some point. -/
private theorem exists_not_iff_of_ne {S S' : Set (C × ℕ)} (h : S ≠ S') :
    ∃ y, ¬ (y ∈ S ↔ y ∈ S') := by
  by_contra! h'
  exact h (Set.ext h')

/-- Two different requests have different traces on every set containing some finite set of
columns. -/
theorem exists_trace_ne (r r' : Request C) :
    ∃ w : Finset C, r ≠ r' → ∀ A : Set C, (w : Set C) ⊆ A → trace A r ≠ trace A r' := by
  classical
  cases r with
  | pair S₀ S₁ =>
    cases r' with
    | pair S₀' S₁' =>
      by_cases h₀ : S₀ = S₀'
      · by_cases h₁ : S₁ = S₁'
        · exact ⟨∅, fun h ↦ absurd (by rw [h₀, h₁]) h⟩
        · obtain ⟨y, hy⟩ := exists_not_iff_of_ne h₁
          refine ⟨{y.1}, fun _ A hA heq ↦ ?_⟩
          simp only [trace, Request.pair.injEq] at heq
          exact inter_cols_ne hy (hA (by simp)) heq.2
      · obtain ⟨y, hy⟩ := exists_not_iff_of_ne h₀
        refine ⟨{y.1}, fun _ A hA heq ↦ ?_⟩
        simp only [trace, Request.pair.injEq] at heq
        exact inter_cols_ne hy (hA (by simp)) heq.1
    | seq n S => exact ⟨∅, fun _ A _ heq ↦ by simp [trace] at heq⟩
  | seq n S =>
    cases r' with
    | pair S₀ S₁ => exact ⟨∅, fun _ A _ heq ↦ by simp [trace] at heq⟩
    | seq n' S' =>
      by_cases hn : n = n'
      · subst hn
        by_cases hS : S = S'
        · exact ⟨∅, fun h ↦ absurd (by rw [hS]) h⟩
        · obtain ⟨ρ, hρ⟩ := Function.ne_iff.1 hS
          obtain ⟨y, hy⟩ := exists_not_iff_of_ne hρ
          refine ⟨{ρ, y.1}, fun _ A hA heq ↦ ?_⟩
          simp only [trace, Request.seq.injEq, true_and] at heq
          have hρA : ρ ∈ A := hA (by simp)
          have := congrFun heq ρ
          simp only [hρA, ite_true] at this
          exact inter_cols_ne hy (hA (by simp)) this
      · exact ⟨∅, fun _ A _ heq ↦ by simp [trace, hn] at heq⟩

/-- A finite set of columns on which the traces of two different requests differ. -/
def traceWit (r r' : Request C) : Finset C := (exists_trace_ne r r').choose

/-- The traces of two different requests differ on every set containing their witness. -/
theorem trace_ne_of_traceWit {r r' : Request C} (h : r ≠ r') {A : Set C}
    (hA : (traceWit r r' : Set C) ⊆ A) : trace A r ≠ trace A r' :=
  (exists_trace_ne r r').choose_spec h A hA

end trace

/-! ### A recursion along the levels -/

section recursion

variable [DecidableEq I]

/-- The state of the recursion building the reflected columns: the stages used so far and the
last level. -/
def recState (next : ℕ → Finset I → ℕ → C) (t : C × ℕ → Finset I) (h : I → ℕ) :
    ℕ → Finset I × ℕ
  | 0 => (∅, 0)
  | n + 1 =>
    ((recState next t h n).1 ∪ t (next n (recState next t h n).1 (recState next t h n).2,
        (recState next t h n).2 + 1 + (recState next t h n).1.sup h),
      (recState next t h n).2 + 1 + (recState next t h n).1.sup h)

/-- The level chosen at step `n`. -/
def recK (next : ℕ → Finset I → ℕ → C) (t : C × ℕ → Finset I) (h : I → ℕ) (n : ℕ) : ℕ :=
  (recState next t h n).2 + 1 + (recState next t h n).1.sup h

/-- The column chosen at step `n`. -/
def recα (next : ℕ → Finset I → ℕ → C) (t : C × ℕ → Finset I) (h : I → ℕ) (n : ℕ) : C :=
  next n (recState next t h n).1 (recState next t h n).2

variable (next : ℕ → Finset I → ℕ → C) (t : C × ℕ → Finset I) (h : I → ℕ)

/-- The recursion step. -/
theorem recState_succ (n : ℕ) : recState next t h (n + 1) =
    ((recState next t h n).1 ∪ t (recα next t h n, recK next t h n), recK next t h n) := rfl

/-- The levels chosen along the recursion increase strictly. -/
theorem recK_strictMono : StrictMono (recK next t h) := by
  refine strictMono_nat_of_lt_succ fun n ↦ ?_
  change _ < (recState next t h (n + 1)).2 + 1 + _
  rw [recState_succ]
  dsimp only
  omega

/-- The sets of stages used along the recursion increase. -/
theorem recState_mono : Monotone fun n ↦ (recState next t h n).1 :=
  monotone_nat_of_le_succ fun n ↦ by
    rw [recState_succ]
    exact Finset.subset_union_left

/-- The stages chosen at step `m` are among those used before every later step. -/
theorem t_subset_recState {m n : ℕ} (hmn : m < n) :
    t (recα next t h m, recK next t h m) ⊆ (recState next t h n).1 := by
  refine subset_trans ?_ (recState_mono next t h (Nat.succ_le_of_lt hmn))
  change _ ⊆ (recState next t h (m + 1)).1
  rw [recState_succ]
  exact Finset.subset_union_right

/-- Every stage used before step `n` has value below the level chosen at step `n`. -/
theorem lt_recK {n : ℕ} {ξ : I} (hξ : ξ ∈ (recState next t h n).1) : h ξ < recK next t h n :=
  lt_of_le_of_lt (Finset.le_sup hξ) (by unfold recK; omega)

end recursion

variable [LinearOrder C] [WellFoundedLT C] [LinearOrder I] [WellFoundedLT I]
variable {req : I → Request C} {ctrl : C → Ctrl C} {G : ℕ → Set (C × ℕ)}

namespace ChoiceData

variable (D : ChoiceData req ctrl G)

/-! ### Petals and maximal Δ-families -/

/-- The petal of the column `α` at level `k` over the finite set `s`: the binary stages of the
chosen neighbourhood of `(α, k)` outside `s`. -/
def petal (s : Finset I) (k : ℕ) (α : C) : Set I :=
  {ξ | ξ ∈ D.t (α, k) ∧ (baloghFrame req ctrl).IsPair ξ ∧ ξ ∉ s}

/-- The columns whose chosen neighbourhood at level `k` contains `s`, on the side prescribed by
`s₁` at the stages of `s`. -/
def Phi (s s₁ : Finset I) (k : ℕ) : Set C :=
  {α | ∀ ξ ∈ s, ξ ∈ D.t (α, k) ∧ ((baloghFrame req ctrl).side ξ (α, k) ↔ ξ ∈ s₁)}

/-- Zorn: maximal families of columns of `Phi s s₁ k` with pairwise disjoint petals exist. -/
theorem exists_maximal_fam (s s₁ : Finset I) (k : ℕ) :
    ∃ K : Set C, Maximal (fun S ↦ S ⊆ D.Phi s s₁ k ∧ S.PairwiseDisjoint (D.petal s k)) K := by
  apply zorn_subset {S | S ⊆ D.Phi s s₁ k ∧ S.PairwiseDisjoint (D.petal s k)}
  intro chain hc hchain
  refine ⟨⋃₀ chain, ⟨?_, ?_⟩, fun S hS ↦ subset_sUnion_of_mem hS⟩
  · rintro a ⟨S, hS, ha⟩
    exact (hc hS).1 ha
  · rintro a ⟨S, hS, ha⟩ b ⟨T, hT, hb⟩ hne
    rcases hchain.total hS hT with h | h
    · exact (hc hT).2 (h ha) hb hne
    · exact (hc hS).2 ha (h hb) hne

/-- A maximal family of columns of `Phi s s₁ k` with pairwise disjoint petals. -/
def fam (s s₁ : Finset I) (k : ℕ) : Set C := (D.exists_maximal_fam s s₁ k).choose

/-- `fam s s₁ k` is maximal. -/
theorem fam_spec (s s₁ : Finset I) (k : ℕ) :
    Maximal (fun S ↦ S ⊆ D.Phi s s₁ k ∧ S.PairwiseDisjoint (D.petal s k)) (D.fam s s₁ k) :=
  (D.exists_maximal_fam s s₁ k).choose_spec

/-! ### The closure operations -/

/-- Operation (b): the stages and the columns of the excluded points of the chosen
neighbourhoods at level `k` of the columns of `u`. -/
def opB (k : ℕ) (u : Finset (I ⊕ C)) : Set (I ⊕ C) :=
  ⋃ α ∈ (u.toRight : Set C),
    (Sum.inl '' (D.t (α, k) : Set I) ∪ Sum.inr '' (Prod.fst '' (D.K (α, k) : Set (C × ℕ))))

/-- Operation (c): the countable maximal families over finite sets of stages of `u`. -/
def opC (k : ℕ) (u : Finset (I ⊕ C)) : Set (I ⊕ C) :=
  ⋃ s ∈ (u.toLeft.powerset : Set (Finset I)), ⋃ s₁ ∈ (s.powerset : Set (Finset I)),
    ⋃ (_ : (D.fam s s₁ k).Countable), Sum.inr '' D.fam s s₁ k

/-- A column of `Phi s s₁ k` whose petal misses `MI ∪ Fs`, if there is one. -/
def pick (MI : Set I) (s s₁ : Finset I) (k : ℕ) (Fs : Finset I) : Set C :=
  {α | ∃ h : ∃ α ∈ D.Phi s s₁ k, Disjoint (D.petal s k α) (MI ∪ Fs), α = h.choose}

/-- Operation (e): fresh columns of the maximal families, with petals avoiding `MI` and a
finite set of stages of `u`. -/
def opE (MI : Set I) (k : ℕ) (u : Finset (I ⊕ C)) : Set (I ⊕ C) :=
  ⋃ s ∈ (u.toLeft.powerset : Set (Finset I)), ⋃ s₁ ∈ (s.powerset : Set (Finset I)),
    ⋃ Fs ∈ (u.toLeft.powerset : Set (Finset I)), Sum.inr '' D.pick MI s s₁ k Fs

/-- Operation (b) has countable values. -/
theorem countable_opB (k : ℕ) (u : Finset (I ⊕ C)) : (D.opB k u).Countable :=
  u.toRight.countable_toSet.biUnion fun α _ ↦
    ((D.t (α, k)).finite_toSet.image _).countable.union
      (((D.K (α, k)).finite_toSet.image _).image _).countable

/-- Operation (c) has countable values. -/
theorem countable_opC (k : ℕ) (u : Finset (I ⊕ C)) : (D.opC k u).Countable := by
  refine u.toLeft.powerset.countable_toSet.biUnion fun s _ ↦
    s.powerset.countable_toSet.biUnion fun s₁ _ ↦ ?_
  by_cases h : (D.fam s s₁ k).Countable
  · simpa [h] using h.image Sum.inr
  · simp [h]

/-- Operation (e) has countable values. -/
theorem countable_opE (MI : Set I) (k : ℕ) (u : Finset (I ⊕ C)) :
    (D.opE MI k u).Countable := by
  refine u.toLeft.powerset.countable_toSet.biUnion fun s _ ↦
    s.powerset.countable_toSet.biUnion fun s₁ _ ↦
      u.toLeft.powerset.countable_toSet.biUnion fun Fs _ ↦ ?_
  refine (Subsingleton.countable ?_).image _
  rintro a ⟨h, rfl⟩ b ⟨h', rfl⟩
  rfl

end ChoiceData

/-- Operation (d): columns on which the traces of the requests at two stages of `u` differ. -/
def opD (req : I → Request C) (u : Finset (I ⊕ C)) : Set (I ⊕ C) :=
  ⋃ ξ ∈ (u.toLeft : Set I), ⋃ η ∈ (u.toLeft : Set I),
    Sum.inr '' (traceWit (req ξ) (req η) : Set C)

omit [WellFoundedLT C] [LinearOrder I] [WellFoundedLT I] in
/-- Operation (d) has countable values. -/
theorem countable_opD (req : I → Request C) (u : Finset (I ⊕ C)) : (opD req u).Countable :=
  u.toLeft.countable_toSet.biUnion fun _ _ ↦ u.toLeft.countable_toSet.biUnion fun _ _ ↦
    (Finset.countable_toSet _).image _

omit [WellFoundedLT C] [WellFoundedLT I] in
/-- The stages of a finite set lie in `X` if each of them does. -/
private theorem image_inl_subset {X : Set (I ⊕ C)} {s : Finset I} (hs : ∀ ξ ∈ s, Sum.inl ξ ∈ X) :
    ((s.image Sum.inl : Finset (I ⊕ C)) : Set (I ⊕ C)) ⊆ X := by
  intro x hx
  simp only [Finset.coe_image, mem_image, Finset.mem_coe] at hx
  obtain ⟨ξ, hξ, rfl⟩ := hx
  exact hs ξ hξ

omit [WellFoundedLT C] [WellFoundedLT I] in
/-- A finite set of stages is recovered from its image in `I ⊕ C`. -/
private theorem subset_toLeft_image (s : Finset I) :
    s ⊆ (s.image (Sum.inl : I → I ⊕ C)).toLeft := by
  intro ξ hξ
  simp [hξ]

omit [WellFoundedLT C] [WellFoundedLT I] in
/-- Closure under operation (d). -/
theorem opD_closed {X : Set (I ⊕ C)}
    (hD : ∀ u : Finset (I ⊕ C), (u : Set _) ⊆ X → opD req u ⊆ X)
    {ξ η : I} (hξ : Sum.inl ξ ∈ X) (hη : Sum.inl η ∈ X) :
    ∀ c ∈ traceWit (req ξ) (req η), Sum.inr c ∈ X := by
  classical
  intro c hc
  refine hD (({ξ, η} : Finset I).image Sum.inl)
    (image_inl_subset (by simp [hξ, hη])) ?_
  simp only [opD, mem_iUnion]
  exact ⟨ξ, by simp, η, by simp, c, hc, rfl⟩

namespace ChoiceData

variable (D : ChoiceData req ctrl G)

/-- Closure under operation (b). -/
theorem opB_closed {X : Set (I ⊕ C)}
    (hB : ∀ k (u : Finset (I ⊕ C)), (u : Set _) ⊆ X → D.opB k u ⊆ X)
    {α : C} (hα : Sum.inr α ∈ X) (k : ℕ) :
    (∀ ξ ∈ D.t (α, k), Sum.inl ξ ∈ X) ∧ ∀ y ∈ D.K (α, k), Sum.inr y.1 ∈ X := by
  have hu : (({Sum.inr α} : Finset (I ⊕ C)) : Set (I ⊕ C)) ⊆ X := by simpa using hα
  refine ⟨fun ξ hξ ↦ hB k _ hu ?_, fun y hy ↦ hB k _ hu ?_⟩
  · simp only [opB, mem_iUnion]
    exact ⟨α, by simp, Or.inl ⟨ξ, hξ, rfl⟩⟩
  · simp only [opB, mem_iUnion]
    exact ⟨α, by simp, Or.inr ⟨y.1, ⟨y, hy, rfl⟩, rfl⟩⟩

/-- Closure under operation (c). -/
theorem opC_closed {X : Set (I ⊕ C)}
    (hC : ∀ k (u : Finset (I ⊕ C)), (u : Set _) ⊆ X → D.opC k u ⊆ X)
    {s s₁ : Finset I} (hs : ∀ ξ ∈ s, Sum.inl ξ ∈ X) (hs₁ : s₁ ⊆ s) (k : ℕ)
    (hcount : (D.fam s s₁ k).Countable) : ∀ α ∈ D.fam s s₁ k, Sum.inr α ∈ X := by
  classical
  intro α hα
  refine hC k (s.image Sum.inl) (image_inl_subset hs) ?_
  simp only [opC, mem_iUnion]
  exact ⟨s, Finset.mem_powerset.2 (subset_toLeft_image s), s₁, Finset.mem_powerset.2 hs₁,
    hcount, α, hα, rfl⟩

/-- Closure under operation (e). -/
theorem opE_closed {X : Set (I ⊕ C)} {MI : Set I}
    (hE : ∀ k (u : Finset (I ⊕ C)), (u : Set _) ⊆ X → D.opE MI k u ⊆ X)
    {s s₁ Fs : Finset I} (hs : ∀ ξ ∈ s, Sum.inl ξ ∈ X) (hs₁ : s₁ ⊆ s)
    (hFs : ∀ ξ ∈ Fs, Sum.inl ξ ∈ X) (k : ℕ)
    (h : ∃ α ∈ D.Phi s s₁ k, Disjoint (D.petal s k α) (MI ∪ Fs)) :
    ∃ α, Sum.inr α ∈ X ∧ α ∈ D.Phi s s₁ k ∧ Disjoint (D.petal s k α) (MI ∪ Fs) := by
  classical
  refine ⟨h.choose, ?_, h.choose_spec⟩
  have hsF : ∀ ξ ∈ s ∪ Fs, Sum.inl ξ ∈ X := by
    intro ξ hξ
    rcases Finset.mem_union.1 hξ with h' | h'
    · exact hs ξ h'
    · exact hFs ξ h'
  refine hE k ((s ∪ Fs).image Sum.inl) (image_inl_subset hsF) ?_
  simp only [opE, mem_iUnion]
  have hsub := subset_toLeft_image (C := C) (s ∪ Fs)
  exact ⟨s, Finset.mem_powerset.2 (Finset.subset_union_left.trans hsub), s₁,
    Finset.mem_powerset.2 hs₁, Fs, Finset.mem_powerset.2 (Finset.subset_union_right.trans hsub),
    h.choose, ⟨h, rfl⟩, rfl⟩

/-! ### Reflection -/

/-- **One step of the reflection** (Balogh's Lemma 4.2). If the small model contains the countable
maximal families over its finite sets of stages and the large model contains fresh columns of
these families, then for every column `β` outside the small model, every level `k` and every
finite set `H` of stages of the large model, some column `α` of the large model has, at level
`k`, the same binary stages of the small model as `β`, on the same sides, and every binary stage
of its neighbourhood lying in `H` belongs to the small model. -/
theorem exists_reflect_step {MI NI : Set I} {MC NC : Set C} (hMI : MI.Countable)
    (hb : ∀ α ∈ MC, ∀ k, ∀ ξ ∈ D.t (α, k), ξ ∈ MI)
    (hc : ∀ s s₁ : Finset I, (∀ ξ ∈ s, ξ ∈ MI) → s₁ ⊆ s → ∀ k,
      (D.fam s s₁ k).Countable → D.fam s s₁ k ⊆ MC)
    (he : ∀ s s₁ Fs : Finset I, (∀ ξ ∈ s, ξ ∈ MI) → s₁ ⊆ s → (∀ ξ ∈ Fs, ξ ∈ NI) → ∀ k,
      (∃ α ∈ D.Phi s s₁ k, Disjoint (D.petal s k α) (MI ∪ Fs)) →
      ∃ α ∈ NC, α ∈ D.Phi s s₁ k ∧ Disjoint (D.petal s k α) (MI ∪ Fs))
    {β : C} (hβ : β ∉ MC) (k : ℕ) {H : Finset I} (hH : ∀ ξ ∈ H, ξ ∈ NI) :
    ∃ α ∈ NC,
      (∀ ξ ∈ MI, (baloghFrame req ctrl).IsPair ξ → (ξ ∈ D.t (β, k) ↔ ξ ∈ D.t (α, k))) ∧
      (∀ ξ ∈ MI, (baloghFrame req ctrl).IsPair ξ → ξ ∈ D.t (β, k) →
        ((baloghFrame req ctrl).side ξ (α, k) ↔ (baloghFrame req ctrl).side ξ (β, k))) ∧
      (∀ ξ ∈ D.t (α, k), (baloghFrame req ctrl).IsPair ξ → ξ ∈ H → ξ ∈ MI) := by
  classical
  set F := baloghFrame req ctrl
  set s := (D.t (β, k)).filter (fun ξ ↦ F.IsPair ξ ∧ ξ ∈ MI) with hs_def
  set s₁ := s.filter (fun ξ ↦ F.side ξ (β, k)) with hs₁_def
  have hsMI : ∀ ξ ∈ s, ξ ∈ MI := fun ξ hξ ↦ (Finset.mem_filter.1 hξ).2.2
  have hs₁ : s₁ ⊆ s := Finset.filter_subset _ _
  have hβΦ : β ∈ D.Phi s s₁ k := fun ξ hξ ↦
    ⟨(Finset.mem_filter.1 hξ).1, by simp [s₁, hξ, F]⟩
  have hβpetal : Disjoint (D.petal s k β) MI := by
    rw [disjoint_left]
    rintro ξ ⟨ht, hp, hns⟩ hm
    exact hns (Finset.mem_filter.2 ⟨ht, hp, hm⟩)
  have hmax := D.fam_spec s s₁ k
  have hunc : ¬ (D.fam s s₁ k).Countable := by
    intro hcount
    have hsub := hc s s₁ hsMI hs₁ k hcount
    have hβnot : β ∉ D.fam s s₁ k := fun h ↦ hβ (hsub h)
    apply hβnot
    have hins : insert β (D.fam s s₁ k) ⊆ D.Phi s s₁ k ∧
        (insert β (D.fam s s₁ k)).PairwiseDisjoint (D.petal s k) := by
      refine ⟨insert_subset hβΦ hmax.prop.1, hmax.prop.2.insert fun α hα _ ↦ ?_⟩
      refine hβpetal.mono_right ?_
      rintro ξ ⟨ht, -, -⟩
      exact hb α (hsub hα) k ξ ht
    exact hmax.2 hins (subset_insert _ _) (mem_insert _ _)
  obtain ⟨α', hα'fam, hα'disj⟩ :=
    exists_disjoint_of_not_countable hunc hmax.prop.2 (hMI.union H.countable_toSet)
  obtain ⟨α, hαN, hαΦ, hαdisj⟩ :=
    he s s₁ H hsMI hs₁ hH k ⟨α', hmax.prop.1 hα'fam, hα'disj⟩
  refine ⟨α, hαN, ?_, ?_, ?_⟩
  · intro ξ hξM hp
    constructor
    · intro ht
      exact (hαΦ ξ (Finset.mem_filter.2 ⟨ht, hp, hξM⟩)).1
    · intro ht
      by_contra hn
      have hns : ξ ∉ s := fun h ↦ hn (Finset.mem_filter.1 h).1
      exact disjoint_left.1 hαdisj ⟨ht, hp, hns⟩ (Or.inl hξM)
  · intro ξ hξM hp ht
    have hξs : ξ ∈ s := Finset.mem_filter.2 ⟨ht, hp, hξM⟩
    rw [(hαΦ ξ hξs).2]
    simp [s₁, hξs, F]
  · intro ξ ht hp hH'
    by_contra hn
    have hns : ξ ∉ s := fun h ↦ hn (hsMI ξ h)
    exact disjoint_left.1 hαdisj ⟨ht, hp, hns⟩ (Or.inr hH')

/-- **Reflection of a sequence.** Iterating `exists_reflect_step` along increasing levels. -/
theorem reflect_of_step {MI NI : Set I} {NC : Set C} (c₀ : C)
    (htN : ∀ α ∈ NC, ∀ k, ∀ ξ ∈ D.t (α, k), ξ ∈ NI) (β : ℕ → C)
    (hstep : ∀ n k (H : Finset I), (∀ ξ ∈ H, ξ ∈ NI) → ∃ α ∈ NC,
      (∀ ξ ∈ MI, (baloghFrame req ctrl).IsPair ξ → (ξ ∈ D.t (β n, k) ↔ ξ ∈ D.t (α, k))) ∧
      (∀ ξ ∈ MI, (baloghFrame req ctrl).IsPair ξ → ξ ∈ D.t (β n, k) →
        ((baloghFrame req ctrl).side ξ (α, k) ↔ (baloghFrame req ctrl).side ξ (β n, k))) ∧
      (∀ ξ ∈ D.t (α, k), (baloghFrame req ctrl).IsPair ξ → ξ ∈ H → ξ ∈ MI)) :
    ∃ (α : ℕ → C) (k : ℕ → ℕ),
    (∀ n, α n ∈ NC) ∧ StrictMono k ∧
    (∀ n ξ, ξ ∈ MI → (baloghFrame req ctrl).IsPair ξ →
      (ξ ∈ D.t (β n, k n) ↔ ξ ∈ D.t (α n, k n))) ∧
    (∀ n ξ, ξ ∈ MI → (baloghFrame req ctrl).IsPair ξ → ξ ∈ D.t (β n, k n) →
      ((baloghFrame req ctrl).side ξ (α n, k n) ↔ (baloghFrame req ctrl).side ξ (β n, k n))) ∧
    (∀ m n, m ≠ n → ∀ ξ, (baloghFrame req ctrl).IsPair ξ → ξ ∈ D.t (α m, k m) →
      ξ ∈ D.t (α n, k n) → ξ ∈ MI) ∧
    (∀ m n, m < n → ∀ ξ ∈ D.t (α m, k m), (baloghFrame req ctrl).height ξ < k n) := by
  set F := baloghFrame req ctrl
  have hnext : ∀ n (H : Finset I) (m : ℕ), ∃ α : C, (∀ ξ ∈ H, ξ ∈ NI) → α ∈ NC ∧
      (∀ ξ ∈ MI, F.IsPair ξ →
        (ξ ∈ D.t (β n, m + 1 + H.sup F.height) ↔ ξ ∈ D.t (α, m + 1 + H.sup F.height))) ∧
      (∀ ξ ∈ MI, F.IsPair ξ → ξ ∈ D.t (β n, m + 1 + H.sup F.height) →
        (F.side ξ (α, m + 1 + H.sup F.height) ↔ F.side ξ (β n, m + 1 + H.sup F.height))) ∧
      (∀ ξ ∈ D.t (α, m + 1 + H.sup F.height), F.IsPair ξ → ξ ∈ H → ξ ∈ MI) := by
    intro n H m
    by_cases hH : ∀ ξ ∈ H, ξ ∈ NI
    · obtain ⟨α, hα⟩ := hstep n (m + 1 + H.sup F.height) H hH
      exact ⟨α, fun _ ↦ hα⟩
    · exact ⟨c₀, fun h ↦ absurd h hH⟩
  choose next hnext using hnext
  have hNI : ∀ n, ∀ ξ ∈ (recState next D.t F.height n).1, ξ ∈ NI := by
    intro n
    induction n with
    | zero => simp [recState]
    | succ n ih =>
      rw [recState_succ]
      intro ξ hξ
      rcases Finset.mem_union.1 hξ with h | h
      · exact ih ξ h
      · exact htN _ (hnext n _ _ ih).1 _ ξ h
  have hspec := fun n ↦ hnext n (recState next D.t F.height n).1
    (recState next D.t F.height n).2 (hNI n)
  refine ⟨recα next D.t F.height, recK next D.t F.height, fun n ↦ (hspec n).1,
    recK_strictMono next D.t F.height, fun n ↦ (hspec n).2.1, fun n ↦ (hspec n).2.2.1, ?_, ?_⟩
  · intro m n hmn ξ hp hm hn
    rcases lt_or_gt_of_ne hmn with h | h
    · exact (hspec n).2.2.2 ξ hn hp (t_subset_recState next D.t F.height h hm)
    · exact (hspec m).2.2.2 ξ hm hp (t_subset_recState next D.t F.height h hn)
  · intro m n hmn ξ hξ
    exact lt_recK next D.t F.height (t_subset_recState next D.t F.height hmn hξ)

end ChoiceData

/-- **Existence of the closure sets** (Balogh's Lemma 4.2 and Proposition 4.3, with countable
elementary submodels replaced by countable closures). -/
theorem exists_models {req : I → Request C} {ctrl : C → Ctrl C} {G : ℕ → Set (C × ℕ)}
    (hS : Setting req ctrl) (D : ChoiceData req ctrl G) : Nonempty (Models D) := by
  classical
  obtain ⟨c₀, -⟩ := hS.bounded ∅ countable_empty
  obtain ⟨M, hSM, hMc, hMcl⟩ := exists_countable_closed (fun n u ↦ D.opB n u ∪ D.opC n u)
    (fun n u ↦ (D.countable_opB n u).union (D.countable_opC n u))
    (S := range (Sum.inl ∘ D.ξs) ∪ {Sum.inr c₀})
    ((countable_range _).union (countable_singleton _))
  set MI : Set I := Sum.inl ⁻¹' M with hMI_def
  set MC : Set C := Sum.inr ⁻¹' M with hMC_def
  obtain ⟨N, hMN, hNc, hNcl⟩ := exists_countable_closed
    (fun n u ↦ D.opB n u ∪ opD req u ∪ D.opE MI n u)
    (fun n u ↦ ((D.countable_opB n u).union (countable_opD req u)).union
      (D.countable_opE MI n u)) hMc
  have hBM : ∀ k (u : Finset (I ⊕ C)), (u : Set _) ⊆ M → D.opB k u ⊆ M :=
    fun k u hu ↦ subset_union_left.trans (hMcl k u hu)
  have hCM : ∀ k (u : Finset (I ⊕ C)), (u : Set _) ⊆ M → D.opC k u ⊆ M :=
    fun k u hu ↦ subset_union_right.trans (hMcl k u hu)
  have hBN : ∀ k (u : Finset (I ⊕ C)), (u : Set _) ⊆ N → D.opB k u ⊆ N :=
    fun k u hu ↦ (subset_union_left.trans subset_union_left).trans (hNcl k u hu)
  have hDN : ∀ u : Finset (I ⊕ C), (u : Set _) ⊆ N → opD req u ⊆ N :=
    fun u hu ↦ (subset_union_right.trans subset_union_left).trans (hNcl 0 u hu)
  have hEN : ∀ k (u : Finset (I ⊕ C)), (u : Set _) ⊆ N → D.opE MI k u ⊆ N :=
    fun k u hu ↦ subset_union_right.trans (hNcl k u hu)
  have hMI : MI.Countable := hMc.preimage Sum.inl_injective
  refine ⟨{
    MI := MI
    NI := Sum.inl ⁻¹' N
    A := Sum.inr ⁻¹' N
    countable_A := hNc.preimage Sum.inr_injective
    countable_MI := hMI
    nonempty_A := ⟨c₀, hMN (hSM (Or.inr rfl))⟩
    ξs_mem := fun k ↦ hSM (Or.inl ⟨k, rfl⟩)
    MI_sub := fun ξ hξ ↦ hMN hξ
    t_sub := fun α hα k ξ hξ ↦ (D.opB_closed hBN hα k).1 ξ hξ
    K_col := fun α hα k y hy ↦ (D.opB_closed hBN hα k).2 y hy
    trace_inj := ?_
    reflect := ?_ }⟩
  · intro ξ hξ η hη hξA hηA htr
    by_contra hne
    have hreq : req ξ ≠ req η := by
      rcases lt_or_gt_of_ne hne with h | h
      · exact (((baloghFrame req ctrl).active_iff η).1 hηA).2.2 ξ h hξA
      · exact fun e ↦ (((baloghFrame req ctrl).active_iff ξ).1 hξA).2.2 η h hηA e.symm
    exact trace_ne_of_traceWit hreq (fun c hc ↦ opD_closed hDN hξ hη c hc) htr
  · intro β hβ
    refine D.reflect_of_step c₀ (fun α hα k ξ hξ ↦ (D.opB_closed hBN hα k).1 ξ hξ) β
      fun n k H hH ↦ D.exists_reflect_step (MC := MC) (NI := Sum.inl ⁻¹' N)
        (NC := Sum.inr ⁻¹' N) hMI
        (fun α hα k ξ hξ ↦ (D.opB_closed hBM hα k).1 ξ hξ)
        (fun s s₁ hs hs₁ k hcount α hα ↦ D.opC_closed hCM hs hs₁ k hcount α hα)
        (fun s s₁ Fs hs hs₁ hFs k h ↦ ?_) (fun hβM ↦ lt_irrefl _ (hβ n _ (hMN hβM))) k hH
    obtain ⟨α, hα, h⟩ := D.opE_closed hEN (fun ξ hξ ↦ hMN (hs ξ hξ)) hs₁ hFs k h
    exact ⟨α, hα, h⟩

end TopologyByExample.ScreenableDowker
