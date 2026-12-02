/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ClosedClopenSeparation
public import TopologyByExample.Theorems.SpecialPoints

/-!
# P-points obtained from a one-point intersection

In a compact zero-dimensional F-space, a closed set meeting the closure of an
open F-sigma in one point makes that point a P-point of the closed subspace.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Filter Topology TopologicalSpace
namespace TopologyByExample

namespace SpecialPoints

variable {X : Type*} [TopologicalSpace X] [CompactSpace X] [T2Space X]

/-- Avoidance of closures of sigma-compact sets characterizes the P-point property
in the direction needed for closed-subspace constructions. -/
theorem isPPoint_of_sigmaCompact_closure (p : X)
    (h : ∀ S : Set X, IsSigmaCompact S → p ∉ S → p ∉ closure S) : IsPPoint p := by
  apply isPPoint_of_stronglyOmegaBounded_punctured p
  intro S hS
  have hI : IsSigmaCompact (Subtype.val '' S : Set X) := hS.image continuous_subtypeVal
  have hp : p ∉ Subtype.val '' S := by
    rintro ⟨x, _, hx⟩
    exact x.property hx
  have hpc := h _ hI hp
  rw [IsEmbedding.subtypeVal.closure_eq_preimage_closure_image]
  apply IsInducing.subtypeVal.isCompact_preimage' isClosed_closure.isCompact
  intro x hx
  exact ⟨⟨x, fun he ↦ hpc (he ▸ hx)⟩, rfl⟩

end SpecialPoints
namespace ClopenPatterns

variable {X : Type*} [TopologicalSpace X] [CompactSpace X] [T2Space X]
    [ZeroDimensionalSpace X]

omit [CompactSpace X] [T2Space X] in
/-- A sigma-compact set disjoint from a closed set can be enlarged to a countable
union of clopens still avoiding that closed set. -/
theorem exists_clopen_union_between {S K : Set X} (hS : IsSigmaCompact S)
    (hK : IsClosed K) (hd : Disjoint S K) :
    ∃ A : ℕ → Clopens X, S ⊆ ⋃ n, (A n : Set X) ∧ Disjoint (⋃ n, (A n : Set X)) K := by
  obtain ⟨C, hC, he⟩ := hS
  have hsub (n) : C n ⊆ Kᶜ := by
    intro x hx hxK
    exact disjoint_left.mp hd (he ▸ mem_iUnion.mpr ⟨n, hx⟩) hxK
  choose A hCA hAK using fun n ↦ exists_clopen_between (hC n) hK.isOpen_compl (hsub n)
  refine ⟨A, ?_, disjoint_left.mpr ?_⟩
  · rw [← he]
    exact iUnion_mono hCA
  · intro x hx hxK
    obtain ⟨n, hn⟩ := mem_iUnion.mp hx
    exact hAK n hn hxK

omit [CompactSpace X] [T2Space X] in
/-- The closure of a sigma-compact set stays disjoint from the closure of an open
F-sigma whenever the original set misses that closure. -/
theorem CountableSeparation.disjoint_closure_sigmaCompact (h : CountableSeparation X)
    (A : ℕ → Clopens X) {S : Set X} (hS : IsSigmaCompact S)
    (hd : Disjoint S (closure (⋃ n, (A n : Set X)))) :
    Disjoint (closure S) (closure (⋃ n, (A n : Set X))) := by
  obtain ⟨B, hSB, hBA⟩ := exists_clopen_union_between hS isClosed_closure hd
  obtain ⟨C, hBC, hAC⟩ := h B A (hBA.mono_right subset_closure)
  apply disjoint_compl_right.mono
  · exact closure_minimal (hSB.trans hBC) C.isClosed
  · exact closure_minimal hAC C.isClopen.compl.isClosed

/-- A one-point intersection with an open F-sigma closure creates a P-point
of the closed subspace. -/
theorem CountableSeparation.isPPoint_of_intersection (h : CountableSeparation X)
    (A : ℕ → Clopens X) {Y : Set X} (hY : IsClosed Y) (p : Y)
    (hp : p.val ∈ closure (⋃ n, (A n : Set X)))
    (hi : Y ∩ closure (⋃ n, (A n : Set X)) = {p.val}) : SpecialPoints.IsPPoint p := by
  let : CompactSpace Y := isCompact_iff_compactSpace.mp hY.isCompact
  apply SpecialPoints.isPPoint_of_sigmaCompact_closure p
  intro S hS hpS hpcl
  have hI : IsSigmaCompact (Subtype.val '' S : Set X) := hS.image continuous_subtypeVal
  have hd : Disjoint (Subtype.val '' S) (closure (⋃ n, (A n : Set X))) := by
    apply disjoint_left.mpr
    rintro _ ⟨x, hx, rfl⟩ hxA
    have he : x.val = p.val := by
      have := (show x.val ∈ Y ∩ closure (⋃ n, (A n : Set X)) from ⟨x.property, hxA⟩)
      simpa only [hi, mem_singleton_iff] using this
    exact hpS ((Subtype.ext he : x = p) ▸ hx)
  have hsep := h.disjoint_closure_sigmaCompact A hI hd
  have himg : p.val ∈ closure (Subtype.val '' S : Set X) :=
    image_closure_subset_closure_image continuous_subtypeVal (mem_image_of_mem Subtype.val hpcl)
  exact disjoint_left.mp hsep himg hp

end ClopenPatterns
end TopologyByExample
