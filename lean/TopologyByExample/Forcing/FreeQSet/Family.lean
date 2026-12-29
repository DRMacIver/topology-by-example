/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FreeQSet.Basic
public import TopologyByExample.Forcing.Boolean.Elementary.Model

/-!
# The designated family in a nonempty prefix

The decision table is supported on the first coordinate. Thus reading with the
whole generic filter gives the same sequence as reading with its first restriction.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.FreeQSet

open TransitiveModel Elementary

/-- An injective family of reals read by the designated table. -/
@[expose] def FamilyIn (T g W U : ZFSet.{u}) (V : Set ZFSet.{u}) [TransitiveModel V] : Prop :=
  U ∈ V ∧ IsInjection W (cantorRealsIn V) U ∧ ∀ ξ ∈ W, Reads T g ξ (apply U ξ)

variable {M : CTM.{u}} {B : Book M} {α R T : ZFSet.{u}} {G : Set ZFSet.{u}}

/-- The family is available in every extension containing the first step. -/
theorem Start.exists_family {T' : ZFSet.{u}} (ht : Start M R T) (hS : Stages B R T')
    (hα : B.Index α) (hpos : ∅ ∈ α) (hG : IsGeneric (B.poset hα) G) :
    ∃ U, FamilyIn T (genericSet (B.poset hα) G) (aleph1In M.carrier) U (M.extend _ hG).carrier := by
  have h₀ : (∅ : ZFSet.{u}) ∈ aleph2In M.carrier := B.index_subset hα hpos
  have h₁ := B.index_succ h₀
  have hsub : (insert ∅ ∅ : ZFSet.{u}) ⊆ α := by
    intro p hp
    obtain rfl := (ZFSet.mem_insert_iff.mp hp).resolve_right (ZFSet.notMem_empty _)
    exact hpos
  have hF := Book.res_generic hα h₁ hsub hG
  obtain ⟨U, hu, hi, hr⟩ := ht.rows B (hS.good _ h₀) hS.first h₁ _ hF
  have hf := Book.extend_mono hα h₁ hsub hG hF
  refine ⟨U, hf hu, isInjection_of_subset hi ?_, fun ξ hξ n hn b hb ↦ ?_⟩
  · intro x hx
    obtain ⟨hx, h⟩ := mem_cantorRealsIn.mp hx
    exact mem_cantorRealsIn.mpr ⟨hf hx, h⟩
  rw [hr ξ hξ n hn b hb]
  refine exists_congr fun p ↦ ?_
  rw [mem_genericSet hF.subset, mem_genericSet hG.subset]
  exact ⟨fun ⟨hp, h⟩ ↦ ⟨hp.1, h⟩, fun ⟨hp, h⟩ ↦ ⟨⟨hp, ht.domain _ _ h⟩, h⟩⟩

/-- Two filters through a given condition can agree on a prescribed countable
elementary submodel, while the high rows of the first are absent from the second. -/
@[expose] def PairsForRows (P : ForcingPoset M.carrier) (T : ZFSet.{u}) : Prop :=
  ∀ l : List ZFSet.{u}, (∀ x ∈ l, x ∈ M.carrier) →
    ∃ θ K, CountableElemModel M.carrier θ K ∧ (∀ x ∈ l, x ∈ K) ∧
    ∀ p ∈ P.P, ∃ G H, ∃ hg : IsGeneric P G, ∃ hh : IsGeneric P H,
      p ∈ G ∧ p ∈ H ∧ (∀ q ∈ K, q ∈ G ↔ q ∈ H) ∧
      ∀ U, FamilyIn T (genericSet P G) (aleph1In M.carrier) U (M.extend _ hg).carrier →
        ∀ ξ ∈ aleph1In M.carrier, ξ ∉ K → apply U ξ ∉ (M.extend _ hh).carrier

end TopologyByExample.Forcing.FreeQSet
