/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.SpmAndArxivSurveys

/-!
# Closed Lindelöf subspaces of quotient `s`-images of locally separable metric spaces

Let `f : M → X` be a quotient map with separable fibres, `M` metric and locally separable, and let
`F` be a closed Lindelöf subspace of the Hausdorff space `X`. Take a locally finite open cover
`v` of `M` by separable sets. Each point of `F` lies in only countably many sets `f '' v a`. A
maximal set `E ⊆ F` with at most one point in each `f '' v a` is closed and discrete in `X`, so it
is countable, and hence countably many of the separable sets `f '' v a ∩ F` cover `F`.

This answers Question 4.6 in the survey of S. Lin and J. Zhang on point-countable covers.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.QuotientSImageLindelof

open SpmAndArxivSurveys

private theorem separable {X M : Type} [TopologicalSpace X] [T2Space X] [MetricSpace M]
    {f : M → X} (hM : IsLocallySeparable M) (hf : IsQuotientSMap f) {F : Set X}
    (hL : IsLindelof F) : SeparableSpace F := by
  obtain ⟨hq, hs⟩ := hf
  choose U hU hxU hsep using hM
  obtain ⟨v, hvo, hvc, hvf, hvU⟩ := precise_refinement U hU
    (iUnion_eq_univ_iff.mpr fun x ↦ ⟨x, hxU x⟩)
  have hvs (a : M) : IsSeparable (v a) :=
    have := hsep a
    (IsSeparable.of_subtype (U a)).mono (hvU a)
  let L (x : X) : Set M := {a | x ∈ f '' v a}
  have hLc (x : X) : (L x).Countable := by
    have := hs x
    obtain ⟨c, hcs, hc, hd⟩ := (IsSeparable.of_subtype (f ⁻¹' {x})).exists_countable_dense_subset
    refine (hc.biUnion fun z _ ↦ (hvf.point_finite z).countable).mono ?_
    rintro a ⟨z, hz, hzx⟩
    obtain ⟨w, hwv, hwc⟩ := mem_closure_iff.mp (hd (show z ∈ f ⁻¹' {x} from hzx)) _ (hvo a) hz
    exact mem_biUnion hwc hwv
  -- a maximal set with at most one point in each image
  let r (x y : X) : Prop := ∀ a, ¬ (x ∈ f '' v a ∧ y ∈ f '' v a)
  obtain ⟨E, hE⟩ := zorn_subset {E : Set X | E ⊆ F ∧ E.Pairwise r} fun c hc hchain ↦
    ⟨⋃₀ c, ⟨sUnion_subset fun s hs ↦ (hc hs).1,
      (pairwise_sUnion hchain.directedOn).mpr fun s hs ↦ (hc hs).2⟩,
      fun s hs ↦ subset_sUnion_of_mem hs⟩
  obtain ⟨hEF, hEr⟩ := hE.prop
  have hcl (S : Set X) (hS : S ⊆ E) : IsClosed S := by
    refine hq.isClosed_preimage.mp (isClosed_of_closure_subset fun z hz ↦ ?_)
    obtain ⟨a, ha⟩ := iUnion_eq_univ_iff.mp hvc z
    have hz' : z ∈ closure (f ⁻¹' S ∩ v a) := by
      rw [inter_comm]
      exact (hvo a).inter_closure ⟨ha, hz⟩
    obtain ⟨w, hwS, hwv⟩ := closure_nonempty_iff.mp ⟨z, hz'⟩
    have hsub : f ⁻¹' S ∩ v a ⊆ f ⁻¹' {f w} := by
      rintro u ⟨huS, huv⟩
      by_contra hne
      exact hEr (hS huS) (hS hwS) hne a ⟨mem_image_of_mem f huv, mem_image_of_mem f hwv⟩
    have : f z = f w := closure_minimal hsub (isClosed_singleton.preimage hq.continuous) hz'
    exact show f z ∈ S from this ▸ hwS
  have hEc : E.Countable := by
    refine (hL.of_isClosed_subset (hcl E Subset.rfl) hEF).countable
      (discreteTopology_iff_forall_isClosed.mpr fun s ↦ ?_)
    rw [← preimage_image_eq s Subtype.val_injective]
    exact (hcl _ (Subtype.coe_image_subset E s)).preimage continuous_subtypeVal
  -- countably many images cover the subspace
  let A : Set M := ⋃ x ∈ E, L x
  have hAc : A.Countable := hEc.biUnion fun x _ ↦ hLc x
  have hcov (x : X) (hx : x ∈ F) : ∃ a ∈ A, x ∈ f '' v a := by
    obtain ⟨z, rfl⟩ := hq.surjective x
    obtain ⟨b, hb⟩ := iUnion_eq_univ_iff.mp hvc z
    by_cases hxE : f z ∈ E
    · exact ⟨b, mem_biUnion hxE (mem_image_of_mem f hb), mem_image_of_mem f hb⟩
    by_contra! hno
    refine hxE (hE.le_of_ge ⟨insert_subset hx hEF, ?_⟩ (subset_insert (f z) E)
      (mem_insert _ _))
    refine hEr.insert fun y hy _ ↦ ⟨fun a ha ↦ ?_, fun a ha ↦ ?_⟩
    · exact hno a (mem_biUnion hy ha.2) ha.1
    · exact hno a (mem_biUnion hy ha.1) ha.2
  choose c hcs hc hd using fun a ↦
    ((hvs a).mono (inter_subset_left (t := f ⁻¹' F))).exists_countable_dense_subset
  let D : Set X := ⋃ a ∈ A, f '' c a
  have hDF : D ⊆ F := iUnion₂_subset fun a _ ↦ image_subset_iff.mpr fun z hz ↦ (hcs a hz).2
  have hDc : D.Countable := hAc.biUnion fun a _ ↦ (hc a).image f
  refine ⟨⟨Subtype.val ⁻¹' D, hDc.preimage Subtype.val_injective, Subtype.dense_iff.mpr ?_⟩⟩
  rw [Subtype.image_preimage_coe, inter_eq_right.mpr hDF]
  intro x hx
  obtain ⟨a, ha, z, hz, rfl⟩ := hcov x hx
  exact closure_mono (subset_biUnion_of_mem (u := fun a ↦ f '' c a) ha)
    (image_closure_subset_closure_image hq.continuous (mem_image_of_mem f (hd a ⟨hz, hx⟩)))

public section

/-- TBE-OP-3864: closed Lindelöf subspaces of Hausdorff quotient `s`-images of locally separable
metric spaces are separable. -/
theorem op3864 : LinZhangQuotientSImageLocSepClosedLindelofSeparable := by
  rintro X _ _ ⟨M, _, f, hM, hf⟩ F _ hL
  exact separable hM hf (isLindelof_iff_lindelofSpace.mpr hL)

end

end TopologyByExample.OpenProblems.Resolved.QuotientSImageLindelof
