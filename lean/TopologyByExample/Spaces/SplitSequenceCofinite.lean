/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Separation.Hausdorff
public import Mathlib.Order.Filter.Cofinite

/-!
# Convergence along all injective sequences

If every sequence of distinct inputs gives convergent images in
a Hausdorff space, the function converges along the cofinite filter.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.SplitSequences

open Set Filter Function Topology

variable {X Y : Type*} [TopologicalSpace Y]

private theorem alternating (x z : ℕ ↪ X) (h : ∀ i j, x i ≠ z j) :
    ∃ w : ℕ ↪ X, (∀ i, w (2 * i) = x i) ∧ ∀ i, w (2 * i + 1) = z i := by
  let f (i : ℕ) : X := if i % 2 = 0 then x (i / 2) else z (i / 2)
  have hi : Injective f := by
    intro i j he
    unfold f at he
    split at he <;> split at he
    · have := x.injective he
      omega
    · exact (h _ _ he).elim
    · exact (h _ _ he.symm).elim
    have := z.injective he
    omega
  refine ⟨⟨f, hi⟩, fun i ↦ ?_, fun i ↦ ?_⟩
  · change f _ = _
    simp [f]
  change f _ = _
  simp [f, show (2 * i + 1) / 2 = i by omega]

/-- Limits along injective sequences suffice for a cofinite limit. -/
theorem cofinite_limit [Infinite X] [T2Space Y] {f : X → Y}
    (h : ∀ x : ℕ ↪ X, ∃ y : Y, Tendsto (fun i ↦ f (x i)) atTop (𝓝 y)) :
    ∃ y : Y, Tendsto f cofinite (𝓝 y) := by
  let x := Infinite.natEmbedding X
  obtain ⟨y, hy⟩ := h x
  refine ⟨y, tendsto_def.mpr fun U hu ↦ ?_⟩
  obtain ⟨n, hn⟩ := mem_atTop_sets.mp (hy hu)
  change (f ⁻¹' U)ᶜ.Finite
  by_contra hinf
  let A := (f ⁻¹' U)ᶜ \ x '' Iio n
  have ha : A.Infinite := (show (f ⁻¹' U)ᶜ.Infinite from hinf).sdiff ((finite_Iio n).image x)
  let t := Set.Infinite.natEmbedding A ha
  let z : ℕ ↪ X := t.trans (Embedding.subtype (fun p ↦ p ∈ A))
  have hz (j) : z j ∈ A := (t j).property
  have hne (i j : ℕ) : x i ≠ z j := by
    intro he
    have hp := he.symm ▸ hz j
    rcases lt_or_ge i n with hi | hi
    · exact hp.2 (mem_image_of_mem _ hi)
    exact hp.1 (hn i hi)
  obtain ⟨w, he, ho⟩ := alternating x z hne
  obtain ⟨v, hv⟩ := h w
  have ht : Tendsto (fun i ↦ f (x i)) atTop (𝓝 v) := by
    have hi : Injective (fun i : ℕ ↦ 2 * i) := fun i j hh ↦ by
      change 2 * i = 2 * j at hh
      omega
    simpa only [comp_def, he] using hv.comp hi.nat_tendsto_atTop
  obtain rfl := tendsto_nhds_unique ht hy
  obtain ⟨k, hk⟩ := mem_atTop_sets.mp (hv hu)
  have hw : f (w (2 * k + 1)) ∈ U := hk _ (by omega)
  rw [ho] at hw
  exact (hz k).1 hw

end TopologyByExample.SplitSequences
