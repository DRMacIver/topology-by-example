/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ConnectedCuts.DiscreteSum
public import TopologyByExample.Theorems.ConnectedCuts.Gap

/-!
# The product of discrete coefficient rows

Keep the empty coefficient separately and group the remaining variables
by their gap. The maps in both directions below are algebraic. The product
topology is used to make the coefficient evaluations continuous.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.ConnectedCuts.Boolean

open Conj5PolishCutSubgroup

namespace Moment

/-- Variables assigned to the row with gap d. -/
abbrev Key (d : ℕ) := {s : Finset ℕ // s.Nonempty ∧ gap s = d}

/-- A scalar and one discrete direct sum per gap. -/
abbrev Series := Scalar × ∀ d, DiscreteSum (Key d)

/-- Read a coefficient from the product. -/
def entry (s : Finset ℕ) (b : Series) : Scalar :=
  if h : s.Nonempty then
    DiscreteSum.atIndex (⟨s, h, rfl⟩ : Key (gap s)) (b.2 (gap s))
  else b.1

theorem entry_key {d : ℕ} (s : Key d) (b : Series) :
    entry s.val b = DiscreteSum.atIndex s (b.2 d) := by
  obtain ⟨s, h, rfl⟩ := s
  exact dite_eq_left h

theorem entry_empty (b : Series) : entry ∅ b = b.1 := dite_eq_right (by simp)

/-- Read all coefficients as an array. -/
def unpack : Series →+ Array where
  toFun b s := entry s b
  map_zero' := by
    funext s
    by_cases h : s.Nonempty <;> simp [entry, h]
  map_add' := by
    intro a b
    funext s
    by_cases h : s.Nonempty <;> simp [entry, h]

theorem unpack_apply (b : Series) (s : Finset ℕ) : unpack b s = entry s b := rfl

theorem unpack_injective : Injective unpack := by
  intro a b he
  refine Prod.ext ?_ (funext fun d ↦ DiscreteSum.ext fun s ↦ ?_)
  · simpa only [unpack_apply, entry_empty] using congrFun he ∅
  · simpa only [unpack_apply, entry_key] using congrFun he s.val

theorem unpack_finite (b : Series) : FiniteRows (unpack b) := by
  intro d
  refine (((DiscreteSum.finite (b.2 d)).image Subtype.val).insert ∅).subset ?_
  rintro s ⟨hs, hn⟩
  rcases s.eq_empty_or_nonempty with rfl | h
  · exact .inl rfl
  · let u : Key d := ⟨s, h, hs⟩
    refine .inr ⟨u, ?_, rfl⟩
    exact fun he ↦ hn ((entry_key u b).trans he)

theorem continuous_entry (s : Finset ℕ) : Continuous (entry s) := by
  rcases s.eq_empty_or_nonempty with rfl | hs
  · simp only [show entry ∅ = (Prod.fst : Series → Scalar) from funext entry_empty]
    exact continuous_fst
  · let i : Key (gap s) := ⟨s, hs, rfl⟩
    have he : entry s = fun b : Series ↦ DiscreteSum.atIndex i (b.2 (gap s)) :=
      funext (entry_key i)
    rw [he]
    exact (DiscreteSum.continuous_atIndex i).comp ((continuous_apply _).comp continuous_snd)

theorem continuous_unpack : Continuous unpack := continuous_pi fun s ↦ continuous_entry s

end Moment

end TopologyByExample.ConnectedCuts.Boolean
