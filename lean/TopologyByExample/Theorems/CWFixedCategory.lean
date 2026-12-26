/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CWComplexExclusionsBase
public import TopologyByExample.Theorems.CWFixedCategoryEscape
import TopologyByExample.Theorems.CWNormal
import TopologyByExample.Theorems.PolishSpacesCore
import all TopologyByExample.Spaces.StarMetrization

/-!
# The fixed-point property, Baire category and the interiors of cells

A dense set of points with compact neighbourhoods suffices for the
Baire property in a Hausdorff space. For a CW-complex this criterion
admits a converse. The closed skeleta cover the space, and in each open
patch of a finite-dimensional skeleton one can find an open patch of
a single cell. Thus the Baire property is equivalent to density of the
union of the ambient interiors of the open cells. The skeleta absorb
compact sets, so the fixed-point property forces this density. Meagreness
is equivalent to having no point with a compact neighbourhood.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.CWComplexes

variable {X : Type*} [TopologicalSpace X]

section Cells

variable [T2Space X] [cw : CWComplex (univ : Set X)]

/-- A compact subset lies in every sufficiently high skeleton. -/
theorem cw_eventually_subset_skeleton {K : Set X} (hk : IsCompact K) :
    ∀ᶠ n : ℕ in atTop, K ⊆ CWComplex.skeleton (univ : Set X) n := by
  obtain ⟨m, hm⟩ := ((cw_isCompact_finite_openCells hk).image Sigma.fst).bddAbove
  filter_upwards [eventually_ge_atTop m] with n hn
  intro x hx
  have hcov : (⋃ k, ⋃ i : cw.cell k, cwOpenCell k i) = (univ : Set X) :=
    CWComplex.iUnion_openCell_eq_complex (C := (univ : Set X))
  obtain ⟨k, i, hi⟩ := mem_iUnion₂.mp (hcov.symm ▸ mem_univ x :
    x ∈ ⋃ k, ⋃ i : cw.cell k, cwOpenCell k i)
  have hkn : k ≤ n := (show k ≤ m from hm ⟨⟨k, i⟩, ⟨x, hx, hi⟩, rfl⟩).trans hn
  exact CWComplex.mem_skeleton_iff.mpr ⟨k, by exact_mod_cast hkn, i, hi⟩

/-- In a nonempty ambient open set contained in one skeleton, an open
cell of the largest dimension present has nonempty ambient interior. -/
theorem cw_exists_cell_interior_of_subset_skeleton {U : Set X} (hu : IsOpen U)
    (hne : U.Nonempty) {n : ℕ} (hs : U ⊆ CWComplex.skeleton (univ : Set X) n) :
    ∃ m, ∃ i : cw.cell m, (U ∩ interior (cwOpenCell m i)).Nonempty := by
  classical
  let dims := {m : ℕ | ∃ j : cw.cell m, (U ∩ cwOpenCell m j).Nonempty}
  have hb : BddAbove dims := by
    refine ⟨n, fun m ⟨j, y, hy, hj⟩ ↦ le_of_not_gt fun hgt ↦ ?_⟩
    exact disjoint_left.mp (CWComplex.disjoint_skeleton_openCell
      (C := (univ : Set X)) (j := j) (by exact_mod_cast hgt)) (hs hy) hj
  obtain ⟨x, hx⟩ := hne
  obtain ⟨k, _, j, hj⟩ := CWComplex.mem_skeleton_iff.mp (hs hx)
  have hd : dims.Nonempty := ⟨k, j, x, hx, hj⟩
  obtain ⟨i, y, hy⟩ := Nat.sSup_mem hd hb
  have ho : IsOpen (U ∩ cwOpenCell (sSup dims) i) :=
    open_inter_of_max hu i fun m j h ↦ le_csSup hb ⟨j, h⟩
  exact ⟨_, i, y, hy.1, interior_maximal inter_subset_right ho hy⟩

/-- A CW-complex of second category has an open cell with nonempty
interior in the whole space. -/
theorem cw_exists_cell_interior_of_secondCategory (h : ¬ IsMeagre (univ : Set X)) :
    ∃ m, ∃ i : cw.cell m, (interior (cwOpenCell m i)).Nonempty := by
  let F (n : ℕ) : Set X := CWComplex.skeleton (univ : Set X) n
  have hne : ∃ n, (interior (F n)).Nonempty := by
    by_contra! hn
    have hu : (⋃ n, F n) = univ :=
      CWComplex.iUnion_skeleton_eq_complex (C := (univ : Set X))
    apply h
    rw [← hu]
    refine isMeagre_iUnion fun n ↦ IsNowhereDense.isMeagre ?_
    have hc : IsClosed (F n) := (CWComplex.skeleton (univ : Set X) n).closed'
    rw [IsNowhereDense, hc.closure_eq]
    exact hn n
  obtain ⟨n, hn⟩ := hne
  obtain ⟨m, i, x, _, hx⟩ := cw_exists_cell_interior_of_subset_skeleton
    isOpen_interior hn (n := n) interior_subset
  exact ⟨m, i, x, hx⟩

