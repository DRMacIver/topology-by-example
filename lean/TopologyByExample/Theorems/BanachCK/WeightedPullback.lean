/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BanachCK.Based
import Mathlib.Topology.UrysohnsLemma

/-!
# Weighted isometric pullbacks into C₀

Pulling back along a map of the compactification and multiplying by
a weight vanishing at infinity is isometric if the weight is bounded
by one and reaches one on every fibre. An extra nontrivial factor in
a quotient of the compactification supplies such a weight.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Function Set OnePoint
open scoped ZeroAtInfty

namespace TopologyByExample.BanachCK

variable {K L E : Type*} [TopologicalSpace K] [CompactSpace K] [TopologicalSpace L]
  [CompactSpace L] [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- A weighted pullback preserving the uniform norm of all functions. -/
def weightedPullbackIsometry (p : C(L, K)) (w : C(L, ℝ)) (hw : ∀ y, ‖w y‖ ≤ 1)
    (hs : ∀ x, ∃ y, p y = x ∧ w y = 1) : C(K, E) →ₗᵢ[ℝ] C(L, E) where
  toFun f := ⟨fun y ↦ w y • f (p y), w.continuous.smul (f.continuous.comp p.continuous)⟩
  map_add' f g := ContinuousMap.ext fun y ↦ smul_add _ _ _
  map_smul' a f := ContinuousMap.ext fun y ↦ smul_comm _ _ _
  norm_map' f := by
    refine le_antisymm ((ContinuousMap.norm_le _ (norm_nonneg _)).mpr fun y ↦ ?_)
      ((ContinuousMap.norm_le _ (norm_nonneg _)).mpr fun x ↦ ?_)
    · change ‖w y • f (p y)‖ ≤ _
      rw [norm_smul]
      exact (mul_le_of_le_one_left (norm_nonneg _) (hw y)).trans (f.norm_coe_le_norm _)
    obtain ⟨y, rfl, hy⟩ := hs x
    refine le_trans ?_ (ContinuousMap.norm_coe_le_norm _ y)
    change ‖f (p y)‖ ≤ ‖w y • f (p y)‖
    rw [hy, one_smul]

/-- The weighted pullback acts by pointwise scalar multiplication. -/
@[simp]
theorem weightedPullbackIsometry_apply (p : C(L, K)) (w : C(L, ℝ)) (hw : ∀ y, ‖w y‖ ≤ 1)
    (hs : ∀ x, ∃ y, p y = x ∧ w y = 1) (f : C(K, E)) (y : L) :
    weightedPullbackIsometry p w hw hs f y = w y • f (p y) := rfl

namespace C0

variable {X F : Type*} [TopologicalSpace X] [T2Space X] [NormedAddCommGroup F]
  [NormedSpace ℝ F]

/-- An isometric embedding into functions vanishing at the compactification point
restricts isometrically to the original domain. -/
def ofBasedIsometry (T : F →ₗᵢ[ℝ] C(OnePoint X, E)) (h : ∀ v, T v ∞ = 0) :
    F →ₗᵢ[ℝ] C₀(X, E) where
  toLinearMap := (based (𝕜 := ℝ)).toLinearMap.comp T.toLinearMap
  norm_map' v := by
    change ‖based (𝕜 := ℝ) (T v)‖ = ‖v‖
    rw [← (zeroExtension (𝕜 := ℝ)).norm_map, zeroExtension_based, h]
    have hz : ContinuousMap.const (OnePoint X) (0 : E) = 0 := rfl
    rw [hz, sub_zero, T.norm_map]

variable [WeaklyLocallyCompactSpace X]

/-- A surjection from the compactification onto a product with a nontrivial
Hausdorff space gives an isometric embedding into the functions vanishing at infinity. -/
theorem nonempty_linearIsometry_of_surjective_prod (E : Type*) [NormedAddCommGroup E]
    [NormedSpace ℝ E] {Y : Type*} [TopologicalSpace Y] [T1Space Y] [Nontrivial Y]
    {p : OnePoint X → Y × K} (hp : Continuous p) (hs : Surjective p) :
    Nonempty (C(K, E) →ₗᵢ[ℝ] C₀(X, E)) := by
  obtain ⟨b, hb⟩ := exists_ne (p ∞).1
  have hd : Disjoint ({∞} : Set (OnePoint X)) ((Prod.fst ∘ p) ⁻¹' {b}) :=
    disjoint_singleton_left.mpr hb.symm
  obtain ⟨w, h0, h1, hw⟩ := exists_continuous_zero_one_of_isClosed isClosed_singleton
    (isClosed_singleton.preimage hp.fst) hd
  have hw' (y) : ‖w y‖ ≤ 1 := by
    rw [Real.norm_eq_abs, abs_of_nonneg (hw y).1]
    exact (hw y).2
  let q : C(OnePoint X, K) := ⟨Prod.snd ∘ p, hp.snd⟩
  have hq (x : K) : ∃ y, q y = x ∧ w y = 1 := by
    obtain ⟨y, hy⟩ := hs (b, x)
    exact ⟨y, congrArg Prod.snd hy, h1 (congrArg Prod.fst hy)⟩
  exact ⟨ofBasedIsometry (weightedPullbackIsometry q w hw' hq) fun f ↦ by
    rw [weightedPullbackIsometry_apply, show w ∞ = 0 from h0 (mem_singleton _), zero_smul]⟩

/-- A Hilbert cube quotient of the compactification is enough for a copy of
all continuous functions on the cube. -/
theorem nonempty_linearIsometry_of_surjective_cube (E : Type*) [NormedAddCommGroup E]
    [NormedSpace ℝ E] {p : OnePoint X → ℕ → unitInterval} (hp : Continuous p)
    (hs : Surjective p) : Nonempty (C(ℕ → unitInterval, E) →ₗᵢ[ℝ] C₀(X, E)) := by
  let q : OnePoint X → unitInterval × (ℕ → unitInterval) :=
    fun x ↦ (p x 0, fun n ↦ p x (n + 1))
  refine nonempty_linearIsometry_of_surjective_prod E (p := q)
    (((continuous_apply 0).comp hp).prodMk (continuous_pi fun n ↦ (continuous_apply _).comp hp))
    ?_
  rintro ⟨b, y⟩
  obtain ⟨x, hx⟩ := hs (Nat.casesOn · b y)
  exact ⟨x, Prod.ext (congrFun hx 0) (funext fun n ↦ congrFun hx (n + 1))⟩

end C0

end TopologyByExample.BanachCK
