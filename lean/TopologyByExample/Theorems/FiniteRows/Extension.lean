/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FiniteRows.Basic
public import Mathlib.Topology.ContinuousMap.Basic
public import Mathlib.SetTheory.Cardinal.Basic

/-!
# Continuous extensions for finite row complements

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.FiniteRows

open Cardinal

universe u v

variable {X : Type u} [TopologicalSpace X] {I Y : Type v} {p : X → I}
  [TopologicalSpace Y] [T1Space Y]

namespace Rows

/-- Extend a map on a closed subset of an arbitrary T₁ domain. At all
new points use distinct rows outside a prescribed set of forbidden labels.
Taking no forbidden labels works whenever there are at least as many rows
as points of the domain. -/
theorem extend (h : Rows p) {A : Set Y} (hc : IsClosed A) {f : Y → X}
    (hf : ContinuousOn f A) (B : Set I) (hs : #Y ≤ #(range p \ B : Set I)) :
    ∃ g : ContinuousMap Y X, EqOn g f A ∧ (∀ y ∉ A, p (g y) ∉ B) ∧ InjOn (p ∘ g) Aᶜ := by
  classical
  obtain ⟨e⟩ := hs
  choose a ha using (fun y ↦ (e y).property.1 : ∀ y, ∃ x, p x = (e y).val)
  let g := fun y ↦ if y ∈ A then f y else a y
  have hp : ∀ y ∉ A, p (g y) = (e y).val := by
    intro y hy
    simp [g, hy, ha]
  have hi : InjOn (p ∘ g) Aᶜ := by
    intro y hy z hz he
    exact e.injective (Subtype.ext ((hp y hy).symm.trans (he.trans (hp z hz))))
  have hg : Continuous g := by
    apply continuous_iff_isClosed.mpr
    intro C hC
    rcases (h.closed_iff _).mp hC with rfl | hfin
    · simp
    have he : g ⁻¹' C = (A ∩ f ⁻¹' C) ∪ (Aᶜ ∩ g ⁻¹' C) := by
      ext y
      by_cases hy : y ∈ A <;> simp [g, hy]
    rw [he]
    refine (hf.preimage_isClosed_of_isClosed hc hC).union (Set.Finite.isClosed ?_)
    exact Set.Finite.of_injOn (f := p ∘ g)
      (fun _ hy ↦ mem_image_of_mem p hy.2) (hi.mono inter_subset_left) hfin
  refine ⟨⟨g, hg⟩, fun _ hy ↦ ite_eq_left hy, fun y hy ↦ ?_, hi⟩
  change p (g y) ∉ B
  rw [hp y hy]
  exact (e y).property.2

/-- When enough labels remain unused, an injection on a closed set
extends to an injection on the whole domain. -/
theorem extend_injection (h : Rows p) {A : Set Y} (hc : IsClosed A) {f : Y → X}
    (hf : ContinuousOn f A) (hi : InjOn f A)
    (hs : #Y ≤ #(range p \ (p '' (f '' A)) : Set I)) :
    ∃ g : ContinuousMap Y X, EqOn g f A ∧ Injective g := by
  obtain ⟨g, he, hout, hnew⟩ := h.extend hc hf _ hs
  have ha : ∀ y ∈ A, p (g y) ∈ p '' (f '' A) :=
    fun y hy ↦ mem_image_of_mem p ⟨y, hy, (he hy).symm⟩
  refine ⟨g, he, fun y z hyz ↦ ?_⟩
  by_cases hy : y ∈ A <;> by_cases hz : z ∈ A
  · exact hi hy hz ((he hy).symm.trans (hyz.trans (he hz)))
  · exact (hout z hz (hyz ▸ ha y hy)).elim
  · exact (hout y hy (hyz.symm ▸ ha z hz)).elim
  exact hnew hy hz (congrArg p hyz)

end Rows

end TopologyByExample.FiniteRows
