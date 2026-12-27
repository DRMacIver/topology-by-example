/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FeebleRegularDiagonal
public import TopologyByExample.Theorems.Consolidated.GeneralLayer031
public import TopologyByExample.Theorems.Submetrizable

/-!
# Regular diagonals under semiregularization

Regular open sets in the square are unchanged by semiregularizing
both factors. In particular, every feebly compact space with a regular
Gδ diagonal has a compact metrizable semiregularization.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology Filter TopologicalSpace

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

namespace Semireg

/-- The regular open sets of the original space are still regular open
in the semiregularization. -/
theorem semiregularSpace : SemiregularSpace (Semireg X) := by
  refine ⟨isTopologicalBasis_of_isOpen_of_nhds (fun _ hs ↦ IsRegularOpen.isOpen hs) ?_⟩
  intro x A hx ha
  obtain ⟨U, hu, hxu, hsub⟩ := mem_nhds_iff.mp (ha.mem_nhds hx)
  let V := ofSemireg ⁻¹' interior (closure U)
  refine ⟨V, Subset.antisymm ?_ (isOpen_interior_closure hu).subset_interior_closure, hxu, hsub⟩
  have ho : IsOpen (toSemireg ⁻¹' interior (closure V)) :=
    isOpen_interior.preimage continuous_toSemireg
  have hle : toSemireg ⁻¹' interior (closure V) ⊆ closure U := fun _ h ↦
    closure_minimal interior_subset isClosed_closure
      (closure_subset_closure isOpen_interior (interior_subset h))
  exact fun x hx ↦ interior_maximal hle ho (show ofSemireg x ∈ toSemireg ⁻¹' interior (closure V)
    from hx)

/-- A regular open subset of the square is open after semiregularizing
the two factors. -/
theorem isOpen_square {U : Set (X × X)} (hu : IsRegularOpen U) :
    IsOpen (Prod.map ofSemireg ofSemireg ⁻¹' U) := by
  refine isOpen_iff_mem_nhds.mpr ?_
  rintro ⟨x, y⟩ hp
  obtain ⟨A, B, ha, hb, hxa, hyb, hsub⟩ := isOpen_prod_iff.mp hu.isOpen
    (ofSemireg x) (ofSemireg y) hp
  have hle : interior (closure A) ×ˢ interior (closure B) ⊆ U := by
    refine (interior_maximal ?_ (isOpen_interior.prod isOpen_interior)).trans
      (isRegularOpen_iff.mp hu).subset
    apply Subset.trans _ (closure_mono hsub)
    rw [closure_prod_eq]
    exact prod_mono interior_subset interior_subset
  exact mem_nhds_prod_iff.mpr ⟨_, interior_closure_mem_nhds ha hxa,
    _, interior_closure_mem_nhds hb hyb, fun _ h ↦ hle h⟩

/-- A regular diagonal remains regular Gδ in the semiregularization. -/
theorem regularGDeltaDiagonal (h : RegularGDeltaDiagonal X) :
    RegularGDeltaDiagonal (Semireg X) := by
  let f := Prod.map (ofSemireg (X := X)) (ofSemireg (X := X))
  let F (U : Set (X × X)) := f ⁻¹' interior (closure U)
  obtain ⟨W, hc, ho, he⟩ := h
  have hd (U) (hU : U ∈ W) : diagonal (Semireg X) ⊆ F U :=
    fun p hp ↦ (ho U hU).1.subset_interior_closure ((ho U hU).2 (congrArg ofSemireg hp))
  refine ⟨F '' W, hc.image _, forall_mem_image.mpr (fun U hU ↦
    ⟨isOpen_square (isRegularOpen_interior_closure U), hd U hU⟩), Subset.antisymm ?_ ?_⟩
  · intro p hp
    suffices f p ∈ diagonal X from this
    refine he.subset (mem_iInter₂.mpr fun U hU ↦ ?_)
    have hr : IsRegularOpen (closure U)ᶜ := by
      rw [isRegularOpen_iff, closure_compl, interior_compl]
      exact congrArg compl ((closure_minimal interior_subset isClosed_closure).antisymm
        (closure_mono (ho U hU).1.subset_interior_closure))
    have hcl : IsClosed (f ⁻¹' closure U) := isOpen_compl_iff.mp
      (by rw [← preimage_compl]; exact isOpen_square hr)
    exact closure_minimal (preimage_mono interior_subset) hcl
      (mem_iInter₂.mp hp _ (mem_image_of_mem _ hU))
  intro p hp
  refine mem_iInter₂.mpr ?_
  rintro _ ⟨U, hU, rfl⟩
  exact subset_closure (hd U hU hp)

/-- Compactness in the coarser topology gives finite covers by closures. -/
theorem quasiHClosed [CompactSpace (Semireg X)] : QuasiHClosedSpace X := by
  intro 𝒰 ho hc
  let F (U : Set X) := ofSemireg ⁻¹' interior (closure U)
  have hcov : univ ⊆ ⋃ U ∈ 𝒰, F U := by
    intro x _
    obtain ⟨U, hU, hx⟩ := mem_sUnion.mp (show ofSemireg x ∈ ⋃₀ 𝒰 by rw [hc]; trivial)
    exact mem_iUnion₂.mpr ⟨U, hU, (ho U hU).subset_interior_closure hx⟩
  obtain ⟨s, hs, hf, hh⟩ := isCompact_univ.elim_finite_subcover_image
    (fun U hU ↦ isOpen_interior_closure (ho U hU)) hcov
  refine ⟨s, hs, hf, fun x ↦ ?_⟩
  obtain ⟨U, hU, hx⟩ := mem_iUnion₂.mp (hh (mem_univ (toSemireg x)))
  exact ⟨U, hU, interior_subset hx⟩

end Semireg

namespace RegularGDeltaDiagonal

/-- Semiregularization gives a compact metrizable topology on the same set. -/
theorem compact_semireg (hf : FeeblyCompactSpace X) (h : RegularGDeltaDiagonal X) :
    CompactSpace (Semireg X) ∧ MetrizableSpace (Semireg X) := by
  have := Semireg.semiregularSpace (X := X)
  have hf' := hf.dense_image Semireg.continuous_toSemireg
    (Function.Surjective.denseRange fun x ↦ ⟨Semireg.ofSemireg x, rfl⟩)
  have hd := Semireg.regularGDeltaDiagonal h
  have := hd.closedPoints.t2
  have := hd.compact_of_semiregular hf'
  exact ⟨this, CompactHausdorff.compact_t2_gDelta_diagonal_metrizable hd.gdelta⟩

/-- A feebly compact space with a regular Gδ diagonal is submetrizable. -/
theorem submetrizable (hf : FeeblyCompactSpace X) (h : RegularGDeltaDiagonal X) :
    SubmetrizableSpace X := by
  refine ⟨⟨Semireg.instTopologicalSpace, ?_, (compact_semireg hf h).2⟩⟩
  exact fun U hU ↦ hU.preimage Semireg.continuous_toSemireg

/-- A feebly compact space with a regular Gδ diagonal is quasi-H-closed. -/
theorem quasiHClosed (hf : FeeblyCompactSpace X) (h : RegularGDeltaDiagonal X) :
    QuasiHClosedSpace X := by
  have := (compact_semireg hf h).1
  exact Semireg.quasiHClosed

end RegularGDeltaDiagonal

end TopologyByExample
