/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Reflection.Duality
public import TopologyByExample.Forcing.Cichon.Reflection.NullProblem
public import TopologyByExample.Forcing.Cichon.Reflection.MeagreProblem
public import TopologyByExample.Forcing.FormulaMeta.Tuples
public import TopologyByExample.Forcing.Cichon.Maximum.Exact
import Mathlib.Tactic.FinCases

/-!
# The full diagram in the pure language of sets

Use actual sequences of small clopens and families of finite words as
the codes. None of the formulas depends on a choice of enumeration.
The same positions record both bounding and additivity of the meagre
ideal, and both domination and cofinality of that ideal. The explicit
uncountability bounds on additivity and uniformity express the closure
requirements on the two ideals.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.Reflection

universe u

open Cichon Thinning

/-- Twelve assertions on ten internal cardinals, stated without code charts. -/
def SectionValues (N : Set ZFSet.{u}) (v : Fin 10 → ZFSet.{u}) : Prop :=
  FirstUncountable N (v 0) ∧
  ((nullProblem N).inclusion N).dual.Minimum N (v 1) ∧
  (nullProblem N).swap.Minimum N (v 2) ∧
  MinimumIn N (fun x y => ¬ BooleanCategory.Order.Dom y x) (v 3) ∧
  ((meagreProblem N).inclusion N).dual.Minimum N (v 3) ∧
  (meagreProblem N).neg.Minimum N (v 4) ∧
  (meagreProblem N).swap.Minimum N (v 5) ∧
  MinimumIn N BooleanCategory.Order.Dom (v 6) ∧
  ((meagreProblem N).inclusion N).Minimum N (v 6) ∧
  (nullProblem N).neg.Minimum N (v 7) ∧
  ((nullProblem N).inclusion N).Minimum N (v 8) ∧
  MinimumIn N Eq (v 9) ∧
  ZFSet.omega ∈ v 1 ∧ ZFSet.omega ∈ v 7 ∧ ZFSet.omega ∈ v 3 ∧ ZFSet.omega ∈ v 4

/-- The comparisons hold between the ten positions, without specific ordinal parameters. -/
def SectionPattern (N : Set ZFSet.{u}) (e : Pattern 4) : Prop :=
  ∃ v, SectionValues N v ∧ Gaps v e

variable {N : Set ZFSet.{u}} {v w : Fin 10 → ZFSet.{u}} {e : Pattern 4}

theorem SectionValues.mem (h : SectionValues N v) : ∀ i, v i ∈ N := by
  obtain ⟨ha, hb, hc, hd, _, he, hf, hg, _, hh, hi, hj, _⟩ := h
  intro i
  fin_cases i
  · exact ha.1
  · exact hb.1
  · exact hc.1
  · exact hd.1
  · exact he.1
  · exact hf.1
  · exact hg.1
  · exact hh.1
  · exact hi.1
  · exact hj.1

theorem SectionValues.unique [TransitiveModel N] (h : SectionValues N v)
    (k : SectionValues N w) : v = w := by
  obtain ⟨ha, hb, hc, hd, _, he, hf, hg, _, hh, hi, hj, _⟩ := h
  obtain ⟨ka, kb, kc, kd, _, ke, kf, kg, _, kh, ki, kj, _⟩ := k
  funext i
  fin_cases i
  · exact (firstUncountable_iff.mp ha).trans (firstUncountable_iff.mp ka).symm
  · exact hb.unique kb
  · exact hc.unique kc
  · exact hd.unique kd
  · exact he.unique ke
  · exact hf.unique kf
  · exact hg.unique kg
  · exact hh.unique kh
  · exact hi.unique ki
  · exact hj.unique kj

theorem above_omega_syntax (i : ℕ) : Expresses.{u} (fun _ ρ => ZFSet.omega ∈ ρ i) := by
  have hp : Expresses.{u} (fun N ρ => ∃ w ∈ N, w = ZFSet.omega ∧ w ∈ ρ i) :=
    (Expresses.of_delta ((PureDelta0.isOmega 0).and (PureDelta0.mem 0 (i + 1)))).exists_set
  refine hp.of_iff fun _ _ _ _ _ => ⟨?_, ?_⟩
  · rintro ⟨_, _, rfl, h⟩
    exact h
  · exact fun h => ⟨_, TransitiveModel.omega_mem, rfl, h⟩

theorem values_syntax (c : Fin 10 → ℕ) :
    Expresses.{u} (fun N ρ => SectionValues N (ρ ∘ c)) :=
  (Expresses.first (c 0)).and <|
    (null_syntax.inclusion.dual.minimum (c 1)).and <|
    (null_syntax.swap.minimum (c 2)).and <|
    (reifies_dom.dual.minimum 0 (c 3)).and <|
    (meagre_syntax.inclusion.dual.minimum (c 3)).and <|
    (meagre_syntax.neg.minimum (c 4)).and <|
    (meagre_syntax.swap.minimum (c 5)).and <|
    (reifies_dom.minimum 0 (c 6)).and <|
    (meagre_syntax.inclusion.minimum (c 6)).and <|
    (null_syntax.neg.minimum (c 7)).and <|
    (null_syntax.inclusion.minimum (c 8)).and <|
    (reifies_eq.minimum 0 (c 9)).and <|
    (above_omega_syntax (c 1)).and <|
    (above_omega_syntax (c 7)).and <|
    (above_omega_syntax (c 3)).and (above_omega_syntax (c 4))

theorem gaps_syntax (e : Pattern 4) (c : Fin 10 → ℕ) :
    Expresses.{u} (fun _ ρ => Gaps (ρ ∘ c) e) := by
  unfold Gaps
  refine Expresses.finite fun i => ?_
  cases h : e i
  · exact Expresses.of_delta (PureDelta0.eq _ _)
  · exact Expresses.of_delta (PureDelta0.mem _ _)

/-- One closed sentence for any specified pattern, including its ties. -/
theorem section_sentence (e : Pattern 4) : Sentential.{u} (fun M => SectionPattern M e) :=
  Expresses.tuple_sentence (P := fun N v => SectionValues N v ∧ Gaps v e)
    ((values_syntax Fin.val).and (gaps_syntax e Fin.val)) fun _ _ h => h.1.mem

end TopologyByExample.Forcing.Reflection
