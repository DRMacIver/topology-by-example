/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CompactHausdorffBatch12ConnectedT5
public import TopologyByExample.Spaces.OrderAndOrdinal.Bundle08
import Mathlib.Topology.Order.IsLocallyClosed
import Mathlib.Topology.Algebra.Module.LocallyConvex

/-!
# A compact star with more than two to the continuum many rays

The apex of a compact star has a basis of path connected neighbourhoods.
Its construction uses only discreteness of the index set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter OnePoint Cardinal

namespace TopologyByExample.CompactDoublePowerStar

/-- The half-open interval of heights on a ray. -/
abbrev J := Ioc (0 : ℝ) 1

private def incl (t : J) : unitInterval := ⟨t.val, t.property.1.le, t.property.2⟩

private def height : OnePoint J ≃ₜ unitInterval := by
  refine equivOfIsEmbeddingOfRangeEq 0 incl
    (IsEmbedding.subtypeVal.of_comp_iff.mp IsEmbedding.subtypeVal) ?_
  ext t
  constructor
  · rintro ⟨s, rfl⟩ h
    exact s.property.1.ne' (congrArg Subtype.val (show incl s = 0 from h))
  · intro ht
    have hp : 0 < t.val := lt_of_le_of_ne t.property.1 fun h ↦ ht (Subtype.ext h.symm)
    exact ⟨⟨t.val, hp, t.property.2⟩, rfl⟩

section

variable {D : Type*} [TopologicalSpace D] [DiscreteTopology D]

private lemma radial (x : D) (t : J) (U : Set (OnePoint (D × J))) (hi : ∞ ∈ U)
    (h : ∀ r : J, r ≤ t → OnePoint.some (x, r) ∈ U) :
    JoinedIn U ∞ (OnePoint.some (x, t)) := by
  let f := OnePoint.map (Prod.mk x : J → D × J)
  have hf : Continuous f := by
    refine OnePoint.continuous_map (continuous_const.prodMk continuous_id) ?_
    rw [coclosedCompact_eq_cocompact, coclosedCompact_eq_cocompact]
    have hr : range (Prod.mk x : J → _) = Prod.fst ⁻¹' {x} := by
      ext p
      exact ⟨by rintro ⟨a, rfl⟩; rfl, fun hx ↦ ⟨p.2, Prod.ext hx.symm rfl⟩⟩
    exact IsClosedEmbedding.tendsto_cocompact
      ⟨isEmbedding_prodMkRight x, hr ▸ isClosed_singleton.preimage continuous_fst⟩
  let g (s : unitInterval) := min s (incl t)
  have hg : Continuous g := continuous_id.min continuous_const
  let p : Path ∞ (OnePoint.some (x, t)) :=
    { toFun := f ∘ height.symm ∘ g
      continuous_toFun := hf.comp (height.symm.continuous.comp hg)
      source' := by
        have h0 : g 0 = 0 := min_eq_left bot_le
        rw [Function.comp_apply, Function.comp_apply, h0, show height.symm 0 = ∞ from
          height.symm_apply_eq.mpr rfl]
        rfl
      target' := by
        have h1 : g 1 = incl t := min_eq_right le_top
        rw [Function.comp_apply, Function.comp_apply, h1, show height.symm (incl t) = ↑t from
          height.symm_apply_eq.mpr rfl]
        rfl }
  refine ⟨p, fun s ↦ ?_⟩
  change f (height.symm (g s)) ∈ U
  have hl : height (height.symm (g s)) ≤ incl t := by
    rw [height.apply_symm_apply]
    exact min_le_right _ _
  revert hl
  cases height.symm (g s) using OnePoint.rec with
  | infty => exact fun _ ↦ hi
  | coe r => exact fun hl ↦ h r hl

