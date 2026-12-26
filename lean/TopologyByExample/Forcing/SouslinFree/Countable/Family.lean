/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SouslinFree.Countable.Preserved
import all TopologyByExample.Forcing.SouslinFree.Countable.Preserved

/-!
# Families preserved by countable support iterations with row preserving iterands

Let e be a relation on ω in the ground model with nonempty rows. A family F of sets of natural
numbers catches the rows of e if for each sequence of sets, each meeting all rows of e, some
member of F meets every set of the sequence. For suitable relations this says that a set of
reals is not meagre, or that a family of functions is unbounded. We show that such a family
from an intermediate model of a countable support iteration of proper row preserving posets
keeps the property in the final model. Nothing is assumed about cardinal arithmetic.

The argument adapts the proof for the hitting sets of the Laver model written by Codex
(OpenAI's AI model) under the direction of David R. MacIver.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.RowHitting

open TransitiveModel PPointLimit
open LaverHitting (Parameters exists_parameters name_later)
open LaverHitting.Successor (stage)

/-- Each set in the sequence D meets every row of e. -/
def Sequence (w e D : ZFSet.{u}) : Prop :=
  ∀ n ∈ w, ∀ m ∈ w, ∃ i ∈ w, ZFSet.pair m i ∈ e ∧ ZFSet.pair n i ∈ D

/-- For each sequence in V of sets meeting all rows of e, some member of F meets every set of
the sequence. -/
def CatchesRows (V : Set ZFSet.{u}) (w e F : ZFSet.{u}) : Prop :=
  ∀ D ∈ V, Sequence w e D → ∃ B ∈ F, MeetsAll w D B

/-- The rows of e are nonempty. -/
def NonemptyRows (e : ZFSet.{u}) : Prop :=
  e ⊆ ZFSet.prod ZFSet.omega ZFSet.omega ∧ ∀ m ∈ ZFSet.omega, ∃ i ∈ ZFSet.omega,
    ZFSet.pair m i ∈ e

/-- One member of the family meets all suitable sets in a given countable set. -/
theorem CatchesRows.countable {V : Set ZFSet.{u}} [TransitiveModel V] {e F N : ZFSet.{u}}
    (h : CatchesRows V ZFSet.omega e F) (he : e ∈ V) (hne : NonemptyRows e) (hn : N ∈ V)
    (hc : IsCountableIn V N) : ∃ B ∈ F, ∀ W ∈ N, MeetsSet e W → ∃ i ∈ W, i ∈ B :=
  IndexedRows.CatchesRows.countable h omega_mem he hne hn hc

section Truth

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {G : Set ZFSet.{u}}

variable {e a b c : ZFSet.{u}}

private theorem localize (hG : IsGeneric P G) (he : e ∈ M.carrier)
    (ha : a ∈ M.carrier) (hna : IsName P.P a) (hb : b ∈ M.carrier) (hnb : IsName P.P b)
    (hc : c ∈ M.carrier) (hnc : IsName P.P c)
    {R : Set ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}
    (hr : PureFormula fun V ρ ↦ R V (ρ 3) (ρ 4) (ρ 0) (ρ 1) (ρ 2))
    (h : R (M.extend P hG).carrier ZFSet.omega e (val G a) (val G b) (val G c)) :
    ∃ p ∈ G, ∀ K, ∀ hK : IsGeneric P K, p ∈ K →
      R (M.extend P hK).carrier ZFSet.omega e (val K a) (val K b) (val K c) :=
  IndexedRows.localize (J := e) (R := fun V w e _ a b c ↦ R V w e a b c) hG he ha hna ha hna hb hnb
    hc hnc (hr.reindex (fun | 3 => 4 | 4 => 5 | n => n)) h

/-- The table on P with the same rows as e for every generic filter. -/
def constTable (e : ZFSet.{u}) : ZFSet.{u} := ZFSet.prod {∅} e

theorem pair_constTable {m i p : ZFSet.{u}} :
    ZFSet.pair p (ZFSet.pair m i) ∈ constTable e ↔ p = ∅ ∧ ZFSet.pair m i ∈ e := by
  rw [constTable, ZFSet.pair_mem_prod, ZFSet.mem_singleton]

theorem evaluates_constTable (hne : NonemptyRows e) (h : (∅ : ZFSet.{u}) ∈ G) {e' : ZFSet.{u}}
    (hev : Evaluates G (constTable e) e') : e' = e := by
  have key (x : ZFSet.{u}) (hx : x ∈ ZFSet.prod ZFSet.omega ZFSet.omega) : x ∈ e' ↔ x ∈ e := by
    obtain ⟨m, hm, i, hi, rfl⟩ := ZFSet.mem_prod.mp hx
    rw [hev.2 m hm i hi]
    exact ⟨fun ⟨c, _, hc⟩ ↦ (pair_constTable.mp hc).2,
      fun h' ↦ ⟨_, h, pair_constTable.mpr ⟨rfl, h'⟩⟩⟩
  exact ZFSet.ext fun x ↦ ⟨fun hx ↦ (key x (hev.1 hx)).mp hx, fun hx ↦ (key x (hne.1 hx)).mpr hx⟩

theorem meetsRows_constTable (h : (∅ : ZFSet.{u}) ∈ G) {W : ZFSet.{u}} :
    IndexedRows.MeetsRows ZFSet.omega G (constTable e) W ↔ MeetsSet e W := by
  refine and_congr Iff.rfl (forall₂_congr fun m _ ↦ exists_congr fun i ↦ and_congr Iff.rfl ?_)
  exact ⟨fun ⟨c, _, hc⟩ ↦ (pair_constTable.mp hc).2,
    fun h' ↦ ⟨_, h, pair_constTable.mpr ⟨rfl, h'⟩⟩⟩

end Truth

variable {M : CTM.{u}} {κ α β F e : ZFSet.{u}} {S : CSIterSpec M κ}

/-- The constant table of a relation with nonempty rows is a table of rows at each stage. -/
theorem rows_constTable (S : CSIterSpec M κ) (hβ : β ∈ insert κ κ) (hne : NonemptyRows e)
    {N : ZFSet.{u}} (hω : ZFSet.omega ∈ N) (he : constTable e ∈ N) :
    IndexedRows.Rows ZFSet.omega S hβ N (constTable e) := by
  let P := csIterPoset M S hβ
  refine ⟨hω, he, fun c m i hc ↦ (pair_constTable.mp hc).1 ▸ P.one_mem_P, fun R hR m hm ↦ ?_⟩
  obtain ⟨i, hi, hie⟩ := hne.2 m hm
  exact ⟨i, hi, R, .refl hR, _, P.one_mem_P, P.le_one R hR, pair_constTable.mpr ⟨rfl, hie⟩⟩

/-- A countable support iteration of proper posets which preserve the rows of e keeps every
family in an intermediate model which catches the rows of e. -/
theorem CatchesRows.preserved (hproper : CSIterAllProper M S) (hlim : ∀ γ ∈ κ, insert γ γ ∈ κ)
    (he : e ∈ M.carrier) (hne : NonemptyRows e)
    (hrow : ∀ γ (hγ : γ ∈ κ) K (hK : IsGeneric (stage S hγ) K),
      RowPreservingFor (M.extend _ hK).carrier ((csIterStageQ M S hγ).eval hK) e)
    (hb : β ∈ insert κ κ) (hα : α ∈ insert κ κ) (hba : β ⊆ α)
    {G : Set ZFSet.{u}} (hG : IsGeneric (csIterPoset M S hα) G)
    (hf : F ∈ (M.extend _ (csIter_generic_restrict S hb hα hba hG)).carrier)
    (hh : CatchesRows (M.extend _ (csIter_generic_restrict S hb hα hba hG)).carrier
      ZFSet.omega e F) :
    CatchesRows (M.extend _ hG).carrier ZFSet.omega e F := by
  have hv : val G (check (csIterPoset M S hb).one e) = e := val_check hG.one_mem e
  exact IndexedRows.CatchesRows.preserved_of_rows hproper hlim hb hα hba omega_mem hG
    (check_mem (csIterPoset M S hb).one_mem he) (isName_check (csIterPoset M S hb).one_mem_P e)
    (fun γ hγ K hK e' hev ↦ by
      rw [IndexedRows.eq_of_evaluates_nameTable_check (P := csIterPoset M S hb) omega_mem he hne
        hK.one_mem hev]
      exact rowPreservingFor_iff.mp (hrow γ hγ K hK)) hv hne hf hh

end TopologyByExample.Forcing.RowHitting
