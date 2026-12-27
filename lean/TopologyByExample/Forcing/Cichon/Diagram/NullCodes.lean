/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Order.BourbakiWitt
public import Mathlib.Order.ConditionallyCompleteLattice.Basic
public import TopologyByExample.Forcing.Cichon.Preparation.Names
public import TopologyByExample.Forcing.Cichon.Thinning.Spec

/-!
# Boolean values of membership and inclusion for null codes

A code specifies a clopen of measure at most two to the power minus n at
coordinate n. The coded set is the limsup of these clopens. We quantify over
all real names when comparing two such sets.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing

universe u

open Cardinal Preparation Thinning

namespace Cichon

variable {B : Type u} [CompleteBooleanAlgebra B]

/-- The Cantor point represented by y visits infinitely many of the clopens coded by x. -/
def nullSet (x y : RealName B) : B := (rel 1 x y)ᶜ

/-- The null set coded by x is included in the one coded by z. -/
def subNull (x z : RealName B) : B := ⨅ y, nullSet x y ⇨ nullSet z y

theorem nullSet_eq (x y : RealName B) : nullSet x y = ⨅ N : ℕ, ⨆ n ≥ N, hit x y n := by
  simp only [nullSet, rel, tailValue, compl_iSup, compl_iInf, compl_compl]

theorem subNull_top {x z : RealName B} :
    subNull x z = ⊤ ↔ ∀ y, nullSet x y ≤ nullSet z y := by
  simp only [subNull, iInf_eq_top, himp_eq_top_iff]

end Cichon

end TopologyByExample.Forcing
