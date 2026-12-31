/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ProperPreservation.Tests
public import TopologyByExample.Forcing.SouslinFree.Countable.Preserved

/-!
# Preserving chains of tests

Forcing can give a finite set of possible answers in one row. When the
answers are comparable, it suffices to test a single one which refines
the others. A witness closed under weakening then contains every answer.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.IndexedRows

open ProperPreservation TransitiveModel
open LaverHitting.Successor (stage)

variable {V : Set ZFSet.{u}} [TransitiveModel V] {Q : ForcingPoset V}
  {J e r d m : ZFSet.{u}}

/-- The relation `r` compares any two elements of a row. -/
def Chains (w J e r : ZFSet.{u}) : Prop :=
  ∀ a ∈ J, ∀ i ∈ w, ∀ j ∈ w, ZFSet.pair a i ∈ e → ZFSet.pair a j ∈ e →
    ZFSet.pair i j ∈ r ∨ ZFSet.pair j i ∈ r

/-- Refinements of refinements are refinements. -/
def Transitive (r : ZFSet.{u}) : Prop :=
  ∀ ⦃i j k⦄, ZFSet.pair i j ∈ r → ZFSet.pair j k ∈ r → ZFSet.pair i k ∈ r

/-- One member of a finite nonempty set of possible answers refines all of them. -/
theorem Chains.finite {I : Type*} {s : Set I} {f : I → ZFSet.{u}}
    (h : Chains ZFSet.omega J e r) (htr : Transitive r) (hm : m ∈ J)
    (hs : s.Finite) (hne : s.Nonempty)
    (hf : ∀ a ∈ s, f a ∈ ZFSet.omega ∧ ZFSet.pair m (f a) ∈ e) :
    ∃ b ∈ s, ∀ a ∈ s, ZFSet.pair (f b) (f a) ∈ r := by
  have cmp : ∀ a ∈ s, ∀ b ∈ s, ZFSet.pair (f a) (f b) ∈ r ∨ ZFSet.pair (f b) (f a) ∈ r :=
    fun a ha b hb ↦ h m hm _ (hf a ha).1 _ (hf b hb).1 (hf a ha).2 (hf b hb).2
  clear hf h
  induction s, hs using Set.Finite.induction_on with
  | empty => exact False.elim (Set.not_nonempty_empty hne)
  | @insert b s _ _ ih =>
    have hb := Set.mem_insert b s
    by_cases hn : s.Nonempty
    · obtain ⟨a, ha, hbest⟩ := ih hn fun x hx y hy ↦
        cmp x (Set.mem_insert_of_mem b hx) y (Set.mem_insert_of_mem b hy)
      rcases cmp a (Set.mem_insert_of_mem b ha) b hb with hab | hba
      · refine ⟨a, Set.mem_insert_of_mem b ha, ?_⟩
        rintro x (rfl | hx)
        exacts [hab, hbest _ hx]
      · refine ⟨b, hb, ?_⟩
        rintro x (rfl | hx)
        exacts [Or.elim (cmp _ hb _ hb) id id, htr hba (hbest _ hx)]
    · refine ⟨b, hb, ?_⟩
      rintro x (rfl | hx)
      exacts [Or.elim (cmp _ hb _ hb) id id, (hn ⟨_, hx⟩).elim]

/-- Keep witnesses closed under a transitive relation comparing all answers
in each row. The auxiliary parameter `d` belongs to the submodel. -/
def ChainPreserving (V : Set ZFSet.{u}) [TransitiveModel V] (Q : ForcingPoset V)
    (d : ZFSet.{u}) : Prop :=
  ∀ J e r H, Transitive r → Chains ZFSet.omega J e r → ClosedUnder r H →
    Retains J V Q e (ZFSet.pair r d) H

/-- Posets already known to preserve all rows require no further work. -/
theorem RowPreserving.chains (h : RowPreserving V Q) : ChainPreserving V Q d :=
  fun J e _ _ _ _ _ ↦ RowPreservingFor.retains (h J e)

/-- In an iteration of chain-preserving posets, a family of closed witnesses
for chains in any intermediate model still catches all tests. -/
theorem CatchesRows.preserved_chains {M : CTM.{u}} {κ α β F : ZFSet.{u}} {S : CSIterSpec M κ}
    (hproper : CSIterAllProper M S) (hlim : ∀ γ ∈ κ, insert γ γ ∈ κ)
    (hd : d ∈ M.carrier) (hrow : ∀ γ (hγ : γ ∈ κ) K (hK : IsGeneric (stage S hγ) K),
      ChainPreserving (M.extend _ hK).carrier ((csIterStageQ M S hγ).eval hK) d)
    (hb : β ∈ insert κ κ) (hα : α ∈ insert κ κ) (hba : β ⊆ α)
    (hj : J ∈ M.carrier) {G : Set ZFSet.{u}} (hG : IsGeneric (csIterPoset M S hα) G)
    (he : e ∈ (M.extend _ (csIter_generic_restrict S hb hα hba hG)).carrier)
    (hne : NonemptyRows ZFSet.omega J e)
    (hf : F ∈ (M.extend _ (csIter_generic_restrict S hb hα hba hG)).carrier)
    (hr : r ∈ M.carrier) (ht : Transitive r) (hc : Chains ZFSet.omega J e r)
    (hF : ∀ H ∈ F, ClosedUnder r H)
    (hh : CatchesRows (M.extend _ (csIter_generic_restrict S hb hα hba hG)).carrier
      ZFSet.omega J e F) :
    CatchesRows (M.extend _ hG).carrier ZFSet.omega J e F := by
  obtain ⟨ε, hε, hnε, rfl⟩ := he
  refine .preserved_if (R := fun w J e r H ↦ Chains w J e r ∧
    ∀ i ∈ w, ∀ j ∈ w, ZFSet.pair i j ∈ r → i ∈ H → j ∈ H)
    hproper hlim hb hα hba hj hG hε hnε (pair_mem hr hd) hr ?_
    (fun γ hγ K hK e' _ H h ↦ hrow γ hγ K hK J e' r H ht h.1 h.2)
    (prefix_val hnε).symm hne hf (fun H hH ↦ ⟨hc, hF H hH⟩) hh
  exact (PureDelta0.ball 0 ((PureDelta0.ball 6 (.ball 6 (.ball 7
    ((PureDelta0.pair_mem 2 1 7).imp ((PureDelta0.pair_mem 2 0 7).imp
      ((PureDelta0.pair_mem 1 0 5).or (.pair_mem 0 1 5))))))).and
    (.ball 5 (.ball 6 ((PureDelta0.pair_mem 1 0 4).imp
      ((PureDelta0.mem 1 2).imp (.mem 0 2))))))).toPureFormula

end TopologyByExample.Forcing.IndexedRows
