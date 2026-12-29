/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.DiagonalQ.Plan
import TopologyByExample.Forcing.FormulaMeta.Lib
import TopologyByExample.Forcing.FormulaMeta.Tactic
import TopologyByExample.Forcing.MixedIteration.Order

/-!
# Booking the moving separation orders

The schedules, points and actions are known before the iteration is ordered.
A single formula reads the order at a separation stage from these parameters and
the current generic filter. The remaining stages take the given Cohen order.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.DiagonalQ

open TransitiveModel FSFrame TreePoset CaptureFormula

variable {M₀ M : CTM.{u}} {d : EscapeData.{u}}

local notation "κ" => aleph2In M.carrier
local notation "W" => aleph1In M.carrier
local notation "Γ" => finSubsetsIn M.carrier ZFSet.omega
local notation "X" => cantorRealsIn M₀.carrier

/-- An iteration with the prescribed order at every stage. -/
structure Follows (p : Plan M₀ M d) (B : Book M) : Prop where
  coin : ∀ β, ∀ hβ : β ∈ κ, β ∈ p.J → ∀ G,
    IsGeneric (B.poset (B.index_lt hβ)) G → B.rel hβ G = p.R
  compare : ∀ β, ∀ hβ : β ∈ κ, β ∉ p.J → ∀ G,
    IsGeneric (B.poset (B.index_lt hβ)) G → ∀ i ∈ W, ∀ j ∈ W,
      ZFSet.pair i j ∈ B.rel hβ G ↔ Compare Γ X p.e p.c p.a p.A (apply p.raw β)
        (genericSet (B.poset (B.index_lt hβ)) G) i j

private def test (z β G i j : ZFSet.{u}) :=
  Compare (pairFst (pairFst (pairFst z))) (pairSnd (pairFst (pairFst z)))
    (pairFst (pairSnd (pairFst z))) (pairSnd (pairSnd (pairFst z)))
    (pairFst (pairFst (pairSnd z))) (pairSnd (pairFst (pairSnd z)))
    (apply (pairSnd (pairSnd z)) β) G i j

private theorem term_fst : Term.{u} fun _ _ ρ ↦ pairFst (ρ 0) := by unfold pairFst; uform_auto

private theorem term_snd : Term.{u} fun _ _ ρ ↦ pairSnd (ρ 0) := by unfold pairSnd; uform_auto

private theorem uniform_test : Uniform.{u} fun _ _ ρ ↦ test (ρ 0) (ρ 1) (ρ 2) (ρ 4) (ρ 5) := by
  unfold test Compare Active pos neg
  uform_auto [term_fst, term_snd]

theorem Plan.exists_book (p : Plan M₀ M d) : ∃ B : Book M, Follows p B := by
  have hp := pair_mem (pair_mem (pair_mem (finSubsetsIn_mem omega_mem) p.labels.points)
    (pair_mem p.labels.mem p.numbering)) (pair_mem (pair_mem p.codes p.table.mem) p.lists.names)
  have h₁ := Book.followable_order (M := M) p.coin.mem
    (fun _ _ R _ _ _ i j ↦ ZFSet.pair i j ∈ R) (by uform_auto)
  have h₂ := Book.followable_order (M := M) hp (fun _ _ z β G _ ↦ test z β G) uniform_test
  obtain ⟨B, hB⟩ := (h₁.on_stages h₂ p.lists.stages).exists_book
  refine ⟨B, fun β hβ hj G hg ↦ ?_, fun β hβ hj G hg i hi j hj' ↦ ?_⟩
  · refine ZFSet.ext fun z ↦ ?_
    by_cases hz : z ∈ ZFSet.prod W W
    · obtain ⟨i, hi, j, hj', rfl⟩ := ZFSet.mem_prod.mp hz
      exact (hB β hβ).choose_spec.2.1 hj G hg _ hi _ hj'
    have hs := (p.coin.localOrder M.carrier (fun _ h ↦ h) rfl).pre.sub
    exact iff_of_false (fun h ↦ hz (B.rel_subset hβ G h)) (fun h ↦ hz (hs h))
  have hl := (hB β hβ).choose_spec.2.2 hj G hg _ hi _ hj'
  simp only [test, pairFst_pair, pairSnd_pair] at hl
  exact hl

end TopologyByExample.Forcing.DiagonalQ
