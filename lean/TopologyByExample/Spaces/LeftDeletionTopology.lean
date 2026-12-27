/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LeftDeletionBasic
public import TopologyByExample.Spaces.SorgenfreyLine

/-!
# The topology between the usual and lower-limit lines

All open neighbourhoods contain a right half-interval and meet each
adjacent left interval. This gives the sandwich by familiar topologies
and identifies the dense subsets.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LeftDeletion

namespace Line

variable {I : Rule} {x : Line I} {U : Set (Line I)}

instance : T2Space (Line I) :=
  T2Space.of_injective_continuous (coord I).injective continuous_val

instance : Nonempty (Line I) := ⟨⟨0⟩⟩

theorem around (hu : U ∈ 𝓝 x) :
    ∃ a b, x.val ∈ Ioo a b ∧ ∃ F : Set ℝ, Hole I x.val F ∧
      val ⁻¹' (Ioo a b \ F) ⊆ U := by
  obtain ⟨O, ho, ho', hx⟩ := mem_nhds_iff.mp hu
  obtain ⟨V, hv, hm, F, hf, hs⟩ := open_iff.mp ho' x hx
  obtain ⟨a, b, hp, ht⟩ := mem_nhds_iff_exists_Ioo_subset.mp (hv.mem_nhds hm)
  exact ⟨a, b, hp, F, hf, fun y h ↦ ho (hs ⟨ht h.1, h.2⟩)⟩

/-- Each neighbourhood contains a full right half-interval. -/
theorem right (hu : U ∈ 𝓝 x) : ∃ b > x.val, val ⁻¹' Ico x.val b ⊆ U := by
  obtain ⟨a, b, ⟨ha, hb⟩, F, hf, hs⟩ := around hu
  refine ⟨b, hb, ?_⟩
  rintro y ⟨h, h'⟩
  exact hs ⟨⟨ha.trans_le h, h'⟩, fun hy ↦ h.not_gt (hf.left hy)⟩

/-- Each neighbourhood meets every adjacent open interval on the left. -/
theorem left (hu : U ∈ 𝓝 x) {a : ℝ} (ha : a < x.val) :
    ∃ y ∈ U, y.val ∈ Ioo a x.val := by
  obtain ⟨b, c, ⟨hb, hc⟩, F, hf, hs⟩ := around hu
  have hn : ¬Ioo (max a b) x.val ⊆ F :=
    fun h ↦ I.proper (max_lt ha hb) (I.mono h hf.small)
  obtain ⟨t, ⟨ht, ht'⟩, hf'⟩ := not_subset.mp hn
  exact ⟨⟨t⟩, hs ⟨⟨(max_lt_iff.mp ht).2, ht'.trans hc⟩, hf'⟩,
    (max_lt_iff.mp ht).1, ht'⟩

theorem dense_iff {D : Set (Line I)} : Dense D ↔ Dense (val '' D) := by
  constructor
  · intro hd
    exact (coord I).surjective.denseRange.dense_image continuous_val hd
  · intro hd
    apply dense_iff_inter_open.mpr
    rintro U hu ⟨x, hx⟩
    obtain ⟨b, hb, hs⟩ := right (hu.mem_nhds hx)
    obtain ⟨_, ⟨ha, ht⟩, y, hy, rfl⟩ := hd.inter_open_nonempty (Ioo x.val b)
      isOpen_Ioo (nonempty_Ioo.mpr hb)
    exact ⟨y, hs ⟨ha.le, ht⟩, hy⟩

instance : SeparableSpace (Line I) := by
  obtain ⟨D, hc, hd⟩ := exists_countable_dense ℝ
  refine ⟨val ⁻¹' D, hc.preimage (coord I).injective, dense_iff.mpr ?_⟩
  exact hd.mono fun t ht ↦ ⟨⟨t⟩, ht, rfl⟩

theorem from_lower :
    Continuous (fun t : SorgenfreyLine ↦ (⟨SorgenfreyLine.toReal t⟩ : Line I)) := by
  refine continuous_def.mpr fun U hu ↦ SorgenfreyLine.isOpen_iff.mpr fun t ht ↦ ?_
  obtain ⟨b, hb, hs⟩ := right (hu.mem_nhds ht)
  exact ⟨SorgenfreyLine.toReal.symm b, hb, fun _ h ↦ hs h⟩

instance : HereditarilyLindelofSpace (Line I) := by
  let f (t : SorgenfreyLine) := (⟨SorgenfreyLine.toReal t⟩ : Line I)
  have surj : Surjective f := fun x ↦ ⟨SorgenfreyLine.toReal.symm x.val, rfl⟩
  refine HereditarilyLindelofSpace.of_forall_isOpen fun U _ ↦ ?_
  have h := (HereditarilyLindelofSpace.isLindelof (f ⁻¹' U)).image
    (show Continuous f from from_lower)
  rwa [image_preimage_eq _ surj] at h

end Line

end TopologyByExample.LeftDeletion
