/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SharedFort
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
import TopologyByExample.Spaces.SharedInterval.FortCompact
import TopologyByExample.Spaces.SharedInterval.StripUnion
import TopologyByExample.Theorems.TwoLayerGroup

/-!
# The compact-open homeomorphism group of the Fortissimo interval extension

The original points are exactly the closed points. On this layer a homeomorphism
must fix the unique non-isolated point. At every other original point, agreement
is an open condition because the image is relatively isolated in the layer.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology Filter

namespace TopologyByExample.SharedInterval.Fort

open Space FortissimoCardinalities

local notation "Ω" => (univ : Set (Fortissimo AlephOne))
local notation "ι" => old (D := Ω)

private theorem closed_iff (y : Fort) : IsClosed ({y} : Set Fort) ↔ y ∈ range ι := by
  constructor
  · intro h
    cases y with
    | old x => exact mem_range_self x
    | strip i t =>
      cases i with
      | none => exact ⟨Fortissimo.point, (common Ω t Fortissimo.point).mem_closed h rfl⟩
      | some d => exact ⟨d.val, (private_strip d t).mem_closed h rfl⟩
  · rintro ⟨x, rfl⟩
    simpa only [image_singleton] using
      (oldEmbedding Ω).isClosedMap _ (isClosed_singleton (x := x))

private theorem invariant (e : Fort ≃ₜ Fort) (y : Fort) : e y ∈ range ι ↔ y ∈ range ι := by
  rw [← closed_iff, ← closed_iff, ← image_singleton, e.isClosed_image]

private theorem fixed (e : Fort ≃ₜ Fort) : e (ι Fortissimo.point) = ι Fortissimo.point := by
  obtain ⟨a, ha⟩ := (invariant e _).mpr (mem_range_self Fortissimo.point)
  cases a with
  | point => exact ha.symm
  | coe a =>
    have := alephOne_uncountable
    exfalso
    apply Fortissimo.not_isOpen_singleton_point (X := AlephOne)
    have h : (e ∘ ι) ⁻¹' E Ω {(a : Fortissimo AlephOne)} = {Fortissimo.point} := by
      ext x
      obtain ⟨b, hb⟩ := (invariant e _).mpr (mem_range_self x)
      rw [mem_preimage, Function.comp_apply, ← hb]
      change b = a ↔ x = Fortissimo.point
      rw [← (oldEmbedding Ω).injective.eq_iff, hb, ha, e.injective.eq_iff, old.injEq]
    rw [← h]
    exact (open_E Ω (Fortissimo.isOpen_singleton_some a)).preimage
      (e.continuous.comp (oldEmbedding Ω).continuous)

/-- Equip the homeomorphisms with their compact-open topology. -/
local instance compactOpenTopology : TopologicalSpace (Fort ≃ₜ Fort) :=
  compactOpenHomeoTopology Fort

private theorem agrees (e : Fort ≃ₜ Fort) (y : Fort) (hy : y ∈ range ι) :
    ∀ᶠ g : Fort ≃ₜ Fort in 𝓝 e, g y = e y := by
  obtain ⟨a, ha⟩ := (invariant e y).mpr hy
  cases a with
  | point =>
    obtain rfl : ι Fortissimo.point = y := e.injective ((fixed e).trans ha)
    exact Eventually.of_forall fun g ↦ (fixed g).trans (fixed e).symm
  | coe a =>
    have hev : Continuous (fun g : Fort ≃ₜ Fort ↦ g y) :=
      (continuous_eval_const (F := C(Fort, Fort)) y).comp
        (show Continuous (Homeomorph.toContinuousMap : (Fort ≃ₜ Fort) → C(Fort, Fort))
          from continuous_induced_dom)
    have hm : e y ∈ E Ω {(a : Fortissimo AlephOne)} := by rw [← ha]; exact rfl
    have hn := (open_E Ω (Fortissimo.isOpen_singleton_some a)).mem_nhds hm
    filter_upwards [hev.continuousAt.tendsto hn] with g hg
    obtain ⟨b, hb⟩ := (invariant g y).mpr hy
    change g y ∈ E Ω {(a : Fortissimo AlephOne)} at hg
    rw [← hb] at hg
    exact hb.symm.trans ((congrArg ι hg).trans ha)

/-- The compact-open group operations on the open union of intervals lift
to the whole space by prescribing finitely many original point images. -/
theorem compactOpen : CompactOpenHomeoGroup Fort :=
  compactOpen_of_two_layers (range ι) (oldEmbedding Ω).isClosed_range.isOpen_compl invariant
    agrees finite_old compact_rest (strip_group Ω)

end TopologyByExample.SharedInterval.Fort
