/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Sequences
public import Mathlib.Topology.InductiveDimension.Classes
public import Mathlib.Topology.Separation.Hausdorff

/-!
# Open neighborhoods of fibers

For a quotient onto a Hausdorff Fréchet–Urysohn space, the image of
an open set containing an entire fiber contains a neighborhood of its
image point. A sequence outside the image would have closed preimage
without having closed range.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.ConnectedCuts

open TopologicalSpace
open scoped Function

namespace SmallFibers

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
  [T2Space Y] [FrechetUrysohnSpace Y] {q : X → Y}

theorem image_mem_nhds (hq : IsQuotientMap q) {y : Y} {U : Set X}
    (hu : IsOpen U) (h : q ⁻¹' {y} ⊆ U) : q '' U ∈ 𝓝 y := by
  by_contra hn
  have hy : y ∈ closure (q '' U)ᶜ := by
    rwa [closure_compl, mem_compl_iff, mem_interior_iff_mem_nhds]
  obtain ⟨a, ha, ht⟩ := mem_closure_iff_seq_limit.mp hy
  have he : q ⁻¹' range a = q ⁻¹' insert y (range a) ∩ Uᶜ := by
    ext x
    constructor
    · intro hx
      refine ⟨.inr hx, fun h' ↦ ?_⟩
      obtain ⟨n, hn⟩ := hx
      exact ha n ⟨x, h', hn.symm⟩
    · rintro ⟨hx, hx'⟩
      exact Or.resolve_left hx fun he ↦ hx' (h he)
  have hc : IsClosed (range a) := (isQuotientMap_iff_isClosed.mp hq).2 _ |>.mpr (by
    rw [he]
    exact (ht.isCompact_insert_range.isClosed.preimage hq.continuous).inter hu.isClosed_compl)
  obtain ⟨n, hn⟩ := hc.mem_of_tendsto ht (Filter.Eventually.of_forall (mem_range_self))
  obtain ⟨x, hx⟩ := hq.surjective y
  exact ha n ⟨x, h hx, hx.trans hn.symm⟩

/-- A clopen neighborhood of a compact set inside a prescribed open set. -/
theorem compact_clopen [ZeroDimensionalSpace X] {F U : Set X}
    (hf : IsCompact F) (hu : IsOpen U) (h : F ⊆ U) :
    ∃ C : Set X, IsClopen C ∧ F ⊆ C ∧ C ⊆ U := by
  choose C hc hx hs using fun x : F ↦ exists_isClopen_mem_of_isOpen hu (h x.property)
  have hcov : F ⊆ ⋃ i, C i := fun x hx' ↦ mem_iUnion.mpr ⟨⟨x, hx'⟩, hx _⟩
  obtain ⟨s, hs'⟩ := hf.elim_finite_subcover C (fun i ↦ (hc i).isOpen) hcov
  exact ⟨_, isClopen_biUnion_finset (fun i _ ↦ hc i), hs', iUnion₂_subset fun i _ ↦ hs i⟩

end SmallFibers

end TopologyByExample.ConnectedCuts
