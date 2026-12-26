/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Diagram.Separation
public import TopologyByExample.Forcing.Cichon.Preparation.Extensional
public import TopologyByExample.Forcing.Cichon.Preparation.Weighted

/-!
# The nine covering numbers for variable families

All nine exact values hold when the quantifiers range over arbitrary
Boolean-valued sets of reals and Boolean-valued partial enumerations.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.Cichon

universe u

open BooleanRelation Preparation Thinning

variable {B : Type u} [CompleteBooleanAlgebra B] {p : Targets.{u} 4}

/-- Simultaneous exact minima with Boolean-valued quantifiers over families. -/
def value (B : Type u) [CompleteBooleanAlgebra B] (p : Targets.{u} 4) : B :=
  (⨅ i, minimumValue realEq (dual (rel i)) (p.b i)) ⊓
    (⨅ i, minimumValue realEq (rel i) (p.d i)) ⊓ minimumValue realEq realEq p.c

/-- Each existence statement has value one. Every putative smaller cover
has value zero, including those whose membership and enumeration vary. -/
theorem Forces.value_eq_top (h : Forces B p) (hc : BooleanCCC B) : value B p = ⊤ := by
  refine top_unique (le_inf (le_inf (le_iInf fun i => ?_) (le_iInf fun i => ?_)) ?_)
  · refine ((h.left i).minimumValue_eq_top hc (p.uncountable i)
      realEq_refl realEq_symm realEq_trans ?_).ge
    intro x y z
    exact (realEq_compl_rel i le_rfl (show realEq y z ≤ realEq x x by
      rw [realEq_refl]; exact le_top)).le.trans inf_le_right
  · refine ((h.right i).minimumValue_eq_top hc ((p.uncountable i).trans_le (p.le i))
      realEq_refl realEq_symm realEq_trans ?_).ge
    intro x y z
    exact (realEq_rel i (show realEq y z ≤ realEq x x by
      rw [realEq_refl]; exact le_top) le_rfl).le.trans inf_le_right
  · refine (h.reals.minimumValue_eq_top hc p.c_uncountable
      realEq_refl realEq_symm realEq_trans ?_).ge
    intro x y z
    rw [inf_comm]
    exact realEq_trans x y z

end TopologyByExample.Forcing.Cichon