/-- For a discrete index space, the compact star has a path connected neighbourhood
basis at every point. -/
theorem locallyPathConnectedStar : LocallyPathConnectedSpace (OnePoint (D × J)) := by
  have : LocallyPathConnectedSpace J := (convex_Ioc (𝕜 := ℝ) (0 : ℝ) 1).locallyPathConnectedSpace
  refine ⟨fun z ↦ ⟨fun U ↦ ⟨fun hu ↦ ?_, fun ⟨_, hv, h⟩ ↦ mem_of_superset hv.1 h⟩⟩⟩
  cases z using OnePoint.rec with
  | coe p =>
    obtain ⟨V, ⟨hVp, hVpc⟩, hVU⟩ :=
      (LocallyPathConnectedSpace.path_connected_basis p).mem_iff.mp
        (OnePoint.continuous_coe.continuousAt.preimage_mem_nhds hu)
    exact ⟨OnePoint.some '' V, ⟨OnePoint.isOpenEmbedding_coe.isOpenMap.image_mem_nhds hVp,
      hVpc.image' OnePoint.continuous_coe.continuousOn⟩, image_subset_iff.mpr hVU⟩
  | infty =>
    obtain ⟨K, ⟨-, hk⟩, hku⟩ := OnePoint.hasBasis_nhds_infty.mem_iff.mp hu
    have hi : ∞ ∈ U := mem_of_mem_nhds hu
    refine ⟨pathComponentIn U ∞, ⟨OnePoint.hasBasis_nhds_infty.mem_iff.mpr ?_,
      isPathConnected_pathComponentIn hi⟩, pathComponentIn_subset⟩
    obtain ⟨a, ha, hmin⟩ : ∃ a ∈ J, ∀ p ∈ K, a ≤ (p.2 : ℝ) := by
      rcases K.eq_empty_or_nonempty with rfl | hne
      · exact ⟨1, ⟨zero_lt_one, le_rfl⟩, by simp⟩
      obtain ⟨a, ⟨p, -, rfl⟩, hm⟩ :=
        (hk.image (continuous_subtypeVal.comp continuous_snd)).exists_isMinOn
          (hne.image _) continuousOn_id
      exact ⟨_, p.2.property, fun q hq ↦ hm ⟨q, hq, rfl⟩⟩
    let T : Set J := Subtype.val ⁻¹' Icc a 1
    have ht : IsCompact T := IsInducing.subtypeVal.isCompact_preimage' isCompact_Icc
      (fun r hr ↦ ⟨⟨r, ha.1.trans_le hr.1, hr.2⟩, rfl⟩)
    have hc := (hk.image continuous_fst).prod ht
    refine ⟨_, ⟨hc.isClosed, hc⟩, ?_⟩
    rintro _ (⟨⟨x, t⟩, hp, rfl⟩ | rfl)
    · apply radial x t U hi
      intro r hr
      refine hku (Or.inl ⟨_, ?_, rfl⟩)
      intro hkr
      exact hp ⟨⟨(x, r), hkr, rfl⟩, (hmin _ hkr).trans hr, t.property.2⟩
    · exact mem_pathComponentIn_self hi

end

/-- The discrete index space of the rays. -/
abbrev Index := WithDiscreteTopology (Set (Set ℝ))

/-- The compactification of the topological sum of the rays. -/
abbrev Space := OnePoint (Index × J)

private def tip : J := ⟨1, zero_lt_one, le_rfl⟩

/-- The space is nonempty. -/
theorem nonempty : Nonempty Space := ⟨∞⟩

/-- The apex differs from every tip. -/
theorem nontrivial : Nontrivial Space :=
  ⟨∞, OnePoint.some ((WithTopology.equiv (Set (Set ℝ)) ⊥).symm ∅, tip), by simp⟩

/-- The star is compact. -/
theorem compactSpace : CompactSpace Space := inferInstance

/-- The star is Hausdorff. -/
theorem t2Space : T2Space Space := by
  have : LocallyCompactSpace J := isLocallyClosed_Ioc.locallyCompactSpace
  infer_instance

/-- All the closed rays contain the apex. -/
theorem connected : PreconnectedSpace Space := preconnectedSpace_onePoint_prod_Ioc

/-- Local path connectedness of the double power star. -/
theorem locallyPathConnected : LocallyPathConnectedSpace Space := locallyPathConnectedStar

/-- The base of the cone is perfectly normal and locally compact. -/
theorem completelyNormal : CompletelyNormalSpace Space := completelyNormalSpace_onePoint_prod_Ioc

/-- Fréchet–Urysohn convergence follows from that of the Fort space on the indices. -/
theorem frechetUrysohn : FrechetUrysohnSpace Space := by
  have : FrechetUrysohnSpace (OnePoint Index) := FortSpaces.frechetUrysohnSpace
  exact frechetUrysohnSpace_onePoint_prod_Ioc

private theorem large : 2 ^ 𝔠 < #Index := by
  rw [mk_congr (WithTopology.equiv (Set (Set ℝ)) ⊥), mk_set, mk_set, mk_real]
  exact Cardinal.cantor _

/-- The tips alone already exceed two to the continuum in cardinality. -/
theorem not_small : ¬ (#Space ≤ 2 ^ 𝔠) := by
  have hi : Function.Injective (fun i : Index ↦ (OnePoint.some (i, tip) : Space)) :=
    fun _ _ h ↦ (Prod.mk.inj (OnePoint.coe_injective h)).1
  exact (large.trans_le (mk_le_of_injective hi)).not_ge

end TopologyByExample.CompactDoublePowerStar
