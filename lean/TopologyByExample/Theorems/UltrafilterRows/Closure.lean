/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SparseTwin013
public import Mathlib.Topology.Bases

/-!
# Taking intersections of closures under a coordinate map

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.UltrafilterRows

noncomputable section

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- If countably many countable sets have uncountably many common
closure points in the coordinate space, they have a common closure
point in the domain. -/
def CommonClosure (e : X → Y) : Prop :=
  ∀ A : ℕ → Set X, (∀ n, (A n).Countable) →
    ¬ (⋂ n, closure (e '' A n)).Countable → ∃ x, ∀ n, x ∈ closure (A n)

namespace CommonClosure

variable [SecondCountableTopology Y] {e : X → Y}

omit [TopologicalSpace X] in
/-- A countable part of each set suffices to test its coordinate closure. -/
theorem approximate (hi : Function.Injective e) (A : Set X) :
    ∃ B ⊆ A, B.Countable ∧ closure (e '' A) ⊆ closure (e '' B) := by
  obtain ⟨C, hc, hs, hd⟩ := exists_countable_dense_subset (e '' A)
  refine ⟨e ⁻¹' C, ?_, hc.preimage hi, ?_⟩
  · exact (preimage_mono hs).trans (preimage_image_eq _ hi).subset
  · rw [image_preimage_eq_of_subset (hs.trans (image_subset_range _ _))]
    exact closure_minimal hd isClosed_closure

/-- Empty intersections of closed sets leave only countably many
common coordinate limits. -/
theorem residual (h : CommonClosure e) (hi : Function.Injective e)
    (F : ℕ → Set X) (hf : ∀ n, IsClosed (F n)) (he : ⋂ n, F n = ∅) :
    (⋂ n, closure (e '' F n)).Countable := by
  choose A ha hc hd using fun n ↦ approximate hi (F n)
  by_contra hn
  obtain ⟨x, hx⟩ := h A hc (fun h ↦ hn (h.mono (iInter_mono hd)))
  exact eq_empty_iff_forall_notMem.mp he x
    (mem_iInter.mpr fun n ↦ closure_minimal (ha n) (hf n) (hx n))

/-- Two disjoint closed pieces of an uncountable closed discrete set
would have uncountably many common coordinate limits. -/
theorem extent (h : CommonClosure e) (hi : Function.Injective e) :
    ∀ D : Set X, ¬ D.Countable → ∃ x, AccPt x (𝓟 D) := by
  refine countableExtent_iff.mpr fun D hd hd' ↦ ?_
  obtain ⟨A, ha, hc, hm⟩ := approximate hi D
  have closed (E : Set X) (hs : E ⊆ D) : IsClosed E := by
    have := hd'.to_subtype
    rw [← image_preimage_eq_of_subset (show E ⊆ range (Subtype.val : D → X) by
      rw [Subtype.range_val]; exact hs)]
    exact hd.isClosedMap_subtypeVal _ (isClosed_discrete _)
  let F (n : ℕ) := if n = 0 then A else D \ A
  have hf (n : ℕ) : IsClosed (F n) := by
    unfold F
    split
    · exact closed A ha
    · exact closed _ sdiff_subset
  have he : ⋂ n, F n = ∅ := by
    refine eq_empty_of_forall_notMem fun x hx ↦ ?_
    have h₀ : x ∈ A := mem_iInter.mp hx 0
    have h₁ : x ∈ D \ A := mem_iInter.mp hx 1
    exact h₁.2 h₀
  have hs : D \ A ⊆ e ⁻¹' ⋂ n, closure (e '' F n) := by
    intro x hx
    refine mem_iInter.mpr fun n ↦ ?_
    unfold F
    split
    · exact hm (subset_closure (mem_image_of_mem _ hx.1))
    · exact subset_closure (mem_image_of_mem _ hx)
  exact (hc.union (((h.residual hi F hf he).preimage hi).mono hs)).mono
    fun x hx ↦ (em (x ∈ A)).imp_right fun hn ↦ ⟨hx, hn⟩

end CommonClosure

end

end TopologyByExample.UltrafilterRows
