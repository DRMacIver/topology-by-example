/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Spaces.IrregularLattice
public import TopologyByExample.Theorems.Collectionwise
public import TopologyByExample.Theorems.TwoDiscreteLayers
public import TopologyByExample.Theorems.PolishSpacesCore
public import TopologyByExample.Theorems.SemilatticeSeedCompletions

/-!
# Two open charts of the irregular lattice

Away from the corner there is a clopen basis. Removing the horizontal axis
instead leaves a space with just one nonisolated point. The two charts give
a cover of order at most two after refining in each chart separately.

Written with OpenAI Codex (GPT-6) under the direction of Evgenii Pavlov.
-/

open Set Topology TopologicalSpace

namespace TopologyByExample.IrregularLattice

private def grid : Set IrregularLattice := {x | ∃ i k, x = iso i k}

private theorem open_grid {x} (hx : x ∈ grid) : IsOpen ({x} : Set IrregularLattice) := by
  obtain ⟨i,k,rfl⟩ := hx
  exact isOpen_singleton_iso i k

/-- A cozero complement can be formed using only isolated grid points. -/
public theorem cozero : CozeroComplementedSpace IrregularLattice := by
  refine TwoDiscreteLayers.cozero (to_countable grid) (fun _ hx ↦ open_grid hx) ?_
  intro x
  rw [mem_closure_iff]
  intro U ho hx
  cases x with
  | corner =>
    obtain ⟨N, _, hn⟩ := hasBasis_nhds_corner.mem_iff.mp (ho.mem_nhds hx)
    exact ⟨iso N N, hn ⟨le_rfl, le_rfl⟩, N, N, rfl⟩
  | base i =>
    obtain ⟨M, _, hm⟩ := (hasBasis_nhds_base i).mem_iff.mp (ho.mem_nhds hx)
    exact ⟨iso i M, hm ⟨rfl, le_rfl⟩, i, M, rfl⟩
  | iso i k => exact ⟨_, hx, i, k, rfl⟩

/-- The axis including the corner has no disjoint open expansion. -/
public theorem not_collectionwiseHausdorff : ¬ CollectionwiseHausdorffSpace IrregularLattice := by
  intro h
  have hc : IsClosed gridᶜ := isOpen_compl_iff.mp (by
    rw [compl_compl]
    exact isOpen_iff_forall_mem_open.mpr fun x hx ↦
      ⟨{x}, singleton_subset_iff.mpr hx, open_grid hx, rfl⟩)
  have hd : IsDiscrete gridᶜ := by
    apply isDiscrete_iff_forall_mem_exists_isOpen.mpr
    rintro (_ | i | ⟨i,k⟩) hx
    · refine ⟨cornerNhd 0, isOpen_cornerNhd 0, ?_⟩
      ext y
      cases y <;> simp [grid]
    · refine ⟨baseNhd i 0, isOpen_baseNhd i 0, ?_⟩
      ext y
      cases y <;> simp [grid]
    · exact (hx ⟨i,k,rfl⟩).elim
  obtain ⟨U, ho, hm, hp⟩ := h.expand _ hc hd
  let c : ↥(gridᶜ) := ⟨corner, by simp [grid]⟩
  obtain ⟨N, _, hn⟩ := hasBasis_nhds_corner.mem_iff.mp ((ho c).mem_nhds (hm c))
  let b : ↥(gridᶜ) := ⟨base N, by simp [grid]⟩
  obtain ⟨M, _, hM⟩ := (hasBasis_nhds_base N).mem_iff.mp ((ho b).mem_nhds (hm b))
  exact disjoint_left.mp (hp (show c ≠ b by simp [c,b,Subtype.ext_iff]))
    (hn (iso_mem_cornerNhd.mpr ⟨le_rfl, le_max_left N M⟩))
    (hM (iso_mem_baseNhd.mpr ⟨rfl, le_max_right N M⟩))

private theorem away : ZeroDimensionalSpace (↥({corner}ᶜ : Set IrregularLattice)) := by
  rw [zeroDimensionalSpace_iff_isTopologicalBasis_isClopen]
  refine isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ h.2) ?_
  rintro ⟨x,hx⟩ V hv hV
  obtain ⟨U,ho,rfl⟩ := isOpen_induced_iff.mp hV
  have hu : x ∈ U := hv
  cases x with
  | corner => exact (hx rfl).elim
  | base i =>
    obtain ⟨M, _, hm⟩ := (hasBasis_nhds_base i).mem_iff.mp (ho.mem_nhds hu)
    have cl : IsClopen (baseNhd i M) := ⟨isClosed_baseNhd i M, isOpen_baseNhd i M⟩
    exact ⟨_, cl.preimage continuous_subtypeVal, (base_mem_baseNhd (M := M)).mpr rfl,
      preimage_mono hm⟩
  | iso i k =>
    have cl : IsClopen ({iso i k} : Set IrregularLattice) :=
      ⟨isClosed_singleton_iso i k, isOpen_singleton_iso i k⟩
    exact ⟨_, cl.preimage continuous_subtypeVal, rfl, preimage_mono (singleton_subset_iff.mpr hu)⟩

private theorem quadrant : ZeroDimensionalSpace (cornerNhd 0) := by
  have hi (x : cornerNhd 0) (h : x.val ≠ corner) : IsOpen ({x} : Set (cornerNhd 0)) := by
    rcases x with ⟨_ | i | ⟨i,k⟩,hx⟩
    · exact (h rfl).elim
    · exact (base_notMem_cornerNhd hx).elim
    · convert (isOpen_singleton_iso i k).preimage
        (continuous_subtypeVal (p := (· ∈ cornerNhd 0))) using 1
      ext y
      simp [Subtype.ext_iff]
  rw [zeroDimensionalSpace_iff_isTopologicalBasis_isClopen]
  refine isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ h.2) ?_
  intro x U hx hu
  by_cases he : x.val = corner
  · refine ⟨U, ⟨isOpen_compl_iff.mp ?_, hu⟩, hx, Subset.rfl⟩
    refine isOpen_iff_forall_mem_open.mpr fun y hy ↦
      ⟨{y}, singleton_subset_iff.mpr hy, hi y ?_, rfl⟩
    exact fun h ↦ hy ((Subtype.ext (he.trans h.symm) : x = y) ▸ hx)
  · exact ⟨{x}, ⟨isClosed_singleton, hi x he⟩, rfl, singleton_subset_iff.mpr hx⟩

/-- The two open zero-dimensional charts give covering dimension at most one. -/
public theorem dimAtMostOne : DimAtMostOneSpace IrregularLattice := by
  have := away
  have := quadrant
  refine ⟨SemilatticeSeedCompletions.coveringDimLe_of_two_open_cover
    (isOpen_cornerNhd 0) (isClosed_singleton (x := corner)).isOpen_compl ?_
    (PolishSpaces.zeroDimensional_lindelof_coveringDimLe_zero)
    (PolishSpaces.zeroDimensional_lindelof_coveringDimLe_zero)⟩
  exact eq_univ_of_forall fun x ↦ or_iff_not_imp_right.mpr fun h ↦ by
    have hx : x = corner := not_not.mp h
    exact hx.symm ▸ corner_mem_cornerNhd

end TopologyByExample.IrregularLattice
