/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ConnectedCuts.Norm
public import TopologyByExample.Theorems.ConnectedCuts.BorelClass

/-!
# Extending a punctured binary function

There are only two possible values at zero. Thus the image of an
Fσδ linear space under restriction is the union of two continuous
preimages and is still Fσδ.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.ConnectedCuts.Boolean

open Conj5PolishCutSubgroup

open Classical in
/-- Extend a binary function by the specified value at the missing vector. -/
def fill (b : Scalar) (f : Bits) (v : V) : Scalar :=
  if h : v = 0 then b else f ⟨v, h⟩

theorem fill_zero (b : Scalar) (f : Bits) : fill b f 0 = b := by simp [fill]

theorem fill_of_ne (b : Scalar) (f : Bits) {x : V} (hx : x ≠ 0) :
    fill b f x = f ⟨x, hx⟩ := by simp [fill, hx]

theorem fill_restriction (f : Full) : fill (f 0) (restriction f) = f := by
  funext x
  by_cases hx : x = 0
  · rw [hx, fill_zero]
  · rw [fill_of_ne _ _ hx]
    rfl

theorem restriction_fill (b : Scalar) (f : Bits) : restriction (fill b f) = f := by
  funext x
  exact fill_of_ne b f x.property

theorem continuous_fill (b : Scalar) : Continuous (fill b) := by
  apply continuous_pi
  intro x
  by_cases hx : x = 0
  · simp only [hx, fill_zero]
    exact continuous_const
  · simp only [fill_of_ne b _ hx]
    exact continuous_apply _

theorem fill_linear : ∀ f g, fill 0 (f + g) = fill 0 f + fill 0 g := by
  intro f g
  funext x
  by_cases hx : x = 0
  · simp [hx, fill_zero]
  · simp [fill_of_ne _ _ hx]

theorem restriction_image (E : Submodule Scalar Full) :
    (E.map restriction : Set Bits) = fill 0 ⁻¹' (E : Set Full) ∪ fill 1 ⁻¹' (E : Set Full) := by
  ext f
  constructor
  · rintro ⟨g, hg, rfl⟩
    have hh : fill (g 0) (restriction g) ∈ E := by rwa [fill_restriction]
    rcases bit_cases (g 0) with he | he
    · rw [he] at hh
      exact .inl hh
    · rw [he] at hh
      exact .inr hh
  · rintro (h | h)
    · exact ⟨fill 0 f, h, restriction_fill _ _⟩
    · exact ⟨fill 1 f, h, restriction_fill _ _⟩

theorem restriction_FSigmaDelta {E : Submodule Scalar Full}
    (h : IsFSigmaDeltaSet (E : Set Full)) : IsFSigmaDeltaSet (E.map restriction : Set Bits) := by
  rw [restriction_image]
  exact (h.preimage (continuous_fill 0)).union (h.preimage (continuous_fill 1))

end TopologyByExample.ConnectedCuts.Boolean
