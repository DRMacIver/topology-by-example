/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWStar
public import TopologyByExample.Theorems.Subspaces.Arens
import TopologyByExample.Spaces.CWManifoldBase
import TopologyByExample.Theorems.SparseTwin031

/-!
# Arens space and Arens–Fort in a CW complex

In the cylinder over the countable CW star, use one spoke for each column
of Arens space. A compact subset meets only finitely many spokes away from
the centre. The weak topology of the cylinder then gives a closed embedding.
Deleting the column limits leaves a copy of Arens–Fort.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Filter Topology
open scoped unitInterval

namespace TopologyByExample.SubspaceExperiment

open ArensSpace

/-- The product of the countable CW star with the unit interval is a CW complex. -/
theorem starCylinder_cw : CWComplexSpace (I × CountableStar) := by
  have := CWManifolds.unitInterval_cwComplexSpace
  have := CWStar.cwComplexSpace (ι := ℕ)
  exact CWComplexes.prod_cwComplex_of_locallyCompact_left

private def radius (n : ℕ) : I :=
  ⟨((n : ℝ) + 1)⁻¹, by positivity, inv_le_one_of_one_le₀ (by simp)⟩

private theorem radius_pos (n : ℕ) : 0 < (radius n).val := by
  change 0 < ((n : ℝ) + 1)⁻¹
  positivity

private theorem radius_injective : Function.Injective radius := by
  intro i j h
  simpa [radius] using congrArg Subtype.val h

private theorem radius_tendsto : Tendsto radius cofinite (𝓝 0) := by
  rw [Nat.cofinite_eq_atTop]
  exact tendsto_subtype_rng.mpr ((tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ)).congr'
    (.of_forall fun _ ↦ one_div _))

/-- Place the column limits along the central axis and the isolated points
of each column on a separate spoke at the same height as their limit. -/
def arensInStar : ArensSpace → I × CountableStar
  | .top => (0, .center)
  | .lim m => (radius m, .center)
  | .pt m n => (radius m, CWStar.spoke m (radius n))

private theorem arensInStar_continuous : Continuous arensInStar := by
  refine continuous_def.mpr fun U hu ↦ ArensSpace.isOpen_iff.mpr ⟨fun m hm ↦ ?_, fun ht ↦ ?_⟩
  · have hs := ((CWStar.continuous_spoke m).tendsto _).comp radius_tendsto
    rw [CWStar.spoke_zero] at hs
    exact (tendsto_const_nhds.prodMk_nhds hs) (hu.mem_nhds hm)
  · exact (radius_tendsto.prodMk_nhds tendsto_const_nhds) (hu.mem_nhds ht)

private theorem arensInStar_injective : Function.Injective arensInStar := by
  have hr (m : ℕ) : radius m ≠ 0 := fun h ↦ (radius_pos m).ne' (congrArg Subtype.val h)
  intro x y
  cases x <;> cases y <;>
    simp only [arensInStar, Prod.mk.injEq, CWStar.spoke_of_pos _ (radius_pos _),
      CWStar.pt.injEq, Subtype.mk.injEq, reduceCtorEq, hr, Ne.symm (hr _), and_false, and_true,
      and_self, imp_false, not_false_eq_true, true_implies, lim.injEq, pt.injEq]
  · exact fun h ↦ ⟨h.2.1, radius_injective (Subtype.ext h.2.2)⟩
  · exact fun h ↦ radius_injective h

private theorem compact_columns {K : Set (I × CountableStar)} (hk : IsCompact K) :
    ∃ B : Set ArensSpace, IsCompact B ∧ arensInStar ⁻¹' K ⊆ B := by
  let S := {m : ℕ | ∃ r, CWStar.pt m r ∈ Prod.snd '' K}
  have hs : S.Finite := CWStar.isCompact_finite_spokes (hk.image continuous_snd)
  have hc (m : ℕ) : IsCompact (insert (lim m) (range (pt m))) :=
    (tendsto_pt_lim m Function.injective_id).isCompact_insert_range
  have ht : IsCompact (insert top (range lim)) :=
    (tendsto_lim_top Function.injective_id).isCompact_insert_range
  refine ⟨_, ht.union (hs.isCompact_biUnion fun m _ ↦ hc m), ?_⟩
  intro x h
  cases x with
  | pt m n =>
    have hm : m ∈ S :=
      ⟨_, arensInStar (.pt m n), h, CWStar.spoke_of_pos m (radius_pos n)⟩
    exact .inr (mem_biUnion hm (.inr (mem_range_self n)))
  | lim m => exact .inl (.inr (mem_range_self m))
  | top => exact .inl (.inl rfl)

