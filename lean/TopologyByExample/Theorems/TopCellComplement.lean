/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CWCompactTheorems
import TopologyByExample.Theorems.CWComplexExclusions
public import TopologyByExample.Theorems.CWComplexOfClosed
import TopologyByExample.Spaces.CWConnectedSumSphere
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Separating one top cell from a compact CW complex

The complement of an open top cell has its own CW structure.
Its characteristic disk gives the attaching data in the original space.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Metric Topology

namespace TopologyByExample.CWComplexes

open CWConnectedSum

variable {X : Type} [TopologicalSpace X] [T2Space X]

private theorem exterior_cw [cw : CWComplex (univ : Set X)] {n : ℕ} (i : cw.cell n)
    (ho : IsOpen (cwOpenCell n i)) :
    Nonempty (CWComplex (cwOpenCell n i)ᶜ) := by
  let A := (cwOpenCell n i)ᶜ
  let I (m) := {j : cw.cell m | cwOpenCell m j ⊆ A}
  have hcov : (⋃ m, ⋃ j : I m, cwOpenCell m j.val) = A := by
    refine Subset.antisymm (iUnion₂_subset fun m j ↦ j.property) ?_
    intro x hx
    have hx' := (CWComplex.iUnion_openCell_eq_complex (C := (univ : Set X))).symm.subset
      (mem_univ x)
    obtain ⟨m,j,hj⟩ := mem_iUnion₂.mp hx'
    have hne : (⟨m,j⟩ : Σ k, cw.cell k) ≠ ⟨n,i⟩ := by
      rintro h
      obtain ⟨rfl, he⟩ := Sigma.mk.inj_iff.mp h
      exact hx ((eq_of_heq he) ▸ hj)
    have he : j ∈ I m := fun _ h ↦ disjoint_left.mp
      (cw.pairwiseDisjoint' (mem_univ ⟨m,j⟩) (mem_univ ⟨n,i⟩) hne) h
    exact mem_iUnion₂.mpr ⟨m, ⟨j,he⟩, hj⟩
  have hclosed (m) (j : I m) : cwClosedCell m j.val ⊆ A := by
    rw [cwClosedCell, ← RelCWComplex.closure_openCell_eq_closedCell]
    exact closure_minimal j.property ho.isClosed_compl
  let B := CWComplex.Subcomplex.mk' univ A I hclosed hcov
  exact ⟨inferInstanceAs (CWComplex (B : Set X))⟩

/-- A nonempty compact CW complex is obtained by attaching one closed
disk to a closed subset that is itself a CW complex if nonempty. -/
theorem exists_top_cell [Nonempty X] [h : CWComplexSpace X] [CompactSpace X] :
    ∃ (d : ℕ) (A : Set X), Nonempty (CellAttach X A d) ∧ (A.Nonempty → CWComplexSpace A) := by
  classical
  let cw := h.cw.some
  let : CWComplex (univ : Set X) := cw
  have hc := cw_compact_finiteCells (X := X)
  rw [CWComplex.finite_iff_finite_cells] at hc
  let := Fintype.ofFinite (Σ n, cw.cell n)
  obtain ⟨x⟩ := (inferInstance : Nonempty X)
  have hx := (CWComplex.iUnion_openCell_eq_complex (C := (univ : Set X))).symm.subset
    (mem_univ x)
  obtain ⟨m,j,-⟩ := mem_iUnion₂.mp hx
  have : Nonempty (Σ n, cw.cell n) := ⟨⟨m,j⟩⟩
  obtain ⟨⟨n,i⟩, -, hmax⟩ := (Finset.univ : Finset (Σ n, cw.cell n)).exists_max_image
    Sigma.fst Finset.univ_nonempty
  have hh (k) (hk : n < k) : IsEmpty (cw.cell k) :=
    ⟨fun j ↦ (hmax ⟨k,j⟩ (Finset.mem_univ _)).not_gt hk⟩
  have ho := (cw_openCell_isOpen_of_maxDim hh i).1
  let A := (cwOpenCell n i)ᶜ
  refine ⟨n, A, ⟨attachOfMap ho.isClosed_compl _ (cw.continuousOn n i) ?_ ?_⟩, ?_⟩
  · have hb := (cw.map n i).bijOn
    rw [← PartialEquiv.image_source_eq_target, cw.source_eq] at hb
    rwa [show Aᶜ = cwOpenCell n i from compl_compl _]
  · intro v hv
    exact disjoint_left.mp
      (CWComplex.disjoint_skeletonLT_openCell (C := (univ : Set X)) (j := i) le_rfl)
      (CWComplex.cellFrontier_subset_skeletonLT (C := (univ : Set X)) n i ⟨v,hv,rfl⟩)
  · rintro ⟨a,ha⟩
    let := (exterior_cw i ho).some
    exact cwComplexSpaceOfClosed ho.isClosed_compl a ha

assert_standard_axioms exists_top_cell

end TopologyByExample.CWComplexes
