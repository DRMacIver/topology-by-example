/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Definable
public import TopologyByExample.Forcing.Internal.Choose
public import TopologyByExample.Forcing.FormulaMeta.ElemTactic

/-!
# Choosing names throughout a ground-model family

The maximum principle produces a single witness in all extensions.
Its indexed form `P.witnesses` chooses an entire table of witnesses in
the ground model. Parameters can be fixed names, the canonical name of
the index, or earlier tables. A proof for a single generic and index
suffices, with no explicit forcing relation in the application.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.ForcingPoset

open TransitiveModel


open TreePoset

variable {V : Set ZFSet.{u}} [TransitiveModel V] {P : ForcingPoset V} {I i T : ZFSet.{u}}

/-- A definable family of names over a ground index set. -/
structure IndexedName (P : ForcingPoset V) {I : ZFSet.{u}} (_hi : I ∈ V) where
  /-- The code at an index. -/
  code : ZFSet.{u} → ZFSet.{u}
  /-- The code is definable and belongs to the model. -/
  term : DefTerm V fun ρ ↦ code (ρ 0)
  /-- The code is a name on the specified domain. -/
  valid : ∀ i ∈ I, IsName P.P (code i)

namespace IndexedName

variable {hi : I ∈ V}

/-- View one member of the family as an ordinary name. -/
def entry (σ : P.IndexedName hi) (h : i ∈ I) : P.Name :=
  ⟨σ.code i, σ.term.mem (fun _ ↦ i) (fun _ ↦ trans hi h), σ.valid i h⟩

/-- A fixed name at every index. -/
def const (σ : P.Name) : P.IndexedName hi :=
  ⟨fun _ ↦ σ.code, .const σ.mem, fun _ _ ↦ σ.isName⟩

/-- The canonical name of the varying index. -/
def index (P : ForcingPoset V) (hi : I ∈ V) : P.IndexedName hi :=
  ⟨check P.one, FormulaMeta.defTerm_check P.one_mem (.var 0),
    fun i _ ↦ isName_check P.one_mem_P i⟩

/-- A ground table of names. -/
def table (hi : I ∈ V) (ht : T ∈ V) (hn : ∀ i ∈ I, IsName P.P (apply T i)) :
    P.IndexedName hi :=
  ⟨apply T, FormulaMeta.defTerm_apply (.const ht) (.var 0), hn⟩

/-- Positional parameters, padding unused indices with the name of the empty set. -/
def env (hi : I ∈ V) (l : List (P.IndexedName hi)) : ℕ → P.IndexedName hi :=
  fun n ↦ l.getD n (.const (P.checkName (empty_mem V)))

end IndexedName

variable {M : CTM.{u}} (P : ForcingPoset M.carrier) {hi : I ∈ M.carrier}

/-- Simultaneous maximum principle. Select a ground table of names, each
witnessing the required property in every generic extension. -/
theorem witnesses (ρ : ℕ → P.IndexedName hi)
    (R : ∀ (V : Set ZFSet.{u}) [TransitiveModel V], ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop)
    (hr : Uniform fun V _ e ↦ R V (e 0) (fun i ↦ e (i + 1)))
    (h : ∀ i, ∀ h : i ∈ I, ∀ G, ∀ hg : IsGeneric P G, ∃ x ∈ (M.extend P hg).carrier,
      R (M.extend P hg).carrier x (fun n ↦ ((ρ n).entry h).eval hg)) :
    ∃ T ∈ M.carrier, (∀ i ∈ I, IsName P.P (apply T i)) ∧
      ∀ i, ∀ h : i ∈ I, ∀ G, ∀ hg : IsGeneric P G, R (M.extend P hg).carrier
        (val G (apply T i)) (fun n ↦ ((ρ n).entry h).eval hg) := by
  let S (i y : ZFSet.{u}) := IsName P.P y ∧
    hr.Forced M.carrier P.P P.le P.one (envCons y fun n ↦ (ρ n).code i)
  have hd : Definable2 M.carrier S := by
    have hn : Definable2 M.carrier IsName := DefinablePred.isName 0 1
    exact (hn.app (.const P.P_mem) (.var 1)).and
      (hr.forced_def (.const P.P_mem) (.const P.le_mem) (.const P.one_mem)
        (.cons (.var 1) (fun n ↦ (ρ n).term)))
  have key (i) (h : i ∈ I) (τ : P.Name) :
      S i τ.code ↔ ∀ G, ∀ hg : IsGeneric P G,
        R (M.extend P hg).carrier (τ.eval hg) (fun n ↦ ((ρ n).entry h).eval hg) := by
    have hm : ∀ k, envCons τ.code (fun n ↦ (ρ n).code i) k ∈ M.carrier := by
      rintro (_ | n)
      · exact τ.mem
      exact ((ρ n).entry h).mem
    have hn : ∀ k, IsName P.P (envCons τ.code (fun n ↦ (ρ n).code i) k) := by
      rintro (_ | n)
      · exact τ.isName
      exact (ρ n).valid i h
    exact (and_iff_right τ.isName).trans (hr.forced_top_iff hm hn)
  obtain ⟨T, ht, _, _, _, he⟩ := exists_selector_in_model hi hd fun i h' ↦ by
    obtain ⟨τ, hτ⟩ := P.witness (fun n ↦ (ρ n).entry h') R hr (h i h')
    exact ⟨τ.code, τ.mem, (key i h' τ).mpr hτ⟩
  refine ⟨T, ht, fun i h ↦ (he i h).1, fun i h ↦ ?_⟩
  exact (key i h ⟨_, apply_mem ht (trans hi h), (he i h).1⟩).mp (he i h)

end TopologyByExample.Forcing.ForcingPoset
