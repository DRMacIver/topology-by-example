/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PlanarLipschitz.Products

/-!
# A local contraction criterion along forward orbits

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Metric Function
open TopologyByExample.PlaneFixed

namespace TopologyByExample.PlanarLipschitz

open scoped NNReal

variable {K : Set ℂ} {f : ℂ → ℂ}

/-- A point admits a finite sequence of local Lipschitz bounds, one at
each successive orbit point starting there, with product below one. -/
def ContractingPrefix (K : Set ℂ) (f : ℂ → ℂ) (x : ℂ) : Prop :=
  ∃ n : ℕ, ∃ L : ℕ → ℝ≥0,
    (∀ i < n, ∃ U ∈ 𝓝[K] (f^[i] x), LipschitzOnWith (L i) f U) ∧
      (∏ i ∈ Finset.range n, (L i : ℝ)) < 1

/-- A fixed-point-free map has an orbit consisting entirely of uniform
failures of local connectedness. On this orbit no initial finite product
of local Lipschitz constants is less than one. -/
theorem orbit_products (hk : IsCompact K) (hc : IsConnected K) (ho : IsConnected Kᶜ)
    (hf : ContinuousOn f K) (hm : MapsTo f K K) (hn : ∀ x ∈ K, f x ≠ x) :
    ∃ b > 0, ∃ x ∈ K, (∀ i : ℕ, Torn K b (f^[i] x)) ∧ ¬ContractingPrefix K f x := by
  obtain ⟨C⟩ := carrier hk hc ho
  obtain ⟨D⟩ := displacement C hf hm hn
  obtain ⟨A⟩ := D.samples
  refine ⟨D.R, D.radius_pos, A.x, A.mem, D.torn A, ?_⟩
  rintro ⟨n, L, h, hlt⟩
  exact hlt.not_ge (A.product hf hm n L h)

/-- It suffices that each orbit either visits a point of local
connectedness or contracts over some finite prefix. The prefix length
and all local bounds may depend on its initial point. -/
theorem fixed_of_orbit_products (hk : IsCompact K) (hc : IsConnected K)
    (ho : IsConnected Kᶜ) (hf : ContinuousOn f K) (hm : MapsTo f K K)
    (h : ∀ x ∈ K, ContractingPrefix K f x ∨
      ∃ n : ℕ, ∀ b > 0, ∃ S ∈ 𝓝[K] (f^[n] x),
        S ⊆ K ∩ ball (f^[n] x) b ∧ IsPreconnected S) :
    ∃ x ∈ K, f x = x := by
  by_contra! hn
  obtain ⟨b, hb, x, hx, ht, hnc⟩ := orbit_products hk hc ho hf hm hn
  obtain ⟨n, hgood⟩ := (h x hx).resolve_left hnc
  exact ht n (hgood b hb)

end TopologyByExample.PlanarLipschitz
