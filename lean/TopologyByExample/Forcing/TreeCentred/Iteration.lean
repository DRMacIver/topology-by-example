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

List all relations, choosing a free set order on a tail of each Souslin
order. All other stages can use any uniformly specified σ-centred order.
This preserves the node system and destroys all Souslin trees.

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
  have step (α) (hα : α ∈ aleph2In M.carrier) (K) (hK : IsGeneric (B.poset (B.index_lt hα)) K) :
      Book.IsCccOrder (M.extend _ hK).carrier (aleph1In M.carrier) (B.rel hα K) ∧
      (IsCentredOrder (M.extend _ hK).carrier (aleph1In M.carrier) (B.rel hα K) ∨
        ∃ S ∈ (M.extend _ hK).carrier,
          IsAronszajnOrder (M.extend _ hK).carrier (aleph1In M.carrier) S ∧
          ∃ z ∈ (M.extend _ hK).carrier, TreeCopy (M.extend _ hK).carrier S (B.rel hα K) z) := by
    have he := B.aleph1_stage (B.index_lt hα) hK
    have hs := B.listed_subset (B.index_lt hα) (apply B.f α) K
    rw [← he] at hs ⊢
    obtain ⟨S, hS, h⟩ := each α hα K hK
    by_cases ht : IsSouslinOrder (M.extend _ hK).carrier (aleph1In (M.extend _ hK).carrier) S
    · exact ⟨(h.1 ht).ccc hs, .inr ⟨S, hS, ht.isAronszajnOrder hS, (h.1 ht).presentation⟩⟩
    have hc := check (B.listed_mem _ (B.name_mem hα) hK) hs (h.2 ht)
    exact ⟨hc.isCccOrder, .inl hc⟩
  have hg (α) (hα : α ∈ aleph2In M.carrier) : B.Good α :=
    (B.good_iff hα).mpr fun K hK ↦ (step α hα K hK).1
  have htop := HasCentred.iterate (B := B) hU (fun α hα hc ↦ HasCentred.next_of_tree B hα hc hN
    fun K hK ↦ (step α hα K hK).2) B.index_top
  exact ⟨B, hg, fun G hG ↦ ⟨B.coveredNodesIn B.index_top htop hU hG,
    not_existsBinarySouslinTreeIn_of_freeTail late (fun h ↦ h.1) hg hG⟩, late, each⟩

assert_standard_axioms exists_tree_iteration

end TopologyByExample.Forcing.PnRows
