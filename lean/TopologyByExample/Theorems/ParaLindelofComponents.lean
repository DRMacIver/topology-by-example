/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FiniteComponentRange
public import TopologyByExample.Theorems.StarCountableCovers
import all TopologyByExample.Theorems.LeafBundle023

/-!
# Compact neighbourhoods and countably many path components

Restrict a star-countable refinement to each path component. The members
selected on the components can be enlarged to compact sets in the whole space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function TopologicalSpace

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- A preconnected subset needs just countably many members of a star-countable cover. -/
theorem StarCountableCover.cover_preconnected {ι : Type*} {U : ι → Set X}
    (h : StarCountableCover U) {s : Set X} (hs : IsPreconnected s) :
    ∃ T : Set ι, T.Countable ∧ s ⊆ ⋃ i ∈ T, U i := by
  let := isPreconnected_iff_preconnectedSpace.mp hs
  have hv : StarCountableCover (fun i ↦ (Subtype.val : s → X) ⁻¹' U i) := by
    refine ⟨fun i ↦ (h.isOpen i).preimage continuous_subtypeVal, ?_, fun i ↦ (h.star i).mono ?_⟩
    · rw [← preimage_iUnion, h.cover, preimage_univ]
    · rintro j ⟨x, hx⟩
      exact ⟨x.val, hx⟩
  obtain ⟨T, ht, hc⟩ := hv.countable_subcover
  refine ⟨T, ht, fun x hx ↦ ?_⟩
  obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp (hc.ge (mem_univ (⟨x, hx⟩ : s)))
  exact mem_iUnion₂.mpr ⟨i, hi, hxi⟩

namespace ParaLindelofComponents

variable [WeaklyLocallyCompactSpace X] [ParaLindelofSpace X]

/-- Countably many path components suffice, without any separation hypothesis. -/
theorem sigmaCompact [Countable (ZerothHomotopy X)] : SigmaCompactSpace X := by
  obtain ⟨V, ho, hc, hk, hn⟩ := CompactHausdorff.star_cover (X := X)
  have hv : StarCountableCover (fun i : V ↦ i.val) := by
    refine ⟨fun i ↦ ho _ i.property, sUnion_eq_iUnion.symm.trans hc, fun i ↦ ?_⟩
    refine (hn i).mono ?_
    rintro j ⟨x, hx, hy⟩
    exact ⟨x, hy, hx⟩
  let f := surjInv (ZerothHomotopy.mk_surjective (X := X))
  choose S hs hcov using fun q ↦ hv.cover_preconnected
    (isPathConnected_pathComponent (x := f q)).isConnected.isPreconnected
  choose K hK hsub using fun i : V ↦ hk _ i.property
  have eq : ⋃ i ∈ ⋃ q, S q, K i = univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    have he : ZerothHomotopy.mk (f (ZerothHomotopy.mk x)) = ZerothHomotopy.mk x :=
      surjInv_eq ZerothHomotopy.mk_surjective _
    have hx : Joined (f (ZerothHomotopy.mk x)) x := Quotient.exact he
    obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp (hcov _ hx)
    exact mem_iUnion₂.mpr ⟨i, mem_iUnion.mpr ⟨_, hi⟩, hsub i hxi⟩
  rw [← isSigmaCompact_univ_iff, ← eq]
  exact isSigmaCompact_biUnion (countable_iUnion hs) fun i _ ↦ (hK i).isSigmaCompact

/-- Finite generation in degree zero gives finitely many path components. -/
theorem of_fg [FinitelyGeneratedHomologySpace X] : SigmaCompactSpace X := by
  let : Finite (ZerothHomotopy X) := SatH.finite_zerothHomotopy_of_finitelyGeneratedHomology
  exact sigmaCompact

/-- The finiteness assumptions for Euler characteristic suffice in degree zero. -/
theorem of_euler [h : EulerCharacteristicZeroSpace X] : SigmaCompactSpace X := by
  obtain ⟨_, _, hf, _⟩ := h.out
  let : Finite (ZerothHomotopy X) := FiniteComponentRange.finite_of_finiteH0 ℚ (hf 0)
  exact sigmaCompact

end ParaLindelofComponents
end TopologyByExample
