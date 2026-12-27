/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.PearlTopologyProceedings1
import TopologyByExample.OpenProblems.Resolved.WhitneyLevels
import TopologyByExample.OpenProblems.Resolved.TriodBlowUp
import TopologyByExample.OpenProblems.Resolved.Hyperspaces
import TopologyByExample.Spaces.PseudoArc
import Mathlib.Tactic

/-!
# A decomposable Whitney level below an indecomposable one

We replace a point of the pseudo-arc by a simple triod, such that the rest of the pseudo-arc runs
along the triod when it approaches the triod. For each Whitney map of the resulting continuum, the
levels above the size of the triod are indecomposable: two members with a common point are equal.
But the level which contains a certain smaller triod is decomposable, because the subcontinua of
the triod in this level form a proper subcontinuum of the level with interior points. So
decomposability of a Whitney level does not imply that the higher levels are decomposable
(`op4680`).

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Resolved.WhitneyDecomposition

open TriodBlowUp WhitneyLevels

variable {P : Type} [MetricSpace P] {p : P} {w : VietorisHyperspace (Body p) → ℝ}

/-- The whole space as a subcontinuum. -/
def whole (X : Type) [TopologicalSpace X] [ConnectedSpace X] : SubcontinuumHyperspace X :=
  ⟨⟨univ, isClosed_univ, univ_nonempty⟩, isConnected_univ⟩

/-- A subcontinuum which is larger than the triod is determined by its image. -/
theorem image_nontrivial
    (hm : ∀ K L : VietorisHyperspace (Body p), K.val ⊂ L.val → w K < w L)
    (hw0 : ∀ (x : Body p) (K : VietorisHyperspace (Body p)), K.val = {x} → w K = 0)
    (hwn : ∀ K, 0 ≤ w K)
    {K : SubcontinuumHyperspace (Body p)} (hK : w (triod p).val < w K.val) :
    ((fun z : Body p ↦ z.val.1) '' K.val.val).Nontrivial := by
  by_contra h
  rw [not_nontrivial_iff] at h
  obtain ⟨z, hz⟩ := K.val.property.2
  by_cases hzp : z.val.1 = p
  · have h1 : K.val.val ⊆ (triod p).val.val := fun y hy ↦
      (h ⟨y, hy, rfl⟩ ⟨z, hz, rfl⟩ : y.val.1 = z.val.1).trans hzp
    rcases h1.eq_or_ssubset with h2 | h2
    · exact hK.ne (congrArg w (Subtype.ext h2)).symm
    · exact absurd (hm _ _ h2) hK.asymm
  · have h1 : K.val.val = {z} := subset_antisymm
      (fun y hy ↦ eq_of_fst_eq (h ⟨y, hy, rfl⟩ ⟨z, hz, rfl⟩) hzp) (singleton_subset_iff.mpr hz)
    exact absurd (hwn (triod p).val) (not_le.mpr (hK.trans_eq (hw0 z K.val h1)))

variable [CompactSpace P]

/-- Above the size of the triod, two subcontinua of the same size with a common point are equal. -/
theorem eq_of_mem (hP : HasNestedSubcontinua P)
    (hm : ∀ K L : VietorisHyperspace (Body p), K.val ⊂ L.val → w K < w L)
    (hw0 : ∀ (x : Body p) (K : VietorisHyperspace (Body p)), K.val = {x} → w K = 0)
    (hwn : ∀ K, 0 ≤ w K)
    {K L : SubcontinuumHyperspace (Body p)} (hK : w (triod p).val < w K.val)
    (hKL : w K.val = w L.val) {z : Body p} (hzK : z ∈ K.val.val) (hzL : z ∈ L.val.val) :
    K = L := by
  have hq : Continuous fun z : Body p ↦ z.val.1 := continuous_fst.comp continuous_subtypeVal
  have h1 (K : SubcontinuumHyperspace (Body p)) :
      IsCompact ((fun z : Body p ↦ z.val.1) '' K.val.val) ∧
        IsPreconnected ((fun z : Body p ↦ z.val.1) '' K.val.val) :=
    ⟨K.val.property.1.isCompact.image hq, K.property.isPreconnected.image _ hq.continuousOn⟩
  have h2 {K L : SubcontinuumHyperspace (Body p)} (hL : w (triod p).val < w L.val)
      (hKL : w K.val = w L.val)
      (h : (fun z : Body p ↦ z.val.1) '' K.val.val ⊆
        (fun z : Body p ↦ z.val.1) '' L.val.val) : K = L := by
    have h3 : K.val.val ⊆ L.val.val := fun y hy ↦ mem_of_mem_image L.val.property.1
      L.property.isPreconnected (image_nontrivial hm hw0 hwn hL) (h ⟨y, hy, rfl⟩)
    rcases h3.eq_or_ssubset with h4 | h4
    · exact Subtype.ext (Subtype.ext h4)
    · exact absurd (hm _ _ h4) (by rw [hKL]; exact lt_irrefl _)
  rcases hP _ _ (h1 K).1 (h1 K).2 (h1 L).1 (h1 L).2 ⟨_, ⟨z, hzK, rfl⟩, z, hzL, rfl⟩ with h | h
  · exact h2 (hKL ▸ hK) hKL h
  · exact (h2 hK hKL.symm h).symm

