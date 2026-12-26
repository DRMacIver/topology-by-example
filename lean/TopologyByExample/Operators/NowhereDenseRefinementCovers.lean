/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.NowhereDenseRefinement
public import TopologyByExample.Cardinals.LocallyFiniteDegrees
public import TopologyByExample.Cardinals.WeakCoverProducts
public import TopologyByExample.Cardinals.RegularOpenMaps

/-!
# Covering by closures in the α-topology

Enlarging a refined cover to the corresponding regular open sets in
the original topology retains the closures. This gives two exact
degrees and a finite cover criterion.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology
open Cardinal hiding univ

namespace TopologyByExample.NowhereDenseRefinement

open Cardinals

universe u

variable {X : Type u} [TopologicalSpace X]

/-- A basic open set has the same closure after deleting the nowhere dense set. -/
theorem closure_diff {U E : Set X} (hu : IsOpen U) (he : IsNowhereDense E) :
    closure (forget ⁻¹' (U \ E)) = forget ⁻¹' closure U :=
  codense.closure_diff hu he

/-- A set is clopen in the refinement exactly when it is clopen originally. -/
theorem clopen_iff {U : Set X} : IsClopen (forget ⁻¹' U) ↔ IsClopen U :=
  ⟨fun h ↦ codense.isClopen h, fun h ↦ h.preimage continuous_forget⟩

/-- Clopen sets in the refinement were already clopen originally. -/
theorem clopenCount_eq : clopenCount (NowhereDenseRefinement X) = clopenCount X := by
  refine le_antisymm ?_ (clopenCount_le_of_surjective continuous_forget forget.surjective)
  let f : {U : Set (NowhereDenseRefinement X) | IsClopen U} → {V : Set X | IsClopen V} :=
    fun U ↦ ⟨_, codense.isClopen U.property⟩
  refine max_le_max le_rfl (mk_le_of_injective (f := f) ?_)
  intro U V he
  exact Subtype.ext ((preimage_injective.mpr forget.symm.surjective)
    (congrArg Subtype.val he))

/-- Each regular open set in the refinement is a regular open set in the original topology. -/
theorem regularOpen {V : Set (NowhereDenseRefinement X)} (hv : IsRegularOpen V) :
    IsRegularOpen (forget.symm ⁻¹' V) := by
  have h := isRegularOpen_iff.mp hv
  rw [codense.closure_eq hv.isOpen, codense.interior_eq isClosed_closure] at h
  exact congrArg (preimage forget.symm) h

/-- Regular openness is unchanged for every set. -/
theorem regularOpen_iff {U : Set X} : IsRegularOpen (forget ⁻¹' U) ↔ IsRegularOpen U := by
  refine ⟨fun h ↦ regularOpen h, fun h ↦ ?_⟩
  rw [isRegularOpen_iff, codense.closure_eq (h.isOpen.preimage continuous_forget),
    codense.interior_eq isClosed_closure]
  exact congrArg (preimage forget) (isRegularOpen_iff.mp h)

/-- The number of regular open sets is unchanged. -/
theorem regularOpenCount_eq :
    regularOpenCount (NowhereDenseRefinement X) = regularOpenCount X := by
  refine le_antisymm ?_ (regularOpenCount_le_of_surjective continuous_forget forget.surjective)
  let f : {U : Set (NowhereDenseRefinement X) | IsRegularOpen U} →
      {V : Set X | IsRegularOpen V} := fun U ↦ ⟨_, regularOpen U.property⟩
  refine max_le_max le_rfl (mk_le_of_injective (f := f) ?_)
  intro U V he
  exact Subtype.ext ((preimage_injective.mpr forget.symm.surjective) (congrArg Subtype.val he))

private theorem enlarge {S : Set (Set (NowhereDenseRefinement X))} (ho : ∀ U ∈ S, IsOpen U)
    (hc : ⋃₀ S = univ) :
    ∃ V : S → Set X, (∀ i, IsOpen (V i)) ∧ (⋃ i, V i) = univ ∧
      ∀ i, forget ⁻¹' closure (V i) ⊆ closure i.val := by
  refine ⟨fun i ↦ interior (closure (forget.symm ⁻¹' i.val)), fun _ ↦ isOpen_interior, ?_, ?_⟩
  · refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨W, hw, hx⟩ := mem_sUnion.mp (hc.ge (mem_univ (forget.symm x)))
    refine mem_iUnion.mpr ⟨⟨W, hw⟩, ?_⟩
    exact interior_mono (closure_mono interior_subset)
      (subset_interior_closure (A := forget.symm ⁻¹' W) (ho W hw) hx)
  intro i
  rw [codense.closure_eq (ho _ i.property)]
  exact preimage_mono (closure_minimal interior_subset isClosed_closure)

/-- The almost Lindelöf degree is unchanged. -/
theorem almostLindelofDegree_eq :
    almostLindelofDegree (NowhereDenseRefinement X) = almostLindelofDegree X := by
  refine le_antisymm ?_
    (almostLindelofDegree_le_of_continuous_surjective continuous_forget forget.surjective)
  refine (almostLindelofDegree_le_iff (aleph0_le_almostLindelofDegree X)).mpr fun S ho hc ↦ ?_
  obtain ⟨V, hv, hcov, hs⟩ := enlarge ho hc
  obtain ⟨T, ht, ht'⟩ := exists_cover_by_closures_of_almostLindelofDegree_le le_rfl hv hcov
  refine ⟨Subtype.val '' T, image_subset_iff.mpr (fun i _ ↦ i.property), mk_image_le.trans ht,
    fun x ↦ ?_⟩
  obtain ⟨i, hi, hx⟩ := ht' (forget x)
  exact ⟨_, mem_image_of_mem _ hi, hs i hx⟩

/-- The weak Lindelöf degree is unchanged. -/
theorem weakLindelofDegree_eq :
    weakLindelofDegree (NowhereDenseRefinement X) = weakLindelofDegree X := by
  refine le_antisymm ?_
    (weakLindelofDegree_le_of_continuous_surjective continuous_forget forget.surjective)
  refine (weakLindelofDegree_le_iff (aleph0_le_weakLindelofDegree X)).mpr fun S ho hc ↦ ?_
  obtain ⟨V, hv, hcov, hs⟩ := enlarge ho hc
  obtain ⟨T, ht, hd⟩ := exists_dense_union_of_weakLindelofDegree_le le_rfl hv hcov
  refine ⟨Subtype.val '' T, image_subset_iff.mpr (fun i _ ↦ i.property), mk_image_le.trans ht, ?_⟩
  have hsub : forget ⁻¹' (⋃ i ∈ T, V i) ⊆ closure (⋃₀ (Subtype.val '' T)) := by
    intro x hx
    obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp hx
    exact closure_mono (subset_sUnion_of_mem (mem_image_of_mem _ hi)) (hs i (subset_closure hxi))
  exact fun x ↦ closure_minimal hsub isClosed_closure (dense_iff.mpr hd x)

/-- Quasi-H-closedness is unchanged. -/
theorem quasiHClosed_iff :
    QuasiHClosedSpace (NowhereDenseRefinement X) ↔ QuasiHClosedSpace X := by
  refine ⟨fun h ↦ h.image continuous_forget forget.surjective, fun h S ho hc ↦ ?_⟩
  obtain ⟨V, hv, hcov, hs⟩ := enlarge ho hc
  obtain ⟨T, ht, ht'⟩ := ClosureCover.elim (b := .finite) h V hv (iUnion_eq_univ_iff.mp hcov)
  refine ⟨Subtype.val '' T, image_subset_iff.mpr (fun i _ ↦ i.property), Set.Finite.image _ ht,
    fun x ↦ ?_⟩
  obtain ⟨i, hi, hx⟩ := ht' (forget x)
  exact ⟨_, mem_image_of_mem _ hi, hs i hx⟩

/-- Almost Lindelöfness is unchanged. -/
theorem almostLindelof_iff :
    AlmostLindelofSpace (NowhereDenseRefinement X) ↔ AlmostLindelofSpace X := by
  rw [← almostLindelofDegree_eq_aleph0_iff, ← almostLindelofDegree_eq_aleph0_iff,
    almostLindelofDegree_eq]

/-- Weak Lindelöfness is unchanged. -/
theorem weaklyLindelof_iff :
    WeaklyLindelofSpace (NowhereDenseRefinement X) ↔ WeaklyLindelofSpace X := by
  rw [← weakLindelofDegree_eq_aleph0_iff, ← weakLindelofDegree_eq_aleph0_iff,
    weakLindelofDegree_eq]

/-- Countability of the regular open algebra is unchanged. -/
theorem countablyManyRegularOpenSets_iff :
    CountablyManyRegularOpenSets (NowhereDenseRefinement X) ↔ CountablyManyRegularOpenSets X := by
  rw [← regularOpenCount_eq_aleph0_iff, ← regularOpenCount_eq_aleph0_iff, regularOpenCount_eq]

/-- Countability of the clopen algebra is unchanged. -/
theorem countablyManyClopenSets_iff :
    CountablyManyClopenSets (NowhereDenseRefinement X) ↔ CountablyManyClopenSets X := by
  rw [← clopenCount_eq_aleph0_iff, ← clopenCount_eq_aleph0_iff, clopenCount_eq]

end TopologyByExample.NowhereDenseRefinement
