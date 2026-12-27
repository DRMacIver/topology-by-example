/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ3
public import Mathlib.Topology.Separation.CompletelyRegular
import Mathlib.Analysis.Real.Cardinality
import Mathlib.Order.Filter.AtTopBot.Basic

/-!
# A convergent sequence with uncountable blocks of isolated points

At the nth term of a convergent sequence attach an uncountable discrete block.
A neighbourhood of that term includes all but countably many points of the
block. The limit and the isolated points form a dense subspace. Deleting a
countable set of isolated points from each retained block still gives clopen
neighbourhoods, so the resulting space is zero-dimensional.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

@[expose] public section

open Set Filter TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.CpBlocks

/-- The limit, the terms of the sequence and the isolated points of each block. -/
inductive X
  | p
  | q (n : ℕ)
  | d (n : ℕ) (r : ℝ)

instance : TopologicalSpace X where
  IsOpen U := (X.p ∈ U → ∀ᶠ n in atTop, X.q n ∈ U) ∧
    ∀ n, X.q n ∈ U → {r | X.d n r ∉ U}.Countable
  isOpen_univ := by simp
  isOpen_inter U V hu hv := by
    refine ⟨fun h ↦ (hu.1 h.1).and (hv.1 h.2), fun n hn ↦ ?_⟩
    refine ((hu.2 n hn.1).union (hv.2 n hn.2)).mono ?_
    intro r hr
    exact not_and_or.mp hr
  isOpen_sUnion S ho := by
    constructor
    · intro hp
      obtain ⟨U, hu, hp⟩ := mem_sUnion.mp hp
      exact (ho U hu).1 hp |>.mono fun _ h ↦ mem_sUnion_of_mem h hu
    · intro n hn
      obtain ⟨U, hu, hn⟩ := mem_sUnion.mp hn
      refine ((ho U hu).2 n hn).mono ?_
      intro r h hy
      exact h (mem_sUnion_of_mem hy hu)

/-- Openness on the central sequence and on each block. -/
theorem open_iff (U : Set X) : IsOpen U ↔
    (X.p ∈ U → ∀ᶠ n in atTop, X.q n ∈ U) ∧
    ∀ n, X.q n ∈ U → {r | X.d n r ∉ U}.Countable := Iff.rfl

theorem open_single (n : ℕ) (r : ℝ) : IsOpen {X.d n r} := by simp [open_iff]

instance : T1Space X where
  t1 x := by
    rw [← isOpen_compl_iff, open_iff]
    constructor
    · intro _
      cases x with
      | q m =>
        filter_upwards [eventually_gt_atTop m] with n hn
        simp [hn.ne']
      | p | d => exact Eventually.of_forall (by simp)
    · intro n _
      cases x with
      | p | q => simp
      | d m r =>
        refine (countable_singleton r).mono ?_
        intro s hs
        have h : X.d n s = X.d m r := not_not.mp hs
        exact (X.d.inj h).2

private def blocks (U : Set X) (s : Set ℕ) (b : Prop) : Set X :=
  {x | match x with
    | .p => b
    | .q n => n ∈ s
    | .d n r => n ∈ s ∧ X.d n r ∈ U}

private theorem blocks_clopen {U : Set X} (hu : IsOpen U) (s : Set ℕ) (b : Prop)
    (hs : ∀ n ∈ s, X.q n ∈ U) (hb : ∀ᶠ n in atTop, n ∈ s ↔ b) :
    IsClopen (blocks U s b) := by
  constructor
  · rw [← isOpen_compl_iff, open_iff]
    refine ⟨fun hp ↦ hb.mono fun _ h hn ↦ hp (h.mp hn), fun n hn ↦ ?_⟩
    change n ∉ s at hn
    change {r | ¬ ¬ (n ∈ s ∧ X.d n r ∈ U)}.Countable
    simp [hn]
  · rw [open_iff]
    refine ⟨fun hp ↦ hb.mono fun _ h ↦ h.mpr hp, fun n hn ↦ ?_⟩
    refine ((open_iff _).mp hu |>.2 n (hs n hn)).mono ?_
    intro r h hy
    exact h ⟨hn, hy⟩

private theorem blocks_subset {U : Set X} {s : Set ℕ} {b : Prop}
    (hs : ∀ n ∈ s, X.q n ∈ U) (hp : b → X.p ∈ U) : blocks U s b ⊆ U := by
  intro x h
  cases x with
  | p => exact hp h
  | q n => exact hs n h
  | d n r => exact h.2

instance : ZeroDimensionalSpace X := by
  rw [zeroDimensionalSpace_iff_isTopologicalBasis_isClopen]
  refine isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ IsClopen.isOpen h) ?_
  intro x U hx hu
  cases x with
  | d n r =>
    exact ⟨_, ⟨isClosed_singleton, open_single n r⟩, rfl, singleton_subset_iff.mpr hx⟩
  | q m =>
    have hs : ∀ n ∈ ({m} : Set ℕ), X.q n ∈ U := by simpa using hx
    refine ⟨_, blocks_clopen hu {m} False hs ?_, show m ∈ ({m} : Set ℕ) from rfl,
      blocks_subset hs False.elim⟩
    filter_upwards [eventually_gt_atTop m] with n hn
    simp [hn.ne']
  | p =>
    let s := {n | X.q n ∈ U}
    have hs : ∀ n ∈ s, X.q n ∈ U := fun _ hn ↦ hn
    refine ⟨_, blocks_clopen hu s True hs ?_, True.intro, blocks_subset hs (fun _ ↦ hx)⟩
    exact ((open_iff _).mp hu |>.1 hx).mono fun _ hn ↦ iff_true_intro hn

/-- Delete all the terms of the central sequence but retain its limit. -/
def Y : Set X := {x | ∀ n, x ≠ X.q n}

/-- The point of Y inherited from the limit of the central sequence. -/
def a : Y := ⟨X.p, by simp [Y]⟩

/-- An isolated point in the nth block of Y. -/
def b (n : ℕ) (r : ℝ) : Y := ⟨X.d n r, by simp [Y]⟩

theorem dense : Dense Y := by
  rw [dense_iff_inter_open]
  rintro U hu ⟨x, hx⟩
  cases x with
  | p => exact ⟨_, hx, a.property⟩
  | d n r => exact ⟨_, hx, (b n r).property⟩
  | q n =>
    have h := ((open_iff _).mp hu).2 n hx
    obtain ⟨r, hr⟩ : ∃ r, X.d n r ∈ U := by
      by_contra! he
      exact not_countable_univ (α := ℝ) (h.mono fun r _ ↦ he r)
    exact ⟨_, hr, (b n r).property⟩

end TopologyByExample.OpenProblems.Resolved.CpBlocks
