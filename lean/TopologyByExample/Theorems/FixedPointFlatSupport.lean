/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointFlatStep
public import TopologyByExample.Theorems.FixedPointCompactExtension
import Mathlib.Topology.MetricSpace.Thickening
import Mathlib.Tactic.Linarith

/-!
# A displacement bound before changing coordinates

A common displacement bound works for the chosen chart after any
linear change with inverse Lipschitz constant at most two. The support
is the transformed compact neighbourhood of the original family.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Metric Topology

namespace TopologyByExample.FixedPointIndex

variable {m : ℕ} {X : Type} [MetricSpace X]
local notation "V" => (Fin m → ℝ)

/-- Choose the permitted displacement in the chart before choosing
the linear change of coordinates. -/
theorem flat_support {e : V → X} (he : IsOpenEmbedding e) {K : Set V} (hk : IsCompact K)
    {O : Set X} (ho : IsOpen O) (hs : e '' K ⊆ O) {ε : ℝ} (hε : 0 < ε) :
    ∃ a : ℝ, 0 < a ∧ ∀ d : V ≃L[ℝ] V, (∀ x, ‖x‖ ≤ 2 * ‖d x‖) →
      ∃ D : Set V, IsCompact D ∧ (e ∘ d.symm) '' D ⊆ O ∧
        (∀ x ∈ K, ∀ y, dist y (d x) ≤ 2 * a → y ∈ D) ∧
        ExtendsWithBound (e ∘ d.symm) D O a ε := by
  obtain ⟨r, hr, hq⟩ := hk.exists_cthickening_subset_open (ho.preimage he.continuous)
    (image_subset_iff.mp hs)
  let Q := cthickening r K
  have hQ : IsCompact Q := hk.cthickening
  obtain ⟨δ, hδ, hext⟩ := extend_small_isotopy he hQ hε
  obtain ⟨a, ha, hab⟩ := exists_between (lt_min (half_pos (half_pos hr)) (half_pos hδ))
  obtain ⟨har, haδ⟩ := lt_min_iff.mp hab
  refine ⟨a, ha, fun d hd ↦ ⟨d '' Q, hQ.image d.continuous, ?_, ?_, ?_⟩⟩
  · rintro _ ⟨_, ⟨x, hx, rfl⟩, rfl⟩
    rw [Function.comp_apply, d.symm_apply_apply]
    exact hq hx
  · intro x hx y hy
    refine ⟨d.symm y, mem_cthickening_of_dist_le _ _ _ _ hx ?_, d.apply_symm_apply y⟩
    have hb := hd (d.symm y - x)
    rw [map_sub, d.apply_symm_apply, ← dist_eq_norm, ← dist_eq_norm] at hb
    linarith only [hb, hy, har]
  intro F hF hf
  let G := F.conjugate d.toHomeomorph.symm
  have hg (t x) : G.map t x = d.symm (F.map t (d x)) := rfl
  have hG : G ∈ Isotopy.supportedIn Q := by
    intro t x hx
    rw [hg, hF _ _ (fun h ↦ hx (d.injective.mem_set_image.mp h)), d.symm_apply_apply]
  have hsmall (t x) : dist (G.map t x) x < δ := by
    have hb := hd (G.map t x - x)
    rw [map_sub, hg, d.apply_symm_apply, ← dist_eq_norm, ← dist_eq_norm] at hb
    rw [hg]
    linarith only [hb, hf t (d x), haδ]
  obtain ⟨H, hH, hH', heq⟩ := hext G hG hsmall
  refine ⟨H, fun t y hy ↦ hH t y (fun h ↦ hy (image_subset_iff.mpr hq h)), hH',
    fun t x ↦ ?_⟩
  rw [Function.comp_apply, heq, hg, d.apply_symm_apply, Function.comp_apply]

end TopologyByExample.FixedPointIndex
