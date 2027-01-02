/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ColumnModels.RandomValues
public import TopologyByExample.Forcing.OldReals.Reading
import Mathlib.MeasureTheory.OuterMeasure.BorelCantelli

/-!
# Old tests on subsequences of the random point

On each injective support, the sum of the probabilities of following
the words of a test is bounded by its weight. The first Borel–Cantelli
lemma applies on the original space of coin tosses. Externally there
are only countably many supports and tests in the ground model.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.OldReals

open MeasureTheory Filter PartitionTight RandomColumns Encodable
open RandomGuess (weight)
open scoped ENNReal

variable {κ d : ZFSet.{u}}

/-- Following a specified word prescribes a coin at every position. -/
private theorem measure_prefix_le (hd : IsInjection ZFSet.omega κ d) (s : Str) :
    coinMeasure {x | seg (along x d) s.length = s} ≤ 2⁻¹ ^ s.length := by
  let a (i : Fin s.length) := place d i
  have ha : Function.Injective a := fun _ _ h ↦ Fin.ext (place_injective hd h)
  refine (measure_mono ?_).trans_eq (coinMeasure_word ha fun i ↦ s[i])
  intro x hx
  funext i
  have h := congrArg (fun t : Str ↦ t[i.val]?) (show seg (along x d) s.length = s from hx)
  simp only [seg, List.getElem?_map, List.getElem?_range i.isLt, Option.map_some,
    List.getElem?_eq_getElem i.isLt] at h
  exact Option.some.inj h

/-- A finite-weight test catches only finitely many prefixes almost surely. -/
private theorem ae_avoids (hd : IsInjection ZFSet.omega κ d) {S : Set Str}
    (hS : weight S ≠ ∞) : ∀ᵐ x ∂coinMeasure, ∀ᶠ n in atTop, seg (along x d) n ∉ S := by
  let U (s : S) := {x | seg (along x d) s.val.length = s.val}
  have ht : ∑' s, coinMeasure (U s) ≠ ∞ := by
    refine ne_top_of_le_ne_top hS ?_
    rw [weight, ← tsum_subtype]
    exact tsum_le_tsum fun s ↦ measure_prefix_le hd s.val
  filter_upwards [ae_finite_setOfPred_mem ht] with x hx
  rw [← Nat.cofinite_eq_atTop]
  filter_upwards [(hx.image fun s : S ↦ s.val.length).eventually_cofinite_notMem] with n hn hs
  refine hn ⟨⟨_, hs⟩, ?_, length_seg _ _⟩
  change seg (along x d) (seg (along x d) n).length = seg (along x d) n
  rw [length_seg]

/-- The set in the model coding the membership predicate determines the test. -/
private theorem countable_tests (M : CTM.{u}) :
    {S : Set Str | Ar (reals M.carrier) fun s ↦ s ∈ S}.Countable := by
  let code (S : Set Str) := natSet.{u} {n | ∃ s, decode n = some s ∧ s ∈ S}
  have hm (S : Set Str) (s : Str) : zfNat (encode s) ∈ code S ↔ s ∈ S := by
    simp only [code, zfNat_mem_natSet, Set.mem_ofPred_eq, encodek, Option.some.injEq,
      exists_eq_left']
  have hi : Function.Injective code := by
    intro S T he
    ext s
    rw [← hm, he, hm]
  exact M.countable.preimage hi

/-- Almost every point passes every old finite-weight test on every old
injective support. -/
theorem ae_passes_along (M : CTM.{u}) (κ : ZFSet.{u}) :
    ∀ᵐ x ∂coinMeasure, ∀ d ∈ M.carrier, IsInjection ZFSet.omega κ d →
      Passes (reals M.carrier) (along x d) := by
  refine (ae_ball_iff M.countable).mpr fun d _ ↦ ?_
  by_cases hd : IsInjection ZFSet.omega κ d
  · have ht : ∀ᵐ x ∂coinMeasure, Passes (reals M.carrier) (along x d) := by
      refine (ae_ball_iff (countable_tests M)).mpr fun S _ ↦ ?_
      by_cases hs : weight S ≠ ∞
      · exact (ae_avoids hd hs).mono fun _ hx _ ↦ hx
      · exact .of_forall fun _ h ↦ (hs h).elim
    exact ht.mono fun _ hx _ ↦ hx
  · exact .of_forall fun _ h ↦ (hd h).elim

end TopologyByExample.Forcing.OldReals
