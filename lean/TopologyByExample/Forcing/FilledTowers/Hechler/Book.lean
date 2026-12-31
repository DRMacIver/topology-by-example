/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FilledTowers.Coding
public import TopologyByExample.Forcing.FilledTowers.Hechler.Coin
public import TopologyByExample.Forcing.FilledTowers.Hechler.Copies
public import TopologyByExample.Forcing.FilledTowers.Order
public import TopologyByExample.Forcing.HechlerSouslin.Book
import TopologyByExample.Forcing.FilledTowers.Good
import TopologyByExample.Forcing.FilledTowers.Schedule
import TopologyByExample.Forcing.FormulaMeta.Lib
import TopologyByExample.Forcing.FormulaMeta.Parameters
import TopologyByExample.Forcing.MixedIteration.Order

/-!
# Combining towers, single bits and Hechler orders

At the free stages before the first uncountable ordinal the iteration chooses one of two
atoms. Thereafter all free stages are Hechler orders. The defining formula may use the
generic filter for the earlier stages, so all orders can use fixed codes for their names.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.MixedTower

open TransitiveModel Hechler

variable {M : CTM.{u}} {B : Book M} {D : Code.{u}} {A β : ZFSet.{u}}

/-- A mixed tower with single bits at the early free stages and Hechler forcing later. -/
structure WithHechler (D : Code.{u}) (B : Book M) (A : ZFSet.{u}) : Prop where
  ok : D.Ok M.carrier
  full : D.Full M.carrier
  list : Listing M.carrier A
  tower : IsTower D B
  coin : ∀ β, ∀ hβ : β ∈ aleph2In M.carrier, β ∉ D.T → β ∈ aleph1In M.carrier → Coin.Stage B hβ
  late : ∀ β, ∀ hβ : β ∈ aleph2In M.carrier, β ∉ D.T → β ∉ aleph1In M.carrier → Listed B A hβ

namespace WithHechler

private def Free (O A β g i j : ZFSet.{u}) :=
  (β ∈ O → Coin.Le i j) ∧ (β ∉ O → OrderAt A β g i j)

theorem exists_book (M : CTM.{u}) (ok : D.Ok M.carrier) (full : D.Full M.carrier)
    (ha : Listing M.carrier A) : ∃ B : Book M, WithHechler D B A := by
  have hr := Book.followable_order ha.mem (fun _ _ A β g O ↦ Free O A β g) (by
    unfold Free Coin.Le
    uform_auto [uniform_orderAt])
  obtain ⟨B, ht, hB⟩ := exists_default_book ok hr
  refine ⟨B, ok, full, ha, ht, fun β hβ hn ho G hg i hi j hj ↦ ?_,
    fun β hβ hn ho G hg i hi j hj ↦ ?_⟩
  all_goals
    have h := (hB β hβ hn).choose_spec.2 G hg i hi j hj
    simp only [Free, ho, not_true_eq_false, not_false_eq_true, false_implies, true_implies,
      and_true, true_and] at h
    exact h

variable (h : WithHechler D B A)
include h

theorem always {hβ : β ∈ aleph2In M.carrier} (ht : β ∉ D.T) (ho : β ∉ aleph1In M.carrier) :
    AlwaysCopy M B.mem B.func (apply B.f β) hβ :=
  fun _ hg ↦ (h.late β hβ ht ho).copy h.list hβ hg

theorem good (hβ : β ∈ aleph2In M.carrier) : B.Good β := by
  by_cases ht : β ∈ D.T
  · exact MixedTower.good h.ok h.tower ht
  by_cases ho : β ∈ aleph1In M.carrier
  · exact (h.coin β hβ ht ho).good
  exact (AlwaysCopy.stageGood M B.mem B.func
    (Book.name_mem hβ) (h.always (hβ := hβ) ht ho)).choose

end WithHechler
end TopologyByExample.Forcing.MixedTower
