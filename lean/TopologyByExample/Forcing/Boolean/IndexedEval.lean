/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Expressions

/-!
# Simplifying indexed name parameters

After indexing into the parameter list, a fixed parameter gives the
ordinary name and the varying index gives a check name. This lets
the usual evaluation rules simplify applications of the simultaneous
maximum principle.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.ForcingPoset.IndexedName

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] {P : ForcingPoset V}
  {I i T : ZFSet.{u}} {hi : I ∈ V}

@[simp, forcing_simps]
theorem env_zero (σ : P.IndexedName hi) (l : List (P.IndexedName hi)) :
    env hi (σ :: l) 0 = σ := rfl

@[simp, forcing_simps]
theorem env_succ (σ : P.IndexedName hi) (l : List (P.IndexedName hi)) (n : ℕ) :
    env hi (σ :: l) (n + 1) = env hi l n := rfl

@[simp, forcing_simps]
theorem entry_const (σ : P.Name) (h : i ∈ I) : (const (hi := hi) σ).entry h = σ := rfl

@[simp, forcing_simps]
theorem entry_index (h : i ∈ I) :
    (index P hi).entry h = P.checkName (trans hi h) := rfl

@[simp, forcing_simps]
theorem eval_entry_table {G : Set ZFSet.{u}} (ht : T ∈ V)
    (hn : ∀ i ∈ I, IsName P.P (apply T i)) (h : i ∈ I) (hg : IsGeneric P G) :
    ((table (P := P) hi ht hn).entry h).eval hg = val G (apply T i) := rfl

end TopologyByExample.Forcing.ForcingPoset.IndexedName
