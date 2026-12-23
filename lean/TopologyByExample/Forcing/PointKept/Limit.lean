/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PointKept.Cuts
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-!
# The limit of a sequence of stages

A sequence of trees is given each of which reads a sequence of narrow sets of strings. The tree of
the next stage is contained in the previous one and agrees with it up to some level. We prune the
trees: at the levels which belong to a stage we use the chosen sets of labels for the tree of the
stage. The limit is the tree of the nodes reached by the pruning. No node of the limit decides that
a given string belongs to the set at its place.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.Forcing.PointKept

open MeasuredQSet PartitionTight CreatureQSet

/-- A sequence of stages. The nodes of the tree with the number `n` are given by `S n`, their
labels by `O n`, and the sets which the tree reads by `R n`. The stage begins at the level `L n`,
and the tree agrees with the previous one up to the level `l n`. -/
structure Stages (S : ℕ → List ℕ → Prop) (O : ℕ → List ℕ → Finset ℕ)
    (R : ℕ → ℕ → List ℕ → Set Str) (e w : ℕ → ℕ → ℕ) (y : ℕ → Str) (L l : ℕ → ℕ) : Prop where
  reads : ∀ n, Reads (O n) (R n) (e n) (w n)
  lt_labels : ∀ n t, ∀ d ∈ O n t, d < labels t.length
  nil : ∀ n, S n []
  mem_app : ∀ n t d, S n t → (S n (app t d) ↔ d ∈ O n t)
  anti : ∀ n t, S (n + 1) t → S n t
  low : ∀ n t, S n t → t.length ≤ l (n + 1) → S (n + 1) t
  agree : ∀ n t, t.length < l (n + 1) → O (n + 1) t = O n t
  one_le : 1 ≤ L 0
  lt : ∀ n, L (n + 1) < l (n + 1)
  next : ∀ n, L n < L (n + 1)
  next_level : ∀ n, l n < L (n + 1)
  level : ∀ n, ∀ j < L (n + 1), e n j ≤ l (n + 1)
  level' : ∀ n, ∀ j < L (n + 1), e (n + 1) j ≤ l (n + 1)
  same : ∀ n, ∀ j < L (n + 1), ∀ v, v.length = l (n + 1) → R (n + 1) j v = R n j v
  light : ∀ n, ∀ j ≥ L n, ¬ Heavy (O n) (R n) (e n) j j (y j)
  fit : ∀ i ≥ L 0, (i + 1) * 2 ^ (i + 2) ≤ 2 ^ (Num.k i).sqrt

/-- The number of the stage to which the level `i` belongs. -/
def stageOf (L : ℕ → ℕ) (i : ℕ) : ℕ := Nat.findGreatest (fun n ↦ L n ≤ i) i

section StageOf

variable {L : ℕ → ℕ} {i n : ℕ}

/-- The level is not before the beginning of its stage. -/
theorem le_of_stageOf (h : L 0 ≤ i) : L (stageOf L i) ≤ i :=
  Nat.findGreatest_spec (P := fun n ↦ L n ≤ i) (Nat.zero_le i) h

/-- The level is before the beginning of the next stage. -/
theorem lt_of_stageOf (hL : StrictMono L) : i < L (stageOf L i + 1) := by
  by_contra h
  have h1 : stageOf L i + 1 ≤ i := hL.le_apply.trans (not_lt.mp h)
  have := Nat.le_findGreatest (P := fun n ↦ L n ≤ i) h1 (not_lt.mp h)
  exact absurd this (by unfold stageOf; omega)

/-- The number of the stage is determined by the bounds. -/
theorem stageOf_eq (hL : StrictMono L) (h1 : L n ≤ i) (h2 : i < L (n + 1)) : stageOf L i = n := by
  have h3 := le_of_stageOf ((hL.monotone (Nat.zero_le n)).trans h1)
  have h4 := lt_of_stageOf (i := i) hL
  have h5 := hL.lt_iff_lt.mp (h3.trans_lt h2)
  have h6 := hL.lt_iff_lt.mp (h1.trans_lt h4)
  omega

/-- The levels before the first stage are treated like those of the first stage. -/
theorem stageOf_of_lt (hL : StrictMono L) (h : i < L 0) : stageOf L i = 0 := by
  by_contra h1
  have := Nat.findGreatest_of_ne_zero (P := fun n ↦ L n ≤ i) rfl h1
  exact absurd ((hL.monotone (Nat.zero_le _)).trans this) (not_le.mpr h)

end StageOf

/-- The labels which are kept at the node `t`. -/
noncomputable def keep (B : ℕ → ℕ → Finset ℕ → Prop) (O : ℕ → List ℕ → Finset ℕ)
    (R : ℕ → ℕ → List ℕ → Set Str) (e : ℕ → ℕ → ℕ) (y : ℕ → Str) (L : ℕ → ℕ) (t : List ℕ) :
    Finset ℕ :=
  if t.length < L 0 then O 0 t else
    cut B (O (stageOf L t.length)) (R (stageOf L t.length)) (e (stageOf L t.length)) t
      (actives (O (stageOf L t.length)) (R (stageOf L t.length)) (e (stageOf L t.length)) y (L 0)
        t.length)

