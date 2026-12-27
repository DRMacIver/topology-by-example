/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BanachCK.Gap
import TopologyByExample.Theorems.Banach.Sequence.C0Map
import Mathlib.Topology.UrysohnsLemma

/-!
# Extending vector-valued functions on isolated layers

Urysohn functions give continuous scalar weights, one at each isolated
point and zero at all other points of the given subspace. Apply these
weights to the coordinates of a function vanishing at infinity and use
the dominant-coordinate map. This constructs a norm-preserving Lipschitz
extension operator for values in any real normed space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology
open scoped ZeroAtInfty

namespace TopologyByExample.BanachCK

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

namespace C0

open Banach

variable {I X : Type*} [TopologicalSpace I] [DiscreteTopology I] [TopologicalSpace X]
  (g : I → C(X, ℝ)) (hg : ∀ i x, g i x ∈ Icc (0 : ℝ) 1)

omit [DiscreteTopology I] in
/-- Multiplication by a unit-interval weight does not enlarge a coefficient. -/
theorem norm_weight_le (u : C₀(I, E)) (x : X) (i : I)
    (h : g i x ∈ Icc (0 : ℝ) 1) : ‖g i x • u i‖ ≤ ‖u i‖ := by
  rw [norm_smul, Real.norm_of_nonneg h.1]
  exact mul_le_of_le_one_left (norm_nonneg _) h.2

/-- Coordinatewise multiplication by a family of continuous weights in the unit interval. -/
def weighted (u : C₀(I, E)) (x : X) : C₀(I, E) :=
  ofCofinite (fun i ↦ g i x • u i) (tendsto_zero_iff_norm_tendsto_zero.mpr
    (squeeze_zero (fun _ ↦ norm_nonneg _) (fun i ↦ norm_weight_le g u x i (hg i x))
      (tendsto_zero_iff_norm_tendsto_zero.mp (tendsto_cofinite u))))

/-- Coordinatewise weights vary continuously in the supremum norm
when applied to a fixed family vanishing at infinity. -/
theorem continuous_weighted (u : C₀(I, E)) : Continuous (weighted g hg u) := by
  refine continuous_iff_continuousAt.mpr fun x ↦ tendsto_c0_iff.mpr ⟨fun i ↦ ?_, ?_⟩
  · exact ((g i).continuous.smul (continuous_const (y := u i))).tendsto x
  apply tendsto_zero_iff_norm_tendsto_zero.mpr
  exact squeeze_zero (fun _ ↦ norm_nonneg _)
    (fun z ↦ norm_weight_le g u z.1 z.2 (hg z.2 z.1))
    ((tendsto_zero_iff_norm_tendsto_zero.mp (tendsto_cofinite u)).comp tendsto_snd)

/-- At fixed weights the multiplication is nonexpansive. -/
theorem dist_weighted_le (u v : C₀(I, E)) (x : X) :
    dist (weighted g hg u x) (weighted g hg v x) ≤ dist u v := by
  rw [dist_eq_norm, dist_eq_norm]
  refine (norm_le (norm_nonneg _)).mpr fun i ↦ ?_
  change ‖g i x • u i - g i x • v i‖ ≤ _
  rw [← smul_sub]
  exact (norm_weight_le g (u - v) x i (hg i x)).trans (norm_apply_le (u - v) i)

/-- Continuous vector-valued interpolation using the dominant coordinate. -/
def interpolate (u : C₀(I, E)) : C(X, E) :=
  ⟨_, lipschitz_dominant.continuous.comp (continuous_weighted g hg u)⟩

variable [CompactSpace X]

/-- Interpolation is Lipschitz independently of the family of weights. -/
theorem lipschitz_interpolate : LipschitzWith 4 (interpolate (E := E) g hg) := by
  refine LipschitzWith.of_dist_le_mul fun u v ↦ ?_
  rw [dist_eq_norm]
  refine (ContinuousMap.norm_le _ (by positivity)).mpr fun x ↦ ?_
  change ‖dominant (weighted g hg u x) - dominant (weighted g hg v x)‖ ≤ _
  rw [← dist_eq_norm]
  exact (lipschitz_dominant.dist_le_mul _ _).trans
    (mul_le_mul_of_nonneg_left (dist_weighted_le g hg u v x) (by positivity))

/-- The interpolation does not increase the norm of each input. -/
theorem norm_interpolate_le (u : C₀(I, E)) : ‖interpolate g hg u‖ ≤ ‖u‖ :=
  (ContinuousMap.norm_le _ (norm_nonneg _)).mpr fun x ↦
    (norm_dominant_le (weighted g hg u x)).trans ((norm_le (norm_nonneg _)).mpr fun i ↦
      (norm_weight_le g u x i (hg i x)).trans (norm_apply_le u i))

end C0

/-- A norm-preserving 4-Lipschitz extension map on an isolated layer, for arbitrary
real normed coefficient spaces. -/
theorem exists_vector_lipschitz_extension_isolated {X Y : Type*} [TopologicalSpace X]
    [CompactSpace X] [T2Space X] [TopologicalSpace Y] [CompactSpace Y] {e : Y → X}
    (hc : Continuous e) (hi : Function.Injective e) {U : Set Y} [DiscreteTopology U]
    (ho : ∀ y ∈ U, IsOpen ({y} : Set Y)) :
    ∃ F : C₀(U, E) → C(X, E), LipschitzWith 4 F ∧ ∀ v,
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
  let F := C0.interpolate (E := E) g hb
  have hv (v : C₀(U, E)) (i : U) : F v (e i) = v i := by
    change C0.dominant (C0.weighted g hb v (e i)) = _
    rw [C0.dominant_of_single _ i]
    · exact (congrArg (· • v i) (hg i)).trans (one_smul _ _)
    intro j hj
    exact (congrArg (· • v j) (h₀ j _ (fun h ↦ hj (Subtype.ext h.symm)))).trans (zero_smul _ _)
  refine ⟨F, C0.lipschitz_interpolate g hb, fun v ↦ ⟨?_, hv v, ?_⟩⟩
  · exact le_antisymm (C0.norm_interpolate_le g hb v)
      ((C0.norm_le (norm_nonneg _)).mpr fun i ↦ (hv v i) ▸ (F v).norm_coe_le_norm (e i))
  intro y hy
  have hzero : C0.weighted g hb v (e y) = 0 := by
    refine ZeroAtInftyContinuousMap.ext fun i ↦ ?_
    exact (congrArg (· • v i) (h₀ i y (fun h ↦ hy (h.symm ▸ i.property)))).trans (zero_smul _ _)
  change C0.dominant (C0.weighted g hb v (e y)) = _
  exact norm_le_zero_iff.mp ((C0.norm_dominant_le _).trans_eq (by rw [hzero, norm_zero]))

end TopologyByExample.BanachCK
