/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BoundaryGerms.Arcs

/-!
# An injective path between the copies of each point

Project to a loop with height t(1−t), moving horizontally
by a multiple of t times this height. Every positive height
together with the horizontal position determines t.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.BoundaryGerms

open scoped unitInterval

private def loop (a b t : I) : Base :=
  (Icc.convexComb a b (t * arch t), arch t)

private theorem ends {t : I} (h : arch t = 0) : t = 0 ∨ t = 1 := by
  by_cases h₀ : t = 0
  · exact .inl h₀
  right
  by_contra h₁
  have hh := arch_positive h₀ h₁
  rw [h] at hh
  exact lt_irrefl _ hh

private theorem simple_lift {x y : Square} (hn : x ≠ y) {a b : I} (ha : a ≠ b)
    {q : Path x y} (he : square.project ∘ q = loop a b) : Injective q := by
  intro s t h
  have hl : loop a b s = loop a b t := by
    rw [← he, comp_apply, comp_apply, h]
  have hv : arch s = arch t := congrArg Prod.snd hl
  have hh : s * arch s = t * arch t := mix_injective ha (congrArg Prod.fst hl)
  rw [hv] at hh
  by_cases ht : arch t = 0
  · rcases ends (hv.trans ht) with rfl | rfl <;> rcases ends ht with rfl | rfl
    · rfl
    · exact (hn (q.source.symm.trans (h.trans q.target))).elim
    · exact (hn (q.source.symm.trans (h.symm.trans q.target))).elim
    rfl
  exact Subtype.ext (mul_right_cancel₀ (unitInterval.coe_ne_zero.mpr ht)
    (congrArg (fun z : I ↦ z.val) hh))

theorem injective_paths : InjectivelyPathConnectedSpace Square := by
  constructor
  intro x y hn
  by_cases he : square.project x = square.project y
  · have hc : (square.project x).2 = 0 := by
      by_contra h
      have ht : 0 < (square.project x).2.val :=
        lt_of_le_of_ne (square.project x).2.property.1 (unitInterval.coe_ne_zero.mpr h).symm
      exact hn (square.simple _ (above ht) rfl he.symm)
    let a := (square.project x).1
    obtain ⟨b, hb⟩ := exists_ne a
    have hp : Continuous (loop a b) :=
      ((Icc.continuous_convexComb _ _).comp (continuous_id.mul continuous_arch)).prodMk
        continuous_arch
    have hs : loop a b 0 = square.project x := by
      simp only [loop, arch, zero_mul, Icc.convexComb_zero]
      exact Prod.ext rfl hc.symm
    have ht : loop a b 1 = square.project y := by
      rw [← he, ← hs]
      simp [loop, arch]
    obtain ⟨q, hq⟩ := square.lift_path hp hs ht
      (fun _ h₀ h₁ ↦ above (arch_positive h₀ h₁))
    exact ⟨q, simple_lift hn hb.symm hq⟩
  obtain ⟨q, hq⟩ := (arc_iff _ _).mpr he
  exact ⟨q, hq.injective⟩

end TopologyByExample.BoundaryGerms
