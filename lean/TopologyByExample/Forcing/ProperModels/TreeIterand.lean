/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ProperIteration.Alternate
public import TopologyByExample.Forcing.SouslinFree.Countable.ProperStep
public import TopologyByExample.Forcing.TreePoset.Iterand
import TopologyByExample.Forcing.TreePoset.Generic

/-!
# The tree poset as an iterand

The poset of countable trees with promises destroys all Souslin trees and is totally proper. We
record these facts for the iterand of a countable support iteration. The iterand is defined with
the ordinal `ω₁` of the ground model. If a preceding extension has a larger `ω₁`, then the iterand
is a poset with one condition.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.ProperIteration

open TransitiveModel TreePoset RowHitting

/-- The poset of countable trees with promises is totally proper. -/
theorem totallyProper_treePoset {V : Set ZFSet.{u}} [TransitiveModel V] :
    TotallyProper V (treePoset V) := by
  intro θ hθ hr h1 _ N hN hP _ T hT hTN
  obtain ⟨r, h0, hrN, hD, q, hq⟩ := exists_total_master ⟨hθ, hr, h1, hN⟩ hP hT hTN
  refine ⟨q, h0 ▸ hq 0, fun D hDN hs hd ↦ ?_⟩
  obtain ⟨n, hn⟩ := hD D hDN hs hd
  exact ⟨r n, hn, (hrN n).1, hq n⟩

variable {M : CTM.{u}} {κ : ZFSet.{u}} (hκ : κ ∈ M.carrier) (ho : ZFSet.IsOrdinal κ)

private theorem poset_ext {V : Set ZFSet.{u}} [TransitiveModel V] {Q Q' : ForcingPoset V}
    (h₁ : Q.P = Q'.P) (h₂ : Q.le = Q'.le) (h₃ : Q.one = Q'.one) : Q = Q' := by
  cases Q; cases Q'
  simp only at h₁ h₂ h₃
  subst h₁ h₂ h₃
  rfl

/-- The iterand is the tree poset, or a poset with one condition if `ω₁` is not preserved. -/
theorem supplies_treePoset :
    Supplies (iterSpec M hκ ho) fun N Q ↦ Q = orderPoset N.carrier (aleph1In M.carrier) := by
  intro β _ P ho Q h₁ h₂ h₃ K hK
  refine poset_ext ?_ ?_ ?_
  · exact (Q.eval_P hK).trans (h₁ ▸ val_stageQP M P ho hK)
  · exact (Q.eval_le hK).trans (h₂ ▸ val_stageQle M P ho hK)
  · exact (Q.eval_one hK).trans (h₃ ▸ val_stageOne (ho ▸ hK.one_mem))

private theorem orderPoset_eq {V : Set ZFSet.{u}} [TransitiveModel V] {w : ZFSet.{u}}
    (hw : w ≠ aleph1In V) : (orderPoset V w).P = {ZFSet.pair ∅ ∅} := by
  ext x
  rw [ZFSet.mem_singleton]
  refine ⟨fun hx ↦ ?_, fun h ↦ h ▸ (orderPoset V w).one_mem_P⟩
  rcases orderPoset_le_iff.mp ((orderPoset V w).le_refl _ hx) with h | h
  exacts [(hw h.1).elim, h.2.1]

/-- The iterand is row preserving, for every set of indices. -/
theorem _root_.TopologyByExample.Forcing.IndexedRows.rowPreserving_orderPoset
    {V : Set ZFSet.{u}} [TransitiveModel V] (w : ZFSet.{u}) :
    IndexedRows.RowPreserving V (orderPoset V w) := by
  by_cases hw : w = aleph1In V
  · rw [hw, orderPoset_aleph1]
    exact IndexedRows.rowPreserving_of_totallyProper totallyProper_treePoset
  · exact IndexedRows.rowPreserving_of_countable (orderPoset_eq hw ▸
      isCountableIn_singleton (pair_mem (empty_mem V) (empty_mem V)))

/-- The iterand is row preserving. -/
theorem rowPreserving_orderPoset {V : Set ZFSet.{u}} [TransitiveModel V] (w : ZFSet.{u}) :
    RowPreserving V (orderPoset V w) :=
  .of_indexed (IndexedRows.rowPreserving_orderPoset w)

/-- The iterand satisfies the isomorphism condition. -/
theorem isPicIn_orderPoset {V : Set ZFSet.{u}} [TransitiveModel V] (w : ZFSet.{u}) :
    IsPicIn V (orderPoset V w) := by
  by_cases hw : w = aleph1In V
  · rw [hw, orderPoset_aleph1]
    exact isPicIn_treePoset
  · refine isPicIn_of_countable (rowPreserving_orderPoset w).isProperIn fun x hx ↦ ?_
    rw [orderPoset_eq hw, ZFSet.mem_singleton] at hx
    have h1 : aleph1In V ∈ V := aleph1In_mem
    have hr : IsRegularCardinalIn V (aleph1In V) := isRegularCardinalIn_aleph1In
    have he := empty_mem_heredCardLtIn h1 hr.1 omega_mem_aleph1In
    exact hx ▸ pair_mem_heredCardLtIn h1 hr omega_mem_aleph1In he he

/-- The iterand satisfies the isomorphism condition in every preceding extension. -/
theorem supplies_treePoset_isPicIn :
    Supplies (iterSpec M hκ ho) fun N Q ↦ IsPicIn N.carrier Q :=
  (supplies_treePoset hκ ho).mono fun _ _ h ↦ h ▸ isPicIn_orderPoset _

/-- The iterand is row preserving in every preceding extension. -/
theorem supplies_treePoset_rowPreserving :
    Supplies (iterSpec M hκ ho) fun N Q ↦ RowPreserving N.carrier Q :=
  (supplies_treePoset hκ ho).mono fun _ _ h ↦ h ▸ rowPreserving_orderPoset _

/-- The iterand destroys the Souslin trees of each preceding extension with the same `ω₁`. -/
theorem supplies_treePoset_destroys : Supplies (iterSpec M hκ ho) fun N Q ↦
    aleph1In N.carrier = aleph1In M.carrier → DestroysSouslinTrees N Q :=
  (supplies_treePoset hκ ho).mono fun N _ h h1 ↦ by
    rw [h, ← h1, orderPoset_aleph1]
    exact destroysSouslinTrees N

end TopologyByExample.Forcing.ProperIteration
