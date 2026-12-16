/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CoverGames
import all TopologyByExample.Theorems.CoverGames
public import TopologyByExample.Theorems.SmallClasses

/-!
# Strategies for finite targets from strategies for points

A state can request countably many continuations. A play explores them all by pairing
each turn with the index of a requested continuation.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
-/

noncomputable section

open Set

namespace TopologyByExample.CoverGames

universe u

variable {X : Type u} [TopologicalSpace X] {r : Size}

private abbrev Move (k : Kind) (X : Type u) [TopologicalSpace X] :=
  {U : Set (Set X) // Legal k U}

private structure Plan (k : Kind) (r : Size) (X : Type u) [TopologicalSpace X] where
  State : Type u
  start : State
  pick : State → Move k X → Set (Set X)
  next : State → Move k X → ℕ → State
  valid : ∀ s U, pick s U ⊆ U.val ∧ r.allows (pick s U)

private def Plan.ensures {k : Kind} (P : Plan k r X) (goal : Set (Set X) → Prop) :=
  ∀ (B : Set P.State) (A : Set (Set X)), P.start ∈ B →
    (∀ s ∈ B, ∃ U, P.pick s U ⊆ A ∧ ∀ i, P.next s U i ∈ B) → goal A

private theorem pointPlan (h : Wins .point r .history X) :
    ∃ P : Plan .point r X, P.ensures (Covers .point) := by
  classical
  obtain ⟨F, he, hw⟩ := h.out
  let D : Move .point X := ⟨{univ}, singleton_nonempty _, by simp, by simp,
    fun s _ ↦ ⟨univ, rfl, subset_univ s⟩⟩
  let S := ℕ × (ℕ → Move .point X)
  let step (s : S) (U : Move .point X) := Function.update s.2 s.1 U
  let P : Plan .point r X := {
    State := S
    start := (0, fun _ ↦ D)
    pick := fun s U ↦ F (fun i ↦ (step s U i).val) s.1
    next := fun s U _ ↦ (s.1 + 1, step s U)
    valid := by
      intro s U
      simpa only [step, Function.update_self] using
        (hw (fun i ↦ (step s U i).val) (fun i ↦ (step s U i).property)).1 s.1 }
  refine ⟨P, ?_⟩
  intro B A hb ht
  have : Nonempty (Move .point X) := ⟨D⟩
  choose! g hg hnext using ht
  let s : ℕ → S := Nat.rec P.start fun _ t ↦ P.next t (g t) 0
  have hs (n : ℕ) : (s n).1 = n ∧ s n ∈ B := by
    induction n with
    | zero => exact ⟨rfl, hb⟩
    | succ n ih => exact ⟨congrArg Nat.succ ih.1, hnext _ ih.2 0⟩
  have hprev (n i : ℕ) (hi : i ≤ n) : step (s n) (g (s n)) i = g (s i) := by
    induction n with
    | zero => simp [step, (hs 0).1, Nat.eq_zero_of_le_zero hi]
    | succ n ih =>
      by_cases e : i = n + 1
      · simp [step, (hs _).1, e]
      unfold step
      rw [(hs (n+1)).1, Function.update_of_ne e]
      exact ih (by omega)
  intro t ht'
  obtain ⟨u, hu, hu'⟩ := (hw (fun i ↦ (g (s i)).val) (fun i ↦ (g (s i)).property)).2 t ht'
  obtain ⟨n, hn⟩ := mem_iUnion.mp hu
  refine ⟨u, hg _ (hs n).2 ?_, hu'⟩
  change u ∈ F (fun i ↦ (step (s n) (g (s n)) i).val) (s n).1
  rw [(hs n).1, he _ (fun i ↦ (g (s i)).val) _ (fun i hi ↦ congrArg Subtype.val (hprev n i hi))]
  exact hn

private def lists (n : ℕ) (A : Set (Set X)) :=
  ∀ l : List X, l.length = n → ∃ u ∈ A, ∀ x ∈ l, x ∈ u

private theorem allowed_finite {α : Type*} {s : Set α} (h : r.allows s) : s.Finite := by
  cases r with
  | one => obtain ⟨x, rfl⟩ := h; exact finite_singleton _
  | fin => exact h

private theorem allowed_union {α β : Type*} {s : Set α} {f : α → Set β} (h : r.allows s)
    (hf : ∀ i, r.allows (f i)) : r.allows (⋃ i ∈ s, f i) := by
  cases r with
  | one =>
    obtain ⟨x, rfl⟩ := h
    simpa only [biUnion_singleton] using hf x
  | fin => exact (allowed_finite h).biUnion fun i _ ↦ allowed_finite (hf i)

private def atPoint (U : Move .omega X) (x : X) : Move .omega X := by
  have hc : Covers .omega {u ∈ U.val | x ∈ u} := by
    intro t ht
    obtain ⟨u, hu, he⟩ := U.property.2.2.2 (insert x t) ((show t.Finite from ht).insert x)
    exact ⟨u, ⟨hu, he (mem_insert _ _)⟩, (subset_insert _ _).trans he⟩
  refine ⟨{u ∈ U.val | x ∈ u}, ?_, fun _ h ↦ U.property.2.1 _ h.1,
    fun h e ↦ U.property.2.2.1 h e.1, hc⟩
  obtain ⟨u, hu, -⟩ := hc ∅ finite_empty
  exact ⟨u, hu⟩

private theorem liftPlan [Nonempty X] (Q : Plan .point r X) (hq : Q.ensures (Covers .point))
    {n : ℕ} (P : Plan .omega r X) (hp : P.ensures (lists n)) :
    ∃ R : Plan .omega r X, R.ensures (lists (n+1)) := by
  classical
  let S := P.State × Q.State
  let A (s : S) (U : Move .omega X) (x : X) := P.pick s.1 (atPoint U x)
  let J (s : S) (U : Move .omega X) (x : X) := ⋂ u ∈ A s U x, u
  let M (s : S) (U : Move .omega X) : Move .point X := by
    refine ⟨range (J s U), range_nonempty _, ?_, by simp, ?_⟩
    · rintro _ ⟨x, rfl⟩
      exact (allowed_finite (P.valid s.1 (atPoint U x)).2).isOpen_biInter
        fun u hu ↦ U.property.2.1 _ ((P.valid _ (atPoint U x)).1 hu).1
    · rintro _ ⟨x, rfl⟩
      exact ⟨_, mem_range_self x, singleton_subset_iff.mpr
        (mem_iInter₂.mpr fun u hu ↦ ((P.valid _ (atPoint U x)).1 hu).2)⟩
  let D (s : S) U := Q.pick s.2 (M s U)
  choose! f hf using fun (s : S) U j (hj : j ∈ D s U) ↦
    show ∃ x, J s U x = j from (Q.valid _ (M s U)).1 hj
  choose e he using fun (s : S) U ↦ countable_iff_exists_subset_range.mp
    (show (D s U).Countable from (allowed_finite (Q.valid _ (M s U)).2).countable)
  let R : Plan .omega r X := {
    State := S
    start := (P.start, Q.start)
    pick := fun s U ↦ ⋃ j ∈ D s U, A s U (f s U j)
    next := fun s U i ↦ if i.unpair.1 = 0 then (s.1, Q.next s.2 (M s U) i.unpair.2)
      else (P.next s.1 (atPoint U (f s U (e s U (i.unpair.1 - 1)))) i.unpair.2, Q.start)
    valid := fun s U ↦ ⟨iUnion₂_subset fun j _ u hu ↦
      ((P.valid _ (atPoint U (f s U j))).1 hu).1,
      allowed_union (Q.valid _ (M s U)).2 fun j ↦ (P.valid _ (atPoint U (f s U j))).2⟩ }
  refine ⟨R, ?_⟩
  intro B V hb ht l hl
  cases l with
  | nil => simp at hl
  | cons x l =>
    let C := {p | (p, Q.start) ∈ B}
    let W := {u ∈ V | x ∈ u}
    have hstep (p : P.State) (h : p ∈ C) :
        ∃ U, P.pick p U ⊆ W ∧ ∀ i, P.next p U i ∈ C := by
      let E := {j : Set X | ∃ (q : Q.State) (U : Move .omega X), j ∈ D (p,q) U ∧
        R.pick (p,q) U ⊆ V ∧ ∀ i, R.next (p,q) U i ∈ B}
      have hE : Covers .point E := by
        refine hq {q | (p, q) ∈ B} E h ?_
        intro q hq'
        obtain ⟨U, hu, hn⟩ := ht (p,q) hq'
        refine ⟨M (p,q) U, fun j hj ↦ ⟨q, U, hj, hu, hn⟩, fun i ↦ ?_⟩
        simpa [R] using hn (Nat.pair 0 i)
      obtain ⟨j, ⟨q, U, hj, hu, hn⟩, hx⟩ := hE {x} ⟨x, rfl⟩
      refine ⟨atPoint U (f (p,q) U j), fun u hmem ↦
        ⟨hu (mem_iUnion₂.mpr ⟨j, hj, hmem⟩), ?_⟩, ?_⟩
      · have hm : x ∈ J (p,q) U (f (p,q) U j) := (hf _ _ _ hj).symm ▸ hx rfl
        exact mem_iInter₂.mp hm u hmem
      · obtain ⟨a, ha⟩ := he _ _ hj
        intro i
        simpa [C, R, ha] using hn (Nat.pair (a+1) i)
    obtain ⟨u, hu, hu'⟩ := hp C W hb hstep l (by simpa using hl)
    exact ⟨u, hu.1, by simpa [hu.2] using hu'⟩

private theorem allPlans [Nonempty X] (h : Wins .point r .history X) (n : ℕ) :
    ∃ P : Plan .omega r X, P.ensures (lists n) := by
  obtain ⟨Q, hq⟩ := pointPlan h
  induction n with
  | zero =>
    let a (U : Move .omega X) := U.property.1.choose
    let P : Plan .omega r X := {
      State := X
      start := Classical.arbitrary X
      pick := fun _ U ↦ {a U}
      next := fun x _ _ ↦ x
      valid := by
        intro _ U
        refine ⟨singleton_subset_iff.mpr U.property.1.choose_spec, ?_⟩
        cases r with
        | fin => exact finite_singleton _
        | one => exact ⟨_, rfl⟩ }
    refine ⟨P, ?_⟩
    intro B A hb ht l hl
    obtain ⟨U, hu, -⟩ := ht _ hb
    exact ⟨a U, hu rfl, by simp [List.length_eq_zero_iff.mp hl]⟩
  | succ n ih =>
    obtain ⟨P, hp⟩ := ih
    exact liftPlan Q hq P hp

private def visit (P : Plan .omega r X) (U : ℕ → Move .omega X) : ℕ → P.State
  | 0 => P.start
  | n + 1 => P.next (visit P U n.unpair.1) (U n.unpair.1) n.unpair.2
termination_by n => n
decreasing_by exact Nat.lt_succ_of_le (Nat.unpair_left_le _)

private theorem visit_eq (P : Plan .omega r X) (U V : ℕ → Move .omega X) (n : ℕ)
    (h : ∀ i, i < n → U i = V i) : visit P U n = visit P V n := by
  induction n using Nat.strong_induction_on with
  | ind n ih =>
    cases n with
    | zero => simp [visit]
    | succ n =>
      have ht := Nat.lt_succ_of_le (Nat.unpair_left_le n)
      rw [visit, visit, ih _ ht (fun i hi ↦ h i (hi.trans ht)), h _ ht]

private theorem omega_strategy (h : Wins .point r .history X) :
    Wins .omega r .history X := by
  classical
  by_cases hd : Nonempty (Move .omega X)
  · obtain ⟨D⟩ := hd
    have : Nonempty X := by
      by_contra! he
      obtain ⟨u, hu⟩ := D.property.1
      exact D.property.2.2.1 (by simp) (Subsingleton.elim u univ ▸ hu)
    choose P hp using allPlans h
    let legal (U : Set (Set X)) : Move .omega X := if hu : Legal .omega U then ⟨U, hu⟩ else D
    let play (U : ℕ → Set (Set X)) (n i : ℕ) := legal (U (Nat.pair n i))
    let F (U : ℕ → Set (Set X)) (n i : ℕ) :=
      (P n).pick (visit (P n) (play U n) i) (play U n i)
    refine ⟨fun U t ↦ F U t.unpair.1 t.unpair.2, ?_, ?_⟩
    · intro U V t he
      have hplay (j : ℕ) (hj : j ≤ t.unpair.2) :
          play U t.unpair.1 j = play V t.unpair.1 j := by
        apply congrArg legal
        apply he
        change Nat.pair t.unpair.1 j ≤ t
        conv_rhs => rw [← Nat.pair_unpair t]
        exact (show StrictMono (Nat.pair t.unpair.1) from fun _ _ ↦
          Nat.pair_lt_pair_right _).monotone hj
      exact congrArg₂ (P t.unpair.1).pick (visit_eq _ _ _ _ fun j hj ↦ hplay j hj.le)
        (hplay _ le_rfl)
    · intro U hu
      refine ⟨?_, ?_⟩
      · intro t
        have hv := (P t.unpair.1).valid (visit (P t.unpair.1) (play U t.unpair.1) t.unpair.2)
          (play U t.unpair.1 t.unpair.2)
        refine ⟨hv.1.trans ?_, hv.2⟩
        simp [play, legal, hu t]
      · intro s hs
        let l := (show s.Finite from hs).toFinset.toList
        let n := l.length
        let B := range (visit (P n) (play U n))
        have hb : (P n).start ∈ B := ⟨0, by rw [visit]⟩
        have hstep : ∀ p ∈ B, ∃ W, (P n).pick p W ⊆ ⋃ i, F U n i ∧
            ∀ j, (P n).next p W j ∈ B := by
          rintro _ ⟨i, rfl⟩
          refine ⟨play U n i, subset_iUnion (F U n) i, fun j ↦ ⟨Nat.pair i j + 1, ?_⟩⟩
          rw [visit, Nat.unpair_pair]
        obtain ⟨u, hu', hsub⟩ := hp n B _ hb hstep l rfl
        obtain ⟨i, hi⟩ := mem_iUnion.mp hu'
        exact ⟨u, mem_iUnion.mpr ⟨Nat.pair n i, by simpa only [Nat.unpair_pair] using hi⟩,
          fun x hx ↦ hsub x (by simpa [l])⟩
  · exact ⟨fun _ _ ↦ ∅, fun _ _ _ _ ↦ rfl, fun U hu ↦ (hd ⟨U 0, hu 0⟩).elim⟩

public section

/-- A strategic Menger space is ω-Menger. -/
theorem omegaMenger_of_strategic (h : Wins .point .fin .history X) :
    Wins .omega .fin .sequence X := (omega_strategy h).selection

/-- A strategic Rothberger space is ω-Rothberger. -/
theorem omegaRothberger_of_strategic (h : Wins .point .one .history X) :
    Wins .omega .one .sequence X := (omega_strategy h).selection

/-- When compact sets are finite, the finite-target strategy also handles compact targets. -/
theorem strategicK_of_anticompact [AnticompactSpace X] (h : Wins .point .one .history X) :
    Wins .compact .one .history X := by
  obtain ⟨F, he, hw⟩ := (omega_strategy h).out
  refine ⟨F, he, fun U hu ↦ ?_⟩
  have hl (n : ℕ) : Legal .omega (U n) :=
    ⟨(hu n).1, (hu n).2.1, fun _ ↦ (hu n).2.2.1 (by simp), fun s hs ↦
      (hu n).2.2.2 s (show s.Finite from hs).isCompact⟩
  exact ⟨(hw U hl).1, fun s hs ↦ (hw U hl).2 s (AnticompactSpace.finite_of_isCompact s hs)⟩

end

end TopologyByExample.CoverGames
