/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.ClosedBall
public import Mathlib.Analysis.Convex.Mul
public import Mathlib.Analysis.Normed.Module.Ball.Homeomorph
import TopologyByExample.Theorems.SparseTwin053

/-!
# Compressing unbounded convex bodies

Translate an interior point to the origin and send the space into
its open unit ball by radial compression. For a convex neighborhood
with gauge γ the new interior is the strict unit sublevel of
γ² + ‖·‖². This works even along directions on which γ vanishes.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology Function Filter

namespace TopologyByExample.Banach

universe u v w z

open Metric Bornology TopologicalSpace

variable {E : Type u} [NormedAddCommGroup E] [NormedSpace ℝ E]

namespace ConvexModel

/-- Radially compress a convex neighborhood of zero into the unit ball.
The image of its interior is still convex. -/
theorem compressed_interior {W : Set E} (hc : Convex ℝ W) (hw : W ∈ 𝓝 0) :
    Convex ℝ ((Subtype.val ∘ Homeomorph.unitBall) '' interior W) := by
  have hg : ConvexOn ℝ univ (gauge W) := by
    refine ⟨convex_univ, fun x _ y _ a b ha hb _ ↦ ?_⟩
    simpa only [gauge_smul_of_nonneg ha, gauge_smul_of_nonneg hb] using
      gauge_add_le hc (absorbent_nhds_zero hw) (a • x) (b • y)
  let p := gauge W ^ 2 + (norm : E → ℝ) ^ 2
  have hp : ConvexOn ℝ univ p :=
    (hg.pow (fun x _ ↦ gauge_nonneg x) 2).add
      ((convexOn_norm convex_univ).pow (fun x _ ↦ norm_nonneg x) 2)
  have he (x : E) : p (Homeomorph.unitBall x : E) < 1 ↔ x ∈ interior W := by
    change gauge W _ ^ 2 + ‖(Homeomorph.unitBall x : E)‖ ^ 2 < 1 ↔ _
    have h : 0 ≤ (Real.sqrt (1 + ‖x‖ ^ 2))⁻¹ := by positivity
    rw [Homeomorph.unitBall_apply_coe, OpenPartialHomeomorph.univUnitBall_apply,
      gauge_smul_of_nonneg h,
      smul_eq_mul, norm_smul, Real.norm_eq_abs, mul_pow, mul_pow, sq_abs, ← mul_add,
      inv_pow, Real.sq_sqrt (by positivity), inv_mul_lt_iff₀ (by positivity),
      mul_one, add_lt_add_iff_right, ← gauge_lt_one_iff_mem_interior hc hw]
    simpa only [one_pow] using sq_lt_sq₀ (gauge_nonneg (s := W) x) zero_le_one
  suffices (Subtype.val ∘ Homeomorph.unitBall) '' interior W = {x | p x < 1} by
    rw [this]
    simpa using hp.convex_lt 1
  ext y
  constructor
  · rintro ⟨x, hx, rfl⟩
    exact (he x).mpr hx
  · intro hy
    have h : y ∈ ball (0 : E) 1 := by
      rw [mem_ball_zero_iff]
      change gauge W y ^ 2 + ‖y‖ ^ 2 < 1 at hy
      nlinarith [sq_nonneg (gauge W y)]
    obtain ⟨x, hx⟩ := Homeomorph.unitBall.surjective (⟨y, h⟩ : ball (0 : E) 1)
    refine ⟨x, (he x).mp ?_, congrArg Subtype.val hx⟩
    rwa [hx]

end ConvexModel

/-- An open embedding into the unit ball under which the interior of a
specified convex body has convex image. -/
theorem exists_convex_compression {W : Set E} (hc : Convex ℝ W)
    (hn : (interior W).Nonempty) :
    ∃ f : E → E, IsOpenEmbedding f ∧ range f = ball 0 1 ∧ Convex ℝ (f '' interior W) := by
  obtain ⟨z, hz⟩ := hn
  let e := Homeomorph.addLeft (-z)
  let f : E → E := Subtype.val ∘ Homeomorph.unitBall
  have hf : IsOpenEmbedding f :=
    isOpen_ball.isOpenEmbedding_subtypeVal.comp Homeomorph.unitBall.isOpenEmbedding
  refine ⟨f ∘ e, hf.comp e.isOpenEmbedding, ?_, ?_⟩
  · rw [range_comp, e.surjective.range_eq, image_univ]
    unfold f
    rw [range_comp, Homeomorph.unitBall.surjective.range_eq, image_univ, Subtype.range_coe]
  · rw [image_comp, e.image_interior]
    refine ConvexModel.compressed_interior (W := e '' W) (hc.translate (-z)) ?_
    rw [← mem_interior_iff_mem_nhds, ← e.image_interior]
    exact ⟨z, hz, neg_add_cancel z⟩

variable [SeparableSpace E] [CompleteSpace E]

/-- Every Gδ set between a convex body's interior and closure in a separable
infinite-dimensional real Banach space is homeomorphic to a countable product
of lines. Neither boundedness of the body nor convexity of the Gδ set is needed. -/
theorem between_interior_closure_homeomorph_realPower (hi : ¬ FiniteDimensional ℝ E)
    {W A : Set E} (hc : Convex ℝ W) (hn : (interior W).Nonempty)
    (hA : IsGδ A) (ha : interior W ⊆ A) (ha' : A ⊆ closure W) :
    Nonempty (A ≃ₜ (ℕ → ℝ)) := by
  obtain ⟨f, hf, he, hfc⟩ := exists_convex_compression hc hn
  have ho : IsOpen (f '' interior W) := hf.isOpenMap _ isOpen_interior
  have hb : IsBounded (f '' interior W) := by
    apply isBounded_ball.subset
    rw [← he]
    exact image_subset_range _ _
  have hg : IsGδ (f '' A) := by
    have := hA.isCompletelyMetrizableSpace
    simpa only [range_comp, Subtype.range_coe] using
      isGδ_range_of_isEmbedding (hf.isEmbedding.comp (IsEmbedding.subtypeVal (p := (· ∈ A))))
  have ht : f '' A ⊆ closure (f '' interior W) := by
    rw [← hc.closure_interior_eq_closure_of_nonempty_interior hn] at ha'
    exact (image_mono ha').trans hf.continuous.continuousOn.image_closure
  obtain ⟨a⟩ := between_convex_homeomorph_realPower hi hfc
    (ho.interior_eq.symm ▸ hn.image f) hb hg (interior_subset.trans (image_mono ha)) ht
  exact ⟨(hf.isEmbedding.homeomorphImage A).trans a⟩

/-- An arbitrary convex Gδ subset with interior has the topology of a
countable power of the real line. -/
theorem convex_homeomorph_realPower (hi : ¬ FiniteDimensional ℝ E)
    {A : Set E} (hc : Convex ℝ A) (hn : (interior A).Nonempty) (hA : IsGδ A) :
    Nonempty (A ≃ₜ (ℕ → ℝ)) :=
  between_interior_closure_homeomorph_realPower hi hc hn hA interior_subset subset_closure

/-- A convex Gδ subset with interior is homeomorphic to the ambient
separable infinite-dimensional Banach space. -/
theorem convex_homeomorph (hi : ¬ FiniteDimensional ℝ E)
    {A : Set E} (hc : Convex ℝ A) (hn : (interior A).Nonempty) (hA : IsGδ A) :
    Nonempty (A ≃ₜ E) :=
  ⟨(convex_homeomorph_realPower hi hc hn hA).some.trans (homeomorph_realPower hi).some.symm⟩

end TopologyByExample.Banach
