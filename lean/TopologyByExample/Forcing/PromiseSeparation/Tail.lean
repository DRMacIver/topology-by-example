/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Combinatorics.Club
import TopologyByExample.Forcing.Definability.Choice

/-!
# Simultaneous bounds for countably many requirements

For an internally countable family of definable properties of countable ordinals, if each holds
on a tail then all hold on a common tail. This applies in particular to families of conditions in
the generic extensions at intermediate stages of an iteration.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.PromiseSeparation

open TransitiveModel

/-- The predicate holds above some bound in the ordinal `W`. -/
@[expose] def OnTail (W : ZFSet.{u}) (R : ZFSet.{u} → Prop) : Prop :=
  ∃ d ∈ W, ∀ e ∈ W, e ∉ d → R e

namespace OnTail

variable {V : Set ZFSet.{u}} [TransitiveModel V] {I W : ZFSet.{u}}
  {P Q : ZFSet.{u} → Prop} {R : ZFSet.{u} → ZFSet.{u} → Prop}

theorem mono (h : OnTail W P) (h' : ∀ e ∈ W, P e → Q e) : OnTail W Q := by
  obtain ⟨d, hd, hp⟩ := h
  exact ⟨d, hd, fun e he hne ↦ h' e he (hp e he hne)⟩

theorem and (hp : OnTail W P) (hq : OnTail W Q) (ho : W.IsOrdinal) :
    OnTail W fun e ↦ P e ∧ Q e := by
  obtain ⟨c, hc, hp⟩ := hp
  obtain ⟨d, hd, hq⟩ := hq
  rcases (ho.mem hc).mem_trichotomous (ho.mem hd) with h | h | h
  · exact ⟨d, hd, fun e he hn ↦ ⟨hp e he fun h' ↦ hn ((ho.mem hd).isTransitive c h h'),
      hq e he hn⟩⟩
  · subst d
    exact ⟨c, hc, fun e he hn ↦ ⟨hp e he hn, hq e he hn⟩⟩
  · exact ⟨c, hc, fun e he hn ↦ ⟨hp e he hn,
      hq e he fun h' ↦ hn ((ho.mem hc).isTransitive d h h')⟩⟩

theorem except_one (hW : W = aleph1In V) (h : ∀ e ∈ W, ∀ f ∈ W, P e → P f → e = f) :
    OnTail W fun e ↦ ¬ P e := by
  subst W
  by_cases hp : ∃ e ∈ aleph1In V, P e
  · obtain ⟨e, he, hp⟩ := hp
    exact ⟨_, succ_mem_aleph1 he, fun f hf hn hq ↦ hn (ZFSet.mem_insert_iff.mpr
      (.inl (h _ hf _ he hq hp)))⟩
  · exact ⟨_, zero_mem_aleph1, fun e he h' he' ↦ hp ⟨e, he, he'⟩⟩

/-- Take a common bound for an internally countable family. -/
theorem all (hW : W = aleph1In V) (hI : I ∈ V) (hc : IsCountableIn V I)
    (hR : Definable2 V R) (h : ∀ i ∈ I, OnTail W (R i)) :
    OnTail W fun e ↦ ∀ i ∈ I, R i e := by
  subst W
  have hω : aleph1In V ∈ V := aleph1In_mem
  obtain ⟨α, hα, hb⟩ := exists_countable_bound hI hc
    (R := fun i d ↦ ∀ e ∈ aleph1In V, e ∉ d → R i e) (by zfdef [hR]) h
  refine ⟨α, hα, fun e he hn i hi ↦ ?_⟩
  obtain ⟨d, hd, h⟩ := hb i hi
  exact h e he fun h' ↦ hn ((isOrdinal_aleph1In.mem hα).isTransitive d hd h')

/-- Select one bound for each parameter. -/
theorem bounds (hW : W ∈ V) (hI : I ∈ V) (hR : Definable2 V R)
    (h : ∀ i ∈ I, OnTail W (R i)) :
    ∃ f ∈ V, ZFSet.IsFunc I W f ∧ ∀ i ∈ I, ∀ e ∈ W, e ∉ apply f i → R i e :=
  exists_selector_of_definable hI hW (P := fun i d ↦ ∀ e ∈ W, e ∉ d → R i e)
    (by zfdef [hR]) h

end OnTail

end TopologyByExample.Forcing.PromiseSeparation
