/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PaintedCopies
public import TopologyByExample.Theorems.CWComplexProperties
public import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.SpecializationContractions
import TopologyByExample.Theorems.CWCompact1D

/-!
# Cover refinements and homotopy type of indistinguishable copies

The section choosing one copy in each fibre and the projection are homotopy
inverses. All open sets are unions of fibres, so a refinement on the original
space lifts to a refinement with the same bound on multiplicity.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set

namespace TopologyByExample.PaintedCopies

variable {Y : Type} [TopologicalSpace Y] {d : Y → ℕ}

/-- Choosing a single copy in each fibre gives a homotopy inverse to the projection. -/
def projectionEquiv (d : Y → ℕ) : ContinuousMap.HomotopyEquiv (Space d) Y where
  toFun := ⟨project, inducing.continuous⟩
  invFun := ⟨sectionMap d, section_continuous⟩
  left_inv := SpecializationContractions.homotopic_of_specializes fun x ↦
    inducing.specializes_iff.mp (show project (sectionMap d (project x)) ⤳ project x from
      specializes_rfl)
  right_inv := ContinuousMap.Homotopic.refl _

/-- The higher homotopy groups vanish if they vanish on the original space. -/
theorem aspherical [AsphericalSpace Y] : AsphericalSpace (Space d) :=
  CWComplexes.asphericalSpace_of_homotopyEquiv (projectionEquiv d)

/-- A nontrivial element of finite order survives in the fundamental group. -/
theorem not_torsionFree (h : ¬TorsionFreeFundamentalGroupSpace Y) :
    ¬TorsionFreeFundamentalGroupSpace (Space d) :=
  mt (CWComplexes.torsionFreeFundamentalGroupSpace_iff_of_homotopyEquiv (projectionEquiv d)).mp h

private theorem mem_of_section {u : Set (Space d)} (hu : IsOpen u) (x : Space d)
    (hx : sectionMap d (project x) ∈ u) : x ∈ u := by
  have h : x ⤳ sectionMap d (project x) := inducing.specializes_iff.mp specializes_rfl
  exact h.mem_open hu hx

/-- The pullback of a point-finite refinement on the original space is point-finite. -/
theorem metacompact [MetacompactSpace Y] : MetacompactSpace (Space d) := by
  refine ⟨fun U ho hc ↦ ?_⟩
  obtain ⟨V, hVo, hVc, hVf, hVU⟩ := MetacompactSpace.pointFinite_refinement
    ((fun u ↦ sectionMap d ⁻¹' u) '' U)
    (by rintro _ ⟨u, hu, rfl⟩; exact (ho u hu).preimage section_continuous)
    (by rw [sUnion_image, ← preimage_sUnion, hc, preimage_univ])
  refine ⟨range fun v : V ↦ project (d := d) ⁻¹' (v : Set Y), ?_, ?_, ?_, ?_⟩
  · rintro _ ⟨v, rfl⟩
    exact (hVo _ v.property).preimage inducing.continuous
  · rw [sUnion_range, ← preimage_iUnion, ← sUnion_eq_iUnion, hVc, preimage_univ]
  · intro x
    apply Set.Finite.of_finite_image (f := Subtype.val) _ Subtype.val_injective.injOn
    apply ((hVf (project x)).image (fun v : V ↦ project (d := d) ⁻¹' (v : Set Y))).subset
    rintro _ ⟨⟨_, ⟨v, rfl⟩⟩, hx, rfl⟩
    exact ⟨v, hx, rfl⟩
  · rintro _ ⟨v, rfl⟩
    obtain ⟨_, ⟨u, hu, rfl⟩, hsub⟩ := hVU _ v.property
    exact ⟨u, hu, fun x hx ↦ mem_of_section (ho _ hu) x (hsub hx)⟩

/-- Pulling an indexed shrinking back along the projection preserves its order bound. -/
theorem dimension [DimAtMostOneSpace Y] : DimAtMostOneSpace (Space d) := by
  refine ⟨fun m U ho hc ↦ ?_⟩
  obtain ⟨V, hVo, hVU, hVc, hVm⟩ := DimAtMostOneSpace.out m (fun i ↦ sectionMap d ⁻¹' U i)
    (fun i ↦ (ho i).preimage section_continuous) (by rw [← preimage_iUnion, hc, preimage_univ])
  exact ⟨fun i ↦ project ⁻¹' V i, fun i ↦ (hVo i).preimage inducing.continuous,
    fun i x hx ↦ mem_of_section (ho i) x (hVU i hx),
    by rw [← preimage_iUnion, hVc, preimage_univ], fun x ↦ hVm (project x)⟩

end TopologyByExample.PaintedCopies
