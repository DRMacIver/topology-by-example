/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.StarUltrafilters.Extension
public import Mathlib.Topology.Compactification.StoneCech
public import Mathlib.Topology.UrysohnsLemma

/-!
# The Stone–Čech compactification from full projections

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.StarUltrafilters

noncomputable section

open Cardinal hiding univ
open Function WeakPPoints

variable {X Y K J : Type} [TopologicalSpace X] [TopologicalSpace Y]
    [TopologicalSpace K] {e : X → K × (J → Bool)} {κ θ : Cardinal.{0}}

/-- Extending real maps over a compact Hausdorff product suffices
to identify the Stone–Čech map. -/
theorem Full.stone_cech [CompactSpace K] [T2Space K]
    (h : Full e κ) (hi : IsInducing e) (hk : ℵ₀ ≤ κ) (hc : #K ≤ κ) :
    ∃ H : StoneCech X ≃ₜ K × (J → Bool), ∀ x, H (stoneCechUnit x) = e x := by
  let p := stoneCechExtend hi.continuous
  have hp : Continuous p := continuous_stoneCechExtend _
  have he : ∀ x, p (stoneCechUnit x) = e x := stoneCechExtend_stoneCechUnit _
  have hs : Surjective p := by
    have hm : range e ⊆ range p := by
      rintro _ ⟨x, rfl⟩
      exact ⟨_, he x⟩
    exact fun z ↦ closure_minimal hm (isCompact_range hp).isClosed (h.dense hk z)
  have hinj : Injective p := by
    intro a b hab
    by_contra hn
    obtain ⟨f, h₀, h₁, -⟩ := exists_continuous_zero_one_of_isClosed isClosed_singleton
      isClosed_singleton (disjoint_singleton.mpr hn)
    obtain ⟨g, hg, heq, -⟩ := h.extend_second_countable hi hk hc
      (f.continuous.comp continuous_stoneCechUnit)
    have hf : (f : StoneCech X → ℝ) = g ∘ p := by
      apply f.continuous.ext_on denseRange_stoneCechUnit (hg.comp hp)
      rintro _ ⟨x, rfl⟩
      rw [comp_apply, he]
      exact (congrFun heq x).symm
    have eq : f a = f b := by rw [hf, comp_apply, comp_apply, hab]
    exact zero_ne_one ((h₀ (mem_singleton a)).symm.trans (eq.trans (h₁ (mem_singleton b))))
  exact ⟨hp.homeoOfEquivCompactToT2 (f := Equiv.ofBijective p ⟨hinj, hs⟩), he⟩

end

end TopologyByExample.StarUltrafilters
