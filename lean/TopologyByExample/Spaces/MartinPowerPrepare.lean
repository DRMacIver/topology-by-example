/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MartinPowerPlan
public import TopologyByExample.Spaces.SplitPowerProducts

/-!
# Choosing the controls for the coordinates

On the countable separating projection use a single schedule.
On each remaining factor apply the hypothesis afresh to just
the countably many entries of the two families in that factor.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MartinPower

open SplitPower

variable {X J B D E A : Type} [TopologicalSpace X] {S : Tests X J}

theorem move_rich {H : Set X} (h : Rich H) : Moves H := by
  intro x hx U hu
  obtain ⟨V, hv, hm, hs, he⟩ := h.local_move x hx U hu
  filter_upwards [hv.isOpen.mem_nhds hm] with y hy hy'
  obtain ⟨e, heq, hout, hcore⟩ := he y hy' hy
  exact ⟨e, heq, hout.mono (compl_subset_compl.mpr hs), hcore⟩

theorem control_rich (h : S.Schedulable) (Z : Set X) (hz : Z.Countable) :
    ∃ c : Control S, Z ⊆ c.H ∧ Rich c.H := by
  obtain ⟨H, t, hs, hr, ht⟩ := h Z hz
  exact ⟨⟨t, H, move_rich hr, ht⟩, hs, hr⟩

theorem prepare [Countable A] [Countable D] [Countable E] (h : S.Schedulable)
    {d : D → Total (A → X) B X} {e : E → Total (A → X) B X}
    (hd : DenseRange d) (he : DenseRange e)
    (hi : Injective (fun a ↦ (d a).1)) (hj : Injective (fun b ↦ (e b).1)) :
    ∃ P : Plan (S.power A) S B D E, P.d = d ∧ P.e = e := by
  let Z := range (fun a ↦ (d a).1) ∪ range (fun b ↦ (e b).1)
  have hz : Z.Countable := (countable_range _).union (countable_range _)
  obtain ⟨c, hc⟩ := h.control hz
  let W (i : B) := range (fun a ↦ (d a).2 i) ∪ range (fun b ↦ (e b).2 i)
  have hw (i) : (W i).Countable := (countable_range _).union (countable_range _)
  choose u hu hr using fun i ↦ control_rich h (W i) (hw i)
  refine ⟨⟨c, u, d, e, hd, he, hi, hj, ?_, ?_, ?_, ?_, hr⟩, rfl, rfl⟩
  · exact fun a ↦ hc (.inl ⟨a, rfl⟩)
  · exact fun b ↦ hc (.inr ⟨b, rfl⟩)
  · exact fun i a ↦ hu i (.inl ⟨a, rfl⟩)
  exact fun i b ↦ hu i (.inr ⟨b, rfl⟩)

end TopologyByExample.MartinPower
