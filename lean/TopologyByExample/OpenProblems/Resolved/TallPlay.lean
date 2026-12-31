/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch18To37
public import TopologyByExample.OpenProblems.QagtPartQ1

/-!
# Countably many choices at every position in the long Rothberger game

An indexed play uses natural numbers to select moves from countable
subcovers. Recursion computes the corresponding sequence of responses.
At a given stage only the entries strictly before that stage affect
the history, so any completion of a partial play gives the same history.
The absence of a winning strategy for ONE is therefore equivalent
to a covering branch in every open covering tree. A covering
play already covers before some countable stage by Lindelöfness.

The equivalence is due to F. D. Tall, and to M. Scheepers and F. D. Tall
(arXiv:0902.1944, Theorem 1).

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function
open Cardinal hiding univ
open TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.TallTrees

open SelectionPrinciples OrdinalCombinatorics Order

local notation "Ω" => OrdinalCombinatorics.OmegaOne

/-- Successors for extending plays by a single move. -/
noncomputable local instance : SuccOrder Ω := SuccOrder.ofLinearWellFoundedLT Ω

variable {A B : Type}

/-- The part of a play strictly before a stage. -/
def past (f : Ω → A) (a : Ω) (i : Iio a) : A := f i.val

/-- Run a recursion in which two players alternate moves. -/
def run (step : ∀ a : Ω, (Iio a → A) → B → A)
    (f : Ω → B) : Ω → A :=
  WellFoundedLT.fix fun a r ↦ step a (fun i ↦ r i.val i.property) (f a)

theorem run_apply (step : ∀ a : Ω, (Iio a → A) → B → A)
    (f : Ω → B) (a : Ω) :
    run step f a = step a (past (run step f) a) (f a) := by
  conv_lhs => unfold run; rw [WellFoundedLT.fix_eq]
  rfl

theorem run_congr (step : ∀ a : Ω, (Iio a → A) → B → A)
    {f g : Ω → B} (a : Ω) (hp : past f a = past g a) :
    past (run step f) a = past (run step g) a := by
  induction a using WellFoundedLT.induction with
  | ind a ih =>
    funext i
    dsimp only [past]
    rw [run_apply, run_apply, show f i.val = g i.val from congrFun hp i,
      ih i.val i.property (funext fun j ↦
        congrFun hp ⟨j.val, lt_trans (mem_Iio.mp j.property) (mem_Iio.mp i.property)⟩)]

/-- Fill in a history after it runs out. -/
def fill [Inhabited A] {a : Ω} (h : Iio a → A) (i : Ω) : A :=
  if hi : i < a then h ⟨i, hi⟩ else default

theorem past_fill [Inhabited A] {a : Ω} (h : Iio a → A) : past (fill h) a = h :=
  funext fun i ↦ dite_eq_left i.property

theorem past_run_fill [Inhabited B] (step : ∀ a : Ω, (Iio a → A) → B → A)
    (f : Ω → B) (a : Ω) :
    past (run step (fill (past f a))) a = past (run step f) a :=
  run_congr step _ (past_fill _)

/-- One more digit of an initial segment. -/
def digit (f : Ω → ℕ) (a : Ω) (n : ℕ) (i : Iio (succ a)) :=
  if i.val = a then n else f i.val

theorem past_digit (f : Ω → ℕ) (a : Ω) :
    digit f a (f a) = past f (succ a) := by
  funext i
  simp only [digit, past]
  split
  · exact congrArg f (by simp_all)
  · rfl

variable {X : Type} [TopologicalSpace X]

theorem enumerate_cover [LindelofSpace X] {C : Set (Set X)} (h : C ∈ openCovers X) :
    ∃ v : ℕ → Set X, (∀ n, v n ∈ C) ∧ ∀ x, ∃ n, x ∈ v n := by
  have hc : SelectionPrinciples.IsOpenCover C := h
  have hsub : univ ⊆ ⋃ U : C, U.val := by
    intro x _
    obtain ⟨U, hu, hx⟩ := hc.covers x
    exact mem_iUnion.mpr ⟨⟨U, hu⟩, hx⟩
  obtain ⟨s, hs, hcov⟩ := isLindelof_univ.elim_countable_subcover
    (fun U : C ↦ U.val) (fun U ↦ hc.isOpen _ U.property) hsub
  obtain ⟨V, hv⟩ := hc.nonempty
  let w : C := ⟨V, hv⟩
  obtain ⟨u, hu⟩ := (hs.insert w).exists_eq_range (insert_nonempty _ _)
  refine ⟨fun n ↦ (u n).val, fun n ↦ (u n).property, fun x ↦ ?_⟩
  obtain ⟨U, hU, hx⟩ := mem_iUnion₂.mp (hcov (mem_univ x))
  obtain ⟨n, rfl⟩ := hu.subset (mem_insert_of_mem w hU)
  exact ⟨n, hx⟩

