/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MaltsevCompact.K.Convolution
public import TopologyByExample.Theorems.MaltsevCompact.K.Approximation

/-!
# Uniform polynomial approximation on the equator

After the substitution w ↦ zw, the sequence polynomial on geometric
inputs is the original convolution times z^n. Thus any prescribed
uniform tolerance can be attained after clearing negative powers.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MaltsevCompact.K

open MeasureTheory CircleMean

variable {G : Type} [Group G] {X : Base G} {E F : Bundle X} {χ : G →* Circle}

namespace Poly

variable (a : RimMap χ E F)

theorem average_geom (n : ℕ) (x : X) (z : Circle) (v : E.V) :
    average a n x (geom z v) =
    (z : ℂ)^n • (∫ w, (weight w ^ n) • a.a (x,z*w) ∂μ) v := by
  have hi : Integrable (fun w ↦ (weight w ^ n) • a.a (x,z*w)) μ :=
    CircleMean.integrable ((weight_cont.pow n).smul (a.cont.comp
      (continuous_const.prodMk (continuous_const.mul continuous_id))))
  let b := fun w ↦ a.a (x,w) (mix n w (geom z v))
  refine (integral_mul_left_eq_self (μ := μ) b z).symm.trans ?_
  rw [ContinuousLinearMap.integral_apply hi, ← integral_smul]
  refine integral_congr_ae (Eventually.of_forall fun w ↦ ?_)
  dsimp only [b]
  rw [mix_geometric, map_smul, map_smul, ← Complex.ofReal_pow]
  rfl

theorem convolution_eval (n : ℕ) (x : X) (z : Circle) :
    (convolution a n).eval x z = (z : ℂ)^n • mean n (fun w ↦ a.a (x,z*w)) := by
  ext v
  change (((mass n)⁻¹ : ℝ) : ℂ) • average a n x (geom z v) = _
  rw [average_geom, smul_comm]
  rfl

/-- Approximation in uniform operator norm after multiplication by z^n. -/
theorem approximate {ε : ℝ} (hε : 0 < ε) :
    ∃ n : ℕ, ∀ (x : X) (z : Circle),
      ‖(convolution a n).eval x z - (z : ℂ)^n • a.a (x,z)‖ < ε := by
  let f := fun (p : X × Circle) (w : Circle) ↦ a.a (p.1,p.2*w)
  have hf : Continuous (uncurry f) :=
    a.cont.comp (continuous_fst.fst.prodMk (continuous_fst.snd.mul continuous_snd))
  obtain ⟨n, hn⟩ := approximation hf hε
  refine ⟨n, fun x z ↦ ?_⟩
  rw [convolution_eval, ← smul_sub, norm_smul, norm_pow, Circle.norm_coe, one_pow, one_mul]
  simpa only [f, mul_one] using hn (x,z)

end Poly

end TopologyByExample.MaltsevCompact.K
