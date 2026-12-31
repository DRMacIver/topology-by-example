/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FreeBranches.NamedIndex
import TopologyByExample.Forcing.FormulaMeta.HTheta
import TopologyByExample.Forcing.FormulaMeta.Tactic
import TopologyByExample.Forcing.PointChains.Formula.Terms
import TopologyByExample.Forcing.LadderRows.Poset

/-!
# The simultaneous family of indices

Use all sets of hereditarily countable tags which record a single
order on the first uncountable ordinal and describe a thin relation
in each extension by that order. Include tags of every rank.
For a particular order, select the indices which agree with it.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.FreeBranches

open TransitiveModel TreePoset CaptureFormula FarRelationRows
open PointProduct.Single.Formula (term_fst term_snd)

variable {V : Set ZFSet.{u}} [TransitiveModel V] {i : ZFSet.{u}}

/-- The tests imposed on one index before the preparation. -/
@[expose] def Eligible (V : Set ZFSet.{u}) [TransitiveModel V] (i : ZFSet.{u}) : Prop :=
  (∀ z ∈ i, fst z ∈ aleph1In V) ∧ (∀ x ∈ aleph1In V, ∃ z ∈ i, fst z = x) ∧
    ∃ l ∈ V, l ⊆ ZFSet.prod (aleph1In V) (aleph1In V) ∧ (∀ z ∈ i, Prefix l z) ∧
      ForcesIndex V (aleph1In V) (finSubsetsIn V (aleph1In V)) l i

private theorem uniform_eligible : Uniform.{u} fun V _ ρ ↦ Eligible V (ρ 0) := by
  unfold Eligible Prefix
  uform_auto [term_fst, term_snd, uniform_forcesIndex]

/-- One family for all ground model ccc orders on the first uncountable ordinal. -/
@[expose] def family (V : Set ZFSet.{u}) [TransitiveModel V] :=
  ZFSet.sep (Eligible V) (powersetIn V (heredCardLtIn V (aleph1In V)))

theorem family_mem : family V ∈ V :=
  sep_mem_of_definable uniform_eligible.definablePred
    (powersetIn_mem (heredCardLtIn_mem aleph1In_mem))

theorem term_family : Term.{u} fun V _ _ ↦ family V := by
  refine Term.of_mem (fun _ _ _ _ ↦ family_mem) ?_
  have h : Uniform.{u} fun V _ ρ ↦ ρ 0 ∈ powersetIn V (heredCardLtIn V (aleph1In V)) ∧
      Eligible V (ρ 0) := by uform_auto [uniform_eligible]
  exact h.of_iff fun _ _ _ _ ↦ ZFSet.mem_sep.symm

theorem mem_family : i ∈ family V ↔
    i ∈ V ∧ i ⊆ heredCardLtIn V (aleph1In V) ∧ Eligible V i := by
  rw [family, ZFSet.mem_sep, mem_powersetIn (heredCardLtIn_mem aleph1In_mem), and_assoc]

theorem family_ranked : Ranked (family V) (aleph1In V) :=
  fun _ h ↦ (mem_family.mp h).2.2.1

theorem family_covers (hi : i ∈ family V) :
    ∀ x ∈ aleph1In V, ∃ z ∈ i, fst z = x :=
  (mem_family.mp hi).2.2.2.1

/-- An index recording a particular order has a certificate for exactly that order. -/
theorem family_certificate {L : ZFSet.{u}} (hl : L ⊆ ZFSet.prod (aleph1In V) (aleph1In V))
    (hi : i ∈ matching (family V) L) :
    ForcesIndex V (aleph1In V) (finSubsetsIn V (aleph1In V)) L i := by
  obtain ⟨h, hp⟩ := ZFSet.mem_sep.mp hi
  obtain ⟨-, -, -, hc, l, -, hs, hf, ht⟩ := mem_family.mp h
  suffices L = l by rwa [this]
  refine order_eq hl hs hf fun γ hγ ↦ ?_
  obtain ⟨x, hx, hl, -⟩ := exists_mem_aleph1In_above hγ hγ
  obtain ⟨z, hz, rfl⟩ := hc x hx
  exact ⟨z, hz, hl, hx, hp z hz⟩

end TopologyByExample.Forcing.FreeBranches
