/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Norming
public import TopologyByExample.Theorems.BanachCK.Restriction
import TopologyByExample.Theorems.BanachCK.C0Dual
import TopologyByExample.Theorems.BanachCK.TensorElementary

/-!
# Countable norming families

A norming family measures the norm exactly by taking the supremum
of the absolute values of evaluations. Such a family may be countable
even if the space is nonseparable. For continuous functions it suffices
to evaluate on a dense set and then measure with a norming family on
the space of values.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set TopologicalSpace
open scoped ZeroAtInfty

namespace TopologyByExample.Banach

variable {A E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [NormedAddCommGroup F] [NormedSpace ℝ F]

/-- A family of contractions detecting every nonnegative upper bound for the norm. -/
def IsNormingFamily (p : A → E →L[ℝ] ℝ) : Prop :=
  (∀ a, ‖p a‖ ≤ 1) ∧ ∀ x : E, ∀ r : ℝ, 0 ≤ r → (∀ a, ‖p a x‖ ≤ r) → ‖x‖ ≤ r

/-- A norming family separates the points of its domain. -/
theorem IsNormingFamily.separates {p : A → E →L[ℝ] ℝ} (hp : IsNormingFamily p)
    (x : E) (hx : ∀ a, p a x = 0) : x = 0 :=
  norm_le_zero_iff.mp (hp.2 x 0 le_rfl fun a ↦ by rw [hx a, norm_zero])

/-- Norming families restrict to normed subspaces. -/
theorem IsNormingFamily.comp_isometry {p : A → F →L[ℝ] ℝ} (hp : IsNormingFamily p)
    (T : E →ₗᵢ[ℝ] F) : IsNormingFamily (fun a ↦ (p a).comp T.toContinuousLinearMap) := by
  refine ⟨fun a ↦ ContinuousLinearMap.opNorm_le_bound _ zero_le_one fun x ↦ ?_,
    fun x r hr h ↦ (T.norm_map x).symm.le.trans (hp.2 (T x) r hr h)⟩
  exact ((p a).le_opNorm (T x)).trans (mul_le_mul (hp.1 a)
    (T.norm_map x).le (norm_nonneg _) zero_le_one)

/-- Existence of a countable family of contractions measuring the norm. -/
def HasCountableNormingFamily (E : Type*) [NormedAddCommGroup E] [NormedSpace ℝ E] : Prop :=
  ∃ D : Set (E →L[ℝ] ℝ), D.Countable ∧ IsNormingFamily (fun a : D ↦ a.val)

/-- A norming family indexed by any countable type suffices. -/
theorem IsNormingFamily.hasCountableNormingFamily [Countable A] {p : A → E →L[ℝ] ℝ}
    (hp : IsNormingFamily p) : HasCountableNormingFamily E := by
  refine ⟨Set.range p, countable_range p, fun a ↦ ?_,
    fun x r hr h ↦ hp.2 x r hr fun a ↦ h ⟨p a, a, rfl⟩⟩
  obtain ⟨_, a, rfl⟩ := a
  exact hp.1 a

/-- The property passes to isometric subspaces. -/
theorem HasCountableNormingFamily.of_isometry (h : HasCountableNormingFamily F)
    (T : E →ₗᵢ[ℝ] F) : HasCountableNormingFamily E := by
  obtain ⟨D, hd, hp⟩ := h
  have : Countable D := hd.to_subtype
  exact (hp.comp_isometry T).hasCountableNormingFamily

/-- Separability is sufficient for the existence of a countable norming family. -/
theorem hasCountableNormingFamily_of_separable (E : Type*) [NormedAddCommGroup E]
    [NormedSpace ℝ E] [SeparableSpace E] : HasCountableNormingFamily E := by
  obtain ⟨p, hp, h⟩ := exists_norming_sequence E
  refine IsNormingFamily.hasCountableNormingFamily (p := p) ⟨hp, fun x r _ hr ↦ ?_⟩
  by_contra! hn
  obtain ⟨n, hv⟩ := h x r hn
  exact hv.not_ge ((le_abs_self _).trans (hr n))

open BanachCK

/-- On a separable domain, a countable norming family on the coefficients gives
a countable norming family on the space of functions vanishing at infinity. -/
theorem HasCountableNormingFamily.zeroAtInfty (h : HasCountableNormingFamily E)
    (X : Type*) [TopologicalSpace X] [SeparableSpace X] : HasCountableNormingFamily C₀(X, E) := by
  obtain ⟨D, hd, hp⟩ := h
  obtain ⟨S, hs, hdense⟩ := exists_countable_dense X
  have : Countable D := hd.to_subtype
  have : Countable S := hs.to_subtype
  let q (a : S × D) := (C0.eval a.1.val).comp (C0.postcompose (X := X) a.2.val)
  refine IsNormingFamily.hasCountableNormingFamily (p := q)
    ⟨fun a ↦ ContinuousLinearMap.opNorm_le_bound _ zero_le_one fun f ↦ ?_,
      fun f r hr hu ↦ (C0.norm_le hr).mpr fun x ↦ ?_⟩
  · exact (a.2.val.le_opNorm (f a.1)).trans
      (mul_le_mul (hp.1 a.2) (C0.norm_apply_le f _) (norm_nonneg _) zero_le_one)
  have hb : S ⊆ {x : X | ‖f x‖ ≤ r} := fun y hy ↦
    hp.2 _ r hr fun a ↦ hu (⟨y, hy⟩, a)
  exact closure_minimal hb (isClosed_le f.continuous.norm continuous_const) (hdense x)

/-- The compact-domain form. -/
theorem HasCountableNormingFamily.continuousMap (h : HasCountableNormingFamily E)
    (K : Type*) [TopologicalSpace K] [CompactSpace K] [SeparableSpace K] :
    HasCountableNormingFamily C(K, E) :=
  (h.zeroAtInfty K).of_isometry (vectorCompactEquivZeroAtInfty E).toLinearIsometry

end TopologyByExample.Banach
