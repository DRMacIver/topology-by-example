/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.Inputs
public import TopologyByExample.OpenProblems.Resolved.TreeIncidence.Small
import all TopologyByExample.OpenProblems.Resolved.TightModel.Expansion

/-!
# Clopen enlargements at the first uncountable cardinal

Use the club of good cuts directly to partition the enlargement. This step of
the Dow–Tall approach needs no reflection. We use the clopen partitions and
the cut decomposition of TreeIncidence.Chains and TreeIncidence.Small by Deklan Webster.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Cardinal Order Function
open scoped TopologyByExample

namespace TopologyByExample.TightReflection

open CompactHausdorff OrdinalCombinatorics

open Forcing.TailSplit

variable {X : Type} [TopologicalSpace X] [CompactSpace X] [T2Space X]
  [CompletelyNormalSpace X] [CountablyTightSpace X] {Y : Set X}

omit [CompactSpace X] [T2Space X] [CompletelyNormalSpace X] [CountablyTightSpace X] in
private theorem lift_patch (hy : IsOpen Y) {D : Set Y} (hd : IsClopen D) :
    Patch Y (Subtype.val '' D) := by
  refine ⟨hy.isOpenMap_subtypeVal _ hd.isOpen, Subtype.coe_image_subset _ _, ?_⟩
  rintro x ⟨hx, h⟩
  refine ⟨⟨x, hx⟩, hd.isClosed.closure_subset ?_, rfl⟩
  rw [IsInducing.subtypeVal.closure_eq_preimage_closure_image]
  exact h

/-- Any family of ℵ₁ Lindelöf sets in an open subspace can be covered by a single
relatively clopen set partitioned into ℵ₁ relatively clopen σ-compact sets. -/
theorem small_patch (h : SmallInputs) (hy : IsOpen Y) {K : Idx → Set X}
    (hl : ∀ a, IsLindelof (K a)) (hk : ∀ a, K a ⊆ Y) :
    ∃ Z, Partitioned Y Z ∧ (⋃ a, K a) ⊆ Z := by
  classical
  obtain ⟨⟨hb, hs, he, ht⟩, hp, hd⟩ := h
  have : FrechetUrysohnSpace X := frechet_of_small he hp hd hb hs
  have := tight_subspace Y
  choose V hv hvσ hkv hvy using fun a ↦ sigma_enlarge hy (hl a) (hk a)
  choose W hw hwσ hwy hwv using fun x : Y ↦ sigma_neighbourhood hy x.property
  let U (i : Idx ⊕ Y) : Set Y := Subtype.val ⁻¹' (Sum.elim V W i)
  have ho (i) : IsOpen (U i) := by
    cases i with
    | inl a => exact (hv a).preimage continuous_subtypeVal
    | inr x => exact (hw x).preimage continuous_subtypeVal
  have hσ (i) : IsSigmaCompact ((Subtype.val : Y → X) '' U i) := by
    unfold U
    rw [Subtype.image_preimage_val]
    cases i with
    | inl a => exact (inter_eq_right.mpr (hvy a)).symm ▸ hvσ a
    | inr x => exact (inter_eq_right.mpr (hwv x)).symm ▸ hwσ x
  have hl' (i) : IsLindelof (U i) :=
    IsInducing.subtypeVal.isLindelof_iff.mpr (hσ i).isLindelof
  have hu : ⋃ i, U i = Set.univ :=
    eq_univ_of_forall fun x ↦ mem_iUnion.mpr ⟨Sum.inr x, hwy x⟩
  have hsel := selection_of_frechet hp hb (tailSeparation_of_split ht) Y hy U ho hl'
  have hsize : #(range (Sum.inl : Idx → Idx ⊕ Y)) ≤ ℵ₁ := mk_range_le.trans_eq card_index
  have htop : IsClosed (part U Set.univ) := by simp [part, hu]
  obtain ⟨f, -, hf, hsub, hcl⟩ := hsel.build_chain hu ho hl' hsize (subset_univ _) htop
  let L (a : Idx) := part U (f a)
  have hbefore (a : Idx) : CompactHausdorff.before L a = part U (before f a) :=
    (part_union U (fun b : Iio a ↦ f b.val)).symm
  have hg (a : Idx) : CompactHausdorff.before L a ⊆ L a :=
    (hbefore a).subset.trans (subset_closure.trans (hcl a))
  have hgood : ¬ IsStationary (badCuts Set.univ L) := by
    intro hbad
    apply hsel.nonstationary hf hcl
    apply (CompactHausdorff.isStationary_inter_club hbad isClub_limitStages).mono
    rintro a ⟨ha, hlim⟩
    refine ⟨hlim, fun hc ↦ ha ?_⟩
    rw [hbefore a]
    exact inter_subset_right.trans hc.closure_subset
  obtain ⟨D, hD, hsmall, hdis, heq⟩ := cut_partition (fun a ↦ open_part ho (f a))
    (fun _ ↦ subset_univ _) hg hgood
  have hD' (a) : IsClopen (D a) :=
    ⟨isClosed_of_closure_subset fun _ hx ↦ (hD a).closed ⟨trivial, hx⟩, (hD a).isOpen⟩
  have hL : IsClopen (⋃ a, L a) := by
    refine ⟨?_, isOpen_iUnion fun a ↦ open_part ho _⟩
    rw [show (⋃ a, L a) = part U (⋃ a, f a) from (part_union U f).symm,
      ← union_before f, part_union]
    refine closed_union ((part_mono U).comp (mono_before f)) fun a ↦ ?_
    rw [← part_union, union_before]
    exact (hcl a).trans (part_mono U (subset_iUnion f a))
  let e := (Subtype.val : Y → X)
  refine ⟨e '' (⋃ a, L a), ⟨lift_patch hy hL, (fun a ↦ e '' D a),
    (fun a ↦ lift_patch hy (hD' a)), ?_, ?_, ?_⟩, ?_⟩
  · intro a
    obtain ⟨b, hb⟩ := hsmall a
    have hs' : IsSigmaCompact (e '' L b) := by
      unfold L part
      rw [image_iUnion₂]
      exact isSigmaCompact_biUnion (hf b) fun i _ ↦ hσ i
    exact (lift_patch hy (hD' a)).sigma hs' (Subtype.coe_image_subset _ _) (image_mono hb)
  · exact fun _ _ hne ↦ (hdis hne).image Subtype.val_injective.injOn
      (subset_univ _) (subset_univ _)
  · rw [← image_iUnion, heq]
  · intro x hx
    obtain ⟨a, ha⟩ := mem_iUnion.mp hx
    obtain ⟨b, hb⟩ := mem_iUnion.mp (hsub (mem_range_self a))
    exact ⟨⟨x, hk a ha⟩, mem_iUnion.mpr ⟨b, mem_iUnion₂.mpr
      ⟨Sum.inl a, hb, hkv a ha⟩⟩, rfl⟩

end TopologyByExample.TightReflection
