/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.HechlerSouslin.Colour

/-!
# Countable traces for colouring posets

Let `D` be a relation on `X`. The conditions of the colouring poset of `D` are finite partial
functions from `X` to `ω` without `D`-related elements of one colour. For relations on `ω₁` the
bounded property `CountableRows` implies that the colouring poset has countable traces. It does not
change if the model is enlarged without changing `ω₁`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.KeptPair

open TransitiveModel CoherentTree HechlerSouslin

variable {K : Set ZFSet.{u}} [TransitiveModel K] {X D : ZFSet.{u}}

/-- For each `δ` in `W` the elements below some `δ'` in `W` represent all the ways of being related
to the members of `δ`. -/
@[expose] def CountableRows (W D : ZFSet.{u}) : Prop :=
  ∀ δ ∈ W, ∃ δ' ∈ W, ∀ x ∈ W, ∃ y ∈ δ', ∀ c ∈ δ, Joined D x c ↔ Joined D y c

/-- A relation on `ω₁` with countable rows gives a colouring poset with countable traces. -/
theorem CountableRows.hasCountableTraces (h : CountableRows (aleph1In K) D)
    {hX : aleph1In K ∈ K} {hD : D ∈ K} :
    HasCountableTraces K (colourPoset K (aleph1In K) D hX hD) := by
  refine hasCountableTraces_of_types fun C hC hCX hCc ↦ ?_
  obtain ⟨δ, hδ, hCδ⟩ := exists_bound_of_isCountableIn_aleph1 hC hCX hCc
  obtain ⟨δ', hδ', hr⟩ := h δ hδ
  exact ⟨δ', trans hX hδ', isOrdinal_aleph1In.isTransitive _ hδ', isCountableIn_of_mem_aleph1In hδ',
    fun x hx ↦ let ⟨y, hy, h⟩ := hr x hx; ⟨y, hy, fun c hc ↦ h c (hCδ c hc)⟩⟩

end TopologyByExample.Forcing.KeptPair
