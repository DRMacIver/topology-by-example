/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MinimalPowers.Denominators
public import TopologyByExample.Theorems.MinimalPowers.Exceptions

/-!
# Matching a rational basis and bounding the residual orders

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.MinimalPowers

open Set

open Filter Topology Function

variable {K : Type} [CommGroup K] [TopologicalSpace K] {p : ℕ}

open OpenProblems.Solutions.TbeOp0898

variable [IsTopologicalGroup K] [CompactSpace K] [T2Space K] {G : Subgroup K}

variable {J : Type} (ι : Dual K →+ J →₀ ℚ)

variable {a : J → Dual K} {m : J → ℕ}

theorem match_basis (hp : p.Prime) (hc : IsCountablyCompact (G : Set K))
    (hd : Dense (G : Set K)) (he : Essential G) (hr : Rationalizes ι)
    (hj : BelowMeasurable J) (hm : ∀ i, 0 < m i)
    (ha : ∀ i, ι (a i) = m i • Finsupp.single i 1) {x : K} (hx : Primary p x) :
    ∃ y ∈ G, Primary p y ∧ ∀ i, ev y (a i) = ev x (a i) := by
  let z (i : J) : roots p := ⟨ev x (a i), primary_iff.mp hx _⟩
  choose φ hφ using fun i ↦ rational_root hp (Nat.cast_ne_zero.mpr (hm i).ne') (z i)
  let f := (roots p).subtype.comp (Finsupp.liftAddHom φ)
  refine ⟨_, rational_points ι hp hc hd he hr hj f, primary_iff.mpr fun b ↦ ?_, fun i ↦ ?_⟩
  · rw [ev_point]
    exact (Finsupp.liftAddHom φ (ι b)).property
  rw [ev_point, AddMonoidHom.comp_apply, ha, Finsupp.smul_single, nsmul_eq_mul, mul_one]
  unfold f
  rw [AddMonoidHom.comp_apply, Finsupp.liftAddHom_apply_single, hφ]
  rfl

omit [IsTopologicalGroup K] [T2Space K] [CompactSpace K] in
theorem residual_orders (hp : p.Prime) (hr : Rationalizes ι)
    (hm : ∀ i, 0 < m i) (ha : ∀ i, ι (a i) = m i • Finsupp.single i 1)
    (χ : Chars K) :
    ∃ n : ℕ, ∀ x : K, Primary p x → (∀ i, ev x (a i) = 0) → χ x ^ (p ^ n) = 1 := by
  obtain ⟨n, hn, he⟩ := kill_character (D := Angles) hr hm ha (Additive.ofMul χ)
  refine ⟨n, fun x hx h ↦ ?_⟩
  have hd : orderOf (χ x) ∣ n := orderOf_dvd_of_pow_eq_one (he (ev x) h)
  obtain ⟨k, hk⟩ := hx.char_order hp χ
  rw [hk] at hd
  have hkn := (k.lt_pow_self hp.one_lt).le.trans (Nat.le_of_dvd hn hd)
  exact orderOf_dvd_iff_pow_eq_one.mp (hk.symm ▸ pow_dvd_pow p hkn)

end TopologyByExample.MinimalPowers
