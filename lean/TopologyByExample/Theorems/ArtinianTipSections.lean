/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianTipProduct
public import TopologyByExample.Theorems.ArtinianEndCoherence
public import TopologyByExample.Theorems.ArtinianPoles
public import Mathlib.SetTheory.Cardinal.Basic

/-!
# Projection and sections for a product with closed fibres collapsed

The projection is a retraction. When the first factor is compact
the inverse image of any compact set is compact, so coherence
descends under the projection.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.TipProduct

universe u

variable {F Y : Type u} [TopologicalSpace F] [TopologicalSpace Y]

open Cardinal hiding univ

/-- A section at a chosen point in the first factor. -/
@[expose] noncomputable def line (f : F) (y : Y) : TipProduct F Y := pack (f, y)

omit [TopologicalSpace F] in
@[simp] theorem proj_line (f : F) (y : Y) : proj (line f y) = y := proj_pack _

omit [TopologicalSpace F] in
@[simp] theorem line_tip (f : F) (t : closedPoints Y) : line f t.val = tip t := pack_tip f t

omit [TopologicalSpace F] in
@[simp] theorem line_old (f : F) (y : Base Y) : line f y.val = old (f, y) := pack_old f y

omit [TopologicalSpace F] in
/-- The section through a fixed point is injective. -/
theorem line_injective (f : F) : Function.Injective (line (Y := Y) f) :=
  Function.LeftInverse.injective (g := proj) (proj_line f)

omit [TopologicalSpace F] in
/-- The projection is onto. -/
theorem proj_surjective [Nonempty F] : Function.Surjective (proj : TipProduct F Y → Y) :=
  fun y ↦ ⟨line (Classical.arbitrary F) y, proj_line _ _⟩

omit [TopologicalSpace F] in
/-- Finite thickening leaves infinite cardinality unchanged. -/
theorem cardinality [Nonempty F] [Finite F] [Infinite Y] :
    #(TipProduct F Y) = #Y := by
  refine le_antisymm ((mk_le_of_surjective surjective).trans ?_)
    (mk_le_of_surjective proj_surjective)
  rw [mk_prod, lift_id, lift_id]
  exact (mul_eq_right (aleph0_le_mk Y)
    ((mk_lt_aleph0_iff.mpr (inferInstance : Finite F)).le.trans (aleph0_le_mk Y))
    (mk_ne_zero_iff.mpr (inferInstance : Nonempty F))).le

variable [ArtinianSpace F] [ArtinianSpace Y]

/-- The sections are continuous. -/
theorem continuous_line (f : F) : Continuous (line (Y := Y) f) := by
  have : AlexandrovDiscrete F := ArtinianSpace.alexandrov
  have : AlexandrovDiscrete Y := ArtinianSpace.alexandrov
  exact continuous_pack.comp (continuous_const.prodMk continuous_id)

/-- All closed points are the singletons over closed points of the second factor. -/
theorem closed_iff (p : TipProduct F Y) :
    IsClosed ({p} : Set (TipProduct F Y)) ↔ ∃ t, p = tip t := by
  constructor
  · intro h
    rcases p with ⟨f, y⟩ | t
    · have hs := h.preimage (continuous_line f)
      rw [← line_old, show line f ⁻¹' {line f y.val} = {y.val} by
        ext; simp only [mem_preimage, mem_singleton_iff, (line_injective f).eq_iff]] at hs
      exact (y.property hs).elim
    exact ⟨t, rfl⟩
  rintro ⟨t, rfl⟩
  exact closed_tip _

variable [Nonempty F]

/-- A fixed-point-free continuous map lifts using a section. -/
theorem not_fixed (h : ¬FixedPointProperty Y) : ¬FixedPointProperty (TipProduct F Y) := by
  intro he
  apply h
  refine ⟨fun g hg ↦ ?_⟩
  let f := Classical.arbitrary F
  obtain ⟨x, hx⟩ := he.out (line f ∘ g ∘ proj)
    ((continuous_line f).comp (hg.comp continuous_proj))
  exact ⟨proj x, (proj_line f _).symm.trans (congrArg proj hx)⟩

variable [CompactSpace F]

/-- A compact set lifts to a compact subset under the projection. -/
theorem compact_preimage {K : Set Y} (hk : IsCompact K) :
    IsCompact ((proj : TipProduct F Y → Y) ⁻¹' K) := by
  have : AlexandrovDiscrete F := ArtinianSpace.alexandrov
  have : AlexandrovDiscrete Y := ArtinianSpace.alexandrov
  have he : (proj : TipProduct F Y → Y) ⁻¹' K = pack '' (univ ×ˢ K) := by
    apply Set.ext
    intro z
    obtain ⟨a, rfl⟩ := surjective z
    rw [mem_preimage, proj_pack]
    exact ⟨fun h ↦ ⟨a, ⟨mem_univ _, h⟩, rfl⟩, by
      rintro ⟨b, hb, h⟩
      have := congrArg proj h
      rw [proj_pack, proj_pack] at this
      exact this ▸ hb.2⟩
  rw [he]
  exact (isCompact_univ.prod hk).image continuous_pack

/-- A compact space gives a compact product after collapsing closed fibres. -/
theorem compact [CompactSpace Y] : CompactSpace (TipProduct F Y) :=
  ⟨compact_preimage isCompact_univ⟩

/-- Coherence descends to the second factor. -/
theorem coherent [h : CoherentSpace (TipProduct F Y)] : CoherentSpace Y := by
  have hs {K : Set Y} (hk : IsSaturated K) :
      IsSaturated ((proj : TipProduct F Y → Y) ⁻¹' K) :=
    isSaturated_iff_forall_specLE.mpr fun x hx y hy ↦
      isSaturated_iff_forall_specLE.mp hk _ hx _ (hy.map continuous_proj)
  refine ⟨fun U V hu su hv sv ↦ ?_⟩
  have hk := h.isCompact_inter _ _ (compact_preimage hu) (hs su) (compact_preimage hv) (hs sv)
  rw [← preimage_inter] at hk
  rw [← image_preimage_eq (U ∩ V) (proj_surjective (F := F))]
  exact hk.image continuous_proj

end TopologyByExample.TipProduct