/-- The nodes which are reached by the pruning. -/
def Pruned (B : ℕ → ℕ → Finset ℕ → Prop) (O : ℕ → List ℕ → Finset ℕ)
    (R : ℕ → ℕ → List ℕ → Set Str) (e : ℕ → ℕ → ℕ) (y : ℕ → Str) (L : ℕ → ℕ) (u : List ℕ) : Prop :=
  ∀ i d : ℕ, u[i]? = some d → d ∈ keep B O R e y L (u.take i)

variable {S : ℕ → List ℕ → Prop} {O : ℕ → List ℕ → Finset ℕ} {R : ℕ → ℕ → List ℕ → Set Str}
  {e w : ℕ → ℕ → ℕ} {y : ℕ → Str} {L l : ℕ → ℕ} {B : ℕ → ℕ → Finset ℕ → Prop} {n i j d : ℕ}
  {t u : List ℕ}

/-- The empty sequence is reached. -/
theorem pruned_nil : Pruned B O R e y L [] := fun i d h ↦ by simp at h

/-- The immediate successors which are reached. -/
theorem pruned_app : Pruned B O R e y L (app t d) ↔
    Pruned B O R e y L t ∧ d ∈ keep B O R e y L t := by
  constructor
  · intro h
    refine ⟨fun i c hc ↦ ?_, ?_⟩
    · have hi := (List.getElem?_eq_some_iff.mp hc).1
      have := h i c (by rw [app, List.getElem?_append_left hi, hc])
      rwa [app, List.take_append_of_le_length hi.le] at this
    · have := h t.length d (by simp [app])
      rwa [app, List.take_append_of_le_length le_rfl, List.take_length] at this
  · rintro ⟨h1, h2⟩ i c hc
    have hi := (List.getElem?_eq_some_iff.mp hc).1
    rw [length_app] at hi
    rcases Nat.lt_succ_iff_lt_or_eq.mp hi with hi | rfl
    · rw [app, List.getElem?_append_left hi] at hc
      rw [app, List.take_append_of_le_length hi.le]
      exact h1 i c hc
    · rw [app, List.take_append_of_le_length le_rfl, List.take_length]
      simp only [app, List.getElem?_concat_length, Option.some.injEq] at hc
      exact hc ▸ h2

/-- Induction along the nodes which are reached. -/
theorem Pruned.induction {Q : List ℕ → Prop} (h0 : Q [])
    (h1 : ∀ t d, Pruned B O R e y L t → d ∈ keep B O R e y L t → Q t → Q (app t d))
    (hu : Pruned B O R e y L u) : Q u := by
  induction u using List.reverseRecOn with
  | nil => exact h0
  | append_singleton t d ih =>
    obtain ⟨h2, h3⟩ := pruned_app.mp hu
    exact h1 t d h2 h3 (ih h2)

namespace Stages

/-- The stages begin at increasing levels. -/
theorem strictMono (h : Stages S O R e w y L l) : StrictMono L := strictMono_nat_of_lt_succ h.next

/-- The levels of agreement increase. -/
theorem level_mono (h : Stages S O R e w y L l) : StrictMono l :=
  strictMono_nat_of_lt_succ fun n ↦ (h.next_level n).trans (h.lt n)

/-- The labels which are kept from the first stage on are good choices. -/
theorem isCut_keep (h : Stages S O R e w y L l) (hB : Thins B) (ht : L 0 ≤ t.length) :
    IsCut B (O (stageOf L t.length)) (R (stageOf L t.length)) (e (stageOf L t.length)) t
      (actives (O (stageOf L t.length)) (R (stageOf L t.length)) (e (stageOf L t.length)) y (L 0)
        t.length) (keep B O R e y L t) := by
  rw [keep, ite_eq_right (not_lt.mpr ht)]
  exact (h.reads _).isCut_cut hB (h.one_le.trans ht) length_actives.le

/-- The labels which are kept are labels in the tree of the stage. -/
theorem keep_sub (h : Stages S O R e w y L l) (hB : Thins B) :
    keep B O R e y L t ⊆ O (stageOf L t.length) t := by
  by_cases ht : t.length < L 0
  · rw [keep, ite_eq_left ht, stageOf_of_lt h.strictMono ht]
  · exact (h.isCut_keep hB (not_lt.mp ht)).sub

/-- Some label is kept. -/
theorem keep_nonempty (h : Stages S O R e w y L l) (hB : Thins B) :
    (keep B O R e y L t).Nonempty := by
  by_cases ht : t.length < L 0
  · rw [keep, ite_eq_left ht]
    exact (h.reads 0).ne t
  · exact (h.isCut_keep hB (not_lt.mp ht)).ne

/-- Later trees are contained in earlier ones. -/
theorem anti' (h : Stages S O R e w y L l) {n m : ℕ} (hn : n ≤ m) (ht : S m t) : S n t := by
  induction m, hn using Nat.le_induction with
  | base => exact ht
  | succ m _ ih => exact ih (h.anti m t ht)