open QagtPartQ1 Opit2Ch18To37

/-- The indexed response on a successor level, and the empty set at other levels. -/
def response (step : ∀ a : Ω, (Iio a → Set X) → ℕ → Set X)
    (b : Ω) (h : Iio b → ℕ) : Set X := by
  classical
  exact if hb : ∃ a, succ a = b then run step (fill h) hb.choose else ∅

omit [TopologicalSpace X] in
theorem response_succ (step : ∀ a : Ω, (Iio a → Set X) → ℕ → Set X)
    (f : Ω → ℕ) (a : Ω) :
    response step (succ a) (past f (succ a)) = run step f a := by
  have hp : ∃ i, succ i = succ a := ⟨a, rfl⟩
  rw [response, dite_eq_left hp, succ_injective hp.choose_spec]
  exact congrFun (past_run_fill step f (succ a)) ⟨a, mem_Iio.mpr (lt_succ a)⟩

/-- A winning strategy cannot exist if every open covering tree has a covering branch. -/
theorem no_win (h : TallLindelofGDeltaCoveringTreeBranchCover) :
    TallChImpliesLindelofGDeltaPointsIndestructible := by
  rintro X t ht hl hg ⟨σ, hs, hw⟩
  choose step hm hc using fun a r ↦ enumerate_cover (hs a r)
  have ho (f : Ω → ℕ) (a : Ω) : IsOpen (run step f a) := by
    rw [run_apply]
    exact (show SelectionPrinciples.IsOpenCover _ from hs a _).isOpen _ (hm _ _ _)
  have hu (b : Ω) (r : Iio b → ℕ) : IsOpen (response step b r) := by
    unfold response
    split
    exacts [ho _ _, isOpen_empty]
  obtain ⟨a, r, hr⟩ := h X ht hl hg (response step) hu (by
    intro a b hab hmax r
    have he : succ a = b := le_antisymm (succ_le_of_lt hab)
      (le_of_not_gt fun h ↦ (lt_succ a).not_ge (hmax _ h))
    subst b
    refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨n, hn⟩ := hc a (past (run step (fill r)) a) x
    let f := Function.update (fill r) a n
    have hp : past f a = r := by
      refine Eq.trans ?_ (past_fill r)
      exact funext fun i ↦ Function.update_of_ne (ne_of_lt i.property) _ _
    refine mem_iUnion₂.mpr ⟨past f (succ a), fun i ↦ congrFun hp i, ?_⟩
    have he : past f a = past (fill r) a := hp.trans (past_fill r).symm
    rw [response_succ, run_apply, run_congr step a he, show f a = n from update_self _ _ _]
    exact hn)
  let f := fill r
  apply hw (run step f)
  · intro i
    rw [run_apply]
    exact hm _ _ _
  refine eq_univ_of_forall fun x ↦ ?_
  obtain ⟨b, hb⟩ := mem_iUnion.mp (show x ∈ _ from hr.symm.subset (mem_univ x))
  have lt (i : Iio b.val) : i.val < a := lt_trans (mem_Iio.mp i.property) (mem_Iio.mp b.property)
  have hp : (fun i : Iio b.val ↦ r ⟨i.val, lt i⟩) = past f b.val :=
    funext fun i ↦ (congrFun (past_fill r) ⟨i.val, lt i⟩).symm
  rw [hp] at hb
  unfold response at hb
  split at hb
  · rename_i h
    have hlt : h.choose < b.val := (lt_succ _).trans_eq h.choose_spec
    have e : run step (fill (past f b.val)) h.choose = run step f h.choose :=
      congrFun (past_run_fill step f b.val) ⟨h.choose, hlt⟩
    exact mem_iUnion.mpr ⟨h.choose, e ▸ hb⟩
  · contradiction

/-- The open set indexed by a history and one further digit. -/
def child (U : ∀ a : Ω, (Iio a → ℕ) → Set X) (a : Ω)
    (r : Iio a → ℕ) (n : ℕ) : Set X :=
  U (succ a) (digit (fill r) a n)

omit [TopologicalSpace X] in
theorem child_eq (U : ∀ a : Ω, (Iio a → ℕ) → Set X) (f : Ω → ℕ) (a : Ω) :
    child U a (past f a) (f a) = U (succ a) (past f (succ a)) := by
  apply congrArg (U (succ a))
  funext i
  have hle : i.val ≤ a := le_of_lt_succ i.property
  rcases hle.eq_or_lt with h | h
  · simp only [digit, h, ↓reduceIte, past]
  · rw [digit, ite_eq_right h.ne]
    exact congrFun (past_fill (past f a)) ⟨i.val, h⟩

