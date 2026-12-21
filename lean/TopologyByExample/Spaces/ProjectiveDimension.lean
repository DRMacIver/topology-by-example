/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ProjectiveTorsion
public import TopologyByExample.Theorems.PolishSpacesProperties
import TopologyByExample.Theorems.CompactDispersionRemainder
import TopologyByExample.Theorems.DimensionPairs
import Mathlib.Topology.Compactness.Lindelof

/-!
# Countable dimension of infinite real projective space

The finite stages of the infinite sphere embed into Euclidean spaces.
Their compactness gives a Lindelöf domain for the antipodal projection,
so the projection admits a countable cover by charts.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Metric Topology

namespace TopologyByExample.InfiniteRealProjectiveSpace

open InfiniteSphere

private theorem stages_cover : (⋃ n, range (incl n)) = univ := by
  apply eq_univ_of_forall
  intro x
  let n := x.val.support.sup id
  let v : EuclideanSpace ℝ (Fin (n + 1)) := WithLp.toLp 2 (fun i ↦ x.val i.val)
  have hx : embVec n v = x.val := by
    ext k
    rw [embVec_apply]
    split
    · rfl
    · rename_i hk
      exact (Finsupp.notMem_support_iff.mp (fun hm ↦
        hk (Nat.lt_succ_of_le (Finset.le_sup (f := id) hm)))).symm
  have hv : v ∈ sphere 0 1 := by
    have hs : ‖v‖ ^ 2 = 1 := by rw [← normSq_embVec, hx, x.property]
    exact mem_sphere_zero_iff_norm.mpr (by nlinarith [norm_nonneg v])
  exact mem_iUnion.mpr ⟨n, ⟨v, hv⟩, Subtype.ext hx⟩

private theorem stage_compact (n : ℕ) : IsCompact (range (incl n)) :=
  isCompact_range (continuous_incl n)

private theorem stage_dim (n : ℕ) : CountableDimensionalSpace (range (incl n)) := by
  let f (x : range (incl n)) (i : Fin (n + 1)) := x.val.val i.val
  have hc : Continuous f := continuous_pi fun i ↦
    (continuous_coord i.val).comp continuous_subtypeVal
  have hi : Function.Injective f := by
    rintro ⟨_, v, rfl⟩ ⟨_, w, rfl⟩ h
    refine Subtype.ext (Subtype.ext (Finsupp.ext fun k ↦ ?_))
    by_cases hk : k < n + 1
    · exact congrFun h ⟨k, hk⟩
    · simp [incl, hk]
  have : CompactSpace (range (incl n)) := isCompact_iff_compactSpace.mp (stage_compact n)
  have : EuclideanEmbeddable (range (incl n)) :=
    ⟨Fin (n + 1), inferInstance, f, (hc.isClosedEmbedding hi).isEmbedding⟩
  exact EuclideanEmbeddable.countableDimensional

/-- The antipodal projection carries a countable family of embedded charts
onto a cover of infinite real projective space. -/
theorem countableDimensional : CountableDimensionalSpace InfiniteRealProjectiveSpace := by
  have : CountableDimensionalSpace InfiniteSphere :=
    PolishSpaces.countableDimensional_of_countable_cover _ stages_cover stage_dim
  have : LindelofSpace InfiniteSphere := by
    rw [← isLindelof_univ_iff, ← stages_cover]
    exact isLindelof_iUnion fun n ↦ (stage_compact n).isLindelof
  choose U hu he using isLocalHomeomorph_iff_isOpenEmbedding_restrict.mp
    isQuotientCoveringMap_mk.isCoveringMap.isLocalHomeomorph
  obtain ⟨S, hs, hS⟩ := LindelofSpace.elim_nhds_subcover U hu
  have : Countable S := hs.to_subtype
  refine PolishSpaces.countableDimensional_of_countable_cover
    (fun i : S ↦ range ((U i.val).domRestrict mk)) ?_ ?_
  · apply eq_univ_of_forall
    intro y
    obtain ⟨x, rfl⟩ := isQuotientCoveringMap_mk.surjective y
    obtain ⟨i, hi, hx⟩ := mem_iUnion₂.mp (hS.symm.subset (mem_univ x))
    exact mem_iUnion.mpr ⟨⟨i, hi⟩, ⟨x, hx⟩, rfl⟩
  · intro i
    exact (Homeomorph.countableDimensionalSpace_iff (he i.val).isEmbedding.toHomeomorph).mp
      (PolishSpaces.countableDimensionalSpace_of_isEmbedding IsEmbedding.subtypeVal)

end TopologyByExample.InfiniteRealProjectiveSpace
