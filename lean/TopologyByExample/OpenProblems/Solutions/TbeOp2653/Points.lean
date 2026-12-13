/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Definitions
public import TopologyByExample.Theorems.WeakPPoints

/-!
# Two kinds of points in the Stone–Čech remainder

Kunen's weak P-point theorem gives a point avoiding the closure of every countable
set of other points. A copy of βℕ in the remainder gives points of the opposite kind.
The identification of the two representations of ℕ* follows the one in TBE-OP-1434.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2653

open StoneCechRemainder

/-- The cofinite filter characterizes the nonprincipal ultrafilters on ℕ. -/
def remainderHomeomorph : BetaNatRemainder ≃ₜ StoneCechRemainder := by
  suffices h : {u : Ultrafilter ℕ | SetTheory.IsFreeUltrafilter u} =
      (range (pure : ℕ → Ultrafilter ℕ))ᶜ from Homeomorph.setCongr h
  ext u
  change ((u : Filter ℕ) ≤ cofinite) ↔ u ∉ range pure
  constructor
  · rintro h ⟨n, rfl⟩
    have hn := h (finite_singleton n).compl_mem_cofinite
    simp at hn
  · exact fun h ↦ u.le_cofinite_or_eq_pure.resolve_right fun ⟨n, hn⟩ ↦ h ⟨n, hn.symm⟩

/-- An open embedding takes weak P-points to weak P-points. -/
theorem weak_of_openEmbedding {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    {f : X → Y} (hf : IsOpenEmbedding f) {x : X} (hx : IsWeakPPoint x) :
    IsWeakPPoint (f x) := by
  intro C hC hxC hcl
  exact hx (f ⁻¹' C) (hC.preimage hf.injective) hxC
    (hf.isOpenMap.preimage_closure_subset_closure_preimage hcl)

/-- The weak P-point constructed from an OK ultrafilter. -/
theorem exists_weak : ∃ p : StoneCechRemainder, IsWeakPPoint p :=
  ⟨SpecialPoints.weakNonPPoint, SpecialPoints.weakNonPPoint_isWeakPPoint⟩

/-- A free ultrafilter in the embedded βℕ lies in the closure of its principal points. -/
theorem exists_not_weak : ∃ q : StoneCechRemainder, ¬ IsWeakPPoint q := by
  obtain ⟨p, -⟩ := exists_weak
  refine ⟨betaEmbedding p.val, fun h ↦ ?_⟩
  let D := range (pure : ℕ → Ultrafilter ℕ)
  apply h (betaEmbedding '' D) ((countable_range _).image _) ?_
  · exact image_closure_subset_closure_image continuous_betaEmbedding
      (mem_image_of_mem _ (denseRange_pure p.val))
  · rintro ⟨u, hu, heq⟩
    exact p.property (isClosedEmbedding_betaEmbedding.injective heq ▸ hu : p.val ∈ D)

end TopologyByExample.OpenProblems.Solutions.TbeOp2653
