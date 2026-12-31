/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SurfacePole
public import Mathlib.Data.Set.Function

/-!
# Extending a circle parametrization off a set

It suffices to have a global circle-valued function continuous at
every point of the closed curve. On a compact arc one can replace
the function by any continuous injection with the same arc image,
provided the patched function is still continuous there.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.FixedPointIndex.Surface

variable {X : Type*} [TopologicalSpace X]

/-- A circle coordinate on a subset, continuous at its points in the ambient space. -/
structure Bearing (W : Set X) (Q : X → Circle) : Prop where
  /-- Continuity at the points of the set. -/
  cont : ∀ x ∈ W, ContinuousAt Q x
  /-- The restriction gives a bijection to the circle. -/
  bij : BijOn Q W univ

namespace Bearing

variable {W S : Set X} {Q R : X → Circle}

theorem replace (h : Bearing W Q) (hs : S ⊆ W) (he : EqOn R Q (W \ S))
    (hc : ∀ x ∈ W, ContinuousAt R x) (hi : InjOn R S) (him : R '' S = Q '' S) :
    Bearing W R := by
  have hd : Disjoint S (W \ S) := disjoint_sdiff_right
  have hm : S ∪ (W \ S) = W := union_sdiff_cancel hs
  refine ⟨hc, mapsTo_univ _ _, ?_, ?_⟩
  · rw [← hm, injOn_union hd]
    refine ⟨hi, ?_, ?_⟩
    · intro x hx y hy heq
      exact h.bij.injOn hx.1 hy.1 ((he hx).symm.trans (heq.trans (he hy)))
    intro x hx y hy heq
    obtain ⟨z, hz, hz'⟩ := him.subset (mem_image_of_mem R hx)
    exact hy.2 ((h.bij.injOn (hs hz) hy.1 (hz'.trans (heq.trans (he hy)))) ▸ hz)
  intro y hy
  obtain ⟨x, hx, rfl⟩ := h.bij.surjOn hy
  by_cases hx' : x ∈ S
  · exact image_mono hs (him.symm.subset (mem_image_of_mem Q hx'))
  exact ⟨x, hx, he ⟨hx, hx'⟩⟩

end Bearing

end TopologyByExample.FixedPointIndex.Surface
