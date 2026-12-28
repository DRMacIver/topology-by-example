/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MaltsevCompact.K.Power

/-!
# Stability of clutching under uniform perturbation

Bound the inverse of a fixed transition uniformly on the compact
equator. The same tolerance works for all coordinate powers, since
they act isometrically. Linear interpolation stays invertible throughout
this neighbourhood.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MaltsevCompact.K

open scoped unitInterval

variable {G : Type} [Group G] {X : Base G} {E F : Bundle X} {χ : G →* Circle}

/-- Pointwise sum of linear families. -/
def Bundle.Arrow.plus (a b : E.Arrow F) : E.Arrow F where
  a x := a.a x + b.a x
  cont := a.cont.add b.cont
  maps x v h := (map_add (F.p x) _ _).trans (congrArg₂ (· + ·) (a.maps x v h) (b.maps x v h))
  equiv g x v h := (congrArg₂ (· + ·) (a.equiv g x v h) (b.equiv g x v h)).trans
    (map_add _ _ _).symm

/-- Operator-norm closeness to a fixed transition multiplied by z^n. -/
def Close (a : Clutch χ E F) (n : ℕ) (b : RimMap χ E (F.twist (χ ^ n))) (ε : ℝ) : Prop :=
  ∀ (x : X) (z : Circle), ‖b.a (x,z) - (z : ℂ)^n • a.f.a (x,z)‖ < ε

/-- A tolerance for perturbation on all fibres, uniformly in the power. -/
def Stable (a : Clutch χ E F) (ε : ℝ) : Prop :=
  ∀ (x : X) (z : Circle) (n : ℕ) (d : E.V →L[ℂ] F.V),
    ‖d - (z : ℂ)^n • a.f.a (x,z)‖ < ε → ∀ v, E.p x v = v → d v = 0 → v = 0

theorem stable_tolerance (a : Clutch χ E F) : ∃ ε : ℝ, 0 < ε ∧ Stable a ε := by
  obtain ⟨M, hM⟩ := isCompact_univ.exists_bound_of_continuousOn a.r.cont.continuousOn
  let C := max 1 M
  have hC : 0 < C := lt_max_of_lt_left zero_lt_one
  refine ⟨C⁻¹, inv_pos.mpr hC, fun x z n d hd v hv h ↦ ?_⟩
  by_contra hn
  have h₁ : ‖v‖ ≤ C * ‖a.f.a (x,z) v‖ :=
    calc
      _ = ‖a.r.a (x,z) (a.f.a (x,z) v)‖ := congrArg norm (a.left _ _ hv).symm
      _ ≤ _ := ((a.r.a (x,z)).le_opNorm _).trans
        (mul_le_mul_of_nonneg_right ((hM (x,z) (mem_univ _)).trans (le_max_right _ _))
          (norm_nonneg _))
  have h₂ := ((d - (z : ℂ)^n • a.f.a (x,z)).le_opNorm v).trans_lt
    (mul_lt_mul_of_pos_right hd (norm_pos_iff.mpr hn))
  simp only [sub_apply, h, zero_sub, norm_neg, smul_apply, norm_smul, norm_pow,
    Circle.norm_coe, one_pow, one_mul] at h₂
  exact ((lt_inv_mul_iff₀ hC).mp h₂).not_ge h₁

variable {a : Clutch χ E F} {ε : ℝ} {n : ℕ}

/-- A sufficiently close bundle arrow is an isomorphism. -/
def Stable.bridge (h : Stable a ε) {b : RimMap χ E (F.twist (χ ^ n))} (e : Close a n b ε) :
    Clutch χ E (F.twist (χ ^ n)) :=
  Bridge.ofMono b (fun p ↦ h p.1 p.2 n _ (e p.1 p.2)) (fun p ↦ a.rank p)

theorem Stable.symbol (h : Stable a ε) (b : Clutch χ E (F.twist (χ ^ n)))
    (e : Close a n b.f ε) : symbol (clear a n) = symbol b := by
  let c := clear a n
  let d : RimMap χ E (F.twist (χ ^ n)) := b.f.plus c.f.neg
  let u : RimMap χ E.cyl (F.twist (χ ^ n)).cyl :=
    (c.f.pull (omitTime X χ)).plus (ramp d)
  have hu (t : I) (x : X) (z : Circle) : u.a ((t,x),z) =
      c.f.a (x,z) + ((t : ℝ) : ℂ) • (b.f.a (x,z) - c.f.a (x,z)) := by
    rw [sub_eq_add_neg]
    rfl
  have hm : u.Mono := by
    rintro ⟨⟨t,x⟩,z⟩
    refine h x z n _ ?_
    change ‖u.a ((t,x),z) - c.f.a (x,z)‖ < ε
    rw [hu, add_sub_cancel_left, norm_smul, Complex.norm_real, Real.norm_of_nonneg t.property.1]
    exact (mul_le_of_le_one_left (norm_nonneg _) t.property.2).trans_lt (e x z)
  let H : Clutch χ E.cyl (F.twist (χ ^ n)).cyl :=
    Bridge.ofMono u hm (fun p ↦ a.rank (p.1.2,p.2))
  apply symbol_homotopy H
  · intro x z v _
    change u.a ((0,x),z) v = c.f.a (x,z) v
    rw [hu, show ((0 : I) : ℝ) = 0 from rfl, Complex.ofReal_zero, zero_smul, add_zero]
  · intro x z v _
    change u.a ((1,x),z) v = b.f.a (x,z) v
    rw [hu, show ((1 : I) : ℝ) = 1 from rfl, Complex.ofReal_one, one_smul, add_sub_cancel]

end TopologyByExample.MaltsevCompact.K
