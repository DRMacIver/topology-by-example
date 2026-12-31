/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.Fibres.Criterion

/-!
# An extension with a divisible kernel

Either the kernel or the quotient has enough independent elements.
Divisibility puts the kernel in every multiple of the original group.
Thus removing it preserves all the necessary bounds for the quotient,
and the kernel itself never exceeds the available size.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Cardinal Topology

namespace TopologyByExample.OpenProblems.Resolved.Fibres

open Widths MixedGroups

variable {G D R : Type} [AddCommGroup G] [AddCommGroup D] [AddCommGroup R]
    [TopologicalSpace G] [IsTopologicalAddGroup G] [T2Space G] [PseudocompactSpace G]

theorem one_side (h : Cardinals.GCH.{0}) (δ : D →+ G) (φ : G →+ R) (hi : Injective δ)
    (hr : Surjective φ) (hk : ∀ g, φ g = 0 ↔ g ∈ δ.range)
    (hd : ∀ x : D, ∀ n : ℕ, 0 < n → ∃ y, n • y = x) :
    Admissible D ∨ Admissible R := by
  by_cases hu : ∀ n : ℕ, 0 < n → ∃ x : G, n • x ≠ 0
  · obtain ⟨κ, hc, he, hs, hm⟩ := rank_bound h hu
    have hK : ℵ₀ ≤ capacity κ :=
      (aleph0_le_continuum.trans hc).trans ((cantor _).le.trans (cantor _).le)
    have hD := divisible_small δ hi hd hm
    have hker : #φ.ker ≤ capacity κ := by
      rw [show φ.ker = δ.range from SetLike.ext fun g ↦ hk g]
      exact (mk_le_of_surjective δ.rangeRestrict_surjective).trans hD
    rcases supply_split (aleph0_lt_continuum.trans_le hc) hs δ φ hr hk with hd | hq
    · left
      have hsmall (n : ℕ) : #(times D n).range ≤ capacity κ :=
        (mk_le_of_surjective (times D n).rangeRestrict_surjective).trans hD
      exact enough (Cardinals.ch_of_gch h) hc he hd ⟨1, one_pos, hsmall 1⟩
        (fun n hn ↦ (hn.not_ge (hsmall n)).elim)
    right
    obtain ⟨n, hn, hl⟩ := hm
    exact enough (Cardinals.ch_of_gch h) hc he hq
      ⟨n, hn, (range_bounds hK hr hker n).1.trans hl⟩
      (stable_of_surjective hK hr hker (stable_pseudo h hK))
  push Not at hu
  obtain ⟨N, hn, hb⟩ := hu
  have hz (x : D) : x = 0 := by
    obtain ⟨y, rfl⟩ := hd x N hn
    apply hi
    rw [map_nsmul, map_zero, hb]
  have : Subsingleton D := ⟨fun x y ↦ (hz x).trans (hz y).symm⟩
  let : TopologicalSpace D := ⊥
  have : DiscreteTopology D := ⟨rfl⟩
  exact Or.inl ⟨⊥, inferInstance, inferInstance, PseudocompactSpace.of_countablyCompactSpace,
    fun _ _ ↦ .of_forall fun _ ↦ hz _⟩

end TopologyByExample.OpenProblems.Resolved.Fibres
