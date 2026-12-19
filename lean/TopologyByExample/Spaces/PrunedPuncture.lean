/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman, David R. MacIver
-/
module

public import TopologyByExample.Spaces.MarkedContinuum
import all TopologyByExample.Theorems.Consolidated.RigidPseudoArcTree

/-!
# Punctures after deleting points at infinite depth

Suppose a subspace of a marked tree contains every finite stage. A preconnected
set preserved by all sufficiently late truncations has preconnected intersection
with this subspace. Indeed any two points witnessing a separation would still
witness it after a common late truncation, whose image is preconnected.

This applies directly to the complement of a point at infinite depth. At a
finite point, take a stage containing the point and all its attachments.
Truncation retracts the puncture to the punctured stage, and the observation
above keeps every fibre connected. Thus the original and the smaller puncture
have the same components up to bijection.

The original puncture argument was written by Codex (OpenAI's AI model) working under
the direction of Lucas Wiman. Codex adapted it under the direction of David R. MacIver.
-/

open Set Filter Topology

namespace TopologyByExample.RigidPseudoArcTree.Marking

open Schedule (parent markIndex parent_lt cutoff)

variable {P : Type*} [TopologicalSpace P] (s : Marking P) {S : Set s.Tree}

/-- A preconnected set invariant under all sufficiently late truncations remains
preconnected on restriction to a subspace containing all finite stages. -/
public theorem preconnected_inter_subtree (hS : ∀ n, finiteStage n ⊆ S) {A : Set s.Tree}
    (hA : IsPreconnected A) (htr : ∀ᶠ n in atTop, MapsTo (trunc parent_lt n) A A) :
    IsPreconnected (S ∩ A) := by
  rintro U V hu hv hcov ⟨x, hx, hxu⟩ ⟨y, hy, hyv⟩
  obtain ⟨n, hn, hnx, hny⟩ := (htr.and (((tendsto_trunc parent_lt x).eventually
    (hu.eventually_mem hxu)).and ((tendsto_trunc parent_lt y).eventually
      (hv.eventually_mem hyv)))).exists
  have hsub : trunc parent_lt n '' A ⊆ S ∩ A := by
    rintro _ ⟨z, hz, rfl⟩
    exact ⟨hS n (trunc_mem_finiteStage parent_lt n z), hn hz⟩
  obtain ⟨z, hz, hzuv⟩ := hA.image _ (continuous_trunc parent_lt n).continuousOn U V hu hv
    (hsub.trans hcov) ⟨_, mem_image_of_mem _ hx.2, hnx⟩ ⟨_, mem_image_of_mem _ hy.2, hny⟩
  exact ⟨z, hsub hz, hzuv⟩

private theorem exists_stable_stage {x : s.Tree} {m : ℕ} (hx : x ∈ finiteStage m) :
    ∃ N, x ∈ finiteStage N ∧ ∀ z : s.Tree, trunc parent_lt N z = x → z = x := by
  have h : ∃ k, ∀ n ≥ k, stagePiece parent_lt s.base s.label n s.base ≠ x := by
    by_cases hm : ∃ i k, s.point i k = x
    · obtain ⟨i, k, rfl⟩ := hm
      have hN : 0 < cutoff i k := (Nat.zero_le _).trans_lt (Schedule.lt_start _)
      refine ⟨cutoff i k, fun n hn he ↦ ?_⟩
      have hn' := (hN.trans_le hn).ne'
      obtain ⟨hp, ha⟩ := (Schedule.stagePieceBase_eq_mark_iff hn').mp ((s.attaches_iff hn').mp he)
      exact (Schedule.child_lt_cutoff hn' hp ha).not_ge hn
    · refine ⟨1, fun n hn he ↦ hm ⟨parent n, markIndex n, ?_⟩⟩
      rw [stagePiece_base parent_lt (Nat.one_le_iff_ne_zero.mp hn)] at he
      exact he
  obtain ⟨k, hk⟩ := h
  exact ⟨max m k, mem_later_stage (le_max_left ..) hx,
    fibre_of_no_late_attachment parent_lt (fun _ _ ↦ s.ne _)
      (fun n hn ↦ hk n (le_trans (le_max_right ..) hn))⟩

variable [PreconnectedSpace P]

private theorem puncture_count_of_stable (hS : ∀ n, finiteStage n ⊆ S) (x : S)
    {N : ℕ} (hx : x.val ∈ finiteStage N)
    (hfibre : ∀ z : s.Tree, trunc parent_lt N z = x.val → z = x.val) :
    punctureComponentCount x = punctureComponentCount x.val := by
  let U := ({x}ᶜ : Set S)
  let V : Set s.Tree := finiteStage N \ {x.val}
  let r (z : U) : V := ⟨trunc parent_lt N z.val.val, trunc_mem_finiteStage parent_lt N z.val.val,
    fun h ↦ z.property (Subtype.ext (hfibre z.val.val h))⟩
  let i (y : V) : U := ⟨⟨y.val, hS N y.property.1⟩, fun h ↦ y.property.2 (congrArg Subtype.val h)⟩
  have hr : Continuous r := ((continuous_trunc parent_lt N).comp
    (continuous_subtypeVal.comp continuous_subtypeVal)).subtype_mk _
  have hi : Continuous i := (continuous_subtypeVal.subtype_mk _).subtype_mk _
  have hri : Function.RightInverse i r := fun y ↦ Subtype.ext
    (trunc_eq_self parent_lt y.property.1)
  have hco : IsCoinducing r := isCoinducing_iff.mpr fun A ↦ by
    refine ⟨fun h ↦ ?_, fun h ↦ h.preimage hr⟩
    have ho := h.preimage hi
    change IsOpen ((r ∘ i) ⁻¹' A) at ho
    rwa [hri.comp_eq_id, preimage_id] at ho
  have hconn (y : V) : IsConnected (r ⁻¹' {y}) := by
    let g (z : U) : s.Tree := z.val.val
    have hg : IsInducing g := IsInducing.subtypeVal.comp IsInducing.subtypeVal
    refine ⟨⟨i y, hri y⟩, hg.isPreconnected_image.mp ?_⟩
    have he : g '' (r ⁻¹' {y}) = S ∩ trunc parent_lt N ⁻¹' ({y.val} : Set s.Tree) := by
      ext z
      constructor
      · rintro ⟨w, hw, rfl⟩
        exact ⟨w.val.property, congrArg Subtype.val hw⟩
      · rintro ⟨hz, he⟩
        have hz' : (⟨z, hz⟩ : S) ≠ x := by
          intro h
          have hzx : z = x.val := congrArg Subtype.val h
          subst z
          exact y.property.2 ((trunc_eq_self parent_lt hx).symm.trans he).symm
        exact ⟨⟨⟨z, hz⟩, hz'⟩, Subtype.ext he, rfl⟩
    rw [he]
    refine s.preconnected_inter_subtree hS
      (preconnected_preimage_trunc parent_lt isPreconnected_singleton
        (singleton_subset_iff.mpr y.property.1)) ?_
    filter_upwards [eventually_ge_atTop N] with n hn
    intro z hz
    rw [mem_preimage, trunc_trunc parent_lt hn]
    exact hz
  exact Nat.card_congr ((hco.connectedComponentsHomeomorph hconn).toEquiv.trans
    (connectedComponentsPunctureEquiv parent_lt hx hfibre).symm)

/-- Deleting any collection of points at infinite depth preserves the number of
components of the puncture at every remaining point. -/
public theorem puncture_count_subtree (hS : ∀ n, finiteStage n ⊆ S) (x : S) :
    punctureComponentCount x = punctureComponentCount x.val := by
  by_cases h : ∃ N, x.val ∈ finiteStage N
  · obtain ⟨N, hN⟩ := h
    obtain ⟨M, hx, hf⟩ := s.exists_stable_stage hN
    exact s.puncture_count_of_stable hS x hx hf
  have hx (N) : x.val ∉ finiteStage N := fun hN ↦ h ⟨N, hN⟩
  have hne (n : ℕ) (z : s.Tree) : trunc parent_lt n z ≠ x.val :=
    fun he ↦ hx n (he ▸ trunc_mem_finiteStage parent_lt n z)
  have hpre : IsPreconnected ({x}ᶜ : Set S) := by
    rw [← IsInducing.subtypeVal.isPreconnected_image]
    have he : (Subtype.val : S → s.Tree) '' {x}ᶜ = S ∩ {x.val}ᶜ := by
      ext z
      exact ⟨by rintro ⟨y, hy, rfl⟩; exact ⟨y.property, fun h ↦ hy (Subtype.ext h)⟩,
        fun hz ↦ ⟨⟨z, hz.1⟩, fun h ↦ hz.2 (congrArg Subtype.val h), rfl⟩⟩
    rw [he]
    exact s.preconnected_inter_subtree hS (preconnected_puncture_of_infinite parent_lt hx)
      (.of_forall fun n z _ ↦ hne n z)
  have : PreconnectedSpace ({x}ᶜ : Set S) := isPreconnected_iff_preconnectedSpace.mp hpre
  have : Nonempty ({x}ᶜ : Set S) :=
    ⟨⟨⟨_, hS 0 (trunc_mem_finiteStage parent_lt 0 x.val)⟩,
      fun he ↦ hne 0 x.val (congrArg Subtype.val he)⟩⟩
  rw [punctureComponentCount_of_infinite parent_lt hx, punctureComponentCount]
  exact Nat.card_unique

end TopologyByExample.RigidPseudoArcTree.Marking
