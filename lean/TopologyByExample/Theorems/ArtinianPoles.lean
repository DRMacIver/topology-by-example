/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.TwoPoleTransfers
import Mathlib.Tactic.TypeStar

/-!
# Fixed points on two-pole extensions

A continuous map taking any old point to a pole fixes that pole. Thus
every fixed-point-free map restricts to a fixed-point-free map on the
original space. Conversely one can interchange the poles.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set

namespace TopologyByExample.TwoPoleExtension

variable {X : Type*} [TopologicalSpace X]

/-- A two-pole extension has the fixed-point property exactly when the
original space does. -/
theorem fixedPointProperty_iff : FixedPointProperty (TwoPoleExtension X) ↔
    FixedPointProperty X := by
  constructor
  · refine fun h ↦ ⟨fun f hf ↦ ?_⟩
    let g : TwoPoleExtension X → TwoPoleExtension X
      | base x => base (f x)
      | pole b => pole (!b)
    have hg : Continuous g := by
      refine continuous_def.mpr fun U hU ↦ ⟨?_, fun b hb x ↦ hU.2 (!b) hb (f x)⟩
      exact hU.1.preimage hf
    obtain ⟨x, hx⟩ := h.out g hg
    cases x with
    | base x => exact ⟨x, base.inj hx⟩
    | pole b => cases b <;> simp [g] at hx
  refine fun h ↦ ⟨fun f hf ↦ ?_⟩
  by_cases hp : ∃ (x : X) (b : Bool), f (base x) = pole b
  · obtain ⟨x, b, hb⟩ := hp
    have hsp : base x ⤳ pole b := specializes_iff_forall_open.mpr fun U hU h ↦ hU.2 b h x
    refine ⟨pole b, ?_⟩
    have hc := specializes_iff_mem_closure.mp (hsp.map hf)
    rw [hb, (isClosed_singleton_pole b).closure_eq] at hc
    exact hc
  have hbase (x : X) : ∃ y, f (base x) = base y := by
    cases he : f (base x) with
    | base y => exact ⟨y, rfl⟩
    | pole b => exact (hp ⟨x, b, he⟩).elim
  choose g hg using hbase
  have hcont : Continuous g := by
    rw [openEmbedding.isEmbedding.continuous_iff,
      show base ∘ g = f ∘ base from funext fun x ↦ (hg x).symm]
    exact hf.comp openEmbedding.continuous
  obtain ⟨x, hx⟩ := h.out g hcont
  exact ⟨base x, (hg x).trans (congrArg base hx)⟩

end TopologyByExample.TwoPoleExtension
