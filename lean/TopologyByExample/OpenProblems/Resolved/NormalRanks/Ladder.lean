/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.NormalRanks.Windows
import Mathlib.Tactic

/-!
# An increasing sequence of pairs of thresholds

Use the first regular cardinal of the scale as index. We can prescribe
the second member of each pair as a function of the first, while keeping
the pairs strictly separated in every coordinate. Any countably many
indices are bounded, so a strictly increasing ordinal sequence indexed
this way has supremum of uncountable cofinality.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter TopologicalSpace Topology
open Cardinal hiding univ

namespace TopologyByExample.OpenProblems.Resolved.NormalRanks

namespace Scale

variable (s : Scale)

/-- The index set of the recursion. -/
abbrev Stage := ↥(Iio (s.κ 0).ord)

instance : Nonempty s.Stage := ⟨⟨0, (s.highLast 0).1⟩⟩

theorem later (i : s.Stage) : ∃ j : s.Stage, i < j := by
  obtain ⟨a, ha, hi⟩ := (s.highLast 0).gap i.property
  exact ⟨⟨a, ha⟩, hi⟩

theorem above (f : ℕ → s.Stage) : ∃ j : s.Stage, ∀ n, f n < j := by
  obtain ⟨a, ha, h⟩ := (s.highLast 0).2 (fun n ↦ (f n).val) fun n ↦ (f n).property
  exact ⟨⟨a, ha⟩, h⟩

theorem stages_small (i : s.Stage) : #(Iio i) < Cardinal.lift.{1} (s.κ 0) := by
  let v (j : Iio i) : Iio i.val := ⟨j.val.val, j.property⟩
  have hv : Function.Injective v :=
    fun _ _ h ↦ Subtype.ext (Subtype.ext (congrArg (fun x : Iio i.val ↦ x.val) h))
  refine (Cardinal.mk_le_of_injective hv).trans_lt ?_
  rw [Ordinal.cardinalMk_Iio, Cardinal.lift_lt]
  exact Cardinal.lt_ord.mp i.property

theorem next_cut (i : s.Stage) (f : ∀ j : s.Stage, j < i → s.Cut) :
    ∃ g : s.Cut, ∀ j (h : j < i) n, (f j h).val n < g.val n := by
  obtain ⟨b, hb⟩ := s.cuts_bound (s.stages_small i)
    (fun j ↦ (f j.val j.property).val) (fun j n _ ↦ (f j.val j.property).property n)
  choose g hg he using fun n ↦ (s.highLast n).gap (b.property n)
  exact ⟨⟨g, hg⟩, fun j h n ↦ (hb ⟨j, h⟩ n (Nat.zero_le _)).trans_lt (he n)⟩

theorem ladder (Q : s.Cut → s.Cut → Prop)
    (h : ∀ g, ∃ b, Q g b ∧ ∀ n, g.val n ≤ b.val n) :
    ∃ g b : s.Stage → s.Cut, (∀ i, Q (g i) (b i)) ∧ (∀ i n, (g i).val n ≤ (b i).val n) ∧
      ∀ i j, i < j → ∀ n, (b i).val n < (g j).val n := by
  classical
  choose c hc he using h
  choose step hs using s.next_cut
  let r (i : s.Stage) (f : ∀ j, j < i → s.Cut) := step i (fun j h ↦ c (f j h))
  let g : s.Stage → s.Cut := wellFounded_lt.fix r
  refine ⟨g, fun i ↦ c (g i), fun i ↦ hc _, fun i ↦ he _, ?_⟩
  intro i j hij n
  rw [show g j = r j (fun k _ ↦ g k) from wellFounded_lt.fix_eq r j]
  exact hs j (fun k _ ↦ c (g k)) i hij n

theorem summit {u : s.Stage → Ordinal.{0}} {a : Ordinal.{0}} (hu : StrictMono u)
    (hb : ∀ i, u i ≤ a) :
    ∃ δ ≤ a, High δ ∧ (∀ i, u i < δ) ∧ ∀ β < δ, ∃ i, β < u i := by
  have h : BddAbove (range u) := ⟨a, by rintro _ ⟨i, rfl⟩; exact hb i⟩
  have he (i : s.Stage) : u i < ⨆ j, u j := by
    obtain ⟨j, hj⟩ := s.later i
    exact (hu hj).trans_le (le_ciSup h j)
  have gt (β) (hβ : β < ⨆ j, u j) := (lt_ciSup_iff h).mp hβ
  refine ⟨_, ciSup_le hb, ⟨bot_le.trans_lt (he (Classical.arbitrary _)), ?_⟩, he, gt⟩
  intro f hf
  choose v hv using fun n ↦ gt _ (hf n)
  obtain ⟨j, hj⟩ := s.above v
  exact ⟨_, he j, fun n ↦ (hv n).trans (hu (hj n))⟩

end Scale

end TopologyByExample.OpenProblems.Resolved.NormalRanks
