/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCubical.Peeling

/-!
# Restrict a matrix to selected columns and affected rows

Columns with two ones give an even image. Thus injectivity after
restriction to active columns entails a strict counting inequality.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FixedPointIndex.Cubical

open Set Function

namespace Squares

variable {E F : Type*} [Finite E] [Finite F]

variable {M : (E → Bit) →ₗ[Bit] (F → Bit)} {B : Set E} {R : Set F}

theorem Two.ne_single (h : Two M) (x : E → Bit) (f : F) : M x ≠ single f := by
  let := Fintype.ofFinite E
  let := Fintype.ofFinite F
  let σ : Module.Dual Bit (F → Bit) := ∑ y, LinearMap.proj y
  have hs (w) : σ w = ∑ y, w y := by simp only [σ, LinearMap.sum_apply, LinearMap.proj_apply]
  have hzero (e) : σ (M (single e)) = 0 := by
    obtain ⟨a, b, he⟩ := h e
    rw [he, map_add, hs, hs, sum_single, sum_single, bit_double]
  have hσ : σ (M x) = 0 := by
    rw [span_single x]
    simp only [map_sum, map_smul, hzero, smul_zero, Finset.sum_const_zero]
  intro he
  rw [he, hs, sum_single] at hσ
  exact one_ne_zero hσ

theorem Two.columns_lt (h : Two M)
    (hn : R.Nonempty) (hR : ∀ e ∈ B, ∀ f ∉ R, M (single e) f = 0)
    (hk : ∀ x, (∀ e ∉ B, x e = 0) → M x = 0 → x = 0) :
    Nat.card B < Nat.card R := by
  classical
  let u (x : B → Bit) (e : E) := if he : e ∈ B then x ⟨e, he⟩ else 0
  let v (x : B → Bit) (f : R) := M (u x) f.val
  have hu (x) (e : B) : u x e.val = x e := by simp [u, e.property]
  have hv (x) (f : F) (hf : f ∉ R) : M (u x) f = 0 := by
    let := Fintype.ofFinite E
    rw [span_single (u x), map_sum, Finset.sum_apply]
    apply Finset.sum_eq_zero
    intro e _
    rw [map_smul, Pi.smul_apply]
    by_cases he : e ∈ B
    · rw [hR _ he _ hf, smul_zero]
    · simp [u, he]
  apply card_of_missing v
  · intro x y he
    have h' : M (u x) = M (u y) := by
      ext f
      by_cases hf : f ∈ R
      · exact congrFun he ⟨_, hf⟩
      rw [hv _ f hf, hv _ f hf]
    have he' : u x = u y := by
      apply sub_eq_zero.mp
      exact hk _ (fun e h ↦ by simp [u, h]) (by rw [map_sub, h', sub_self])
    exact funext fun e ↦ by rw [← hu x e, he', hu y e]
  intro hsur
  obtain ⟨f, hf⟩ := hn
  obtain ⟨x, hx⟩ := hsur (fun b ↦ single f b.val)
  apply h.ne_single (u x) f
  ext b
  by_cases hb : b ∈ R
  · exact congrFun hx ⟨b, hb⟩
  rw [hv _ b hb, single_other (show b ≠ f from fun e ↦ hb (e ▸ hf))]

end Squares

end TopologyByExample.FixedPointIndex.Cubical
