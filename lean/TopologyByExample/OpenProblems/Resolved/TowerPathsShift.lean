/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TowerPathsReadWalk

/-!
# Turning finite walks into exact successor levels

Choose one predecessor for each label. Each fibre over a previous label
is finite, so correcting one cut by a finite set only changes the next
cut by a finite set. Restart with the original cut at every limit.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the
direction of Deklan Webster.
-/

public section

namespace TopologyByExample.OpenProblems.Resolved.MaximalTraces

open Set Forcing Forcing.Dow.IntervalOrder Forcing.UniverseCode


namespace Walks

open Filter

variable {A : OmegaOne → Set ℕ} (P : Walks A)

/-- The labels of the active walks. -/
@[expose] def labels : Set ℕ := {n | ∃ k ∈ P.C, n ∈ P.W k}

private noncomputable def chosen (n : ℕ) (h : n ∈ P.labels) := Classical.choose h

private theorem spec (n) (h : n ∈ P.labels) :
    P.chosen n h ∈ P.C ∧ n ∈ P.W (P.chosen n h) := Classical.choose_spec h

private noncomputable def before (n) (h : n ∈ P.labels) : Finset ℕ :=
  (P.finite (P.chosen n h)).toFinset.filter (· < n)

private theorem before_iff (m n) (h : n ∈ P.labels) :
    m ∈ P.before n h ↔ m ∈ P.W (P.chosen n h) ∧ m < n := by
  simp [before]

open Classical in
private noncomputable def prev (n : ℕ) : Option ℕ :=
  if h : n ∈ P.labels then
    if he : (P.before n h).Nonempty then some ((P.before n h).max' he) else none
  else none

private theorem earlier {m n} (he : P.prev n = some m) :
    m < n ∧ ∃ k ∈ P.C, m ∈ P.W k ∧ n ∈ P.W k := by
  unfold prev at he
  split at he
  next h =>
    split at he
    next hx =>
      obtain rfl := Option.some.inj he
      have hu := (P.before_iff _ _ h).mp (Finset.max'_mem _ hx)
      exact ⟨hu.2, _, (P.spec n h).1, hu.1, (P.spec n h).2⟩
    contradiction
  contradiction

private theorem fibres (m) : {n | P.prev n = some m}.Finite := by
  refine ((P.high m).biUnion fun k _ ↦ P.finite k).subset ?_
  intro n hn
  obtain ⟨-, k, hk, hm, hn⟩ := P.earlier hn
  exact mem_iUnion₂.mpr ⟨k, ⟨hk, hm⟩, hn⟩

private def nextLevel (D : Set ℕ) := {n | ∀ m, P.prev n = some m → m ∈ D}

private theorem correct {n x} (hn : n ∈ P.labels) (ha : Aligned A (P.W (P.chosen n hn)) x) :
    n ∈ P.nextLevel (A x) ↔ n ∈ A (Order.succ x) := by
  have h := (P.spec _ hn).2
  unfold nextLevel
  rw [mem_ofPred]
  simp only [prev, dite_eq_left hn]
  rcases ha with ⟨k, hk, hh⟩ | ⟨hx, hy⟩
  · rw [(hh n h).2]
    constructor
    · intro hl
      by_contra! hkn
      have he := (P.before_iff k n hn).mpr ⟨hk, hkn⟩
      have hne : (P.before n hn).Nonempty := ⟨k, he⟩
      have hlow := hl _ (by rw [dite_eq_left hne])
      have hm := ((P.before_iff _ _ hn).mp (Finset.max'_mem _ hne)).1
      exact ((hh _ hm).1.mp hlow).not_ge (Finset.le_max' _ _ he)
    intro hnk m hm
    split at hm
    next he =>
      obtain rfl := Option.some.inj hm
      obtain ⟨hi, hl⟩ := (P.before_iff _ _ hn).mp (Finset.max'_mem _ he)
      exact (hh _ hi).1.mpr (hl.trans_le hnk)
    contradiction
  refine iff_of_true (fun m hm ↦ ?_) (hy h)
  split at hm
  next he =>
    obtain rfl := Option.some.inj hm
    exact hx ((P.before_iff _ _ hn).mp (Finset.max'_mem _ he)).1
  contradiction

private def Near (x : OmegaOne) (D : Set ℕ) :=
  ∀ᶠ n in cofinite, n ∈ D ↔ n ∈ A x ∨ n ∉ P.labels

private theorem next_near {x D} (hd : P.Near x D) :
    P.Near (Order.succ x) (P.nextLevel D) := by
  let E := {m | ¬ (m ∈ D ↔ m ∈ A x ∨ m ∉ P.labels)}
  have he : E.Finite := hd
  have h₁ := he.biUnion fun m _ ↦ P.fibres m
  have h₂ := (P.good x).biUnion fun k _ ↦ P.finite k
  unfold Near
  filter_upwards [show _ ∈ cofinite from h₁.compl_mem_cofinite,
    show _ ∈ cofinite from h₂.compl_mem_cofinite] with n hn hk
  by_cases h : n ∈ P.labels
  · have ha : Aligned A (P.W (P.chosen n h)) x := by
      by_contra hh
      exact hk (mem_iUnion₂.mpr ⟨_, ⟨(P.spec _ h).1, hh⟩, (P.spec _ h).2⟩)
    rw [or_iff_left (not_not.mpr h), ← P.correct h ha]
    refine forall_congr' fun m ↦ imp_congr_ctx Iff.rfl fun he ↦ ?_
    have hm : m ∉ E := fun h' ↦ hn (mem_iUnion₂.mpr ⟨m, h', he⟩)
    obtain ⟨-, k, hk, hm', -⟩ := P.earlier he
    exact (not_not.mp hm).trans (or_iff_left (not_not.mpr ⟨k, hk, hm'⟩))
  exact iff_of_true (fun m he ↦ by simp [prev, h] at he) (.inr h)

/-- Cut levels corrected by a finite set at each stage satisfy the exact predecessor rule. -/
theorem corrected : ∃ L : OmegaOne → Set ℕ,
    (∀ x, ∀ᶠ n in cofinite, n ∈ L x ↔ n ∈ A x ∨ n ∉ P.labels) ∧
    ∀ n, (∀ x, n ∈ L (Order.succ x)) ∨ ∃ m < n, ∀ x, n ∈ L (Order.succ x) ↔ m ∈ L x := by
  let D (x : OmegaOne) : {S // P.Near x S} :=
    SuccOrder.prelimitRecOn (motive := fun x ↦ {S // P.Near x S}) x
      (fun _ _ s ↦ ⟨_, P.next_near s.property⟩)
      (fun x _ _ ↦ ⟨A x ∪ P.labelsᶜ, Eventually.of_forall fun _ ↦ Iff.rfl⟩)
  have h (x) : (D (Order.succ x)).val = P.nextLevel (D x).val := by
    unfold D
    rw [SuccOrder.prelimitRecOn_succ]
  refine ⟨fun x ↦ (D x).val, fun x ↦ (D x).property, fun n ↦ ?_⟩
  cases he : P.prev n with
  | none => exact .inl fun x ↦ by simp [h, nextLevel, he]
  | some m => exact .inr ⟨m, (P.earlier he).1, fun x ↦ by simp [h, nextLevel, he]⟩

end Walks

end TopologyByExample.OpenProblems.Resolved.MaximalTraces