variable [ConnectedSpace P]

/-- The levels above the size of the triod are indecomposable. -/
theorem not_isDecomposable [Nontrivial P] (hP : HasNestedSubcontinua P)
    (hw : Continuous w)
    (hm : ∀ K L : VietorisHyperspace (Body p), K.val ⊂ L.val → w K < w L)
    (hw0 : ∀ (x : Body p) (K : VietorisHyperspace (Body p)), K.val = {x} → w K = 0)
    (hwn : ∀ K, 0 ≤ w K) {t : ℝ}
    (ht : w (triod p).val < t) (ht' : t ≤ w (whole (Body p)).val) :
    ¬ IsDecomposableContinuum ↥{K : SubcontinuumHyperspace (Body p) | w K.val = t} := by
  rintro ⟨-, 𝒜, ℬ, hA, hAc, hAn, hB, hBc, hBn, hAB⟩
  let q (z : Body p) : P := z.val.1
  have hq : Continuous q := continuous_fst.comp continuous_subtypeVal
  let S (𝒞 : Set ↥{K : SubcontinuumHyperspace (Body p) | w K.val = t}) : Set (Body p) :=
    {x | ∃ K ∈ Subtype.val '' 𝒞, x ∈ K.val.val}
  have hS {𝒞 : Set ↥{K : SubcontinuumHyperspace (Body p) | w K.val = t}} (h1 : IsCompact 𝒞)
      (h2 : IsConnected 𝒞) : IsClosed (S 𝒞) ∧ IsConnected (S 𝒞) :=
    ⟨isClosed_sUnion (h1.image continuous_subtypeVal).isClosed,
      isConnected_sUnion (h1.image continuous_subtypeVal).isClosed
        (h2.image _ continuous_subtypeVal.continuousOn)⟩
  -- a part whose union has the image `P` is the whole level
  have key {𝒞 : Set ↥{K : SubcontinuumHyperspace (Body p) | w K.val = t}} (h1 : IsCompact 𝒞)
      (h2 : IsConnected 𝒞) (h3 : univ ⊆ q '' S 𝒞) : 𝒞 = univ := by
    refine univ_subset_iff.mp fun K _ ↦ ?_
    obtain ⟨z, hz⟩ := K.val.val.property.2
    have hn : (q '' S 𝒞).Nontrivial := by
      rw [univ_subset_iff.mp h3]
      exact nontrivial_univ
    obtain ⟨_, ⟨L, hL, rfl⟩, hzL⟩ : z ∈ S 𝒞 := mem_of_mem_image (hS h1 h2).1
      (hS h1 h2).2.isPreconnected hn (h3 (mem_univ _))
    have h4 : K.val = L.val := eq_of_mem hP hm hw0 hwn (ht.trans_eq K.property.symm)
      (K.property.trans L.property.symm) hz hzL
    exact Subtype.ext h4 ▸ hL
  have hcov : ∀ z : Body p, z ∈ S 𝒜 ∪ S ℬ := by
    intro z
    obtain ⟨K, hzK, -, hK⟩ := exists_level hw (K := pt z) (D := whole (Body p)) (subset_univ _)
      ((hw0 z (pt z).val rfl).trans_le ((hwn _).trans ht.le)) ht'
    exact (hAB.symm ▸ mem_univ (⟨K, hK⟩ : ↥{K : SubcontinuumHyperspace (Body p) | w K.val = t}) :
      (⟨K, hK⟩ : ↥{K : SubcontinuumHyperspace (Body p) | w K.val = t}) ∈ 𝒜 ∪ ℬ).imp
      (fun h ↦ ⟨K, ⟨_, h, rfl⟩, hzK rfl⟩) fun h ↦ ⟨K, ⟨_, h, rfl⟩, hzK rfl⟩
  have hqc {𝒞 : Set ↥{K : SubcontinuumHyperspace (Body p) | w K.val = t}} (h1 : IsCompact 𝒞)
      (h2 : IsConnected 𝒞) : IsCompact (q '' S 𝒞) ∧ IsConnected (q '' S 𝒞) :=
    ⟨(hS h1 h2).1.isCompact.image hq, (hS h1 h2).2.image _ hq.continuousOn⟩
  have hu : univ ⊆ q '' S 𝒜 ∪ q '' S ℬ := by
    intro x _
    obtain ⟨z, rfl⟩ := surjective_fst (p := p) x
    exact (hcov z).imp (fun h ↦ ⟨z, h, rfl⟩) fun h ↦ ⟨z, h, rfl⟩
  obtain ⟨x, -, hx⟩ := isPreconnected_closed_iff.mp isPreconnected_univ _ _
    (hqc hA hAc).1.isClosed (hqc hB hBc).1.isClosed hu
    ((hqc hA hAc).2.nonempty.imp fun x hx ↦ ⟨mem_univ _, hx⟩)
    ((hqc hB hBc).2.nonempty.imp fun x hx ↦ ⟨mem_univ _, hx⟩)
  rcases hP _ _ (hqc hA hAc).1 (hqc hA hAc).2.isPreconnected (hqc hB hBc).1
    (hqc hB hBc).2.isPreconnected ⟨x, hx⟩ with h | h
  · exact hBn (key hB hBc (hu.trans (union_subset h subset_rfl)))
  · exact hAn (key hA hAc (hu.trans (union_subset subset_rfl h)))

/-- A level which contains a subcontinuum of the triod that is not a limit of other subcontinua is
decomposable. -/
theorem isDecomposable (hw : Continuous w)
    (hm : ∀ K L : VietorisHyperspace (Body p), K.val ⊂ L.val → w K < w L)
    (hw0 : ∀ (x : Body p) (K : VietorisHyperspace (Body p)), K.val = {x} → w K = 0)
    (hwn : ∀ K, 0 ≤ w K)
    {D : SubcontinuumHyperspace (Body p)} (hD : D.val.val ⊆ (triod p).val.val)
    (hD' : ∀ᶠ K in 𝓝 D, K.val.val ⊆ (triod p).val.val) {x : P} (hx : x ≠ p) :
    IsDecomposableContinuum ↥{K : SubcontinuumHyperspace (Body p) | w K.val = w D.val} := by
  have hle {K L : SubcontinuumHyperspace (Body p)} (h : K.val.val ⊆ L.val.val) :
      w K.val ≤ w L.val := by
    rcases h.eq_or_ssubset with h1 | h1
    · rw [Subtype.ext h1]
    · exact (hm _ _ h1).le
  have h0 (z : Body p) : w (pt z).val ≤ w D.val := (hw0 z (pt z).val rfl).trans_le (hwn _)
  have hconn (T : SubcontinuumHyperspace (Body p)) (h : w D.val ≤ w T.val) :=
    isConnected_level hw hm T h0 h
  have hsub (T : SubcontinuumHyperspace (Body p)) (h : w D.val ≤ w T.val) : IsConnected
      {K : ↥{K : SubcontinuumHyperspace (Body p) | w K.val = w D.val} |
        K.val.val.val ⊆ T.val.val} := by
    have h1 : Subtype.val '' {K : ↥{K : SubcontinuumHyperspace (Body p) | w K.val = w D.val} |
        K.val.val.val ⊆ T.val.val} =
        {K : SubcontinuumHyperspace (Body p) | K.val.val ⊆ T.val.val ∧ w K.val = w D.val} := by
      ext K
      exact ⟨fun ⟨L, hL, hLK⟩ ↦ hLK ▸ ⟨hL, L.property⟩, fun hK ↦ ⟨⟨K, hK.2⟩, hK.1, rfl⟩⟩
    refine ⟨(h1 ▸ (hconn T h).nonempty : (Subtype.val '' _).Nonempty).of_image, ?_⟩
    rw [← IsInducing.subtypeVal.isPreconnected_image, h1]
    exact (hconn T h).isPreconnected
  -- a member of the level which is not in the triod
  obtain ⟨z, hz⟩ := surjective_fst (p := p) x
  obtain ⟨E, hzE, -, hE⟩ := exists_level hw (K := pt z) (D := whole (Body p)) (subset_univ _)
    (h0 z) (hle (subset_univ _))
  have hET : ¬ E.val.val ⊆ (triod p).val.val := fun h ↦ hx (hz.symm.trans (h (hzE rfl)))
  have hcl : IsClosed {K : SubcontinuumHyperspace (Body p) | w K.val = w D.val} :=
    isClosed_eq (hw.comp continuous_subtypeVal) continuous_const
  have hY : IsContinuum ↥{K : SubcontinuumHyperspace (Body p) | w K.val = w D.val} := by
    have hDE : D ≠ E := fun h ↦ hET (h ▸ hD)
    refine ⟨⟨⟨D, rfl⟩, ⟨E, hE⟩, fun h ↦ hDE (congrArg Subtype.val h)⟩,
      isCompact_iff_compactSpace.mp hcl.isCompact, connectedSpace_iff_univ.mpr ?_, inferInstance⟩
    convert! hsub (whole (Body p)) (hle (subset_univ _)) using 1
    exact (eq_univ_of_forall fun K ↦ subset_univ _).symm
  refine isDecomposableContinuum hY
    (((Hyperspaces.isClosed_subset (triod p).val.property.1).preimage
      continuous_subtypeVal).preimage continuous_subtypeVal) (hsub (triod p) (hle hD))
    (fun h ↦ hET (h.symm.subset (mem_univ ⟨E, hE⟩))) ⟨⟨D, rfl⟩, ?_⟩
  exact mem_interior_iff_mem_nhds.mpr (continuous_subtypeVal.continuousAt.eventually hD')

/-- A continuum can have a decomposable Whitney level and a higher level which is not
decomposable. -/
public theorem op4680 :
    ¬ PearlTopologyProceedings1.PearlG06WhitneyLevelDecomposabilityMonotone := by
  intro h
  let P := PseudoArcConstruction.Space
  obtain ⟨p, x, hx⟩ := exists_pair_ne P
  obtain ⟨w, hw, hwn, hw0, hm⟩ := exists_whitney (Body p)
  obtain ⟨D, hD, hD'⟩ := eventually_subset_triod p
  obtain ⟨z, hz⟩ := surjective_fst (p := p) x
  have hz : z.val.1 = x := hz
  have h1 : w (triod p).val < w (whole (Body p)).val := by
    refine hm _ _ ⟨subset_univ _, fun h ↦ hx ?_⟩
    exact ((h (mem_univ z) : z.val.1 = p).symm.trans hz)
  obtain ⟨t, ht, ht'⟩ := exists_between h1
  have hDt : w D.val ≤ w (triod p).val := by
    rcases hD.eq_or_ssubset with h2 | h2
    · rw [Subtype.ext h2]
    · exact (hm _ _ h2).le
  have : Nontrivial (Body p) := ⟨z, tip 0, fun h ↦ hx (hz ▸ h ▸ rfl)⟩
  refine not_isDecomposable PseudoArcConstruction.hasNestedSubcontinua hw hm hw0 hwn ht ht'.le
    (h (Body p) (fun K ↦ w K.val) (w D.val) t
      ⟨⟨inferInstance, inferInstance, inferInstance, inferInstance⟩, inferInstance⟩
      (hw.comp continuous_subtypeVal) (fun K ↦ hwn _) (fun x K hK ↦ hw0 x _ hK)
      (fun A B hAB ↦ hm _ _ hAB) (hDt.trans ht.le) (fun U hU ↦ ?_)
      (isDecomposable hw hm hw0 hwn hD hD' hx.symm))
  rwa [show U = whole (Body p) from Subtype.ext (Subtype.ext hU)]

end TopologyByExample.OpenProblems.Resolved.WhitneyDecomposition
