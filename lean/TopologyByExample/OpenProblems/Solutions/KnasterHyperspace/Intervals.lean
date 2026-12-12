/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Solutions.KnasterHyperspace.AngularExtension

/-!
# Projecting intervals from the ray onto the circle

A subcontinuum contained in the ray is a compact parameter interval. Its extreme heights
determine the endpoints and hence its projection to the circle.

This file was written by Codex (OpenAI) under the direction of Evgenii Pavlov.
-/

@[expose] public section

open TopologyByExample Set Topology Filter Function
open TopologyByExample.OpenProblems.Solutions
open scoped NNReal unitInterval
namespace TopologyByExample.OpenProblems.Solutions.Knaster54.SpiralSquare
open Winding (Phase S)
noncomputable section

/-- The greatest height reached by a nonempty subcontinuum of the square with the spiral. -/
def high (K : Hyp X) : ℝ := sSup (ht '' K.val.val)

lemma high_greatest (K : Hyp X) : IsGreatest (ht '' K.val.val) (high K) := by
  obtain ⟨x, hx⟩ := (K.property.1.image continuous_ht).exists_isGreatest (K.val.property.2.image ht)
  simpa [high, hx.csSup_eq] using hx

lemma high_nn (K : Hyp X) : 0 ≤ high K := by
  obtain ⟨x, _, hx⟩ := (high_greatest K).1
  exact hx ▸ ht_nonneg x

lemma high_le (K : Hyp X) : high K ≤ 1 := by
  obtain ⟨x, _, hx⟩ := (high_greatest K).1
  exact hx ▸ x.val.1.property.2

/-- The maximal height varies continuously in the Vietoris topology. Its strict lower bounds
describe sets meeting an open half-space, and its strict upper bounds describe sets contained in
one. -/
lemma high_cont : Continuous high := by
  have ho (a : ℝ) : IsOpen {K : Hyp X | a < high K} := by
    convert (WijsmanBaire.isOpen_lower (isOpen_Ioi.preimage continuous_ht)).preimage
      (continuous_subtypeVal (p := fun K : OpenProblems.VietorisHyperspace X =>
        IsCompact K.val ∧ IsConnected K.val)) using 1
    · ext K
      constructor
      · intro h
        obtain ⟨x, hx, he⟩ := (high_greatest K).1
        exact ⟨x, hx, show a < ht x from he.symm ▸ (show a < high K from h)⟩
      · rintro ⟨x, hx, he⟩
        exact he.trans_le ((high_greatest K).2 (mem_image_of_mem _ hx))
  have hi (a : ℝ) : IsOpen {K : Hyp X | high K < a} := by
    convert (WijsmanBaire.isOpen_upper (isOpen_Iio.preimage continuous_ht)).preimage
      (continuous_subtypeVal (p := fun K : OpenProblems.VietorisHyperspace X =>
        IsCompact K.val ∧ IsConnected K.val)) using 1
    · ext K
      constructor
      · intro h x hx
        exact ((high_greatest K).2 (mem_image_of_mem _ hx)).trans_lt h
      · intro h
        obtain ⟨x, hx, he⟩ := (high_greatest K).1
        exact (show high K < a from he ▸ (show ht x < a from h hx))
  exact continuous_iff_continuousAt.mpr fun K => tendsto_order.mpr
    ⟨fun a ha => (ho a).mem_nhds ha, fun a ha => (hi a).mem_nhds ha⟩

/-! ### Classification at positive height -/

/-- Every subcontinuum lying entirely in the embedded ray is the image of a bounded closed
parameter interval. -/
lemma pure_ray_interval {K : Hyp X} (hK : K.val.val ⊆ range ray) :
    ∃ a b : ℝ≥0, a ≤ b ∧ K.val.val = ray '' Icc a b := by
  let U := ray ⁻¹' K.val.val
  have he : ray '' U = K.val.val := image_preimage_eq_of_subset hK
  have hu : IsCompact U := ray_embedding.isCompact_iff.mpr (he.symm ▸ K.property.1)
  have hv : IsPreconnected U :=
    ray_embedding.isInducing.isPreconnected_image.mp (he.symm ▸ K.property.2.2)
  have hn : U.Nonempty := image_nonempty.mp (he.symm ▸ K.property.2.1)
  obtain ⟨a, ha⟩ := hu.exists_isLeast hn
  obtain ⟨b, hb⟩ := hu.exists_isGreatest hn
  have heq : U = Icc a b := subset_antisymm (fun _ hx => ⟨ha.2 hx, hb.2 hx⟩)
    (hv.ordConnected.out ha.1 hb.1)
  exact ⟨a, b, ha.2 hb.1, he.symm.trans (congrArg _ heq)⟩

/-- A subcontinuum reaching positive height and missing some point of the limit circle lies
entirely on a bounded spiral interval. -/
lemma pos_not_full_interval {K : Hyp X} (_hhigh : 0 < high K) (hmiss : ¬limitCircle ⊆ K.val.val) :
    ∃ a b : ℝ≥0, a ≤ b ∧ K.val.val = ray '' Icc a b := by
  obtain ⟨x, hx, he⟩ := (high_greatest K).1
  have hx0 : x ∉ disk := (he.symm ▸ _hhigh).ne'
  apply pure_ray_interval
  rw [range_ray]
  intro d hd hd0
  exact hmiss (mixed_contains_circle K.property.2.2 K.val.property.1 hd hd0 hx hx0)

lemma high_ray_interval {K : Hyp X} {a b : ℝ≥0} (hab : a ≤ b) (hK : K.val.val = ray '' Icc a b) :
    high K = ((a : ℝ) + 1)⁻¹ := by
  apply IsGreatest.csSup_eq
  constructor
  · exact ⟨ray a, hK.symm ▸ mem_image_of_mem _ (left_mem_Icc.mpr hab), rfl⟩
  · rintro _ ⟨x, hx, rfl⟩
    obtain ⟨t, ht, rfl⟩ := hK ▸ hx
    change ((t : ℝ) + 1)⁻¹ ≤ ((a : ℝ) + 1)⁻¹
    exact (inv_le_inv₀ (by positivity) (by positivity)).mpr
      (add_le_add_left (show (a : ℝ) ≤ (t : ℝ) from ht.1) 1)

end
end TopologyByExample.OpenProblems.Solutions.Knaster54.SpiralSquare
