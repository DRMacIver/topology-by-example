/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.NormalCodeSystem

/-!
# Lifting finite conditions

A safe box includes enough earlier tests for each later condition that a point passes
the latter whenever its free input does. Induction on individual tests gives a local
basis of such boxes when closure coordinates are disabled.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Topology

namespace TopologyByExample.OpenProblems.Resolved.CodedSpaces

/-- Tests at one index. -/
def Checks (R : Box) (i : Idx) (v : Value) : Prop := ∀ t, (i, t) ∈ R → Pass v t

/-- Coordinate tests strictly before a given index. -/
def prior (R : Box) (i : Idx) : Box := {p ∈ R | p.1 < i}

namespace System

variable {c : Config} (s : System c)

/-- What the free input supplies in the absence of any restriction. -/
def raw (i : Idx) (v : Value) : Value :=
  match s.rule i with
  | .base _ => (v.1, none)
  | .pos _ => (positive v.1, none)
  | .sep _ => (0, v.2)
  | .cut _ _ => (0, none)

/-- A point avoids the base restriction at this index. -/
def clear (_s : System c) (i : Idx) (z : Pt) : Prop := ∀ y, i = b y → c.preset y z = none

/-- Each test has its prerequisites in the same box. -/
def Safe (R : Box) : Prop :=
  ∀ i t, (i, t) ∈ R → ∀ z ∈ cell s.k (prior R i), s.clear i z →
    Pass (s.raw i (free i z)) t → Pass (s.k i z) t

/-- Inputs passing the tests can be chosen independently by coordinate. -/
def Possible (R : Box) : Prop := ∀ i, ∃ v, Checks R i (s.raw i v)

/-- A safe box accepts any mixture of successful actual and unrestricted free tests. -/
theorem lift {R : Box} (hr : s.Safe R) (z : Pt)
    (h : ∀ i t, (i, t) ∈ R → Pass (s.k i z) t ∨
      (s.clear i z ∧ Pass (s.raw i (free i z)) t)) : z ∈ cell s.k R := by
  intro i
  induction i using WellFoundedLT.induction with
  | ind i ih =>
    intro t ht
    rcases h i t ht with hp | ⟨hc, hp⟩
    · exact hp
    · exact hr i t ht z (fun j u hu => ih j hu.2 u hu.1) hc hp

/-- Adding the tests of another safe box preserves safety. -/
theorem safe_union {R S : Box} (hr : s.Safe R) (hs : s.Safe S) : s.Safe (R ∪ S) := by
  intro i t ht z hz
  rcases ht with ht | ht
  · exact hr i t ht z fun j u m => hz j u ⟨Or.inl m.1, m.2⟩
  · exact hs i t ht z fun j u m => hz j u ⟨Or.inr m.1, m.2⟩

/-- Approximate a nonnegative real by a positive one in finitely many intervals. -/
private theorem perturb {R : Box} (hr : R.Finite) (i : Idx) {a : ℝ} (ha : 0 ≤ a)
    (hm : Checks R i (a, none)) : ∃ v : ℝ, 0 < v ∧ Checks R i (v, none) := by
  let U (p : Idx × Test) : Set ℝ := Ioo (p.2.1.1 : ℝ) p.2.1.2
  let S := {p ∈ R | p.1 = i}
  have ho : IsOpen (⋂ p ∈ S, U p) :=
    (hr.subset (sep_subset _ _)).isOpen_biInter fun _ _ => isOpen_Ioo
  have hx : a ∈ ⋂ p ∈ S, U p := by
    apply mem_iInter₂.mpr
    rintro ⟨j, t⟩ ⟨ht, (rfl : j = i)⟩
    exact (hm _ ht).1
  have hc : a ∈ closure (Ioi (0 : ℝ)) := by rw [closure_Ioi]; exact ha
  obtain ⟨v, hv, hv'⟩ := mem_closure_iff.mp hc _ ho hx
  exact ⟨v, hv', fun t ht => ⟨mem_iInter₂.mp hv (i, t) ⟨ht, rfl⟩, (hm t ht).2⟩⟩

/-- Without closure instructions, every occupied finite box admits free inputs. -/
theorem possible (hn : ¬c.cuts) {R : Box} (hr : R.Finite) {x : Pt} (hx : x ∈ cell s.k R) :
    s.Possible R := by
  intro i
  classical
  have h : Checks R i (s.k i x) := hx i
  have hv := s.valid i
  rw [s.value] at h
  unfold raw
  cases e : s.rule i with
  | base y =>
    rw [e] at h
    exact ⟨((c.preset y x).getD (free i x).1, none), h⟩
  | pos U =>
    rw [e] at h
    have ha : 0 ≤ if x ∈ U then positive (free i x).1 else 0 := by
      split
      · exact (positive_pos _).le
      · exact le_rfl
    obtain ⟨v, hv, hcheck⟩ := perturb hr i ha h
    exact ⟨(v, none), by simpa only [positive, ite_eq_left hv] using hcheck⟩
  | sep f =>
    rw [e] at h
    exact ⟨(0, (f x).or (free i x).2), h⟩
  | cut U W =>
    rw [e] at hv
    exact (hn hv.1).elim

