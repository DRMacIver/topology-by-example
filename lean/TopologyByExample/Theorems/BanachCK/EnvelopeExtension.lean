/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BanachCK.Envelope
import Mathlib.Topology.UrysohnsLemma

/-!
# Lipschitz extension from isolated points

Let Y be compact inside a compact Hausdorff space X and U a set of
isolated points of Y. A function vanishing at infinity on U extends
by zero to Y. The extension from U all the way to X can be chosen
by a 2-Lipschitz map that preserves norms.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology
open scoped ZeroAtInfty

namespace TopologyByExample.BanachCK

namespace Envelope

variable {I X : Type*} [TopologicalSpace I] [DiscreteTopology I] [TopologicalSpace X]
  (g : I → C(X, ℝ)) (hg : ∀ i x, g i x ∈ Icc (0 : ℝ) 1)

/-- Difference of positive envelopes, to retain the sign of each input. -/
def signed (u : C₀(I, ℝ)) : C(X, ℝ) := positive g hg u - positive g hg (-u)

/-- Lipschitz bound for the difference of envelopes. -/
theorem lipschitz_signed [CompactSpace X] : LipschitzWith 2 (signed g hg) := by
  have h := lipschitz_positive g hg
  have hn : LipschitzWith 1 (fun u : C₀(I, ℝ) ↦ -u) := isometry_neg.lipschitzWith
  have hs := h.sub (h.comp hn)
  rw [mul_one, one_add_one_eq_two] at hs
  exact hs

/-- Pointwise bounds for the positive envelope. -/
theorem positive_mem (u : C₀(I, ℝ)) (x : X) : positive g hg u x ∈ Icc 0 ‖u‖ :=
  ⟨supZero_nonneg (bddAbove_term g hg u x), supZero_le (norm_nonneg _) fun i ↦
    (term_mem g hg u x i).2.trans (C0.norm_apply_le _ _)⟩

/-- The difference of the two envelopes stays inside the norm bound. -/
theorem norm_signed_le [CompactSpace X] (u : C₀(I, ℝ)) : ‖signed g hg u‖ ≤ ‖u‖ := by
  refine (ContinuousMap.norm_le _ (norm_nonneg _)).mpr fun x ↦ ?_
  have h := positive_mem g hg u x
  have hn := positive_mem g hg (-u) x
  rw [norm_neg] at hn
  change ‖positive g hg u x - positive g hg (-u) x‖ ≤ _
  rw [Real.norm_eq_abs, abs_sub_le_iff]
  exact ⟨(sub_le_self _ hn.1).trans h.2, (sub_le_self _ h.1).trans hn.2⟩

/-- If just one coefficient is selected at x the envelope reads off its value. -/
theorem signed_eq (u : C₀(I, ℝ)) {x : X} {i : I} (hi : g i x = 1)
    (h : ∀ j, j ≠ i → g j x = 0) : signed g hg u x = u i := by
  have hv (v : C₀(I, ℝ)) : positive g hg v x = max (v i) 0 := by
    refine le_antisymm (supZero_le (le_max_right _ _) fun j ↦ ?_) ?_
    · by_cases hj : j = i
      · simp [term, hj, hi]
      simp [term, h j hj]
    have hu := le_supZero (bddAbove_term g hg v x) i
    rw [term, hi, one_mul] at hu
    exact hu
  change positive g hg u x - positive g hg (-u) x = _
  rw [hv, hv]
  exact max_zero_sub_max_neg_zero_eq_self _

/-- The signed envelope vanishes wherever all the cutoffs vanish. -/
theorem signed_eq_zero (u : C₀(I, ℝ)) {x : X} (h : ∀ i, g i x = 0) :
    signed g hg u x = 0 := by
  have hv (v : C₀(I, ℝ)) : positive g hg v x = 0 :=
    le_antisymm (supZero_le le_rfl fun i ↦ by simp [term, h]) (positive_mem g hg v x).1
  change positive g hg u x - positive g hg (-u) x = _
  rw [hv, hv, sub_zero]

end Envelope

/-- A norm-preserving 2-Lipschitz choice of extensions on an isolated layer. -/
theorem exists_lipschitz_extension_isolated {X Y : Type*} [TopologicalSpace X] [CompactSpace X]
    [T2Space X] [TopologicalSpace Y] [CompactSpace Y] {e : Y → X}
    (hc : Continuous e) (hi : Function.Injective e) {U : Set Y} [DiscreteTopology U]
    (ho : ∀ y ∈ U, IsOpen ({y} : Set Y)) :
    ∃ F : C₀(U, ℝ) → C(X, ℝ), LipschitzWith 2 F ∧ ∀ v,
      ‖F v‖ = ‖v‖ ∧ (∀ y : U, F v (e y) = v y) ∧ ∀ y ∉ U, F v (e y) = 0 := by
  have h (i : U) : ∃ g : C(X, ℝ), g (e i) = 1 ∧
      (∀ y : Y, y ≠ i.val → g (e y) = 0) ∧ ∀ x, g x ∈ Icc (0 : ℝ) 1 := by
    have hd : Disjoint (e '' ({i.val}ᶜ : Set Y)) {e i} := by
      refine disjoint_left.mpr ?_
      rintro _ ⟨y, hy, rfl⟩ he
      exact hy (hi (mem_singleton_iff.mp he))
    obtain ⟨g, h₀, h₁, hg⟩ := exists_continuous_zero_one_of_isClosed
      (hc.isClosedMap _ (ho i i.property).isClosed_compl) isClosed_singleton hd
    exact ⟨g, h₁ (mem_singleton _), fun y hy ↦ h₀ (mem_image_of_mem e hy), hg⟩
  choose g hg h₀ hb using h
  let F := Envelope.signed g hb
  have hv (v : C₀(U, ℝ)) (i : U) : F v (e i) = v i :=
    Envelope.signed_eq g hb v (hg i) fun j hj ↦ h₀ j _ (fun h ↦ hj (Subtype.ext h.symm))
  refine ⟨F, Envelope.lipschitz_signed g hb, fun v ↦ ⟨?_, hv v, ?_⟩⟩
  · exact le_antisymm (Envelope.norm_signed_le g hb v)
      ((C0.norm_le (norm_nonneg _)).mpr fun i ↦ (hv v i) ▸ (F v).norm_coe_le_norm (e i))
  exact fun y hy ↦ Envelope.signed_eq_zero g hb v fun i ↦
    h₀ i y (fun he ↦ hy (he.symm ▸ i.property))

end TopologyByExample.BanachCK
