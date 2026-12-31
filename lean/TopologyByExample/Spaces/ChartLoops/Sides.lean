/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ChartLoops.Order
public import Mathlib.Analysis.Convex.Contractible
public import Mathlib.Topology.Connected.LocallyPathConnected

/-!
# The two open sides of each centred chart

Removing its central fibre gives two open contractible rectangles.
Each meets the initial chart because every horizontal interval
contains an upper abscissa.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.ChartLoops

namespace Rudin

open RudinManifold RudinManifold.Panel

/-- Horizontal intervals on either side of the centre. -/
def half (x : I) : Bool → Set I
  | false => Iio x
  | true => Ioi x

/-- The two rectangular parts of a chart. -/
def region (x : I) (b : Bool) := half x b ×ˢ (Set.univ : Set I)

/-- Each half-square is open. -/
theorem open_region (x : I) (b : Bool) : IsOpen (region x b) := by
  cases b
  · exact isOpen_Iio.prod isOpen_univ
  exact isOpen_Ioi.prod isOpen_univ

/-- Each interval is homeomorphic to an ordinary open real interval. -/
theorem contractible_half (x : I) (b : Bool) : ContractibleSpace (half x b) := by
  apply (IsEmbedding.subtypeVal.homeomorphImage (half x b)).contractibleSpace_iff.mpr
  cases b
  · have he : Subtype.val '' (half x false) = Ioo (0 : ℝ) x.val := by
      refine Subset.antisymm (image_subset_iff.mpr fun y hy ↦ ⟨y.property.1, hy⟩) ?_
      intro y hy
      exact ⟨⟨y, hy.1, hy.2.trans x.property.2⟩, hy.2, rfl⟩
    rw [he]
    exact (convex_Ioo _ _).contractibleSpace (nonempty_Ioo.mpr x.property.1)
  have he : Subtype.val '' (half x true) = Ioo x.val (1 : ℝ) := by
    refine Subset.antisymm (image_subset_iff.mpr fun y hy ↦ ⟨hy, y.property.2⟩) ?_
    intro y hy
    exact ⟨⟨y, x.property.1.trans hy.1, hy.2⟩, hy.1, rfl⟩
  rw [he]
  exact (convex_Ioo _ _).contractibleSpace (nonempty_Ioo.mpr x.property.2)

/-- Contractibility of the two half-squares. -/
theorem contractible_region (x : I) (b : Bool) : ContractibleSpace (region x b) := by
  have : ContractibleSpace I := (convex_Ioo (0 : ℝ) 1).contractibleSpace ⟨mid, mid.property⟩
  have := contractible_half x b
  have := (Homeomorph.Set.univ I).contractibleSpace
  exact (Homeomorph.Set.prod (half x b) (Set.univ : Set I)).contractibleSpace

namespace Atlas

variable {X : Type} [TopologicalSpace X] (A : Atlas X)

/-- Image of a half-square in the manifold. -/
def side (i : Stage) (b : Bool) := A.chart i '' region (stage.symm i) b

/-- The overlap of a chart with the earlier union consists of its two sides. -/
theorem overlap (i : Stage) :
    range (A.chart i) ∩ (⋃ j < (i : WithBot Stage), range (A.chart j)) =
      A.side i false ∪ A.side i true := by
  have eq : A.side i false ∪ A.side i true =
      A.chart i '' {d : D | d.1 ≠ stage.symm i} := by
    unfold side
    rw [← image_union]
    congr 1
    ext d
    simp only [mem_union, region, half, mem_prod, mem_Iio, mem_Ioi, mem_univ, and_true,
      mem_ofPred_eq, ne_iff_lt_or_gt]
  rw [eq]
  refine Subset.antisymm ?_ ?_
  · rintro z ⟨⟨⟨x, y⟩, rfl⟩, h⟩
    obtain ⟨j, hj, he⟩ := mem_iUnion₂.mp h
    exact ⟨(x, y), fun hx ↦ A.fresh y hj (show A.chart i (stage.symm i, y) ∈ _
      from (show x = stage.symm i from hx) ▸ he), rfl⟩
  rintro z ⟨⟨x, y⟩, h, rfl⟩
  exact ⟨mem_range_self _, A.old h y⟩

/-- The sides meet the initial chart. -/
theorem meets (i : Stage) (b : Bool) : (A.side i b ∩ range (A.chart ⊥)).Nonempty := by
  suffices ∃ x ∈ half (stage.symm i) b, (A.face (key i) x).1 = false by
    obtain ⟨x, hx, h⟩ := this
    exact ⟨_, ⟨(x, mid), ⟨hx, mem_univ _⟩, rfl⟩, A.mem_root h mid⟩
  cases b
  · obtain ⟨a, ha⟩ := exists_lt (stage.symm i)
    obtain ⟨x, hx, he⟩ := (A.good (key i)).gap ha
    exact ⟨x, hx.2, he⟩
  obtain ⟨a, ha⟩ := exists_gt (stage.symm i)
  obtain ⟨x, hx, he⟩ := (A.good (key i)).gap ha
  exact ⟨x, hx.1, he⟩

/-- The well-ordered chart cover attached to either atlas. -/
def cover : Cover X Stage where
  U i := range (A.chart i)
  isOpen i := (A.open_chart i).isOpen_range
  covers := A.covers
  contractible i := by
    have : ContractibleSpace I :=
      (convex_Ioo (0 : ℝ) 1).contractibleSpace ⟨mid, mid.property⟩
    exact (A.open_chart i).isEmbedding.toHomeomorph.symm.contractibleSpace
  side := A.side
  open_side i b := (A.open_chart i).isOpenMap _ (open_region _ b)
  contractible_side i b := by
    have := contractible_region (stage.symm i) b
    exact ((A.open_chart i).isEmbedding.homeomorphImage _).symm.contractibleSpace
  disjoint i := by
    apply disjoint_image_of_injective (A.open_chart i).injective
    exact disjoint_left.mpr fun d h₁ h₂ ↦ (show d.1 < stage.symm i from h₁.1).not_ge
      (show stage.symm i < d.1 from h₂.1).le
  overlap := A.overlap
  meets := A.meets

include A in
/-- Path components of open sets are neighbourhoods, as can be checked
in any chart. -/
theorem local_paths : LocallyPathConnectedSpace X := by
  have : LocallyPathConnectedSpace I := (convex_Ioo (0 : ℝ) 1).locallyPathConnectedSpace
  refine locallyPathConnectedSpace_iff_pathComponentIn_mem_nhds.mpr fun z U hU hz ↦ ?_
  obtain ⟨i, d, rfl⟩ := A.covers z
  have h := (A.open_chart i).continuous
  have hd := pathComponentIn_mem_nhds
    ((hU.preimage h).mem_nhds (show d ∈ A.chart i ⁻¹' U from hz))
  refine mem_of_superset ((A.open_chart i).isOpenMap.image_mem_nhds hd) ?_
  rintro _ ⟨a, ha, rfl⟩
  exact ((show JoinedIn (A.chart i ⁻¹' U) d a from ha).map h.continuousOn).mono
    (image_preimage_subset _ _)

end Atlas

end Rudin

end TopologyByExample.ChartLoops