private theorem guard_test (hn : ¬c.cuts) (x : Pt) (i : Idx) (t : Test)
    (hx : Pass (s.k i x) t) :
    ∃ W, IsOpen[s.before i] W ∧ x ∈ W ∧ ∀ z ∈ W, s.clear i z →
      Pass (s.raw i (free i z)) t → Pass (s.k i z) t := by
  classical
  have hv := s.valid i
  have ho := @isOpen_univ Pt (s.before i)
  rw [s.value] at hx
  cases e : s.rule i <;> rw [e] at hx hv
  case base y =>
    refine ⟨univ, ho, mem_univ _, fun z _ hz hp => ?_⟩
    rw [s.value, e]
    simpa only [raw, e, evaluate, hz y hv, Option.getD_none] using hp
  case pos U =>
    by_cases hm : x ∈ U
    · refine ⟨U, hv, hm, fun z hz _ hp => ?_⟩
      rw [s.value, e]
      simpa only [raw, e, evaluate, ite_eq_left hz] using hp
    · refine ⟨univ, ho, mem_univ _, fun z _ _ hp => ?_⟩
      rw [s.value, e]
      by_cases hz : z ∈ U
      · simpa only [raw, e, evaluate, ite_eq_left hz] using hp
      · simpa only [evaluate, ite_eq_right hm, ite_eq_right hz] using hx
  case sep f =>
    obtain ⟨W, hw, hm, hh⟩ := hv.2 x
    refine ⟨W, hw, hm, fun z hz _ hp => ?_⟩
    rw [s.value, e]
    cases he : f z with
    | none => simpa only [raw, e, evaluate, he, Option.none_or] using hp
    | some j => simpa only [evaluate, he, hh hz j he, Option.some_or] using hx
  case cut U W => exact (hn hv.1).elim

private theorem saturate (x : Pt) (D : Set Idx) (R : Box) (hr : R.Finite)
    (hd : dom R ⊆ D) (hx : x ∈ cell s.k R)
    (down : ∀ i ∈ D, ∀ j, j < i → j ∈ D)
    (ih : ∀ i ∈ D, ∀ t, Pass (s.k i x) t →
      ∃ S : Box, S.Finite ∧ (∀ j ∈ dom S, j ≤ i) ∧ x ∈ cell s.k S ∧ s.Safe S ∧ (i, t) ∈ S) :
    ∃ S : Box, S.Finite ∧ dom S ⊆ D ∧ x ∈ cell s.k S ∧ s.Safe S ∧ R ⊆ S := by
  induction R, hr using Set.Finite.induction_on with
  | empty => exact ⟨∅, finite_empty, by simp [dom], hx, fun _ _ h => h.elim, Subset.rfl⟩
  | @insert a R _ _ h =>
    obtain ⟨i, t⟩ := a
    have hi := hd (mem_dom (show (i, t) ∈ insert (i, t) R from mem_insert _ _))
    obtain ⟨S, hs, he, hm, ha, ht⟩ := ih i hi t (hx i t (mem_insert _ _))
    obtain ⟨T, hT, hD, hM, hA, hR⟩ := h (fun _ hj =>
      hd (image_mono (subset_insert _ _) hj)) fun j u hu => hx j u (mem_insert_of_mem _ hu)
    refine ⟨S ∪ T, hs.union hT, ?_, (cell_union _ _ _).symm ▸ And.intro hm hM,
      s.safe_union ha hA, insert_subset (Or.inl ht) (hR.trans subset_union_right)⟩
    rw [dom, image_union]
    refine union_subset (fun j hj => ?_) hD
    rcases (he j hj).eq_or_lt with rfl | hl
    · exact hi
    · exact down i hi j hl

/-- An earlier-stage neighbourhood admits a safe finite refinement using only earlier tests. -/
theorem refine_open (hn : ¬c.cuts) {x : Pt} {D : Set Idx}
    (down : ∀ i ∈ D, ∀ j, j < i → j ∈ D) {W : Set Pt}
    (ho : IsOpen[top s.k D] W) (hx : x ∈ W) :
    ∃ S : Box, S.Finite ∧ dom S ⊆ D ∧ x ∈ cell s.k S ∧ s.Safe S ∧ cell s.k S ⊆ W := by
  obtain ⟨R, hr, hd, hm, hw⟩ := ho x hx
  suffices ∃ S : Box, S.Finite ∧ dom S ⊆ D ∧ x ∈ cell s.k S ∧ s.Safe S ∧ R ⊆ S by
    obtain ⟨S, hs, he, ht, ha, hR⟩ := this
    exact ⟨S, hs, he, ht, ha, fun z hz => hw fun i t m => hz i t (hR m)⟩
  apply s.saturate x D R hr hd hm down
  intro i
  induction i using WellFoundedLT.induction with
  | ind i ih =>
    intro hi t ht
    obtain ⟨U, hu, hxu, hguard⟩ := s.guard_test hn x i t ht
    obtain ⟨A, ha, he, ham, hau⟩ := hu x hxu
    obtain ⟨S, hs, hS, hxs, hsafe, hAS⟩ :=
      s.saturate x (Iio i) A ha he ham (fun _ hj _ hk => lt_trans hk hj)
        (fun j hj => ih j hj (down i hi j hj))
    refine ⟨insert (i, t) S, hs.insert _, ?_, ?_, ?_, mem_insert _ _⟩
    · rintro _ ⟨p, hp, rfl⟩
      rcases hp with rfl | hp
      · exact le_rfl
      · exact (show p.1 < i from hS ⟨p, hp, rfl⟩).le
    · rintro j u (e | m)
      · obtain ⟨rfl, rfl⟩ := Prod.mk.inj e
        exact ht
      · exact hxs j u m
    · intro j u m z hz
      rcases m with e | m
      · obtain ⟨rfl, rfl⟩ := Prod.mk.inj e
        exact hguard z (hau fun k v hv => hz k v
          ⟨mem_insert_of_mem _ (hAS hv), hS (mem_dom (hAS hv))⟩)
      · exact hsafe j u m z fun k v hv => hz k v ⟨mem_insert_of_mem _ hv.1, hv.2⟩

end System

end TopologyByExample.OpenProblems.Resolved.CodedSpaces
