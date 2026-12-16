/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.General.Bundle13
public import TopologyByExample.Theorems.LocalHomotopy
import all TopologyByExample.Theorems.LocalHomotopy

/-!
# Pointed contractions of hereditarily connected spaces

In a total specialization preorder the larger of two points is already
in every open set containing either point. Using that point at all
intermediate times yields a contraction fixing the chosen basepoint.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology
open scoped unitInterval
open TopologyByExample.LocalHomotopy

namespace TopologyByExample.ForbiddenTriples

universe u

variable {X : Type*} [TopologicalSpace X]

private theorem pointed (a : X) (h : ∀ x : X, x ⤳ a ∨ a ⤳ x) :
    Nonempty ((ContinuousMap.const X a).HomotopyRel (ContinuousMap.id X) {a}) := by
  classical
  let F (z : I × X) := if z.1 = 0 then a else
    if z.1 = 1 then z.2 else if z.2 ⤳ a then z.2 else a
  have hc : Continuous F := by
    rw [continuous_def]
    intro U hU
    by_cases ha : a ∈ U
    · have he : F ⁻¹' U = (Prod.fst ⁻¹' {1})ᶜ ∪ Prod.snd ⁻¹' U := by
        ext ⟨t, x⟩
        by_cases ht : t = 1
        · simp [F, ht]
        by_cases hx : x ⤳ a
        · by_cases h0 : t = 0
          · simp [F, h0, ha]
          · simp [F, h0, ht, hx, hx.mem_open hU ha]
        · simp [F, ht, hx, ha]
      rw [he]
      exact (isClosed_singleton.preimage continuous_fst).isOpen_compl.union
        (hU.preimage continuous_snd)
    · have he : F ⁻¹' U = (Prod.fst ⁻¹' {0})ᶜ ∩ Prod.snd ⁻¹' U := by
        ext ⟨t, x⟩
        by_cases ht : t = 0
        · simp [F, ht, ha]
        by_cases hx : x ⤳ a
        · simp [F, ht, hx]
        have hn : x ∉ U := fun hu ↦ ha (((h x).resolve_left hx).mem_open hU hu)
        by_cases ht' : t = 1 <;> simp [F, ht, ht', hx, hn, ha]
      rw [he]
      exact (isClosed_singleton.preimage continuous_fst).isOpen_compl.inter
        (hU.preimage continuous_snd)
  exact ⟨{
    toFun := F
    continuous_toFun := hc
    map_zero_left := fun _ ↦ by simp [F]
    map_one_left := fun _ ↦ by simp [F]
    prop' := by rintro t _ rfl; simp [F] }⟩

private theorem contract_at (a : X) (h : ∀ x : X, x ⤳ a ∨ a ⤳ x) :
    ContractibleSpace X := by
  obtain ⟨H⟩ := pointed a h
  exact (contractible_iff_id_nullhomotopic X).mpr ⟨a, ⟨H.toHomotopy.symm⟩⟩

/-- Nonempty hereditarily connected spaces are contractible. -/
theorem a8_1 (X : Type u) [TopologicalSpace X] (h : HereditarilyConnectedSpace X)
    (he : ¬IsEmpty X) (hn : ¬ContractibleSpace X) : False := by
  obtain ⟨a⟩ := not_isEmpty_iff.mp he
  exact hn (contract_at a fun x ↦ HereditarilyConnectedSpace.specializes_or_specializes x a)

/-- Constant multiplication has a homotopy unit, using the pointed contraction. -/
theorem a8_2 (X : Type u) [TopologicalSpace X] (h : HereditarilyConnectedSpace X)
    (he : ¬IsEmpty X) (hn : ¬AdmitsHSpaceStructure X) : False := by
  obtain ⟨a⟩ := not_isEmpty_iff.mp he
  obtain ⟨H⟩ := pointed a fun x ↦ HereditarilyConnectedSpace.specializes_or_specializes x a
  exact hn (admitsHSpace_of_pointed_contraction a H)

/-- Every nonempty open set in a hereditarily connected space is contractible. -/
theorem a8_3 (X : Type u) [TopologicalSpace X] (h : HereditarilyConnectedSpace X)
    (hn : ¬LocalContractible X) : False := by
  apply hn
  intro x u hu
  obtain ⟨s, hs, ho, hx⟩ := mem_nhds_iff.mp hu
  refine ⟨s, ho.mem_nhds hx, ho, hs, contract_at (⟨x, hx⟩ : s) ?_⟩
  intro y
  rw [subtype_specializes_iff, subtype_specializes_iff]
  exact HereditarilyConnectedSpace.specializes_or_specializes y.val x

end TopologyByExample.ForbiddenTriples
