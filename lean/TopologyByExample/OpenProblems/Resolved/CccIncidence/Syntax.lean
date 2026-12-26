/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CccIncidence.Tree
public import TopologyByExample.Forcing.Bridge.Basic
import TopologyByExample.Forcing.CoherentTree.Truth

/-!
# First-order expression of the colouring principle

The indices of a countable list of labelled columns are bounded by a countable ordinal.
Only the ambient sets of natural numbers and countable ordinals need to be identified.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

namespace TopologyByExample.Forcing.RowEscape

open PureDelta0 TransitiveModel

private def Bound (M : Set ZFSet.{0}) : Prop :=
  ∃ w ∈ M, w = ZFSet.omega ∧ ∃ κ ∈ M, ZFSet.IsOrdinal κ ∧ ¬ HasInjectionIn M κ w ∧
    (∀ i ∈ κ, HasInjectionIn M i w) ∧ EscapeAt M w κ

private theorem hit_def (r c b a n : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{0} ↦ Hit (ρ r) (ρ c) (ρ b) (ρ a) (ρ n)) :=
  bex b ((pair_mem (a + 1) 0 (r + 1)).and (pair_mem 0 (n + 1) (c + 1)))

private theorem escape_def :
    PureFormula (fun M : Set ZFSet.{0} ↦ fun ρ ↦ EscapeAt M (ρ 1) (ρ 0)) := by
  have hu := ball 2 (ball 4 (ball 5 ((pair_mem 2 1 3).imp ((pair_mem 2 0 3).imp (eq 1 0)))))
  have hc := ball 0 (bex 2 (bex 7 (isPair 1 0 2)))
  have hm := ball 4 (bex 6 (hit_def 5 2 3 1 0).not)
  have hw := bex 4 (bex 6 ((pair_mem 1 0 4).and (hit_def 5 2 3 1 0).not))
  exact PureFormula.all (PureFormula.ex (hu.toPureFormula.and
    (PureFormula.ball 2 (PureFormula.all (hc.imp (hm.imp hw)).toPureFormula))))

private theorem bound_def : PureFormula (fun M _ ↦ Bound M) :=
  PureFormula.ex ((isOmega 0).toPureFormula.and
    (PureFormula.ex ((isOrdinal 0).toPureFormula.and
      ((PureFormula.hasInjectionIn 0 1).not.and
        ((PureFormula.ball 0 (PureFormula.hasInjectionIn 0 2)).and escape_def)))))

private theorem bound_iff (M : Set ZFSet.{0}) [TransitiveModel M] :
    Bound M ↔ EscapeAt M ZFSet.omega (aleph1In M) := by
  have hw : ZFSet.omega.{0} ∈ M := omega_mem
  constructor
  · rintro ⟨_, _, rfl, κ, _, hk, hi, hj, he⟩
    have h : κ = aleph1In M := eq_cardSuccIn_of_char hw hk hi hj
    exact h ▸ he
  · exact fun h ↦ ⟨_, hw, rfl, _, aleph1In_mem, isOrdinal_cardSuccIn hw,
      not_hasInjectionIn_cardSuccIn hw, fun _ hi ↦ hasInjectionIn_of_mem_cardSuccIn hw hi, h⟩

/-- A uniform closed sentence for the colouring principle. -/
theorem sentence_exists : ∃ φ : ZFFormula, φ.IsSentence ∧
    ∀ M : Set ZFSet.{0}, ∀ [TransitiveModel M],
      Satisfies M φ ↔ EscapeAt M ZFSet.omega (aleph1In M) := by
  obtain ⟨φ, hφ⟩ := bound_def.exists_formula
  refine ⟨_, isSentence_closeAll φ, fun M _ ↦ ?_⟩
  exact (realize_closeAll (nonempty (M := M)) φ.freeBound φ (Bound M)
    (hφ M trans) (fun _ ↦ ∅) (fun _ ↦ empty_mem M)).trans (bound_iff M)

end TopologyByExample.Forcing.RowEscape