/-- Density of the interiors of the closed skeleta forces density of
the ambient interiors of individual open cells. -/
theorem cw_dense_cell_interiors_of_dense_skeleton_interiors
    (h : Dense (⋃ n : ℕ, interior (CWComplex.skeleton (univ : Set X) n : Set X))) :
    Dense (⋃ m, ⋃ i : cw.cell m, interior (cwOpenCell m i)) := by
  refine dense_iff_inter_open.mpr fun U hu hne ↦ ?_
  obtain ⟨x, hx, hs⟩ := dense_iff_inter_open.mp h U hu hne
  obtain ⟨n, hn⟩ := mem_iUnion.mp hs
  obtain ⟨m, i, y, hy, hi⟩ := cw_exists_cell_interior_of_subset_skeleton
    (hu.inter isOpen_interior) ⟨x, hx, hn⟩ (n := n) (inter_subset_right.trans interior_subset)
  exact ⟨y, hy.1, mem_iUnion₂.mpr ⟨m, i, hi⟩⟩

omit [T2Space X] in
/-- The corresponding closed cell is a compact neighbourhood at
each point of this union. -/
private theorem cell_interior_subset_compact_nhds :
    (⋃ m, ⋃ i : cw.cell m, interior (cwOpenCell m i)) ⊆ {x : X | ∃ K ∈ 𝓝 x, IsCompact K} := by
  intro x hx
  obtain ⟨n, i, hi⟩ := mem_iUnion₂.mp hx
  exact ⟨cwClosedCell n i, mem_of_superset (mem_interior_iff_mem_nhds.mp hi)
    (CWComplex.openCell_subset_closedCell _ _), CWComplex.isCompact_closedCell⟩

/-- A CW-complex is Baire exactly when the ambient interiors of the
open cells have dense union. -/
theorem cw_baire_iff_dense_cell_interiors :
    BaireSpace X ↔ Dense (⋃ m, ⋃ i : cw.cell m, interior (cwOpenCell m i)) := by
  constructor
  · intro h
    refine cw_dense_cell_interiors_of_dense_skeleton_interiors ?_
    exact dense_iUnion_interior_of_closed
      (fun n : ℕ ↦ (CWComplex.skeleton (univ : Set X) n).closed')
      (CWComplex.iUnion_skeleton_eq_complex (C := (univ : Set X)))
  · exact fun h ↦ baireSpace_of_dense_compact_nhds (h.mono cell_interior_subset_compact_nhds)

end Cells

/-- A CW-complex is Baire precisely when the points with compact
neighbourhoods form a dense set. -/
theorem cw_baire_iff_dense_compact_nhds [h : CWComplexSpace X] :
    BaireSpace X ↔ Dense {x : X | ∃ K ∈ 𝓝 x, IsCompact K} := by
  have : T2Space X := h.t2
  obtain ⟨cw⟩ := h.cw
  let : CWComplex (univ : Set X) := cw
  exact ⟨fun hb ↦ (cw_baire_iff_dense_cell_interiors.mp hb).mono
    cell_interior_subset_compact_nhds, baireSpace_of_dense_compact_nhds⟩

/-- A CW-complex of second category has a point with a compact neighbourhood. -/
theorem cw_not_nowhereLocallyCompact_of_secondCategory [h : CWComplexSpace X]
    (hn : ¬ IsMeagre (univ : Set X)) : ¬ NowhereLocallyCompactSpace X := by
  have : T2Space X := h.t2
  obtain ⟨cw⟩ := h.cw
  let : CWComplex (univ : Set X) := cw
  obtain ⟨n, i, x, hx⟩ := cw_exists_cell_interior_of_secondCategory hn
  exact fun hw ↦ nowhereLocallyCompactSpace_iff_no_compact_nhds.mp hw x
    (cell_interior_subset_compact_nhds (mem_iUnion₂.mpr ⟨n, i, hx⟩))

/-- A CW-complex is meagre exactly when it is nowhere locally compact. -/
theorem cw_isMeagre_iff_nowhereLocallyCompact [h : CWComplexSpace X] :
    IsMeagre (univ : Set X) ↔ NowhereLocallyCompactSpace X := by
  have : T2Space X := h.t2
  exact ⟨nowhereLocallyCompact_of_isMeagre_univ, fun hw ↦
    by_contra fun hn ↦ cw_not_nowhereLocallyCompact_of_secondCategory hn hw⟩

/-- Every CW-complex with the fixed-point property is a Baire space. -/
theorem cw_fixedPointProperty_baire [h : CWComplexSpace X] [FixedPointProperty X] :
    BaireSpace X := by
  have : T2Space X := h.t2
  have : PerfectlyNormalSpace X := cw_perfectlyNormal
  have : SequentialSpace X := cw_sequential
  have : LocallyPathConnectedSpace X := cw_locallyPathConnected
  obtain ⟨cw⟩ := h.cw
  let : CWComplex (univ : Set X) := cw
  refine cw_baire_iff_dense_cell_interiors.mpr
    (cw_dense_cell_interiors_of_dense_skeleton_interiors ?_)
  exact FixedPointProperty.dense_iUnion_interior_of_absorbs_compact
    (fun n : ℕ ↦ (CWComplex.skeleton (univ : Set X) n).closed')
    (fun _ ↦ cw_eventually_subset_skeleton)

/-- A CW-complex with the fixed-point property is of second category. -/
theorem cw_fixedPointProperty_secondCategory [CWComplexSpace X] [FixedPointProperty X] :
    ¬ IsMeagre (univ : Set X) := by
  have := PolishSpaces.nonempty_of_fixedPointProperty (X := X)
  have := cw_fixedPointProperty_baire (X := X)
  exact not_isMeagre_of_isOpen isOpen_univ univ_nonempty

end TopologyByExample.CWComplexes
