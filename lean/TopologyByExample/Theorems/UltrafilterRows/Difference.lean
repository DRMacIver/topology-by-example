/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.UltrafilterRows.Separation
public import Mathlib.Topology.Separation.GDelta
public import TopologyByExample.Theorems.CompactHausdorffProperties

/-!
# Countable differences of closures under coordinate maps

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.UltrafilterRows

noncomputable section

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Taking closures in the target and pulling back adds at most countably
many extra points, for each individual set. -/
def AlmostClosure (e : X → Y) : Prop :=
  ∀ A : Set X, (e ⁻¹' closure (e '' A) \ closure A).Countable

namespace AlmostClosure

variable {e : X → Y}

/-- The test passes to arbitrary subspaces of the domain. -/
theorem restrict (h : AlmostClosure e) (S : Set X) :
    AlmostClosure (e ∘ (Subtype.val : S → X)) := by
  intro A
  rw [image_comp]
  refine ((h (Subtype.val '' A)).preimage Subtype.val_injective).mono fun x hx ↦ ?_
  exact ⟨hx.1, fun he ↦ hx.2 (closure_subtype.mpr he)⟩

theorem common (h : AlmostClosure e) : CommonClosure (Set.rangeFactorization e) := by
  intro A _ ha
  by_contra! hn
  apply ha
  let M := ⋃ n, e ⁻¹' closure (e '' A n) \ closure (A n)
  have hc : M.Countable := countable_iUnion fun n ↦ h (A n)
  refine (hc.image (Set.rangeFactorization e)).mono fun y hy ↦ ?_
  obtain ⟨x, rfl⟩ := Set.rangeFactorization_surjective y
  obtain ⟨n, hn⟩ := hn x
  refine ⟨x, mem_iUnion.mpr ⟨n, ?_, hn⟩, rfl⟩
  have hx := mem_iInter.mp hy n
  rw [closure_subtype, ← image_comp] at hx
  exact hx

/-- The common closure condition holds for the map induced on every subspace. -/
theorem common_subspaces (h : AlmostClosure e) (S : Set X) :
    CommonClosure (Set.rangeFactorization (e ∘ (Subtype.val : S → X))) :=
  (h.restrict S).common

/-- A countable coordinate approximation plus its missed points is dense. -/
theorem dense [SecondCountableTopology Y] (h : AlmostClosure e) (hi : Function.Injective e) :
    SeparableSpace X := by
  obtain ⟨B, -, hc, hd⟩ := CommonClosure.approximate hi univ
  refine ⟨⟨_, hc.union (h B), fun x ↦ ?_⟩⟩
  by_cases hx : x ∈ closure B
  · exact closure_mono subset_union_left hx
  exact subset_closure (.inr ⟨hd (subset_closure (mem_image_of_mem e (mem_univ x))), hx⟩)

theorem hereditary [SecondCountableTopology Y] (h : AlmostClosure e)
    (hi : Function.Injective e) : HereditarilySeparableSpace X :=
  ⟨fun S ↦ (h.restrict S).dense (hi.comp Subtype.val_injective)⟩

/-- Each closed set is a closed pullback minus countably many points. -/
theorem closed [PerfectlyNormalSpace Y] [T1Space X] (h : AlmostClosure e)
    (he : Continuous e) {F : Set X} (hf : IsClosed F) : IsGδ F := by
  have hc := h F
  rw [hf.closure_eq] at hc
  have heq : F = e ⁻¹' closure (e '' F) ∩ (e ⁻¹' closure (e '' F) \ F)ᶜ := by
    ext x
    refine ⟨fun hx ↦ ⟨subset_closure (mem_image_of_mem _ hx), fun hy ↦ hy.2 hx⟩, ?_⟩
    exact fun hx ↦ by_contra fun hn ↦ hx.2 ⟨hx.1, hn⟩
  rw [heq]
  exact (isClosed_closure.isGδ.preimage he).inter hc.isGδ_compl

end AlmostClosure

end

end TopologyByExample.UltrafilterRows
