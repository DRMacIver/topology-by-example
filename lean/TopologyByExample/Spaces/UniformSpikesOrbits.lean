/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.UniformSpikesAction
public import TopologyByExample.Spaces.CantorFanGroup

/-!
# Symmetries of metric hedgehogs

Permutations of the arms and simultaneous power maps suffice to
give three orbit representatives. With two poles, reverse the
heights and interchange the arms in pairs to avoid fixed points.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology TopologicalSpace Equiv unitInterval

namespace TopologyByExample.UniformSpikes

open CantorFan (middle power_zero power_one power_between)
open HomeoGroups (unitIntervalPow)

variable (J : Type) (s : Bool)

/-- Pair up the arms and simultaneously interchange the two poles. -/
def reversal : Change (J × Bool) true where
  perm := (Equiv.refl J).prodCongr (swap false true)
  choose _ := false
  level _ := symmHomeomorph
  compatible _ t := by simp [width_zero, or_comm]
  agree _ _ _ _ := rfl

theorem free : ¬HomeomorphismFixedPointProperty (Space (J × Bool) true) := by
  intro h
  obtain ⟨x, hx⟩ := h.out (reversal J).act
  obtain ⟨⟨j, b⟩, t, rfl⟩ := exists_arm _ _ x
  rw [Change.act_arm] at hx
  change arm _ true (j, swap false true b) (σ t) = _ at hx
  have ht : σ t = t := congrArg (height _ true) hx
  have hw : width true t ≠ 0 := by
    intro hw
    rcases (width_zero _ _).mp hw with rfl | ⟨-, rfl⟩ <;> simp at ht
  rw [ht] at hx
  have hb : swap false true b = b :=
    congrArg Prod.snd (slice_injective _ true hw hx)
  cases b <;> simp at hb

theorem middle_ne : width s middle ≠ 0 := by
  rw [ne_eq, width_zero]
  have h0 : middle ≠ 0 := by
    intro h
    have := congrArg Subtype.val h
    norm_num [middle] at this
  have h1 : middle ≠ 1 := by
    intro h
    have := congrArg Subtype.val h
    norm_num [middle] at this
  simp [h0, h1]

variable [Nonempty J]

open Classical in
/-- Interchange the distinguished arm with the given one. -/
def send (j : J) (e : I ≃ₜ I) (h0 : e 0 = 0) (h1 : e 1 = 1) :=
  (transform J s (swap (Classical.arbitrary J) j) e h0 h1).act

theorem send_axis (j : J) (e : I ≃ₜ I) (h0 : e 0 = 0) (h1 : e 1 = 1) (t : I) :
    send J s j e h0 h1 (axis J s t) = arm J s j (e t) := by
  simp [send, axis, Change.act_arm, transform]

theorem few : FinitelyManyOrbitsSpace (Space J s) := by
  rw [finitelyManyOrbitsSpace_iff_exists_finite_set]
  refine ⟨{axis J s 0, axis J s 1, axis J s middle}, by simp, fun x ↦ ?_⟩
  obtain ⟨j, t, rfl⟩ := exists_arm J s x
  by_cases h0 : t = 0
  · subst t
    exact ⟨_, Or.inl rfl, _, send_axis J s j (Homeomorph.refl _) rfl rfl 0⟩
  by_cases h1 : t = 1
  · subst t
    exact ⟨_, Or.inr (Or.inl rfl), _, send_axis J s j (Homeomorph.refl _) rfl rfl 1⟩
  obtain ⟨c, hc, he⟩ := power_between h0 h1
  refine ⟨_, Or.inr (Or.inr rfl), send J s j _ (power_zero c hc) (power_one c hc), ?_⟩
  rw [send_axis, he]

theorem uncountable : ¬CountableHomeomorphismGroup (Space J s) := by
  intro h
  have := h.out
  let f := fun e : Space J s ≃ₜ Space J s ↦ height J s (e (axis J s middle))
  refine UnitInterval.not_countable_Ioo (zero_lt_one' I) ((countable_range f).mono ?_)
  intro t ht
  obtain ⟨c, hc, he⟩ := power_between ht.1.ne' ht.2.ne
  refine ⟨send J s (Classical.arbitrary J) _ (power_zero c hc) (power_one c hc), ?_⟩
  simp only [f, send_axis, height_arm, he]

end TopologyByExample.UniformSpikes
