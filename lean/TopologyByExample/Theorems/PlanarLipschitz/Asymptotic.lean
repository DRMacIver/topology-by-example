/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PlanarLipschitz.Common
public import TopologyByExample.Theorems.PlanarLipschitz.LimitMetric

/-!
# Common fixed points under pointwise asymptotic distance bounds

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Metric Function

namespace TopologyByExample.PlanarLipschitz

variable {ι : Type*} {K : Set ℂ} {F : ι → K → K}

/-- The nonexpansive condition can be imposed asymptotically, with
a separate sequence of finite sums for each map. -/
theorem common_fixed_sums (hk : IsCompact K) (hc : IsConnected K)
    (ho : IsConnected Kᶜ) {a : ι → Stream' ℕ} (ha : ∀ i n, 0 < a i n)
    (hf : ∀ i, Continuous (F i)) (hm : ∀ i j, Function.Commute (F i) (F j))
    (hd : ∀ i x y, SumBound (a i) (F i) x y (dist x y)) :
    ∃ x, ∀ i, F i x = x := by
  let : CompactSpace K := isCompact_iff_compactSpace.mp hk
  obtain ⟨G, he, hg, hl⟩ := select_commuting_limits ha hf hm hd
  obtain ⟨x, hx⟩ := common_fixed_nonexpansive hk hc ho hg hl
  exact ⟨x, fun i ↦ (he i _).mp (hx i)⟩

/-- No uniformity over the pairs of points or the maps is needed
in the asymptotic nonexpansion condition. -/
theorem common_fixed_asymptotic (hk : IsCompact K) (hc : IsConnected K)
    (ho : IsConnected Kᶜ) (hf : ∀ i, Continuous (F i))
    (hm : ∀ i j, Function.Commute (F i) (F j))
    (hd : ∀ i x y, ∀ r > dist x y,
      ∀ᶠ n : ℕ in atTop, dist ((F i)^[n] x) ((F i)^[n] y) ≤ r) :
    ∃ x, ∀ i, F i x = x :=
  common_fixed_sums hk hc ho (a := fun _ _ ↦ 1) (fun _ _ ↦ one_pos) hf hm
    fun i x y ↦ sumBound_of_eventually (hd i x y)

end TopologyByExample.PlanarLipschitz
