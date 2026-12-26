/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OrbitRepetitionFan
public import Mathlib.Topology.Connected.LocallyConnected

/-!
# The common apex of connected open sets

In the cone on an infinite Cantor cube, every connected open set contains
the apex. Hence homeomorphisms fix the apex and the fan fails local
connectedness away from it.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OrbitRepetition

open scoped unitInterval
open CantorFan

variable {J : Type}

private theorem two_directions [Infinite J] {U : Set (J → Bool)} (hu : IsOpen U)
    {b : J → Bool} (hb : b ∈ U) : ∃ c ∈ U, ∃ i, b i ≠ c i := by
  classical
  obtain ⟨F, V, hf, hs⟩ := isOpen_pi_iff.mp hu b hb
  obtain ⟨i, hi⟩ := Infinite.exists_notMem_finset F
  refine ⟨Function.update b i (!b i), hs (fun j hj ↦ ?_), i, ?_⟩
  · rw [Function.update_of_ne (show j ≠ i from fun e ↦ hi (e ▸ hj))]
    exact (hf j hj).2
  simp

/-- Every nonempty connected open set of the fan contains the apex. -/
theorem tip_mem [Infinite J] {U : Set (Fan J)} (hu : IsOpen U) (hc : IsConnected U) :
    tip J ∈ U := by
  by_contra hn
  obtain ⟨x, hx⟩ := hc.nonempty
  obtain ⟨⟨b, t⟩, rfl⟩ := surjective J false x
  have ht : t ≠ 0 := fun h ↦
    hn (((eq_tip_iff (CantorFan.join J false (b, t))).mpr h) ▸ hx)
  have he := embeds_slice J false ((width_zero false t).not.mpr (by simp [ht]))
  obtain ⟨c, hcu, i, hi⟩ := two_directions (hu.preimage he.continuous) hx
  let A := {z : Fan J | z.val.2 i ≠ (height J false z).val}
  let B := {z : Fan J | z.val.2 i ≠ 0}
  have hb : Continuous (fun z : Fan J ↦ z.val.2 i) :=
    (continuous_apply i).comp continuous_subtypeVal.snd
  have ha : IsOpen A := isOpen_ne_fun hb (continuous_subtypeVal.comp (continuous_height J false))
  have ho : IsOpen B := isOpen_ne_fun hb continuous_const
  have hd : Disjoint A B := by
    apply disjoint_left.mpr
    intro z
    obtain ⟨⟨u, r⟩, rfl⟩ := surjective J false z
    intro h₁ h₂
    cases h : u i <;>
      simp [A, B, CantorFan.join, CantorFan.code, height, width, h] at h₁ h₂
  have hs : U ⊆ A ∪ B := by
    intro z hz
    by_cases h : z.val.2 i = 0
    · left
      intro h'
      exact hn (((eq_tip_iff z).mpr (Subtype.ext (h'.symm.trans h))) ▸ hz)
    exact Or.inr h
  rcases hc.isPreconnected.subset_or_subset ha ho hd hs with hh | hh
  · have h₁ : (if b i then t.val else 0) ≠ t.val := hh hx
    have h₂ : (if c i then t.val else 0) ≠ t.val := hh hcu
    cases hb : b i <;> cases hc : c i <;> simp [hb, hc] at hi h₁ h₂
  have h₁ : (if b i then t.val else 0) ≠ 0 := hh hx
  have h₂ : (if c i then t.val else 0) ≠ 0 := hh hcu
  cases hb : b i <;> cases hc : c i <;> simp [hb, hc] at hi h₁ h₂

/-- Away from the apex, no connected open neighbourhood can avoid it. -/
theorem fan_not_locallyConnected (J : Type) [Infinite J] : ¬LocallyConnectedSpace (Fan J) := by
  intro h
  have hn : axis J false 1 ≠ tip J := fun e ↦ one_ne_zero ((eq_tip_iff _).mp e)
  obtain ⟨U, ⟨hu, _, hc⟩, hs⟩ := (LocallyConnectedSpace.open_connected_basis
    (axis J false 1)).mem_iff.mp (isOpen_compl_singleton.mem_nhds hn)
  exact hs (tip_mem hu hc) rfl

/-- The apex is fixed by every homeomorphism. -/
theorem fixes_tip [Infinite J] (e : Fan J ≃ₜ Fan J) : e (tip J) = tip J := by
  by_contra hn
  have ht : 0 < height J false (e (tip J)) :=
    lt_of_le_of_ne (unitInterval.nonneg _) (Ne.symm (mt (eq_tip_iff _).mpr hn))
  have ho := isOpen_lt (continuous_height J false)
    (continuous_const (y := height J false (e (tip J))))
  obtain ⟨x, hx, he⟩ := tip_mem (e.symm.isOpenMap _ ho)
    ((sublevel_connected ht).image _ e.symm.continuous.continuousOn)
  obtain rfl : x = e (tip J) := e.symm_apply_eq.mp he
  exact lt_irrefl _ hx

end TopologyByExample.OrbitRepetition
