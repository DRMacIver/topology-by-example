/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CDHBernsteinLimit
public import TopologyByExample.Theorems.SparseTwin022
public import Mathlib.SetTheory.Cardinal.Aleph

/-!
# Meeting continuum many requests about two colors

At each countable stage pass to an upper bound for the preceding chain
and meet the next request. The last upper bound may be uncountable.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function

namespace TopologyByExample.CDHBernstein

open BernsteinRecursion Cardinal

variable {V : Type} [TopologicalSpace V]

namespace Position

/-- Under CH, any list of persistent requests, each enforceable from
every countable position, can be realized simultaneously. -/
theorem realize (ch : continuum.{0} = ℵ₁) {p : Position V} (hp : p.Small)
    (R : Index → Position V → Prop)
    (mono : ∀ i, Monotone (R i))
    (step : ∀ i (q : Position V), q.Small → ∃ r, q ≤ r ∧ r.Small ∧ R i r) :
    ∃ q : Position V, ∀ i, R i q := by
  let Good (i : Index) (f : ∀ j, j < i → Position V) : Prop :=
    Monotone (fun j : Iio i ↦ f j.val j.property) ∧ ∀ j h, (f j h).Small
  have takeStep (i : Index) (f : ∀ j, j < i → Position V) :
      ∃ r, Good i f → (∀ j h, f j h ≤ r) ∧ r.Small ∧ R i r := by
    by_cases hg : Good i f
    · have bounds : ∃ q : Position V, (∀ j h, f j h ≤ q) ∧ q.Small := by
        rcases isEmpty_or_nonempty (Iio i) with ht | ht
        · exact ⟨p, fun j h ↦ isEmptyElim (⟨j, h⟩ : Iio i), hp⟩
        · obtain ⟨q, hq, hqc⟩ := upper hg.1
          have hc : Countable (Iio i) :=
            mk_le_aleph0_iff.mp (lt_aleph_one_iff.mp ((cardinal_initial i).trans_eq ch))
          exact ⟨q, fun j h ↦ hq ⟨j, h⟩, hqc (fun j ↦ hg.2 _ _) hc⟩
      obtain ⟨q, hq, hqc⟩ := bounds
      obtain ⟨r, hr, hrc, h⟩ := step i q hqc
      exact ⟨r, fun _ ↦ ⟨fun j hj ↦ (hq j hj).trans hr, hrc, h⟩⟩
    · exact ⟨p, fun h ↦ (hg h).elim⟩
  choose nextStage hnext using takeStep
  let f := wellFounded_lt.fix (C := fun _ : Index ↦ Position V) nextStage
  have hf (i : Index) : (∀ j < i, f j ≤ f i) ∧ (f i).Small ∧ R i (f i) := by
    induction i using (wellFounded_lt (α := Index)).induction with
    | h i ih =>
      have he : f i = nextStage i (fun j _ ↦ f j) :=
        WellFounded.fix_eq wellFounded_lt (C := fun _ ↦ Position V) nextStage i
      rw [he]
      apply hnext
      refine ⟨?_, fun j hj ↦ (ih j hj).2.1⟩
      intro j k hjk
      exact (lt_or_eq_of_le hjk).elim
        (fun hl ↦ (ih k.val k.property).1 j.val hl) (fun heq ↦ heq ▸ le_rfl)
  have fm : Monotone f := by
    intro i j hij
    exact (lt_or_eq_of_le hij).elim ((hf j).1 i) (fun heq ↦ heq ▸ le_rfl)
  have : Nonempty Index := mk_ne_zero_iff.mp (cardinal_index.trans_ne continuum_ne_zero)
  obtain ⟨q, hq, _⟩ := upper fm
  exact ⟨q, fun i ↦ mono i (hq i) (hf i).2.2⟩

end Position

end TopologyByExample.CDHBernstein
