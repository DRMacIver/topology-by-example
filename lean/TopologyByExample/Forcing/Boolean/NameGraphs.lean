/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Factorization.Relation
public import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Names defined uniformly over a family of forcing orders

For a fixed top element, both the name for the generic and the name
reading a relation are definable in the set of conditions. Their graphs
use membership tests only, so the condition set can itself be a variable
in a definable recursion.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.ForcingPoset

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] {P : ForcingPoset V}
  {o n T R : ZFSet.{u}}

/-- A membership description of the name for the generic filter. -/
def GenericGraph (V : Set ZFSet.{u}) (o A n : ZFSet.{u}) : Prop :=
  ∀ z ∈ V, z ∈ n ↔ ∃ p ∈ A, ∃ u ∈ V, u = check o p ∧ z = ZFSet.pair u p

/-- A membership description of the name reading a relation on conditions and labels. -/
def RelationGraph (V : Set ZFSet.{u}) (o T A R n : ZFSet.{u}) : Prop :=
  ∀ z ∈ V, z ∈ n ↔ ∃ p ∈ A, ∃ x ∈ T, ∃ u ∈ V,
    u = check o x ∧ z = ZFSet.pair u p ∧ ZFSet.pair p x ∈ R

theorem genericGraph_def (ho : o ∈ V) : Definable2 V (GenericGraph V o) := by
  unfold GenericGraph
  zfdef [definable2_check ho]

theorem relationGraph_def (ho : o ∈ V) (ht : T ∈ V) :
    Definable3 V (RelationGraph V o T) := by
  unfold RelationGraph
  zfdef [definable2_check ho]

private theorem eq_iff {m : ZFSet.{u}} (hn : n ∈ V) (hm : m ∈ V) :
    n = m ↔ ∀ z ∈ V, z ∈ n ↔ z ∈ m :=
  ⟨fun e _ _ ↦ e ▸ Iff.rfl, fun h ↦ ZFSet.ext fun z ↦
    ⟨fun hz ↦ (h z (trans hn hz)).mp hz, fun hz ↦ (h z (trans hm hz)).mpr hz⟩⟩

theorem genericGraph_iff (hn : n ∈ V) :
    GenericGraph V P.one P.P n ↔ n = gDot P.P P.one := by
  rw [eq_iff hn (gDot_mem P)]
  refine forall₂_congr fun z _ ↦ iff_congr Iff.rfl ?_
  rw [mem_gDot]
  exact ⟨fun ⟨p, hp, _, _, e, h⟩ ↦ ⟨p, hp, e ▸ h⟩,
    fun ⟨p, hp, e⟩ ↦ ⟨p, hp, _, check_mem P.one_mem (trans P.P_mem hp), rfl, e⟩⟩

theorem relationGraph_iff (ht : T ∈ V) (hr : R ∈ V) (hn : n ∈ V) :
    RelationGraph V P.one T P.P R n ↔ n = P.relationName T R := by
  rw [eq_iff hn (P.relationName_mem ht hr)]
  refine forall₂_congr fun z _ ↦ iff_congr Iff.rfl ?_
  constructor
  · rintro ⟨p, hp, x, hx, _, -, rfl, rfl, h⟩
    exact ZFSet.mem_pairSep.mpr ⟨_, mem_dom_check_iff.mpr ⟨x, hx, rfl⟩,
      p, hp, rfl, x, hx, rfl, h⟩
  intro hz
  obtain ⟨_, -, p, hp, he, x, hx, rfl, h⟩ := ZFSet.mem_pairSep.mp hz
  exact ⟨p, hp, x, hx, _, check_mem P.one_mem (trans ht hx), rfl, he, h⟩

end TopologyByExample.Forcing.ForcingPoset
