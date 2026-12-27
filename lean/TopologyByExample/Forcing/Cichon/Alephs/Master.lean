/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Alephs.BaseChange
public import TopologyByExample.Forcing.Cichon.Alephs.Transfer
public import TopologyByExample.Forcing.Cichon.Maximum.List
public import TopologyByExample.Forcing.Cichon.Reflection.Steps
public import TopologyByExample.Forcing.Cichon.SmallChange.Tables

/-!
# A single ccc forcing for all finite diagrams of finite alephs

Choose the countable ground and a master forcing before seeing any
diagram. The independent countably closed forcing is performed first.
It makes CH hold in the chosen ground, and it brings all the prepared
indices into their intended positions. Every permitted diagram is
then available in every generic extension by the master forcing.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.Cichon

universe u

open Reflection

instance : Countable Indices := by
  have hinj : Function.Injective Indices.label := by
    rintro ⟨_, _, _⟩ ⟨_, _, _⟩ h
    congr
  exact hinj.countable

/-- A master order over a ground with CH. Ground tables let us use both
the formulas and the tree-code definitions of the library. -/
structure Master {M : CTM.{u}} (P : ForcingPoset M.carrier) : Prop where
  /-- The ground satisfies CH. -/
  ch : CHIn M.carrier
  /-- Fixed codes for the first-order formulas are available. -/
  tables : HasTables M.carrier
  /-- Comparison with the conventional codes works in every extension. -/
  codes : HasCodeTables M.carrier
  /-- The ambient order is ccc in the ground. -/
  ccc : HasCCC M.carrier P
  /-- Only the last coordinate must be monotone between vertices. -/
  supports : ∀ (I : Type) [PartialOrder I] [Finite I] (r : I → Indices),
    Monotone (Indices.last ∘ r) → Supports P (Indices.values M.carrier ∘ r)

theorem Master.boolean {M : CTM.{u}} {P : ForcingPoset M.carrier} (h : Master P) :
    Master P.booleanPoset :=
  ⟨h.ch, h.tables, h.codes, P.boolean_hasCCC_iff.mpr h.ccc,
    fun I _ _ r hr => (h.supports I r hr).boolean⟩

open Filter

theorem eventually_master :
    ∀ᶠ s in hulls.{u}, ∃ P : ForcingPoset s.model.carrier, HasCCC s.model.carrier P ∧
      ∀ H, ∀ hh : IsGeneric (collapsePoset s.model.carrier) H, Master (P.over hh.base_subset) := by
  filter_upwards [countable_list Indices.target, Indices.eventually_comparison, eventually_tables,
    eventually_codeTables] with s hs hc ht hct
  obtain ⟨P, hp, hv⟩ := hs
  refine ⟨P, hp, fun H hh => ⟨collapsePoset_CH s.model hh, ht.mono hh.base_subset,
    hct.mono hh.base_subset, hh.over_ccc collapsePoset_isSigmaClosed hp, ?_⟩⟩
  intro I _ _ r hr
  obtain ⟨D, rfl, hd⟩ := hv I r (fun i j h => (r i).mono_target (hr h))
  refine ⟨D.over hh.base_subset, rfl, hd.over collapsePoset_isSigmaClosed hh ?_⟩
  exact fun i _ hg he hk => hc.transfer (hd.1.vertex i) hg hh hk (r := r i) he

/-- No hypothesis on the ambient continuum is required. -/
theorem master : ∃ (M : CTM.{u}) (P : ForcingPoset M.carrier), Master P := by
  obtain ⟨s, P, -, hs⟩ := eventually_master.{u}.exists
  obtain ⟨H, hh, -⟩ := exists_generic s.model (collapsePoset s.model.carrier)
    (collapsePoset s.model.carrier).one_mem_P
  exact ⟨_, _, hs H hh⟩

end TopologyByExample.Forcing.Cichon
