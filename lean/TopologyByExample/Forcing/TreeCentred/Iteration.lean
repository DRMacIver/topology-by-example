/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CoveredNodes.Limit
public import TopologyByExample.Forcing.HereditaryRows.UniformCompanions
public import TopologyByExample.Forcing.TreeCentred.Successor
public import TopologyByExample.Forcing.TreeCentred.Tail
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Forcing.FormulaMeta.Lib
import TopologyByExample.Forcing.FormulaMeta.Tactic
import TopologyByExample.Forcing.MixedIteration.Rule
import TopologyByExample.Forcing.SouslinFree.Ground

/-!
# Iterating free set orders on trees

An iteration of free set orders on tails of Aronszajn orders and
σ-centred orders preserves the node system. Applying this to a list
containing every Souslin order gives a model without Souslin trees.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.PnRows

open TransitiveModel TreePoset Runs
open TopologyByExample.Forcing.CompactLSpaces

variable {M : CTM.{u}} {U : ZFSet.{u}} {B : Book M}

/-- To check the centred family property along a fixed iteration, it suffices
to check the successor step. -/
theorem HasCentred.iterate (hU : IsGroundNodes M.carrier U)
    (h : ∀ α, ∀ hα : α ∈ aleph2In M.carrier,
      HasCentred M (NodeClass M U) (B.poset (B.index_lt hα)) →
        HasCentred M (NodeClass M U) (B.poset (B.index_succ hα))) {α} (hα : B.Index α) :
    HasCentred M (NodeClass M U) (B.poset hα) := by
  induction α using ZFSet.inductionOn with
  | _ α ih =>
    by_cases h0 : α = ∅
    · subst α
      exact HasCentred.initial hU B hα
    by_cases hl : ∀ β ∈ aleph2In M.carrier, α ≠ insert β β
    · exact HasCentred.limit B hα h0 hl fun β hβ ↦ ih β hβ (B.index_of_mem hα hβ)
    push Not at hl
    obtain ⟨β, hβ, rfl⟩ := hl
    exact h β hβ (ih β (ZFSet.mem_insert _ _) (B.index_lt hβ))

/-- Either a σ-centred order or a free set order on a tail of an Aronszajn order. -/
@[expose] def TreeStage (V : Set ZFSet.{u}) [TransitiveModel V] (O R : ZFSet.{u}) : Prop :=
  IsCentredOrder V O R ∨ ∃ S ∈ V, IsAronszajnOrder V O S ∧ FreeTail V R S

theorem TreeStage.ccc {V : Set ZFSet.{u}} [TransitiveModel V] {O R : ZFSet.{u}}
    (h : TreeStage V O R) (he : aleph1In V = O) (hs : R ⊆ ZFSet.prod O O) :
    Book.IsCccOrder V O R := by
  subst O
  rcases h with hc | ⟨_, _, _, ht⟩
  exacts [hc.isCccOrder, ht.ccc hs]

/-- A book all of whose stages are of these two kinds. -/
@[expose] def TreeStages (B : Book M) : Prop :=
  ∀ α, ∀ hα : α ∈ aleph2In M.carrier, ∀ K, ∀ hK : IsGeneric (B.poset (B.index_lt hα)) K,
    TreeStage (M.extend _ hK).carrier (aleph1In M.carrier) (B.rel hα K)

theorem TreeStages.good (h : TreeStages B) (α) (hα : α ∈ aleph2In M.carrier) : B.Good α :=
  (B.good_iff hα).mpr fun K hK ↦ (h α hα K hK).ccc (B.aleph1_stage (B.index_lt hα) hK)
    (B.listed_subset (B.index_lt hα) (apply B.f α) K)

/-- An iteration of these orders preserves the node system. -/
theorem TreeStages.covered (h : TreeStages B) (hU : IsGroundNodes M.carrier U)
    (hN : IsThinning M (NodeClass M U)) {G} (hG : IsGeneric (B.poset B.index_top) G) :
    CoveredNodesIn (M.extend _ hG).carrier := by
  refine B.coveredNodesIn B.index_top (HasCentred.iterate hU (fun α hα hc ↦
    HasCentred.next_of_tree B hα hc hN fun K hK ↦ ?_) B.index_top) hU hG
  rcases h α hα K hK with h | ⟨S, hs, ht, hf⟩
  exacts [.inl h, .inr ⟨S, hs, ht, hf.presentation⟩]

