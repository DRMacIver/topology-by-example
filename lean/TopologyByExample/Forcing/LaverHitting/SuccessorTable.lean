/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LaverHitting.SuccessorOrder
public import TopologyByExample.Forcing.LaverHitting.Names
import all TopologyByExample.Forcing.Iteration.CountableSupport

/-!
# Passing a successor table to the two-step order

Pull a table back by insertion of the last coordinate. The new table belongs to each elementary
submodel which contains the old one.

The formula for insertion adapts the countable support proof written by
Gemini (Google's AI model) under the direction of David R. MacIver.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.LaverHitting.Successor

open TransitiveModel PPointLimit

variable {V : Set ZFSet.{u}} [TransitiveModel V] {θ N γ A D : ZFSet.{u}}

/-- The table `D` has the entry `i` at the condition which arises from `z` by insertion of the last
coordinate. -/
@[expose] def entry (γ A D z i : ZFSet.{u}) : Prop :=
  ∃ u σ, z = ZFSet.pair u σ ∧ ∃ p ∈ A, (∀ x ∈ p, x = ZFSet.pair γ σ ∨ x ∈ u) ∧
    ZFSet.pair γ σ ∈ p ∧ (∀ x ∈ u, x ∈ p) ∧ ZFSet.pair p i ∈ D

/-- The table pulled back along the insertion belongs to the elementary submodel. -/
theorem pullback_mem {B : ZFSet.{u}} (h : Model V θ N)
    (hg : γ ∈ N) (ha : A ∈ N) (hb : B ∈ N) (hd : D ∈ N) :
    ZFSet.pairSep (entry γ A D) B ZFSet.omega ∈ N := by
  have hf : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ entry (ρ 2) (ρ 3) (ρ 4) (ρ 1) (ρ 0)) :=
    PureDelta0.bex_pair 1 (PureDelta0.bex 5
      ((PureDelta0.ball 0 ((PureDelta0.isPair 6 2 0).or (PureDelta0.mem 0 3))).and
        ((PureDelta0.pair_mem 5 1 0).and ((PureDelta0.ball 2 (PureDelta0.mem 0 1)).and
          (PureDelta0.pair_mem 0 3 7)))))
  have hd' : Definable2 V (entry γ A D) := by
    let f : ℕ → ℕ := fun | 0 => 4 | 1 => 3 | 2 => 0 | 3 => 1 | _ => 2
    exact (((hf.toDefinablePred.reindex f).spec (h.trans hg)).spec (h.trans ha)).spec (h.trans hd)
  let ρ : ℕ → ZFSet.{u} := fun | 0 => γ | 1 => A | _ => D
  have hρ (i) : ρ i ∈ N := by rcases i with _ | _ | _ <;> assumption
  have hw := elemSubmodel_omega_mem h.mem h.regular h.omega h.elem.2.2 ⟨_, ha⟩
  exact reflect_relation h.mem h.regular h.omega h.elem.2.2 hb hw hd' hf.toPureFormula hρ
    fun _ _ _ _ ↦ Iff.rfl

end TopologyByExample.Forcing.LaverHitting.Successor
