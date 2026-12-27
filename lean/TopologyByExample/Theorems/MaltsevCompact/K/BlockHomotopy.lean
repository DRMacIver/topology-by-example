/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MaltsevCompact.K.Endpoints
public import TopologyByExample.Theorems.MaltsevCompact.K.Stability
public import TopologyByExample.Theorems.MaltsevCompact.K.BlockIndex
import Mathlib.Tactic.Linarith

/-!
# Homotopy invariance of a coordinate block

Approximate the entire homotopy by one matrix polynomial, correcting the
two endpoints. The two padded endpoint indices agree by homotopy invariance
of vector bundles. Cancelling the common initial slots and then untwisting
gives equality of the original coordinate summands in K.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MaltsevCompact.K

variable {G : Type} [Group G] {X : Base G} {E F : Bundle X} {χ : G →* Circle}

namespace Block

variable (B : Block χ E F)

open scoped unitInterval

variable (C : Block χ E F) (a : Clutch χ E.cyl F.cyl)
  (h₀ : ∀ (x : X) (z : Circle), a.f.a ((0, x), z) = B.clutch.f.a (x, z))
  (h₁ : ∀ (x : X) (z : Circle), a.f.a ((1, x), z) = C.clutch.f.a (x, z))

private theorem error_bound {V : Type} [NormedAddCommGroup V] [NormedSpace ℂ V]
    (u v w d : V) {ε : ℝ} (hu : ‖u - d‖ < ε / 3) (hv : ‖v‖ < ε / 3)
    (hw : ‖w‖ < ε / 3) (t : I) :
    ‖u + (1 - ((t : ℝ) : ℂ)) • v + ((t : ℝ) : ℂ) • w - d‖ < ε := by
  let s : ℂ := 1 - ((t : ℝ) : ℂ)
  have hs : ‖s‖ ≤ 1 := by
    rw [show s = ((1 - (t : ℝ) : ℝ) : ℂ) by simp [s], Complex.norm_real,
      Real.norm_of_nonneg (sub_nonneg.mpr t.property.2)]
    exact sub_le_self _ t.property.1
  have ht : ‖((t : ℝ) : ℂ)‖ ≤ 1 := by
    rw [Complex.norm_real, Real.norm_of_nonneg t.property.1]
    exact t.property.2
  rw [show u + s • v + ((t : ℝ) : ℂ) • w - d =
      u - d + s • v + ((t : ℝ) : ℂ) • w by abel]
  refine (norm_add_le _ _).trans_lt ((add_le_add (norm_add_le _ _) le_rfl).trans_lt ?_)
  rw [norm_smul, norm_smul]
  linarith [mul_le_of_le_one_left (norm_nonneg v) hs, mul_le_of_le_one_left (norm_nonneg w) ht]

include h₀ h₁ in
theorem polynomial_family :
    ∃ (n d : ℕ) (T : Poly χ E.cyl (F.twist (χ ^ n)).cyl),
      T.Degree d ∧ T.pull (X.atTime 0) = B.padded n ∧ T.pull (X.atTime 1) = C.padded n ∧
      ∃ b, T.Matches b := by
  obtain ⟨ε, hε, h⟩ := stable_tolerance a
  obtain ⟨n, hn⟩ := Poly.approximate a.f (show 0 < ε / 3 by positivity)
  let U : Poly χ E.cyl (F.twist (χ ^ n)).cyl := Poly.convolution a.f n
  let T := U.correct (B.padded n) (C.padded n)
  have hd : T.Degree (2*n + 1) :=
    U.correct_degree _ _ ((Poly.convolution_degree a.f n).mono (by omega))
      ((B.degree n).mono (by omega)) ((C.degree n).mono (by omega))
  refine ⟨n, _, T, hd, U.correct_zero _ _, U.correct_one _ _, ?_⟩
  have he : Close a n T.rim ε := by
    rintro ⟨t,x⟩ z
    change ‖T.eval (t, x) z - (z : ℂ)^n • a.f.a ((t, x), z)‖ < ε
    have hB : (B.padded n).eval x z = (z : ℂ)^n • a.f.a ((0, x), z) := by
      rw [h₀]
      exact ContinuousLinearMap.ext (B.eval n x z)
    have hC : (C.padded n).eval x z = (z : ℂ)^n • a.f.a ((1, x), z) := by
      rw [h₁]
      exact ContinuousLinearMap.ext (C.eval n x z)
    unfold T
    rw [Poly.correct_eval, hB, hC]
    apply error_bound
    · exact hn (t, x) z
    · rw [norm_sub_rev]
      exact hn (0, x) z
    · rw [norm_sub_rev]
      exact hn (1, x) z
  exact ⟨h.bridge he, fun _ _ _ _ ↦ rfl⟩

include h₀ h₁ in
theorem homotopy : k B.H = k C.H := by
  obtain ⟨n, _, T, hd, hb, hc, _, he⟩ := B.polynomial_family C a h₀ h₁
  obtain ⟨P, ⟨s⟩, -⟩ := T.index hd he
  have e : k (P.pull (X.atTime 0)) = k (P.pull (X.atTime 1)) :=
    (P.family_iso X.atTime continuous_id 0 1).eq
  have b := s.pull (X.atTime 0)
  have c := s.pull (X.atTime 1)
  rw [hb] at b
  rw [hc] at c
  rw [B.index b, C.index c] at e
  have q := congrArg (twist (χ ^ n)⁻¹) (add_left_cancel e)
  rwa [← twist_mul, ← twist_mul, inv_mul_cancel, twist_one, twist_one] at q

end Block

end TopologyByExample.MaltsevCompact.K