/-- Nodes of small length belong to all later trees. -/
theorem low' (h : Stages S O R e w y L l) {n m : ℕ} (hn : n ≤ m) (ht : S n t)
    (hl : t.length ≤ l (n + 1)) : S m t := by
  induction m, hn using Nat.le_induction with
  | base => exact ht
  | succ m hm ih =>
    exact h.low m t ih (hl.trans (h.level_mono.monotone (Nat.succ_le_succ hm)))

/-- **The nodes which are reached belong to all trees.** -/
theorem mem_of_pruned (h : Stages S O R e w y L l) (hB : Thins B) (hu : Pruned B O R e y L u) :
    ∀ n, S n u := by
  refine Pruned.induction (Q := fun u ↦ ∀ n, S n u) h.nil (fun t d _ hd ih m ↦ ?_) hu
  have h1 := (h.mem_app _ t d (ih _)).mpr (h.keep_sub hB hd)
  rcases le_total m (stageOf L t.length) with hm | hm
  · exact h.anti' hm h1
  · refine h.low' hm h1 ?_
    rw [length_app]
    exact (Nat.succ_le_of_lt (lt_of_stageOf h.strictMono)).trans (h.lt _).le

/-- The nodes which are reached have possible labels. -/
theorem full_of_pruned (h : Stages S O R e w y L l) (hB : Thins B) (hu : Pruned B O R e y L u) :
    Full u := fun i d hd ↦ by
  have h1 := h.lt_labels _ _ d (h.keep_sub hB (hu i d hd))
  rwa [List.length_take_of_le (List.getElem?_eq_some_iff.mp hd).1.le] at h1

/-- **The state of the nodes which are reached is small.** -/
theorem state_le (h : Stages S O R e w y L l) (hB : Thins B) (hu : Pruned B O R e y L u)
    (hL : L 0 ≤ u.length) :
    state (O (stageOf L u.length)) (R (stageOf L u.length)) (e (stageOf L u.length)) y (L 0)
      u.length u ≤ 1 / 2 - 1 / 2 ^ u.length := by
  have hmono := h.strictMono
  revert hL
  refine Pruned.induction (Q := fun u ↦ L 0 ≤ u.length →
    state (O (stageOf L u.length)) (R (stageOf L u.length)) (e (stageOf L u.length)) y (L 0)
      u.length u ≤ 1 / 2 - 1 / 2 ^ u.length) (fun h0 ↦ ?_)
    (fun t d ht hd ih hL ↦ ?_) hu
  · exact absurd (h.one_le.trans h0) (by simp)
  rw [length_app] at hL ⊢
  rcases Nat.lt_or_ge t.length (L 0) with h1 | h1
  · have h2 : t.length + 1 = L 0 := by omega
    rw [h2, stageOf_eq hmono le_rfl (h.next 0)]
    exact state_start (h.light 0 _ le_rfl) h.one_le _
  have ih := ih h1
  set n := stageOf L t.length with hn
  have h2 : L n ≤ t.length := le_of_stageOf h1
  have h3 : t.length < L (n + 1) := lt_of_stageOf hmono
  have hf : Full (app t d) := h.full_of_pruned hB (pruned_app.mpr ⟨ht, hd⟩)
  have h4 := (h.reads n).state_app_le (y := y) (k := L 0) hf rfl
    ((h.isCut_keep hB h1).kept d hd) (fun _ ↦ h.light n _ (h2.trans (Nat.le_succ _))) ih
    (h.fit _ h1)
  rcases Nat.lt_or_ge (t.length + 1) (L (n + 1)) with h5 | h5
  · rwa [stageOf_eq hmono (h2.trans (Nat.le_succ _)) h5]
  have h6 : t.length + 1 = L (n + 1) := by omega
  rw [h6, stageOf_eq hmono le_rfl (h.next (n + 1))]
  rw [h6] at h4
  refine le_of_eq_of_le ?_ h4
  exact (h.reads n).state_congr (h.reads (n + 1)) (h.lt n) (h.agree n) (h.level n) (h.level' n)
    (h.same n) (fun _ ↦ h.light n _ (h.next n).le) (fun _ ↦ h.light (n + 1) _ le_rfl)
    (by rw [length_app, h6])

/-- **The nodes which are reached do not decide that a string belongs to the set at its place.** -/
theorem notMem (h : Stages S O R e w y L l) (hB : Thins B) (hu : Pruned B O R e y L u)
    (hn : L n ≤ u.length) (hn' : u.length < L (n + 1)) (hj : L 0 ≤ j) (hju : j ≤ u.length)
    (he : e n j ≤ u.length) : y j ∉ R n j u := by
  have h1 := h.state_le hB hu (hj.trans hju)
  rw [stageOf_eq h.strictMono hn hn'] at h1
  refine (h.reads n).notMem_of_state (h.full_of_pruned hB hu) rfl (h1.trans_lt ?_) hj hju he
  have : (0 : ℝ) < 1 / 2 ^ u.length := by positivity
  linarith

end Stages

end TopologyByExample.Forcing.PointKept
