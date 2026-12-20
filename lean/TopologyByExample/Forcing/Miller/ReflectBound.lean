/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.HTheta
public import TopologyByExample.Forcing.Internal.Selector
import TopologyByExample.Forcing.Examples.CardinalInjectionHelpers

/-!
# Uniform bounds for definable relations and closure ordinals

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.MillerReflect

open TransitiveModel

variable {N : Set ZFSet.{u}} [TransitiveModel N] {κ μ A : ZFSet.{u}}

/-- Countable subsets of the ordinal in the model admit strict bounds below it. -/
@[expose] def CountablyBounded (N : Set ZFSet.{u}) (κ : ZFSet.{u}) : Prop :=
  ∀ S ∈ N, S ⊆ κ → IsCountableIn N S → ∃ β ∈ κ, S ⊆ β

/-- Bound the witnesses of a definable relation with a small domain
uniformly below a regular cardinal. -/
theorem regular_bound (hk : κ ∈ N) (hr : IsRegularCardinalIn N κ) (hm : μ ∈ κ)
    (ha : A ∈ N) (hs : HasInjectionIn N A μ)
    {P : ZFSet.{u} → ZFSet.{u} → Prop} (hd : Definable2 N P)
    (h : ∀ x ∈ A, ∃ y ∈ κ, P x y) :
    ∃ β ∈ κ, ∀ x ∈ A, ∃ y ∈ β, P x y := by
  rcases ZFSet.eq_empty_or_nonempty A with rfl | ⟨x, hx⟩
  · exact ⟨_, hm, fun _ hi ↦ (ZFSet.notMem_empty _ hi).elim⟩
  have hmN := trans hk hm
  obtain ⟨e, he, heh, hes⟩ := hasSurjectionIn_of_hasInjectionIn ha hmN hx hs
  let Q (i y) := ∃ a ∈ A, ZFSet.pair i a ∈ e ∧ P a y
  have hq : Definable2 N Q :=
    DefinablePred.bex_const trans ha
      ((Delta0Pred.pair_mem_const trans nonempty he 1 0).toDefinable.and
      (hd.reindex (fun | 0 => 0 | _ => 2)))
  have hh (i) (hi : i ∈ μ) : ∃ y ∈ κ, Q i y := by
    have hi' := apply_mem_codomain heh hi
    obtain ⟨y, hy, hh⟩ := h _ hi'
    exact ⟨y, hy, _, hi', pair_apply_mem (isFunction_of_isFunc heh)
      ((dom_eq_of_isFunc heh).symm ▸ hi), hh⟩
  obtain ⟨f, hf, hff, hsel⟩ := exists_selector_of_definable hmN hk hq hh
  obtain ⟨β, hb, hbound⟩ := hr.2.2 μ hm f hf hff
  refine ⟨β, hb, fun a ha ↦ ?_⟩
  obtain ⟨i, hi, hei⟩ := hes a ha
  obtain ⟨a', -, hei', hp⟩ := hsel i hi
  exact ⟨_, hbound i hi, (isFunction_of_isFunc heh).2 i a' a hei' hei ▸ hp⟩

end TopologyByExample.Forcing.MillerReflect
