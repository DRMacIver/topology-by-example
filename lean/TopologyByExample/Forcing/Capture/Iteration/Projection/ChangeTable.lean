/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Projection.Maps

/-!
# The table of changes along one assignment

For a sequence of product orders keep the second coordinate of each
possible change. In a larger model one can test whether this coordinate
is contained in a given assignment. The table of possible changes is
formed in the ground model, so the definition of the recurrence itself
does not need to be absolute.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureProjection

open TransitiveModel CaptureEvents CaptureRecurrence

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {L : Orders V} {R : Step V} {T H Y s : ZFSet.{u}}

/-- A possible change with the given index, stage and parameter at an assignment. -/
def MovesAt (L : Orders V) (T : ZFSet.{u}) (R : Step V) (H Y s n α t : ZFSet.{u}) : Prop :=
  n ∈ ZFSet.omega ∧ α ∈ aleph1In V ∧ t ∈ T ∧ ∃ w ∈ Y, w ⊆ s ∧
    ∃ p ∈ V, At (increment L T R H α n) (ZFSet.pair p w) t

/-- The possible changes at an assignment are first order in any model containing
the ground sets and that assignment. -/
theorem def_movesAt (h : Approx L T R H) (hy : Y ∈ V) (hv : V ⊆ W) (hs : s ∈ W) :
    Definable3 W (MovesAt L T R H Y s) := by
  have ht := h.params
  have ho := aleph1In_mem (M := V)
  let A a b := ∃ n ∈ ZFSet.omega, ∃ α ∈ aleph1In V, a = ZFSet.pair n α ∧
    ∃ t ∈ T, ∃ w ∈ Y, b = ZFSet.pair t w ∧ ∃ p ∈ V, At (increment L T R H α n) (ZFSet.pair p w) t
  have hd : Definable2 V A := by
    unfold A
    zfdef [h.def_increment, h.increment_mem, def_at]
  let F := ZFSet.pairSep A (ZFSet.prod ZFSet.omega (aleph1In V)) (ZFSet.prod T Y)
  have hf : F ∈ W := hv (pairSep_mem hd (prod_mem omega_mem ho) (prod_mem ht hy))
  have hy' := hv hy
  have hr : Definable3 W fun n α t ↦ ∃ w ∈ Y, w ⊆ s ∧
      ZFSet.pair (ZFSet.pair n α) (ZFSet.pair t w) ∈ F := by zfdef
  refine hr.of_iff fun ρ _ ↦ ⟨?_, ?_⟩
  · rintro ⟨w, hw, hws, he⟩
    obtain ⟨-, -, n, hn, α, hα, ha, t, ht, u, -, hb, hh⟩ := Filling.pair_mem_pairSep.mp he
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp ha
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hb
    exact ⟨hn, hα, ht, _, hw, hws, hh⟩
  rintro ⟨hn, hα, ht, w, hw, hws, hh⟩
  exact ⟨w, hw, hws, Filling.pair_mem_pairSep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hn, hα⟩,
    ZFSet.pair_mem_prod.mpr ⟨ht, hw⟩, _, hn, _, hα, rfl, _, ht, _, hw, rfl, hh⟩⟩

end TopologyByExample.Forcing.CaptureProjection
