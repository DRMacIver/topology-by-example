/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.WeakPPoints.Recursion
public import TopologyByExample.Theorems.WeakPPoints.IndependentMatrix
public import Mathlib.Order.Filter.Ultrafilter.Basic

/-!
# Uniform ultrafilters with prescribed finite refinements

An independent matrix supplies one refinement step for every family of
requirements. Every ultrafilter extending the resulting filter solves all
the requirements indexed by its members. This is the refinement property
from Baker and Kunen's Theorem 6.1.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Cardinal hiding univ
open Set Function Order

namespace TopologyByExample.WeakPPoints

open Filter

/-- Uniform ultrafilters on a ground of cardinality `κ`. -/
abbrev Uniform (X : Type) (κ : Cardinal.{0}) :=
  {U : Ultrafilter X // ∀ s : Set X, s ∈ U → #s = κ}

variable {κ : Cardinal.{0}} {X L C : Type}

/-- An ultrafilter with refinements for all members indexed by finite colour
sets, with the specified hat function. -/
def HatPoint (H : Hat L C) (U : Uniform X κ) : Prop :=
  ∀ B : Finset C → Set X, (∀ s, B s ∈ U.val) →
    ∃ D : L → Set X, (∀ a, D a ∈ U.val) ∧ Refines κ H B D

theorem mk_requirements (hκ : ℵ₀ ≤ κ) (hx : #X = κ) (hc : #C ≤ κ) :
    #(Finset C → Set X) ≤ 2 ^ κ := by
  rw [mk_arrow, lift_id, lift_id, mk_set, hx]
  apply (power_le_power_left (power_ne_zero _ two_ne_zero) (mk_finsets_le hκ hc)).trans
  rw [← power_mul, mul_eq_self hκ]

theorem uniform_of_le (hr : κ.IsRegular) (hx : #X = κ) {U : Ultrafilter X}
    (h : (U : Filter X) ≤ cocardinal X hr) : ∀ s : Set X, s ∈ U → #s = κ := by
  intro s hs
  refine ((mk_set_le s).trans_eq hx).antisymm (not_lt.mp ?_)
  intro ht
  exact Filter.compl_notMem (f := (U : Filter X)) (s := s) hs
    (h (compl_mem_cocardinal_of_card_lt ht))

/-- Existence of a uniform ultrafilter with the given refinement property,
for every infinite regular cardinal. -/
theorem exists_hatPoint (hr : κ.IsRegular) (hx : #X = κ)
    (hl : #L ≤ succ κ) (hc : #C ≤ κ) (H : Hat L C) :
    ∃ U : Uniform X κ, HatPoint H U := by
  let I := Set X
  have hi : #I = 2 ^ κ := mk_set.trans (congrArg (fun c ↦ 2 ^ c) hx)
  have hlarge := (hr.aleph0_le.trans_lt (cantor κ)).trans_eq hi.symm
  obtain ⟨A, ha⟩ := independent_matrix hr hi.le hx hl hc H
  obtain ⟨e⟩ := index_embedding ((mk_requirements hr.aleph0_le hx hc).trans_eq hi.symm)
  obtain ⟨F, hf, hn, ht⟩ := Construction.resolve_all (ha.active hr) ha hlarge (invFun e)
  obtain ⟨U, hu⟩ := exists_ultrafilter_iff.mpr hn
  refine ⟨⟨U, uniform_of_le hr hx (hu.trans hf)⟩, ?_⟩
  intro B hb
  obtain ⟨a, rfl⟩ := invFun_surjective e.injective B
  exact ht a U hu U.neBot hb

end TopologyByExample.WeakPPoints
