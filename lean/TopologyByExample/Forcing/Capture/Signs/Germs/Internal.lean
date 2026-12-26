/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Germs.Intervals
public import TopologyByExample.Forcing.Internal.LeastClosure

/-!
# Canonical tables for all projections in the ground model

The relation of facts is the least internal relation closed under the
three rules. It depends only on the given book of orders, alphabets
and one-step tables. In particular choices of the external realizations
of the tables have no effect on the resulting codes.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureIteration.Plan.LabelPlan

open TransitiveModel ForcingPoset CaptureEvents

variable {M : CTM.{u}} {wide : Bool} {C : Plan M.carrier wide}
  {o o' i j f δ Y E A B : ZFSet.{u}} {K : C.Iter f δ} (L : LabelPlan K o Y E)

/-- The least internal closed set is exactly the relation used for projection. -/
theorem least_iff : InductiveClosure.Least M.carrier L.bound L.Rule B ↔ B = L.facts :=
  L.closure.least_iff

/-- Changing the external realizations or the starting cut leaves the codes unchanged. -/
theorem facts_eq (R : LabelPlan K o' Y E) : L.facts = R.facts :=
  L.closure.unique R.closure

/-- Every representable graph belongs to one fixed internal powerset. -/
theorem graph_mem {I : C.Iter f i} (ha : Code I.augmented (apply Y i) A) :
    A ∈ powersetIn M.carrier L.domain :=
  (mem_powersetIn L.domain_mem).mpr ⟨ha.mem, fun _ h ↦ L.domain_sub I (ha.sub h)⟩

/-- A canonical table of all graph codes and their projected graphs. -/
def projectionTable (i j : ZFSet.{u}) :=
  ZFSet.pairSep (fun A B ↦ L.Valid j A ∧ L.IsLayer B L.facts i j A)
    (powersetIn M.carrier L.domain) (powersetIn M.carrier L.domain)

theorem table_eq (R : LabelPlan K o' Y E) : L.projectionTable i j = R.projectionTable i j := by
  unfold projectionTable
  rw [L.facts_eq R]
  rfl

theorem table_mem : ∀ i ∈ M.carrier, ∀ j ∈ M.carrier, L.projectionTable i j ∈ M.carrier := by
  have hb := L.closure.mem
  intro i hi j hj
  have hp := powersetIn_mem L.domain_mem
  exact pairSep_mem (by bookdef [L.def_valid, L.def_isLayer]) hp hp

/-- A common definition for the rows of the two-dimensional table. -/
theorem def_table : Definable3 M.carrier fun F i j ↦ F = L.projectionTable i j := by
  have hb := L.closure.mem
  have hp := powersetIn_mem L.domain_mem
  refine CaptureVertices.definable_op₂ _ L.table_mem ?_
  have h : Definable3 M.carrier fun z i j ↦ ∃ A ∈ powersetIn M.carrier L.domain,
      ∃ B ∈ powersetIn M.carrier L.domain, z = ZFSet.pair A B ∧ L.Valid j A ∧
        L.IsLayer B L.facts i j A := by bookdef [L.def_valid, L.def_isLayer]
  exact h.of_iff fun _ _ ↦ ZFSet.mem_pairSep.symm

/-- Any realization of an interval is represented by its canonical table. -/
theorem represents {I : C.Iter f i} {J : C.Iter f j} {ho : o ⊆ i} {h : i ⊆ j} {hj : j ⊆ δ}
    (P : L.Projection I J ho h hj) : P.map.Represents (L.projectionTable i j) := by
  constructor
  · intro a
    obtain ⟨A, ha⟩ := a.exists_realizes (L.alphabet J)
    have hb := P.realizes a A ha
    exact ⟨A, _, Filling.pair_mem_pairSep.mpr
      ⟨L.graph_mem ha.code, L.graph_mem hb.code, (L.valid_iff J ha.code.mem).mpr ⟨a, ha⟩, rfl⟩,
      ha, hb⟩
  intro A B hab
  obtain ⟨ha, -, hv, e⟩ := Filling.pair_mem_pairSep.mp hab
  obtain ⟨a, ha⟩ := (L.valid_iff J ((mem_powersetIn L.domain_mem).mp ha).1).mp hv
  unfold IsLayer at e
  exact ⟨a, ha, e.symm ▸ P.realizes a A ha⟩

/-- Collect the entire array, including every pair of proper cuts, as a single
parameter for use in elementary submodels. -/
theorem exists_array :
    ∃ W ∈ M.carrier, ∀ i ∈ insert δ δ, ∀ j ∈ insert δ δ,
      apply W (ZFSet.pair i j) = L.projectionTable i j := by
  have hd := insert_mem K.mem K.mem
  have hp := powersetIn_mem L.domain_mem
  let R (z T : ZFSet.{u}) := ∃ i ∈ insert δ δ, ∃ j ∈ insert δ δ,
    z = ZFSet.pair i j ∧ T = L.projectionTable i j
  have hr : Definable2 M.carrier R := by unfold R; zfdef [L.def_table, L.table_mem]
  obtain ⟨W, hw, -, he⟩ := exists_selector_of_definable (prod_mem hd hd)
    (powersetIn_mem (prod_mem hp hp)) hr fun z hz ↦ by
      obtain ⟨i, hi, j, hj, rfl⟩ := ZFSet.mem_prod.mp hz
      exact ⟨_, (mem_powersetIn (prod_mem hp hp)).mpr
        ⟨L.table_mem _ (trans hd hi) _ (trans hd hj), Filling.pairSep_subset⟩,
        i, hi, j, hj, rfl, rfl⟩
  refine ⟨W, hw, fun i hi j hj ↦ ?_⟩
  obtain ⟨_, -, _, -, e, h⟩ := he _ (ZFSet.pair_mem_prod.mpr ⟨hi, hj⟩)
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp e
  exact h

/-- One internal family of tables represents the whole system of projections. -/
theorem exists_representing_array :
    ∃ W ∈ M.carrier, ∀ i j, ∀ I : C.Iter f i, ∀ J : C.Iter f j,
      ∀ ho : o ⊆ i, ∀ h : i ⊆ j, ∀ hj : j ⊆ δ,
        (L.projection I J ho h hj).map.Represents (apply W (ZFSet.pair i j)) := by
  obtain ⟨W, hw, he⟩ := L.exists_array
  refine ⟨W, hw, fun i j I J ho h hj ↦ ?_⟩
  rw [he _ (ZFSet.mem_insert_iff.mpr
    (I.ord.eq_or_mem_of_subset K.ord (fun _ e ↦ hj (h e)))) _
    (ZFSet.mem_insert_iff.mpr (J.ord.eq_or_mem_of_subset K.ord hj))]
  exact L.represents _

end TopologyByExample.Forcing.CaptureIteration.Plan.LabelPlan
