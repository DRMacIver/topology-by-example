/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HereditaryNss.Quotient
public import Mathlib.Topology.Compactness.LocallyCompact
import Mathlib.Topology.Algebra.Group.Basic

/-!
# A compact neighbourhood testing powers modulo a subgroup

In a locally compact group a compact kernel with NSS quotient has a compact
neighbourhood which an entire positive cyclic orbit cannot stay in unless
its generator lies in the kernel.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.HereditaryNss

open Set Topology Filter Function

variable {G : Type} [Group G] [TopologicalSpace G] [IsTopologicalGroup G]

/-- A compact test on positive powers, also containing the whole kernel in
its interior. -/
theorem compact_test [LocallyCompactSpace G] (K : Subgroup G) [K.Normal]
    (hk : IsCompact (K : Set G)) (hs : Small (G ⧸ K)) :
    ∃ V : Set G, IsCompact V ∧ (K : Set G) ⊆ interior V ∧
      ∀ g : G, (∀ n : ℕ, g ^ n ∈ V) → g ∈ K := by
  obtain ⟨U, hu, ht⟩ := hs
  obtain ⟨W, hw, ho, h₁⟩ := mem_nhds_iff.mp hu
  let q := QuotientGroup.mk' K
  have hc : Continuous q := QuotientGroup.continuous_mk
  let O := q ⁻¹' W ∩ (fun g ↦ q g⁻¹) ⁻¹' W
  have hO : IsOpen O := (ho.preimage hc).inter (ho.preimage (hc.comp continuous_inv))
  have hK : (K : Set G) ⊆ O := by
    intro x hx
    change q x ∈ W ∧ q x⁻¹ ∈ W
    rw [map_inv, show q x = 1 from (QuotientGroup.eq_one_iff _).mpr hx, inv_one]
    exact ⟨h₁, h₁⟩
  obtain ⟨V, hv, he, hi⟩ := exists_compact_between hk hO hK
  refine ⟨V, hv, he, fun g hg ↦ ?_⟩
  have hb : Subgroup.zpowers (q g) = ⊥ := by
    apply ht
    intro x hx
    obtain ⟨n, rfl⟩ := Subgroup.mem_zpowers_iff.mp hx
    apply hw
    cases n with
    | ofNat n =>
      rw [Int.ofNat_eq_natCast, zpow_natCast, ← map_pow]
      exact (hi (hg n)).1
    | negSucc n =>
      rw [zpow_negSucc, ← map_pow, ← map_inv]
      exact (hi (hg (n + 1))).2
  exact (QuotientGroup.eq_one_iff g).mp
    (Subgroup.mem_bot.mp (hb ▸ Subgroup.mem_zpowers (q g)))

end TopologyByExample.HereditaryNss
