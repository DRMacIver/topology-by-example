/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FiniteComponentRange
public import TopologyByExample.Theorems.ConnectedCoreCompact
import TopologyByExample.Theorems.DomainTheoryCore
import all TopologyByExample.Theorems.LeafBundle023

/-!
# Compact neighbourhoods and countably many path components

Restrict a star-countable refinement to each path component. In the weakly locally compact case,
the selected members of a suitable refinement can be enlarged to compact sets in the whole space.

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

/-- A countable union of path components needs only countably many cover members. -/
theorem StarCountableCover.countable_of_pathComponents {ι : Type*} {U : ι → Set X}
    (hv : StarCountableCover U) [Countable (ZerothHomotopy X)] :
    ∃ S : Set ι, S.Countable ∧ ⋃ i ∈ S, U i = univ := by
  let f := surjInv (ZerothHomotopy.mk_surjective (X := X))
  choose S hs hcov using fun q ↦ hv.cover_preconnected
    (isPathConnected_pathComponent (x := f q)).isConnected.isPreconnected
  refine ⟨_, countable_iUnion hs, eq_univ_of_forall fun x ↦ ?_⟩
  have he : ZerothHomotopy.mk (f (ZerothHomotopy.mk x)) = ZerothHomotopy.mk x :=
    surjInv_eq ZerothHomotopy.mk_surjective _
  have hx : Joined (f (ZerothHomotopy.mk x)) x := Quotient.exact he
  obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp (hcov _ hx)
  exact mem_iUnion₂.mpr ⟨i, mem_iUnion.mpr ⟨_, hi⟩, hxi⟩

namespace ParaLindelofComponents

private theorem lift_cover [Countable (ZerothHomotopy X)] {ι : Type*}
    {U : ι → Set X} {V : Set (Set X)} (hv : StarCountableCover (fun v : V ↦ v.val))
    (hsub : ∀ v : V, ∃ i, v.val ⊆ U i) : ∃ S : Set ι, S.Countable ∧ univ ⊆ ⋃ i ∈ S, U i := by
  obtain ⟨S, hs, hcov⟩ := hv.countable_of_pathComponents
  choose i hi using hsub
  refine ⟨i '' S, hs.image i, fun x hx ↦ ?_⟩
  obtain ⟨v, hvS, hxv⟩ := mem_iUnion₂.mp (hcov.ge hx)
  exact mem_iUnion₂.mpr ⟨i v, mem_image_of_mem i hvS, hi v hxv⟩

/-- Star-finite refinements suffice for spaces with countably many path components. -/
theorem strong [Countable (ZerothHomotopy X)] [h : StronglyParacompactSpace X] :
    LindelofSpace X := by
  refine ⟨isLindelof_of_countable_subcover fun U ho hc ↦ ?_⟩
  obtain ⟨V, hv, hs⟩ := h.refineCover (range U) (forall_mem_range.mpr ho)
    (by simpa [sUnion_range, univ_subset_iff] using hc)
  refine lift_cover (V := V 0) ⟨fun i ↦ (hv 0).isOpen _ i.property,
    sUnion_eq_iUnion.symm.trans (hv 0).cover, ?_⟩ ?_
  · intro i
    refine ((hs _ i.property).countable.preimage Subtype.val_injective).mono ?_
    exact fun j hj ↦ ⟨j.property, hj⟩
  · intro v
    obtain ⟨_, ⟨i, rfl⟩, hi⟩ := (hv 0).refines _ v.property
    exact ⟨i, hi⟩

/-- Core compactness supplies star-countable refinements under para-Lindelöfness. -/
theorem core [Countable (ZerothHomotopy X)] [CoreCompactSpace X] [ParaLindelofSpace X] :
    LindelofSpace X := by
  refine ⟨isLindelof_of_countable_subcover fun U ho hc ↦ ?_⟩
  obtain ⟨V, hv, hsub⟩ := exists_starCountableCover_of_coreCompact_paraLindelof U ho hc
  refine lift_cover hv fun v ↦ ?_
  obtain ⟨i, hi⟩ := hsub v
  exact ⟨i, hi.1⟩

/-- Strong paracompactness and finitely generated total homology imply Lindelöfness. -/
theorem strong_fg [StronglyParacompactSpace X] [FinitelyGeneratedHomologySpace X] :
    LindelofSpace X := by
  let : Finite (ZerothHomotopy X) := SatH.finite_zerothHomotopy_of_finitelyGeneratedHomology
  exact strong

/-- Strong paracompactness and finite rational homology in degree zero suffice. -/
theorem strong_euler [StronglyParacompactSpace X] [h : EulerCharacteristicZeroSpace X] :
    LindelofSpace X := by
  obtain ⟨_, _, hf, _⟩ := h.out
  let : Finite (ZerothHomotopy X) := FiniteComponentRange.finite_of_finiteH0 ℚ (hf 0)
  exact strong

/-- The core-compact case with integral homology. -/
theorem core_fg [CoreCompactSpace X] [ParaLindelofSpace X] [FinitelyGeneratedHomologySpace X] :
    LindelofSpace X := by
  let : Finite (ZerothHomotopy X) := SatH.finite_zerothHomotopy_of_finitelyGeneratedHomology
  exact core

/-- The core-compact case with rational homology. -/
theorem core_euler [CoreCompactSpace X] [ParaLindelofSpace X] [h : EulerCharacteristicZeroSpace X] :
    LindelofSpace X := by
  obtain ⟨_, _, hf, _⟩ := h.out
  let : Finite (ZerothHomotopy X) := FiniteComponentRange.finite_of_finiteH0 ℚ (hf 0)
  exact core

variable [WeaklyLocallyCompactSpace X] [ParaLindelofSpace X]

/-- Countably many path components suffice, without any separation hypothesis. -/
theorem sigmaCompact [Countable (ZerothHomotopy X)] : SigmaCompactSpace X := by
  obtain ⟨V, ho, hc, hk, hn⟩ := CompactHausdorff.star_cover (X := X)
  have hv : StarCountableCover (fun i : V ↦ i.val) := by
    refine ⟨fun i ↦ ho _ i.property, sUnion_eq_iUnion.symm.trans hc, fun i ↦ ?_⟩
    refine (hn i).mono ?_
    rintro j ⟨x, hx, hy⟩
    exact ⟨x, hy, hx⟩
  obtain ⟨S, hs, hcov⟩ := hv.countable_of_pathComponents
  choose K hK hsub using fun i : V ↦ hk _ i.property
  have eq : ⋃ i ∈ S, K i = univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp (hcov.ge (mem_univ x))
    exact mem_iUnion₂.mpr ⟨i, hi, hsub i hxi⟩
  rw [← isSigmaCompact_univ_iff, ← eq]
  exact isSigmaCompact_biUnion hs fun i _ ↦ (hK i).isSigmaCompact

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