/-- Use `D` as the default rule at relations which are not Souslin orders. -/
@[expose] def TreeTask
    (D : ∀ (V : Set ZFSet.{u}) [TransitiveModel V], ZFSet.{u} → ZFSet.{u} → Prop)
    (V : Set ZFSet.{u}) [TransitiveModel V] (R S : ZFSet.{u}) : Prop :=
  (IsSouslinOrder V (aleph1In V) S → FreeTail V R S) ∧
    (¬ IsSouslinOrder V (aleph1In V) S → D V R S)

variable {D : ∀ (V : Set ZFSet.{u}) [TransitiveModel V], ZFSet.{u} → ZFSet.{u} → Prop}

theorem uniform_treeTask (hD : Uniform fun V _ ρ ↦ D V (ρ 0) (ρ 1)) :
    Uniform fun V _ ρ ↦ TreeTask D V (ρ 0) (ρ 1) := by
  unfold TreeTask
  have hu := Uniform.of_pure (pureFormula_isSouslinOrder.{u} 0 1)
  uform_auto [hu, uniform_freeTail, hD]

/-- Iterate the free set forcings on Souslin orders with σ-centred defaults.
Both the rule used at each stage and its cofinal use are available for
further conclusions about the iteration. -/
theorem exists_tree_iteration (hU : IsGroundNodes M.carrier U) (hGCH : GCHIn M.carrier)
    (hN : IsThinning M (NodeClass M U)) (hD : Uniform fun V _ ρ ↦ D V (ρ 0) (ρ 1))
    (create : ∀ {V : Set ZFSet.{u}} [TransitiveModel V], M.carrier ⊆ V → CHIn V →
      ∀ S ∈ V, ¬IsSouslinOrder V (aleph1In V) S →
        ∃ R ∈ V, R ⊆ ZFSet.prod (aleph1In V) (aleph1In V) ∧ D V R S)
    (check : ∀ {V : Set ZFSet.{u}} [TransitiveModel V] {R S}, R ∈ V →
      R ⊆ ZFSet.prod (aleph1In V) (aleph1In V) → D V R S → IsCentredOrder V (aleph1In V) R) :
    ∃ B : Book M, (∀ α ∈ aleph2In M.carrier, B.Good α) ∧
      (∀ G, ∀ hG : IsGeneric (B.poset B.index_top) G, CoveredNodesIn (M.extend _ hG).carrier ∧
        ¬ ExistsBinarySouslinTreeIn (M.extend _ hG).carrier) ∧
      B.SchedulesCompanions (TreeTask D) ∧
      ∀ α, ∀ hα : α ∈ aleph2In M.carrier, ∀ K, ∀ hK : IsGeneric (B.poset (B.index_lt hα)) K,
        ∃ S ∈ (M.extend _ hK).carrier, TreeTask D (M.extend _ hK).carrier (B.rel hα K) S := by
  obtain ⟨B, late, each⟩ := Book.exists_uniform_companions M hGCH
    (Q := TreeTask D) (uniform_treeTask (D := D) hD) fun {V _} hv hCH S hS _ ↦ by
      by_cases ht : IsSouslinOrder V (aleph1In V) S
      · obtain ⟨R, hR, hs, h⟩ := ht.exists_freeTail hS hCH
        exact ⟨R, hR, hs, fun _ ↦ h, fun hn ↦ (hn ht).elim⟩
      obtain ⟨R, hR, hs, h⟩ := create hv hCH S hS ht
      exact ⟨R, hR, hs, fun h ↦ (ht h).elim, fun _ ↦ h⟩
  have step : TreeStages B := by
    intro α hα K hK
    have he := B.aleph1_stage (B.index_lt hα) hK
    have hs := B.listed_subset (B.index_lt hα) (apply B.f α) K
    rw [← he] at hs ⊢
    obtain ⟨S, hS, h⟩ := each α hα K hK
    by_cases ht : IsSouslinOrder (M.extend _ hK).carrier (aleph1In (M.extend _ hK).carrier) S
    · exact .inr ⟨S, hS, ht.isAronszajnOrder hS, h.1 ht⟩
    exact .inl (check (B.listed_mem _ (B.name_mem hα) hK) hs (h.2 ht))
  exact ⟨B, step.good, fun G hG ↦ ⟨step.covered hU hN hG,
    not_existsBinarySouslinTreeIn_of_freeTail late (fun h ↦ h.1) step.good hG⟩, late, each⟩

assert_standard_axioms exists_tree_iteration

end TopologyByExample.Forcing.PnRows