/-- Arens space embeds as a closed subspace of the cylinder over the countable CW star. -/
theorem arensInStar_closedEmbedding : IsClosedEmbedding arensInStar := by
  refine IsClosedEmbedding.of_continuous_injective_isClosedMap arensInStar_continuous
    arensInStar_injective fun A ha ↦ ?_
  have test (K : Set (I × CountableStar)) (hk : IsCompact K) :
      IsClosed (arensInStar '' A ∩ K) := by
    obtain ⟨B, hb, hsub⟩ := compact_columns hk
    have he : arensInStar '' A ∩ K = arensInStar '' (A ∩ B) ∩ K := by
      refine Subset.antisymm ?_ (inter_subset_inter_left _ (image_mono inter_subset_left))
      rintro _ ⟨⟨x, hx, rfl⟩, h⟩
      exact ⟨⟨x, ⟨hx, hsub h⟩, rfl⟩, h⟩
    rw [he]
    exact ((hb.inter_left ha).image arensInStar_continuous).isClosed.inter hk.isClosed
  obtain ⟨cw⟩ := starCylinder_cw.cw
  exact cw.closed' _ (subset_univ _) fun n i ↦ test _
    ((isCompact_closedBall _ _).image_of_continuousOn (cw.continuousOn n i))

/-- The Arens image has empty interior, since it projects onto only countably
many heights in the interval. -/
theorem arensInStar_nowhereDense : IsNowhereDense (range arensInStar) := by
  let D (x : ArensSpace) : Set I := {(arensInStar x).1}
  have hd (x : ArensSpace) : IsNowhereDense (D x) := by
    refine (isClosed_isNowhereDense_iff_compl.mpr ⟨isClosed_singleton.isOpen_compl,
      dense_compl_singleton_iff_not_open.mpr fun ho ↦ ?_⟩).2
    obtain ⟨t, ht⟩ := exists_ne (arensInStar x).1
    exact ht ((IsClopen.eq_univ ⟨isClosed_singleton, ho⟩ (singleton_nonempty _)).ge (mem_univ t))
  have he := interior_iUnion_of_isClosed (fun _ ↦ isClosed_singleton) hd
  rw [arensInStar_closedEmbedding.isClosed_range.isNowhereDense_iff,
    interior_eq_empty_iff_dense_compl]
  apply ((interior_eq_empty_iff_dense_compl.mp he).preimage isOpenMap_fst).mono
  rintro _ h ⟨x, rfl⟩
  exact h (mem_iUnion.mpr ⟨x, rfl⟩)

/-- This closed copy meets every spoke, so it is noncompact. -/
theorem arensInStar_not_compact : ¬IsCompact (range arensInStar) := by
  intro hk
  refine infinite_univ (α := ℕ) ((CWStar.isCompact_finite_spokes
    (hk.image continuous_snd)).subset fun m _ ↦ ?_)
  exact ⟨_, arensInStar (.pt m 0), mem_range_self _, CWStar.spoke_of_pos m (radius_pos 0)⟩

/-- Arens–Fort embeds in the same cylinder. The missing column limits prevent
local closedness, and the entire Arens copy is the closure. -/
theorem arensFortInStar :
    ∃ f : ArensFort → I × CountableStar, IsEmbedding f ∧ IsNowhereDense (range f) ∧
      ¬IsLocallyClosed (range f) ∧ ¬IsCompact (closure (range f)) := by
  have he := arensInStar_closedEmbedding
  have hc : closure (range (arensInStar ∘ Subspaces.arens)) = range arensInStar := by
    rw [range_comp, he.closure_image_eq, Subspaces.arens_dense.closure_eq, image_univ]
  refine ⟨_, he.isEmbedding.comp Subspaces.arens_embedding,
    arensInStar_nowhereDense.mono (subset_closure.trans hc.le), ?_, ?_⟩
  · intro h
    have hp := h.preimage he.continuous
    rw [range_comp, he.injective.preimage_image] at hp
    obtain ⟨U, Z, hu, hz, heq⟩ := hp
    have hZ : Z = univ := eq_univ_of_forall fun x ↦
      closure_minimal (heq.le.trans inter_subset_right) hz (Subspaces.arens_dense x)
    rw [hZ, inter_univ] at heq
    exact Subspaces.arens_not_open (heq.symm ▸ hu)
  · rw [hc]
    exact arensInStar_not_compact

end TopologyByExample.SubspaceExperiment
