/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Preservation.Chains
public import TopologyByExample.Forcing.TreeCentred.Iteration
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Forcing.FormulaMeta.Lib
import TopologyByExample.Forcing.FormulaMeta.Tactic
import TopologyByExample.Forcing.PnRows.CentredFormula
import TopologyByExample.Forcing.PnRows.KindBook
import TopologyByExample.Forcing.SouslinFree.Ground

/-!
# Bookkeeping for an iteration preserving a fixed forcing

At each stage consider an order on the first uncountable ordinal. If it
is Aronszajn and stays so after the fixed forcing, use a free set forcing
on a tail. Otherwise use any prescribed σ-centred forcing. Proposals with
no strictly increasing pairs can thus schedule the default orders.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.PnRows

open TransitiveModel TreePoset

variable {M : CTM.{u}} {B : Book M} {T : ForcingPoset M.carrier}
  {A : ∀ (V : Set ZFSet.{u}) [TransitiveModel V], ZFSet.{u} → ZFSet.{u} → Prop}

/-- The orders to be given uncountable antichains. -/
@[expose] def PersistentOrder (V : Set ZFSet.{u}) [TransitiveModel V] (X L S : ZFSet.{u}) : Prop :=
  IsAronszajnOrder V (aleph1In V) S ∧ KeepsChainsCountable V (aleph1In V) X L S

theorem uniform_persistentOrder :
    Uniform.{u} fun V _ ρ ↦ PersistentOrder V (ρ 0) (ρ 1) (ρ 2) := by
  unfold PersistentOrder
  uform_auto [uniform_aronszajn, uniform_keepsChainsCountable]

/-- A step at proposal `S` which uses the rule `A` when no antichain is needed. -/
@[expose] def PersistentTask (T : ForcingPoset M.carrier)
    (A : ∀ (V : Set ZFSet.{u}) [TransitiveModel V], ZFSet.{u} → ZFSet.{u} → Prop)
    (V : Set ZFSet.{u}) [TransitiveModel V] (R S : ZFSet.{u}) : Prop :=
  (PersistentOrder V T.P T.le S → FreeTail V R S) ∧
  (¬ PersistentOrder V T.P T.le S → IsCentredOrder V (aleph1In V) R ∧ A V R S)

theorem PersistentTask.formula (h : Book.CompanionFormula M A) :
    Book.CompanionFormula M (PersistentTask T A) := by
  obtain ⟨c, hc, Φ, hΦ, he⟩ := h
  let F (V : Set ZFSet.{u}) [TransitiveModel V] (R S O p : ZFSet.{u}) :=
    ∃ X ∈ V, ∃ L ∈ V, ∃ d ∈ V, p = ZFSet.pair X (ZFSet.pair L d) ∧
      (PersistentOrder V X L S → FreeTail V R S) ∧
      (¬ PersistentOrder V X L S → IsCentredOrder V (aleph1In V) R ∧ Φ V R S O d)
  refine ⟨_, pair_mem T.P_mem (pair_mem T.le_mem hc), F, ?_, fun V _ hv R S ↦ ?_⟩
  · unfold F
    uform_auto [uniform_persistentOrder, uniform_freeTail, uniform_centredOrder, hΦ]
  unfold F PersistentTask
  rw [← he V hv R S]
  constructor
  · rintro ⟨X, -, L, -, d, -, e, h⟩
    obtain ⟨rfl, e'⟩ := ZFSet.pair_inj.mp e
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp e'
    exact h
  exact fun h ↦ ⟨_, hv T.P_mem, _, hv T.le_mem, _, hv hc, rfl, h⟩

/-- The step rule holds at every stage, with each name listed cofinally often. -/
structure PersistentBook (B : Book M) (T : ForcingPoset M.carrier)
    (A : ∀ (V : Set ZFSet.{u}) [TransitiveModel V], ZFSet.{u} → ZFSet.{u} → Prop) : Prop where
  late : B.SchedulesCompanions (PersistentTask T A)
  each : ∀ α, ∀ hα : α ∈ aleph2In M.carrier, ∀ K, ∀ hK : IsGeneric (B.poset (B.index_lt hα)) K,
    ∃ S ∈ (M.extend _ hK).carrier, PersistentTask T A (M.extend _ hK).carrier (B.rel hα K) S

namespace PersistentBook

/-- Construct the book from a choice of default order. -/
theorem exists_book (T : ForcingPoset M.carrier) (hg : GCHIn M.carrier)
    (h : Book.CompanionFormula M A)
    (create : ∀ {V : Set ZFSet.{u}} [TransitiveModel V], M.carrier ⊆ V →
      aleph1In V = aleph1In M.carrier → CHIn V → ∀ S ∈ V,
        ∃ R ∈ V, IsCentredOrder V (aleph1In V) R ∧ A V R S) :
    ∃ B : Book M, PersistentBook B T A := by
  obtain ⟨B, late, each⟩ := Book.exists_companions_of_formula M hg
    (PersistentTask.formula (T := T) h) fun {V _} hv he hCH S hs _ ↦ by
      by_cases ht : PersistentOrder V T.P T.le S
      · obtain ⟨R, hr, hro, hf⟩ := ht.1.exists_freeTail hs hCH
        exact ⟨R, hr, hro, fun _ ↦ hf, fun hn ↦ (hn ht).elim⟩
      obtain ⟨R, hr, hc, ha⟩ := create hv he hCH S hs
      exact ⟨R, hr, hc.subset, fun h ↦ (ht h).elim, fun _ ↦ ⟨hc, ha⟩⟩
  exact ⟨B, late, each⟩

theorem stages (h : PersistentBook B T A) : TreeStages B := by
  intro α hα K hK
  obtain ⟨S, hs, ht⟩ := h.each α hα K hK
  rw [← B.aleph1_stage (B.index_lt hα) hK]
  by_cases hp : PersistentOrder (M.extend _ hK).carrier T.P T.le S
  exacts [.inr ⟨S, hs, hp.1, ht.1 hp⟩, .inl (ht.2 hp).1]

theorem late_default (h : PersistentBook B T A) {S : ZFSet.{u}} (hs : S ∈ M.carrier)
    (hso : S ⊆ ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier))
    (hno : ∀ x y, x ∈ y → ZFSet.pair x y ∉ S) (γ) (hγ : γ ∈ aleph2In M.carrier) :
    ∃ α, ∃ hα : α ∈ aleph2In M.carrier, γ ∈ α ∧ ∀ K,
      ∀ hK : IsGeneric (B.poset (B.index_lt hα)) K, A (M.extend _ hK).carrier (B.rel hα K) S := by
  obtain ⟨F, hf, he⟩ := exists_constant_name (M := M) hs hso
  obtain ⟨α, hα, hγα, h⟩ := h.late F hf γ hγ
  refine ⟨α, hα, hγα, fun K hK ↦ ?_⟩
  have ht := h K hK
  rw [he B _ _ K hK] at ht
  refine (ht.2 fun hp ↦ ?_).2
  obtain ⟨δ, hδ, hd⟩ := hp.1.2 _ (omega_subset_aleph1In ZFSet.omega_zero)
  obtain ⟨y, hy, hδy, -⟩ := exists_mem_aleph1In_above hδ hδ
  obtain ⟨x, -, -, hxy⟩ := hd _ hy hδy
  exact hno x y (hp.1.1.mem hxy).2.2 hxy

assert_standard_axioms exists_book

end PersistentBook

end TopologyByExample.Forcing.PnRows
