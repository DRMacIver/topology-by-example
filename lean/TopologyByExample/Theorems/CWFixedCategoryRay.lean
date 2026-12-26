/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CWFixedCategoryEscape
public import TopologyByExample.Theorems.CWComplexExclusionsBase
import Mathlib.Topology.TietzeExtension
import TopologyByExample.Theorems.CWFixedCategoryCompact
import TopologyByExample.Spaces.StarMetrization
import TopologyByExample.Theorems.CWNormal

/-!
# Recurrence of paths in CW-complexes with the fixed-point property

For any chain of paths in a normal Hausdorff k-space with the fixed-point
property some compact set meets infinitely many of the paths. In a
CW-complex one can take a single open cell in place of the compact set.

A compact-finite family of compact sets admits a continuous function with
arbitrarily prescribed lower bounds on those sets. Separate each set
from the union of the sets disjoint from it. The weighted sum of the
separators is continuous on the union, since its restriction to each
compact piece is a finite sum. Tietze's theorem extends it to the space.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- In a normal Hausdorff k-space, the members of a compact-finite family
of compact sets may be assigned arbitrary nonnegative lower bounds for
one continuous function. -/
theorem exists_continuous_majorant_of_compact_finite
    [T2Space X] [NormalSpace X] [CompactlyCoherentSpace X]
    {ι : Type*} {K : ι → Set X} (hk : ∀ i, IsCompact (K i))
    (hf : ∀ L : Set X, IsCompact L → {i | (L ∩ K i).Nonempty}.Finite)
    {w : ι → ℝ} (hw : ∀ i, 0 ≤ w i) :
    ∃ g : X → ℝ, Continuous g ∧ (∀ z, 0 ≤ g z) ∧ ∀ i, ∀ z ∈ K i, w i ≤ g z := by
  classical
  let F (i : ι) := ⋃ j : {j // Disjoint (K j) (K i)}, K j.val
  have hc (i : ι) : IsClosed (F i) := by
    refine isClosed_iUnion_of_compact_finite (fun j ↦ (hk j.val).isClosed) fun L hL ↦ ?_
    exact (hf L hL).preimage Subtype.val_injective.injOn
  have hd (i : ι) : Disjoint (F i) (K i) := disjoint_iUnion_left.mpr fun j ↦ j.property
  choose f hf0 hf1 hb using fun i ↦
    exists_continuous_zero_one_of_isClosed (hc i) (hk i).isClosed (hd i)
  let g (z : X) := ∑' i, w i * f i z
  let J (i : ι) := (hf _ (hk i)).toFinset
  have hJ (i j : ι) : j ∈ J i ↔ (K i ∩ K j).Nonempty := (hf _ (hk i)).mem_toFinset
  have hsum (i : ι) (z : X) (hz : z ∈ K i) : g z = ∑ j ∈ J i, w j * f j z := by
    refine tsum_eq_sum fun j hj ↦ ?_
    have hdis : Disjoint (K i) (K j) :=
      disjoint_iff_inter_eq_empty.mpr (not_nonempty_iff_eq_empty.mp (mt (hJ i j).mpr hj))
    exact mul_eq_zero_of_right _ (hf0 j (mem_iUnion.mpr ⟨⟨i, hdis⟩, hz⟩))
  have hg (i : ι) : ContinuousOn g (K i) := by
    have hc' : Continuous fun z ↦ ∑ j ∈ J i, w j * f j z :=
      continuous_finsetSum _ fun j _ ↦ continuous_const.mul (f j).continuous
    exact hc'.continuousOn.congr (hsum i)
  let A := ⋃ i, K i
  have hA : IsClosed A := isClosed_iUnion_of_compact_finite (fun i ↦ (hk i).isClosed) hf
  have hgA : ContinuousOn g A := by
    refine continuousOn_iff_isClosed.mpr fun T ht ↦ ?_
    have hp : IsClosed (g ⁻¹' T ∩ A) := by
      rw [show A = ⋃ i, K i from rfl, inter_iUnion]
      refine isClosed_iUnion_of_compact_finite (fun i ↦ ?_) fun L hL ↦ ?_
      · obtain ⟨V, hv, he⟩ := continuousOn_iff_isClosed.mp (hg i) T ht
        rw [he]
        exact hv.inter (hk i).isClosed
      · exact (hf L hL).subset fun i hi ↦ hi.mono (inter_subset_inter_right _ inter_subset_right)
    exact ⟨_, hp, (inter_eq_left.mpr inter_subset_right).symm⟩
  obtain ⟨e, he⟩ := ContinuousMap.exists_restrict_eq hA ⟨A.domRestrict g, hgA.domRestrict⟩
  refine ⟨fun z ↦ max 0 (e z), continuous_const.max e.continuous, fun z ↦ le_max_left _ _,
    fun i z hz ↦ ?_⟩
  have hez : e z = g z := DFunLike.congr_fun he ⟨z, mem_iUnion.mpr ⟨i, hz⟩⟩
  refine le_max_of_le_right ?_
  rw [hez, hsum i z hz]
  have hle : w i * f i z ≤ ∑ j ∈ J i, w j * f j z :=
    Finset.single_le_sum (fun j _ ↦ mul_nonneg (hw j) (hb j z).1)
      ((hJ i i).mpr ⟨z, hz, hz⟩)
  have h1 : f i z = 1 := hf1 i hz
  rwa [h1, mul_one] at hle

/-- Every infinite chain of paths in a normal Hausdorff k-space with
the fixed-point property visits some compact set infinitely often. -/
theorem FixedPointProperty.exists_compact_meeting_infinite_paths
    [T2Space X] [NormalSpace X] [CompactlyCoherentSpace X] [FixedPointProperty X]
    {x : ℕ → X} (p : ∀ n, Path (x n) (x (n + 1))) :
    ∃ K : Set X, IsCompact K ∧ {n | (K ∩ range (p n)).Nonempty}.Infinite := by
  by_contra! hf
  obtain ⟨g, hg, hg0, hge⟩ := exists_continuous_majorant_of_compact_finite
    (fun n ↦ isCompact_range (p n).continuous) hf
    (w := fun n ↦ (n : ℝ) + 1) (fun n ↦ add_nonneg (Nat.cast_nonneg _) zero_le_one)
  exact not_of_path_majorant p hg hg0 hge inferInstance

/-- In a CW-complex with the fixed-point property, some open cell
meets infinitely many segments of any infinite chain of paths. -/
theorem CWComplexes.cw_fixedPointProperty_exists_cell_meeting_infinite_paths
    [T2Space X] [cw : CWComplex (univ : Set X)] [FixedPointProperty X]
    {x : ℕ → X} (p : ∀ n, Path (x n) (x (n + 1))) :
    ∃ m, ∃ i : cw.cell m, {n | (cwOpenCell m i ∩ range (p n)).Nonempty}.Infinite := by
  have : CWComplexSpace X := ⟨inferInstance, ⟨cw⟩⟩
  have : SequentialSpace X := cw_sequential
  have : PerfectlyNormalSpace X := cw_perfectlyNormal
  obtain ⟨K, hk, hinf⟩ := FixedPointProperty.exists_compact_meeting_infinite_paths p
  by_contra! hf
  apply hinf
  refine ((cw_isCompact_finite_openCells hk).biUnion fun c _ ↦ hf c.1 c.2).subset ?_
  rintro n ⟨z, hz, hp⟩
  have hu : (⋃ m, ⋃ i : cw.cell m, cwOpenCell m i) = (univ : Set X) :=
    CWComplex.iUnion_openCell_eq_complex (C := (univ : Set X))
  obtain ⟨m, i, hi⟩ := mem_iUnion₂.mp (hu.symm ▸ mem_univ z :
    z ∈ ⋃ m, ⋃ i : cw.cell m, cwOpenCell m i)
  exact mem_iUnion₂.mpr ⟨⟨m, i⟩, ⟨z, hz, hi⟩, z, hi, hp⟩

end TopologyByExample
