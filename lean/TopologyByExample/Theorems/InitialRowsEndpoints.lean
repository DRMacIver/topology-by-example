/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArcConnectedness

/-!
# Lowering the endpoints of an injective path

If the endpoints of an injection from the interval specialise to
two different points outside the image, one may replace the endpoints
by those points and retain continuity and injectivity.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.InitialRows

variable {X : Type} [TopologicalSpace X]

private theorem at_end (a t : unitInterval) (P : Prop) (h : t = a → P) :
    ∀ᶠ s in 𝓝 t, s = a → P := by
  by_cases he : t = a
  · exact Eventually.of_forall fun _ _ ↦ h he
  filter_upwards [isClosed_singleton.isOpen_compl.mem_nhds he] with s hs
  exact fun e ↦ (hs e).elim

/-- Replacing the endpoints with specialisations outside the old image. -/
theorem lower_endpoints {x y : X} (hxy : x ≠ y) {g : unitInterval → X}
    (hc : Continuous g) (hi : Injective g) (hx : g 0 ⤳ x) (hy : g 1 ⤳ y)
    (hn : ∀ t, g t ≠ x ∧ g t ≠ y) :
    ∃ p : Path x y, Injective p ∧ ∀ t, t ≠ 0 → t ≠ 1 → p t = g t := by
  classical
  let f (t : unitInterval) := if t = 0 then x else if t = 1 then y else g t
  have h₀ : f 0 = x := by simp [f]
  have h₁ : f 1 = y := by simp [f]
  have mid (t : unitInterval) (h : t ≠ 0) (k : t ≠ 1) : f t = g t := by simp [f, h, k]
  have hspec (t) : g t ⤳ f t := by
    by_cases h : t = 0
    · rwa [h, h₀]
    by_cases k : t = 1
    · rwa [k, h₁]
    rw [mid t h k]
  have hf : Continuous f := by
    refine continuous_def.mpr fun U ho ↦ isOpen_iff_mem_nhds.mpr fun t ht ↦ ?_
    have h₀' : t = 0 → x ∈ U := by
      intro h
      rwa [mem_preimage, h, h₀] at ht
    have h₁' : t = 1 → y ∈ U := by
      intro h
      rwa [mem_preimage, h, h₁] at ht
    filter_upwards [(ho.preimage hc).mem_nhds ((hspec t).mem_open ho ht),
      at_end 0 t _ h₀', at_end 1 t _ h₁'] with s hs ha hb
    change f s ∈ U
    unfold f
    split_ifs with h k
    · exact ha h
    · exact hb k
    exact hs
  refine ⟨⟨⟨f, hf⟩, h₀, h₁⟩, ?_, mid⟩
  have left (t) : f t = x → t = 0 := by
    intro h
    by_contra hn₀
    by_cases hn₁ : t = 1
    · exact hxy (h.symm.trans ((congrArg f hn₁).trans h₁))
    exact (hn t).1 ((mid t hn₀ hn₁).symm.trans h)
  have right (t) : f t = y → t = 1 := by
    intro h
    by_contra hn₁
    by_cases hn₀ : t = 0
    · exact hxy (((congrArg f hn₀).trans h₀).symm.trans h)
    exact (hn t).2 ((mid t hn₀ hn₁).symm.trans h)
  intro s t he
  change f s = f t at he
  by_cases a : s = 0
  · exact a.trans (left _ (he.symm.trans ((congrArg f a).trans h₀))).symm
  by_cases b : s = 1
  · exact b.trans (right _ (he.symm.trans ((congrArg f b).trans h₁))).symm
  by_cases c : t = 0
  · exact (left _ (he.trans ((congrArg f c).trans h₀))).trans c.symm
  by_cases d : t = 1
  · exact (right _ (he.trans ((congrArg f d).trans h₁))).trans d.symm
  exact hi ((mid s a b).symm.trans (he.trans (mid t c d)))

end TopologyByExample.InitialRows
