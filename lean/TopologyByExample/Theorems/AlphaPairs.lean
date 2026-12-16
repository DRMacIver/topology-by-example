/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaProperties
public import TopologyByExample.Theorems.OrderExtra
public import TopologyByExample.Theorems.LocalOrder
public import TopologyByExample.Theorems.PSpaces
public import TopologyByExample.Operators.ConsolidatedPart01
public import TopologyByExample.Operators.ConsolidatedPart02
public import TopologyByExample.Theorems.CutPointExamples
public import TopologyByExample.Theorems.CompleteProperties
public import TopologyByExample.Theorems.CozeroComplements
public import Mathlib.Topology.NoetherianSpace

/-!
# Sequence selection on ordered spaces and extensions

Traces of convex neighbourhoods on a countable subset have countable bases.
A P-space has a least neighbourhood on each such trace. Both conditions
suffice for the strongest diagonal selection property.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology Filter TopologicalSpace

namespace TopologyByExample.Alpha

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

private theorem small_go [h : GeneralizedOrderedSpace X] (x : X)
    (s : Set X) (hs : s.Countable) : (𝓝[s] x).IsCountablyGenerated := by
  classical
  obtain ⟨o, ho⟩ := h.out
  let S := insert x s
  have : Countable S := hs.insert x
  let interval := fun a : S × S ↦ Icc a.1.val a.2.val ∩ s
  have hb : (𝓝[s] x).HasBasis (fun a ↦ interval a ∈ 𝓝[s] x) interval := by
    apply hasBasis_iff.mpr
    intro V
    refine ⟨?_, fun ⟨a, ha, h⟩ ↦ mem_of_superset ha h⟩
    intro hV
    obtain ⟨W, hw, hsub⟩ := mem_nhdsWithin_iff_exists_mem_nhds_inter.mp hV
    obtain ⟨U, hu, hc, hwu⟩ := ho x W hw
    have lower : ∃ a : S, a.val ∈ U ∧ Ici a.val ∈ 𝓝[s] x := by
      by_cases hy : ∃ y ∈ s, y ∈ U ∧ y < x
      · obtain ⟨y, hys, hyu, hyx⟩ := hy
        obtain ⟨A, ha, hca, hya⟩ := ho x {y}ᶜ (isClosed_singleton.isOpen_compl.mem_nhds hyx.ne')
        refine ⟨⟨y, mem_insert_of_mem _ hys⟩, hyu, mem_nhdsWithin_of_mem_nhds ?_⟩
        exact mem_of_superset ha fun z hz ↦ le_of_not_gt fun hzy ↦
          hya (hca.out hz (mem_of_mem_nhds ha) ⟨hzy.le, hyx.le⟩) rfl
      · exact ⟨⟨x, mem_insert _ _⟩, mem_of_mem_nhds hu,
          mem_of_superset (inter_mem_nhdsWithin s hu) fun z hz ↦
            le_of_not_gt fun hzx ↦ hy ⟨z, hz.1, hz.2, hzx⟩⟩
    have upper : ∃ b : S, b.val ∈ U ∧ Iic b.val ∈ 𝓝[s] x := by
      by_cases hy : ∃ y ∈ s, y ∈ U ∧ x < y
      · obtain ⟨y, hys, hyu, hxy⟩ := hy
        obtain ⟨A, ha, hca, hya⟩ := ho x {y}ᶜ (isClosed_singleton.isOpen_compl.mem_nhds hxy.ne)
        refine ⟨⟨y, mem_insert_of_mem _ hys⟩, hyu, mem_nhdsWithin_of_mem_nhds ?_⟩
        exact mem_of_superset ha fun z hz ↦ le_of_not_gt fun hyz ↦
          hya (hca.out (mem_of_mem_nhds ha) hz ⟨hxy.le, hyz.le⟩) rfl
      · exact ⟨⟨x, mem_insert _ _⟩, mem_of_mem_nhds hu,
          mem_of_superset (inter_mem_nhdsWithin s hu) fun z hz ↦
            le_of_not_gt fun hxz ↦ hy ⟨z, hz.1, hz.2, hxz⟩⟩
    obtain ⟨a, ha, hl⟩ := lower
    obtain ⟨b, hb, hr⟩ := upper
    exact ⟨(a, b), inter_mem (inter_mem hl hr) self_mem_nhdsWithin,
      fun _ hz ↦ hsub ⟨hwu (hc.out ha hb hz.1), hz.2⟩⟩
  exact hb.isCountablyGenerated

/-- Generalized ordered spaces have the strongest diagonal selection property. -/
theorem of_go [GeneralizedOrderedSpace X] : Space .one X :=
  of_countably_generated small_go

/-- On an orderable neighbourhood, take a countable basis on the trace. -/
theorem of_local_order [h : LocallyOrderableSpace X] : Space .one X := by
  apply of_countably_generated
  intro x s hs
  obtain ⟨U, hu, o, ho⟩ := h.out x
  have := generalizedOrdered_of_orderable (X := U) ⟨o, ho⟩
  let a : U := ⟨x, mem_of_mem_nhds hu⟩
  let t : Set U := Subtype.val ⁻¹' s
  have ht : t.Countable := hs.preimage Subtype.val_injective
  have : (𝓝[t] a).IsCountablyGenerated := small_go a t ht
  have he : map Subtype.val (𝓝[t] a) = 𝓝[s] x := by
    rw [nhdsWithin_subtype, map_comap_of_mem]
    · rw [image_preimage_eq_inter_range, Subtype.range_val]
      exact nhdsWithin_inter_of_mem' (mem_nhdsWithin_of_mem_nhds hu)
    · exact mem_of_superset self_mem_nhdsWithin (image_subset_range _ _)
  rw [← he]
  infer_instance

/-- Countable intersections give a least neighbourhood on a countable trace. -/
theorem of_p_space [PSpace X] : Space .one X := by
  classical
  apply of_countably_generated
  intro x s hs
  have chooseU (y : s) : ∃ U, IsOpen U ∧ x ∈ U ∧ ∀ V ∈ 𝓝 x, y.val ∈ U → y.val ∈ V := by
    by_cases hy : ∀ V ∈ 𝓝 x, y.val ∈ V
    · exact ⟨univ, isOpen_univ, trivial, fun V hv _ ↦ hy V hv⟩
    push Not at hy
    obtain ⟨V, hv, hy⟩ := hy
    obtain ⟨W, hwv, hw, hx⟩ := mem_nhds_iff.mp hv
    exact ⟨W, hw, hx, fun _ _ h ↦ (hy (hwv h)).elim⟩
  choose U ho hx hu using chooseU
  have : Countable s := hs
  have hi := (PSpace.isOpen_iInter U ho).mem_nhds (mem_iInter.mpr hx)
  have hb : (𝓝[s] x).HasBasis (fun _ : Unit ↦ True) (fun _ ↦ s ∩ ⋂ y, U y) := by
    apply hasBasis_iff.mpr
    intro V
    refine ⟨?_, fun ⟨_, _, h⟩ ↦ mem_of_superset (inter_mem_nhdsWithin s hi) h⟩
    intro hv
    obtain ⟨W, hw, h⟩ := mem_nhdsWithin_iff_exists_mem_nhds_inter.mp hv
    exact ⟨(), trivial, fun y hy ↦ h ⟨hu ⟨y, hy.1⟩ W hw (mem_iInter.mp hy.2 _), hy.1⟩⟩
  exact hb.isCountablyGenerated

/-- The original space embeds in its closed extension. -/
theorem closed_ext [Space .four (ClosedExtension X)] : Space .four X :=
  of_embedding ClosedExtension.isEmbedding_some

/-- The original space embeds in its open extension. -/
theorem open_ext [Space .four (OpenExtension X)] : Space .four X :=
  of_embedding OpenExtension.isEmbedding_some

/-- Both summands inherit the selection property. -/
theorem summands [Space .four (X ⊕ Y)] : Space .four X ∧ Space .four Y :=
  ⟨of_embedding (Y := X ⊕ Y) IsEmbedding.inl, of_embedding (Y := X ⊕ Y) IsEmbedding.inr⟩

/-- The zero section embeds in the space with attached lines. -/
theorem lines [Space .four (AttachedLines X)] : Space .four X :=
  of_embedding AttachedLines.closedEmbedding.isEmbedding

end TopologyByExample.Alpha

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- The image of a cozero set in the real line is compact and omits zero. -/
theorem basicallyDisconnected_noetherian [NoetherianSpace X] : BasicallyDisconnectedSpace X := by
  constructor
  intro U hu
  have hop := hu.isOpen
  obtain ⟨f, hf, he⟩ := hu
  have hh (x : X) : f x = 0 ↔ x ∉ U := Set.ext_iff.mp he x
  have hu' : IsClosed U := by
    have h : U = f ⁻¹' (f '' U) := by
      refine Subset.antisymm (subset_preimage_image _ _) ?_
      rintro x ⟨y, hy, hyx⟩
      by_contra hx
      exact (hh y).mp (hyx.trans ((hh x).mpr hx)) hy
    rw [h]
    exact ((NoetherianSpace.isCompact U).image hf).isClosed.preimage hf
  rwa [hu'.closure_eq]

/-- The closure of the region where the first function is smaller separates the zero sets. -/
theorem stronglyZeroDimensional_of_basicallyDisconnected [BasicallyDisconnectedSpace X] :
    StronglyZeroDimensionalSpace X := by
  constructor
  rintro A B ⟨f, hf, rfl⟩ ⟨g, hg, rfl⟩ hd
  let U := {x | |f x| < |g x|}
  have hu : IsCozero U := by
    refine ⟨fun x ↦ max (|g x| - |f x|) 0, (hg.abs.sub hf.abs).max continuous_const, ?_⟩
    ext x
    change max (|g x| - |f x|) 0 = 0 ↔ ¬ |f x| < |g x|
    rw [not_lt, ← sub_nonpos]
    exact ⟨fun h ↦ (le_max_left _ _).trans h.le, max_eq_right⟩
  refine ⟨closure U, hu.isClopen_closure, ?_, ?_⟩
  · intro x hx
    apply subset_closure
    change f x = 0 at hx
    change |f x| < |g x|
    rw [hx, abs_zero]
    exact abs_pos.mpr (fun h ↦ disjoint_left.mp hd hx h)
  · intro x hx h
    have hm : |f x| ≤ |g x| := closure_minimal
      (show U ⊆ {y | |f y| ≤ |g y|} from
        fun y hy ↦ (show |f y| < |g y| from hy).le)
      (isClosed_le hf.abs hg.abs) h
    change g x = 0 at hx
    rw [hx, abs_zero] at hm
    exact disjoint_left.mp hd (abs_nonpos_iff.mp hm) hx

end TopologyByExample
