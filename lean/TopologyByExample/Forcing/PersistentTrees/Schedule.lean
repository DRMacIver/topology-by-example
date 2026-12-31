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

At each stage consider a relation on the first uncountable ordinal. Give
it a free set if it has arbitrarily high increasing pairs and its bounded
sets stay countable after the fixed forcing. We can restrict this rule
to Aronszajn orders to preserve covered nodes. Otherwise use a prescribed
σ-centred forcing, scheduled by proposals with no increasing pairs.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.PnRows

open TransitiveModel TreePoset

/-- The scope of a free set iteration. -/
inductive FreeScope
  /-- Treat only Aronszajn orders. -/
  | trees
  /-- Treat all increasing relations with countable bounded sets. -/
  | relations

variable {mode : FreeScope}
variable {M : CTM.{u}} {B : Book M} {T : ForcingPoset M.carrier}
  {A : ∀ (V : Set ZFSet.{u}) [TransitiveModel V], ZFSet.{u} → ZFSet.{u} → Prop}

/-- Relations to be given uncountable free sets. -/
@[expose] def PersistentOrder (mode : FreeScope) (V : Set ZFSet.{u}) [TransitiveModel V]
    (X L S : ZFSet.{u}) : Prop :=
  HighPairs (aleph1In V) S ∧ KeepsBoundsCountable V (aleph1In V) X L S ∧
    (mode = .trees → IsAronszajnOrder V (aleph1In V) S)

theorem uniform_persistentOrder (mode : FreeScope) :
    Uniform.{u} fun V _ ρ ↦ PersistentOrder mode V (ρ 0) (ρ 1) (ρ 2) := by
  unfold PersistentOrder HighPairs
  cases mode
  · simp only [forall_const]
    uform_auto [uniform_aronszajn, uniform_keepsBoundsCountable]
  simp only [reduceCtorEq, IsEmpty.forall_iff, and_true]
  uform_auto [uniform_keepsBoundsCountable]

/-- A step at proposal `S` which uses the rule `A` when no antichain is needed. -/
@[expose] def PersistentTask (mode : FreeScope) (T : ForcingPoset M.carrier)
    (A : ∀ (V : Set ZFSet.{u}) [TransitiveModel V], ZFSet.{u} → ZFSet.{u} → Prop)
    (V : Set ZFSet.{u}) [TransitiveModel V] (R S : ZFSet.{u}) : Prop :=
  (PersistentOrder mode V T.P T.le S → FreeTail V R S) ∧
  (¬ PersistentOrder mode V T.P T.le S → IsCentredOrder V (aleph1In V) R ∧ A V R S)

theorem PersistentTask.formula (mode : FreeScope) (h : Book.CompanionFormula M A) :
    Book.CompanionFormula M (PersistentTask mode T A) := by
  obtain ⟨c, hc, Φ, hΦ, he⟩ := h
  let F (V : Set ZFSet.{u}) [TransitiveModel V] (R S O p : ZFSet.{u}) :=
    ∃ X ∈ V, ∃ L ∈ V, ∃ d ∈ V, p = ZFSet.pair X (ZFSet.pair L d) ∧
      (PersistentOrder mode V X L S → FreeTail V R S) ∧
      (¬ PersistentOrder mode V X L S → IsCentredOrder V (aleph1In V) R ∧ Φ V R S O d)
  refine ⟨_, pair_mem T.P_mem (pair_mem T.le_mem hc), F, ?_, fun V _ hv R S ↦ ?_⟩
  · unfold F
    have hu := uniform_persistentOrder.{u} mode
    uform_auto [hu, uniform_freeTail, uniform_centredOrder, hΦ]
  unfold F PersistentTask
  rw [← he V hv R S]
  constructor
  · rintro ⟨X, -, L, -, d, -, e, h⟩
    obtain ⟨rfl, e'⟩ := ZFSet.pair_inj.mp e
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp e'
    exact h
  exact fun h ↦ ⟨_, hv T.P_mem, _, hv T.le_mem, _, hv hc, rfl, h⟩

/-- The step rule holds at every stage, with each name listed cofinally often. -/
structure PersistentBook (mode : FreeScope) (B : Book M) (T : ForcingPoset M.carrier)
    (A : ∀ (V : Set ZFSet.{u}) [TransitiveModel V], ZFSet.{u} → ZFSet.{u} → Prop) : Prop where
  late : B.SchedulesCompanions (PersistentTask mode T A)
  each : ∀ α, ∀ hα : α ∈ aleph2In M.carrier, ∀ K, ∀ hK : IsGeneric (B.poset (B.index_lt hα)) K,
    ∃ S ∈ (M.extend _ hK).carrier, PersistentTask mode T A (M.extend _ hK).carrier (B.rel hα K) S

namespace PersistentBook

/-- Construct the book from a choice of default order. -/
theorem exists_book (mode : FreeScope) (T : ForcingPoset M.carrier) (hg : GCHIn M.carrier)
    (h : Book.CompanionFormula M A)
    (create : ∀ {V : Set ZFSet.{u}} [TransitiveModel V], M.carrier ⊆ V →
      aleph1In V = aleph1In M.carrier → CHIn V → ∀ S ∈ V,
        ∃ R ∈ V, IsCentredOrder V (aleph1In V) R ∧ A V R S) :
    ∃ B : Book M, PersistentBook mode B T A := by
  obtain ⟨B, late, each⟩ := Book.exists_companions_of_formula M hg
    (PersistentTask.formula (T := T) mode h) fun {V _} hv he hCH S hs _ ↦ by
      by_cases ht : PersistentOrder mode V T.P T.le S
      · obtain ⟨R, hr, hro, hf⟩ := ht.1.exists_freeTail
          (ht.2.1.ground T.one_mem_P (hv T.one_mem)) hs hCH
        exact ⟨R, hr, hro, fun _ ↦ hf, fun hn ↦ (hn ht).elim⟩
      obtain ⟨R, hr, hc, ha⟩ := create hv he hCH S hs
      exact ⟨R, hr, hc.subset, fun h ↦ (ht h).elim, fun _ ↦ ⟨hc, ha⟩⟩
  exact ⟨B, late, each⟩

theorem good (h : PersistentBook mode B T A) (α) (hα : α ∈ aleph2In M.carrier) : B.Good α := by
  refine (B.good_iff hα).mpr fun K hK ↦ ?_
  obtain ⟨S, _, ht⟩ := h.each α hα K hK
  have hs := B.listed_subset (B.index_lt hα) (apply B.f α) K
  rw [← B.aleph1_stage (B.index_lt hα) hK] at hs ⊢
  by_cases hp : PersistentOrder mode (M.extend _ hK).carrier T.P T.le S
  exacts [(ht.1 hp).ccc hs, (ht.2 hp).1.isCccOrder]

theorem late_default (h : PersistentBook mode B T A) {S : ZFSet.{u}} (hs : S ∈ M.carrier)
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
  obtain ⟨x, _, y, _, _, hxy⟩ := hp.1.2 _ (omega_subset_aleph1In ZFSet.omega_zero)
  exact hno x y (hp.1.lt hxy) hxy

assert_standard_axioms exists_book

end PersistentBook

end TopologyByExample.Forcing.PnRows
