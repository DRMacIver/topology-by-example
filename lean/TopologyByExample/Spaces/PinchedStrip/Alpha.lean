/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PinchedStrip.Topology
public import TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.LongCircleRecognition

/-!
# Countable traces in the pinched strip

The long circle is first countable on every countable subset since the
latter lifts to a bounded initial segment of the long ray. The product
representation and the projection give the same control on the strip.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.PinchedStrip
open Space LongCircle

private theorem small_circle : Alpha.Small (OnePoint OpenLongRay) := by
  intro p s hs
  obtain ⟨b, hb⟩ := LongRay.bddAbove_of_countable ((hs.image unwrap).insert (unwrap p))
  let K := Icc (⊥ : LongRay) b
  let a : K := ⟨unwrap p, bot_le, hb (Or.inl rfl)⟩
  let j : K → OnePoint OpenLongRay := ofLongRay ∘ Subtype.val
  have hi : IsClosedEmbedding j :=
    (continuous_ofLongRay.comp continuous_subtypeVal).isClosedEmbedding
      ((Function.LeftInverse.injective unwrap_wrap).comp Subtype.val_injective)
  have hr : j '' (j ⁻¹' s) = s := by
    refine Subset.antisymm (image_preimage_subset _ _) ?_
    intro x hx
    let u : K := ⟨unwrap x, bot_le, hb (Or.inr (mem_image_of_mem _ hx))⟩
    have he : j u = x := wrap_unwrap x
    exact ⟨u, show j u ∈ s by rwa [he], he⟩
  have he := hi.isEmbedding.map_nhdsWithin_eq (j ⁻¹' s) a
  rw [hr, show j a = p from wrap_unwrap p] at he
  rw [← he]
  infer_instance

private theorem small_comap {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    (h : Alpha.Small Y) (f : X → Y) (x : X) (he : 𝓝 x = comap f (𝓝 (f x)))
    (s : Set X) (hs : s.Countable) : (𝓝[s] x).IsCountablyGenerated := by
  have := h (f x) _ (hs.image f)
  have he' : 𝓝[s] x = comap f (𝓝[f '' s] (f x)) ⊓ 𝓟 s := by
    rw [nhdsWithin, he, nhdsWithin, comap_inf, comap_principal, inf_assoc,
      inf_eq_right.mpr (principal_mono.mpr (subset_preimage_image f s))]
  rw [he']
  infer_instance

private theorem small_core : Alpha.Small Core := by
  have hp := Alpha.small_prod small_circle
    (show Alpha.Small (unitInterval × ℝ) from fun _ _ _ ↦ inferInstance)
  exact fun x ↦ small_comap hp Subtype.val x (IsInducing.subtypeVal.nhds_eq_comap x)

private theorem base_nhds (x : Core) : 𝓝 (base x) = comap proj (𝓝 x) := by
  apply le_antisymm
  · exact (continuous_proj.tendsto (base x)).le_comap
  · intro U hu
    obtain ⟨V, hv, ho, hx⟩ := mem_nhds_iff.mp hu
    exact mem_comap.mpr ⟨_, (ho.preimage continuous_base).mem_nhds hx,
      (proj_preimage_subset ho Subset.rfl).trans hv⟩

/-- The α₁ diagonalization holds, hence so does α₃. -/
theorem alpha : Alpha.Space .one Space := by
  apply Alpha.of_countably_generated
  rintro (x | t) s hs
  · exact small_comap small_core proj (base x) (base_nhds x) s hs
  · rw [nhdsWithin, ← open_tip.map_nhds_eq]
    infer_instance

end TopologyByExample.PinchedStrip
