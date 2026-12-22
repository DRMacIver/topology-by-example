/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianConstructions
public import Mathlib.Topology.Order.UpperLowerSetTopology
import TopologyByExample.Theorems.ArtinianDeformation
import Mathlib.Tactic.TypeStar

/-!
# Finite retracts of well-partial-orders

Apply the relative finite homotopy theorem to the topology of lower sets.
This gives the well-founded case of the finite-retract question for posets
without infinite antichains discussed by Kukieła and Schröder (2012, p. 61).
Reversing the order also gives the case of the ascending chain condition.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.ArtinianSpace

variable {P : Type*} [PartialOrder P]

/-- The topology of lower sets is Artinian exactly on well-partial-orders. -/
theorem lowerSet_iff [TopologicalSpace P] [Topology.IsLowerSet P] :
    ArtinianSpace P ↔ WellQuasiOrderedLE P := by
  have he : @Specializes P _ = (· ≤ ·) :=
    funext fun _ ↦ funext fun _ ↦ propext Topology.IsLowerSet.specializes_iff_le
  rw [iff_wellQuasiOrdered, he]
  exact ⟨fun h ↦ ⟨h⟩, fun _ ↦ wellQuasiOrdered_le⟩

/-- Every finite subset of a well-founded poset with no infinite antichain
lies in a finite retract. The preimages of principal lower sets are directed. -/
theorem finite_order_retract [WellFoundedLT P]
    (ha : ∀ s : Set P, IsAntichain (· ≤ ·) s → s.Finite) {D : Set P} (hD : D.Finite) :
    ∃ S : Set P, S.Finite ∧ D ⊆ S ∧ ∃ r : P → S, Monotone r ∧
      (∀ s : S, r s.val = s) ∧ ∀ s : S, DirectedOn (· ≤ ·) {x | r x ≤ s} := by
  let : TopologicalSpace P := Topology.lowerSet P
  have : T0Space P := (t0Space_iff_inseparable _).mpr fun _ _ h ↦ le_antisymm
    (Topology.IsLowerSet.specializes_iff_le.mp h.specializes)
    (Topology.IsLowerSet.specializes_iff_le.mp h.symm.specializes)
  have : ArtinianSpace P := lowerSet_iff.mpr (wellQuasiOrderedLE_iff.mpr ⟨‹WellFoundedLT P›, ha⟩)
  obtain ⟨S, hs, hds, r, hr, hu, -⟩ := finite_deformation hD
  refine ⟨S, hs, hds, r, ?_, hr, ?_⟩
  · change Monotone (Subtype.val ∘ r)
    exact Topology.IsLowerSet.monotone_iff_continuous.mpr
      (continuous_subtypeVal.comp r.continuous)
  intro s
  have he : {x | r x ≤ s} = r ⁻¹' nhdsKer {s} := by
    ext x
    rw [mem_ofPred_eq, mem_preimage, mem_nhdsKer_singleton, subtype_specializes_iff,
      Topology.IsLowerSet.specializes_iff_le]
    rfl
  rw [he]
  have := hu s
  intro x hx y hy
  obtain ⟨z, hxz, hyz⟩ :=
    UltraconnectedSpace.exists_specializes (⟨x, hx⟩ : r ⁻¹' nhdsKer {s}) ⟨y, hy⟩
  exact ⟨z.val, z.property,
    Topology.IsLowerSet.specializes_iff_le.mp ((subtype_specializes_iff _ _).mp hxz),
    Topology.IsLowerSet.specializes_iff_le.mp ((subtype_specializes_iff _ _).mp hyz)⟩

/-- Under the ascending chain condition and the finite antichain condition,
each finite subset lies in a finite retract, with filtered preimages of principal upper sets. -/
theorem finite_order_retract_dual [WellFoundedGT P]
    (ha : ∀ s : Set P, IsAntichain (· ≤ ·) s → s.Finite) {D : Set P} (hD : D.Finite) :
    ∃ S : Set P, S.Finite ∧ D ⊆ S ∧ ∃ r : P → S, Monotone r ∧
      (∀ s : S, r s.val = s) ∧ ∀ s : S, DirectedOn (· ≥ ·) {x | s ≤ r x} := by
  obtain ⟨S, hs, hds, r, hm, hr, hu⟩ :=
    finite_order_retract (P := Pᵒᵈ) (fun s h ↦ ha s h.to_dual) hD
  exact ⟨S, hs, hds, r, fun _ _ h ↦ hm h, hr, hu⟩

/-- The natural numbers with their lower sets as opens are Artinian,
although the chain of all natural numbers has no upper bound. -/
theorem nat_lowerSet :
    @ArtinianSpace ℕ (Topology.lowerSet ℕ) ∧ ¬ BddAbove (univ : Set ℕ) := by
  let : TopologicalSpace ℕ := Topology.lowerSet ℕ
  exact ⟨lowerSet_iff.mpr inferInstance, not_bddAbove_univ⟩

end TopologyByExample.ArtinianSpace
