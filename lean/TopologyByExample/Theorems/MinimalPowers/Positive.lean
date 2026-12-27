/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MinimalPowers.Residual
public import TopologyByExample.Theorems.MinimalPowers.Product

/-!
# Essentiality of every power below measurable cardinals

Primary points split into a rational point in the subgroup and a residual point with
pointwise bounded orders. The binary subproduct argument applies to the residual points.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.MinimalPowers

open Set

open Filter Topology Function

variable {K : Type} [CommGroup K] [TopologicalSpace K] {p : ℕ}

open OpenProblems.Solutions.TbeOp0898

variable [IsTopologicalGroup K] [CompactSpace K] [T2Space K] {G : Subgroup K}

theorem uniform_exponent (hp : p.Prime) (hc : IsCountablyCompact (G : Set K))
    (hd : Dense (G : Set K)) (he : Essential G) (h : ∀ J : Type, BelowMeasurable J) :
    ∃ k : ℕ, ∀ x : K, Primary p x → x ^ (p ^ k) ∈ G := by
  obtain ⟨J, ι, hr⟩ := exists_rationalization (Dual K)
  choose a m hm ha using fun i ↦ hr.multiple (Finsupp.single i 1)
  by_contra! hn
  choose x hx hv using fun n ↦ hn (n + n)
  choose y hy hy' hs using fun n ↦ match_basis ι hp hc hd he hr (h J) hm ha (hx n)
  let z (n : ℕ) := x n / y n
  have hz (n : ℕ) : Primary p (z n) := (hx n).div (hy' n)
  have hb (χ : Chars K) : ∃ d : ℕ, ∀ n, χ (z n) ^ (p ^ d) = 1 := by
    obtain ⟨d, hd⟩ := residual_orders ι hp hr hm ha χ
    exact ⟨d, fun n ↦ hd _ (hz n) (fun i ↦ by
      change ev (x n / y n) (a i) = 0
      rw [ev_div, hs n i, sub_self])⟩
  obtain ⟨n, hn⟩ := diagonal_power hp hc he z hz hb
  apply hv n
  rw [show z n = x n / y n from rfl, div_pow] at hn
  simpa only [div_mul_cancel] using G.mul_mem hn (G.pow_mem (hy n) (p ^ (n + n)))

/-- If every countably complete ultrafilter is principal, arbitrary powers of a dense
countably compact essential subgroup of a compact Hausdorff abelian group are essential. -/
theorem all_powers (hc : IsCountablyCompact (G : Set K)) (hd : Dense (G : Set K))
    (he : Essential G) (h : ∀ J : Type, BelowMeasurable J) (I : Type) :
    Essential (power G I) :=
  essential_power he (fun _ hp ↦ uniform_exponent hp hc hd he h) I

end TopologyByExample.MinimalPowers
