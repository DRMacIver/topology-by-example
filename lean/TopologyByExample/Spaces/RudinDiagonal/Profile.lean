/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RudinDiagonal.Example
public import TopologyByExample.Spaces.RudinDiagonal.Comparison
public import TopologyByExample.Spaces.RudinDiagonal.Spread
public import TopologyByExample.Spaces.RudinDiagonal.Paracompact
public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.GridProperties

/-!
# The two squares underlying the translated Rudin surface

The projection gives an unbounded continuous function. The upper
square retains a horizontal interval after any countable deletion.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.RudinDiagonal

open RudinManifold Cardinal

/-- Normality and Hausdorffness together. -/
theorem normal_hausdorff : NormalSpace Surface ∧ T2Space Surface :=
  ⟨inferInstance, inferInstance⟩

/-- Both atlases have the same underlying set of two squares. -/
theorem cardinality : #Surface = 𝔠 := by
  let e : Surface ≃ Bool × (I × I) :=
    ⟨fun z ↦ (z.below, z.pos), fun z ↦ ⟨z.1, z.2⟩, fun _ ↦ rfl, fun _ ↦ rfl⟩
  rw [mk_congr e, mk_prod, mk_prod, mk_bool, mk_Ioo_real zero_lt_one,
    lift_id, lift_id, lift_id, continuum_mul_self, ofNat_mul_continuum]

/-- The abscissa gives a continuous surjection onto the real line. -/
theorem unbounded : ¬ PseudocompactSpace Surface := by
  intro h
  let f (z : Surface) := height (projection z).1
  have hf : Continuous f := height.continuous.comp continuous_projection.fst
  obtain ⟨M, hM⟩ := (h.bddAbove_and_bddBelow_range ⟨_, hf⟩).1
  obtain ⟨x, hx⟩ := height.surjective (M + 1)
  exact (lt_add_one M).not_ge (hM ⟨point false (x, mid), hx⟩)

/-- Countably many deletions cannot meet every horizontal segment. -/
theorem no_dispersion : ¬ HasCountableDispersionSet Surface := by
  rintro ⟨S, hs, hd⟩
  obtain ⟨y, hy⟩ : ∃ y : I, y ∉ (fun z : Surface ↦ z.pos.2) '' S := by
    by_contra! h
    have hc : (Set.univ : Set I).Countable :=
      (hs.image (fun z ↦ z.pos.2)).mono (fun y _ ↦ h y)
    rw [← le_aleph0_iff_set_countable, mk_univ, mk_Ioo_real zero_lt_one] at hc
    exact aleph0_lt_continuum.not_ge hc
  have : PreconnectedSpace I := isPreconnected_iff_preconnectedSpace.mp isPreconnected_Ioo
  let f (x : I) := point false (x, y)
  have hf : Continuous f := (continuous_param none).comp (continuous_id.prodMk continuous_const)
  have hsub : range f ⊆ Sᶜ := by
    rintro _ ⟨x, rfl⟩ h
    exact hy ⟨_, h, rfl⟩
  have : Nontrivial I := height.symm.injective.nontrivial
  obtain ⟨a, b, hab⟩ := exists_pair_ne I
  exact hab (congrArg (fun z ↦ z.pos.1)
    (hd _ hsub (isPreconnected_range hf) (mem_range_self a) (mem_range_self b)))

end TopologyByExample.RudinDiagonal
