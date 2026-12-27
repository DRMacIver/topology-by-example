/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MaltsevCompact.K.Binomial

/-!
# Equivariant polynomial convolution

Integrate a matrix on the equator against the sequence version of the
kernel. The result is an equivariant polynomial of degree at most 2n,
with target twisted by the n-th power of the character.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MaltsevCompact.K

open MeasureTheory CircleMean

variable {G : Type} [Group G] {X : Base G} {E F : Bundle X} {χ : G →* Circle}

namespace Poly

variable (a : RimMap χ E F)

theorem integrable_mix (n : ℕ) (x : X) (u : ℕ → E.V) :
    Integrable (fun w ↦ a.a (x,w) (mix n w u)) μ :=
  CircleMean.integrable ((a.cont.comp (continuous_const.prodMk continuous_id)).clm_apply
    ((mix_cont n).comp (continuous_id.prodMk continuous_const)))

theorem mix_fixed (n : ℕ) (w : Circle) {x : X} {u : ℕ → E.V} (h : ∀ i, E.p x (u i) = u i) :
    E.p x (mix n w u) = mix n w u := by
  rw [mix_map, show (fun i ↦ E.p x (u i)) = u from funext h]

/-- The integrated polynomial, before normalizing its mass. -/
def average (n : ℕ) (x : X) : (ℕ → E.V) →ₗ[ℂ] F.V where
  toFun u := ∫ w, a.a (x,w) (mix n w u) ∂μ
  map_add' u v := by
    simp only [mix_add, map_add]
    exact integral_add (integrable_mix a n x u) (integrable_mix a n x v)
  map_smul' c u := by
    simp only [mix_smul, map_smul, RingHom.id_apply]
    exact integral_smul _ _

theorem average_cont (n : ℕ) : Continuous fun p : X × (ℕ → E.V) ↦ average a n p.1 p.2 := by
  refine continuous_mean (X := X × (ℕ → E.V)) (f := fun p w ↦ a.a (p.1,w) (mix n w p.2)) ?_
  exact (a.cont.comp (continuous_fst.fst.prodMk continuous_snd)).clm_apply
    ((mix_cont n).comp (continuous_snd.prodMk continuous_fst.snd))

theorem average_maps (n : ℕ) (x : X) (u : ℕ → E.V) (hu : ∀ i, E.p x (u i) = u i) :
    F.p x (average a n x u) = average a n x u := by
  refine ((F.p x).integral_comp_comm (integrable_mix a n x u)).symm.trans ?_
  exact integral_congr_ae (Eventually.of_forall fun w ↦
    a.maps (x,w) _ (mix_fixed n w hu))

theorem average_equiv (n : ℕ) (g : G) (x : X) (u : ℕ → E.V) (hu : ∀ i, E.p x (u i) = u i) :
    average a n (X.act g x) (fun i ↦ (χ g : ℂ)^i • E.V.act g (u i)) =
      (χ g : ℂ)^n • F.V.act g (average a n x u) := by
  let v := fun i ↦ (χ g : ℂ)^i • E.V.act g (u i)
  let b := fun w ↦ a.a (X.act g x,w) (mix n w v)
  refine (integral_mul_left_eq_self (μ := μ) b (χ g)).symm.trans ?_
  change (∫ w, b (χ g * w) ∂μ) = (χ g : ℂ)^n •
    F.V.act g (∫ w, a.a (x,w) (mix n w u) ∂μ)
  rw [← (F.V.act g).integral_comp_comm (integrable_mix a n x u), ← integral_smul]
  refine integral_congr_ae (Eventually.of_forall fun w ↦ ?_)
  have h := a.equiv g (x,w) _ (mix_fixed n w hu)
  dsimp only [b, v]
  rw [mix_rotate n _ _ (fun i ↦ E.V.act g (u i)), ← mix_map, map_smul]
  exact congrArg ((χ g : ℂ) ^ n • ·) h

/-- The polynomial given by convolution followed by clearing the negative powers. -/
def convolution (n : ℕ) : Poly χ E (F.twist (χ ^ n)) where
  a x := (((mass n)⁻¹ : ℝ) : ℂ) • average a n x
  cont := continuous_const.smul (average_cont a n)
  maps x u hu := by
    change F.p x (((mass n)⁻¹ : ℝ) • average a n x u) = _
    exact (map_smul (F.p x) (((mass n)⁻¹ : ℝ) : ℂ) _).trans
      (congrArg ((((mass n)⁻¹ : ℝ) : ℂ) • ·) (average_maps a n x u hu))
  equiv g x u hu := by
    change (((mass n)⁻¹ : ℝ) : ℂ) • average a n _ _ = ((χ ^ n) g : ℂ) •
      F.V.act g ((((mass n)⁻¹ : ℝ) : ℂ) • average a n x u)
    rw [average_equiv a n g x u hu, MonoidHom.pow_apply, Circle.coe_pow, map_smul, smul_comm]

theorem convolution_degree (n : ℕ) : (convolution a n).Degree (2 * n) := by
  intro x u v e
  change (((mass n)⁻¹ : ℝ) : ℂ) • average a n x u = (((mass n)⁻¹ : ℝ) : ℂ) • average a n x v
  exact congrArg (_ • ·) (integral_congr_ae (Eventually.of_forall fun w ↦
    congrArg (a.a (x,w)) (mix_congr n w u v e)))

end Poly

end TopologyByExample.MaltsevCompact.K
