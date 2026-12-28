/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SplitPowerShift
import Mathlib.Order.Interval.Finset.Nat

/-!
# Continuity of a shift onto the complement of a clopen set

Suppose the clopen copies converge to one point off all the
copies. At this point the shift sends a tail of the sequence into
any prescribed neighbourhood. At other points off the copies
the shift is locally the identity.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.SplitPower

namespace Copies

variable {X S : Type} [TopologicalSpace X] [TopologicalSpace S]
  [T2Space X] [CompactSpace S] (D : Copies X S)

theorem avoid {x : X} (hx : x ∉ range D.index) (N : ℕ) :
    ∀ᶠ y in 𝓝 x, ∀ n < N, y ∉ range (D.f n) := by
  apply (finite_Iio N).eventually_all.mpr
  intro n _
  refine (isCompact_range (D.embed n).continuous).isClosed.isOpen_compl.mem_nhds ?_
  rintro ⟨a, ha⟩
  exact hx ⟨(n, a), ha⟩

/-- The copies converge to an exterior point. -/
def Shrinks (p : X) : Prop :=
  p ∉ range D.index ∧ ∀ U ∈ 𝓝 p, ∀ᶠ n in atTop, range (D.f n) ⊆ U

theorem continuous_shift {p : X} (hp : D.Shrinks p) : Continuous D.shift := by
  apply continuous_iff_continuousAt.mpr
  intro x
  by_cases h : x ∈ range D.index
  · obtain ⟨⟨n, a⟩, rfl⟩ := h
    apply (D.embed n).continuousAt_iff.mp
    rw [show D.shift ∘ D.f n = D.f (n + 1) from funext (D.shift_apply n)]
    exact (D.embed _).continuous.continuousAt
  change Tendsto D.shift _ _
  rw [D.shift_fixed h]
  by_cases hx : x = p
  · subst x
    intro U hu
    obtain ⟨N, hN⟩ := eventually_atTop.1 (hp.2 U hu)
    change ∀ᶠ y in 𝓝 p, D.shift y ∈ U
    filter_upwards [D.avoid h N, hu] with y ht hy
    by_cases h' : y ∈ range D.index
    · obtain ⟨⟨n, a⟩, rfl⟩ := h'
      have hn : N ≤ n := le_of_not_gt fun he ↦ ht n he (mem_range_self a)
      change D.shift (D.f n a) ∈ U
      rw [shift_apply]
      exact hN _ (Nat.le_succ_of_le hn) (mem_range_self _)
    exact (D.shift_fixed h').symm ▸ hy
  obtain ⟨U, V, hu, hv, hxu, hpv, hd⟩ := t2_separation hx
  obtain ⟨N, hN⟩ := eventually_atTop.1 (hp.2 V (hv.mem_nhds hpv))
  refine tendsto_id.congr' ?_
  filter_upwards [D.avoid h N, hu.mem_nhds hxu] with y ht hy
  refine (D.shift_fixed ?_).symm
  rintro ⟨⟨n, a⟩, rfl⟩
  rcases lt_or_ge n N with hl | hl
  · exact ht n hl (mem_range_self a)
  exact disjoint_left.mp hd hy (hN n hl (mem_range_self a))

theorem absorb [CompactSpace X] {p : X} (hp : D.Shrinks p) :
    Nonempty (X ≃ₜ ↥((range (D.f 0))ᶜ : Set X)) := by
  have he := ((D.continuous_shift hp).isClosedEmbedding D.shift_injective).isEmbedding
  exact ⟨he.toHomeomorph.trans (Homeomorph.setCongr D.shift_range)⟩

end Copies

end TopologyByExample.SplitPower