/-- Recover the digit corresponding to the response from TWO. -/
def recover (U : ∀ a : Ω, (Iio a → ℕ) → Set X) (a : Ω)
    (r : Iio a → ℕ) (V : Set X) : ℕ := by
  classical
  exact if h : V ∈ range (child U a r) then h.choose else 0

omit [TopologicalSpace X] in
theorem recover_eq (U : ∀ a : Ω, (Iio a → ℕ) → Set X)
    (a : Ω) (r : Iio a → ℕ) {V : Set X} (h : V ∈ range (child U a r)) :
    child U a r (recover U a r V) = V := by
  rw [recover, dite_eq_left h]
  exact h.choose_spec

theorem branch (h : TallChImpliesLindelofGDeltaPointsIndestructible) :
    TallLindelofGDeltaCoveringTreeBranchCover := by
  intro X t ht hl hg U ho hu
  have full : ∃ f : Ω → ℕ, ⋃ a, U a (past f a) = univ := by
    by_contra! hn
    let σ (a : Ω) (r : Iio a → Set X) :=
      range (child U a (past (run (recover U) (fill r)) a))
    apply h X ht hl hg
    refine ⟨σ, fun a r ↦ ?_, fun v hv he ↦ ?_⟩
    · let p := past (run (recover U) (fill r)) a
      refine ⟨⟨range_nonempty _, fun x ↦ ?_, ?_⟩, ?_⟩
      · have hcov := hu a (succ a) (lt_succ a) (fun _ h ↦ le_of_lt_succ h) p
        obtain ⟨g, hgp, hx⟩ := mem_iUnion₂.mp (hcov.symm.subset (mem_univ x))
        let n := g ⟨a, lt_succ a⟩
        have heq : child U a p n = U (succ a) g := by
          apply congrArg (U (succ a))
          funext i
          rcases (le_of_lt_succ (mem_Iio.mp i.property)).eq_or_lt with h | h
          · rw [digit, ite_eq_left h]
            exact congrArg g (Subtype.ext h.symm)
          · rw [digit, ite_eq_right h.ne]
            exact (congrFun (past_fill p) ⟨i.val, h⟩).trans (hgp ⟨i.val, h⟩).symm
        exact ⟨_, mem_range_self n, heq.symm ▸ hx⟩
      · rintro ⟨n, he⟩
        let g := digit (fill p) a n
        apply hn (fill g)
        refine eq_univ_of_forall fun x ↦ mem_iUnion.mpr ⟨succ a, ?_⟩
        rw [past_fill]
        exact (show U (succ a) g = univ from he).symm.subset (mem_univ x)
      · rintro _ ⟨n, rfl⟩
        exact ho _ _
    · let f := run (recover U) v
      apply hn f
      refine eq_univ_of_forall fun x ↦ ?_
      obtain ⟨a, hx⟩ := mem_iUnion.mp (he.symm.subset (mem_univ x))
      have hm : v a ∈ range (child U a (past f a)) := by
        rw [← show past (run (recover U) (fill (past v a))) a = past f a from
          past_run_fill _ _ _]
        exact hv a
      refine mem_iUnion.mpr ⟨succ a, ?_⟩
      have hf : f a = recover U a (past f a) (v a) := run_apply _ _ _
      rwa [← child_eq U f a, hf, recover_eq _ _ _ hm]
  obtain ⟨f, hf⟩ := full
  obtain ⟨S, hs, hS⟩ := isLindelof_univ.elim_countable_subcover
    (fun a ↦ U a (past f a)) (fun a ↦ ho _ _) hf.symm.subset
  obtain ⟨a, ha⟩ := OrdinalCombinatorics.exists_bound_of_countable hs
  refine ⟨a, past f a, eq_univ_of_forall fun x ↦ ?_⟩
  obtain ⟨b, hb, hx⟩ := mem_iUnion₂.mp (hS (mem_univ x))
  exact mem_iUnion.mpr ⟨⟨b, ha hb⟩, hx⟩

/-- The game formulation of TBE-OP-0974 and the covering-tree formulation
of TBE-OP-0533 are equivalent. -/
theorem equivalent : TallChImpliesLindelofGDeltaPointsIndestructible ↔
    TallLindelofGDeltaCoveringTreeBranchCover :=
  ⟨branch, no_win⟩

end TopologyByExample.OpenProblems.Resolved.TallTrees
