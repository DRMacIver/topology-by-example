/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.TreeNormality.Unpredictable
public import TopologyByExample.Theorems.SparseTwin009

/-!
# Reading countable operations on finite words

A function on a set of countable ordinals can be read on finite words
if one map on words eventually gives the function value on the words
of each ordinal. When the bounding number exceeds `ℵ₁`, the predicates
read in this way are closed under countable Boolean operations.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CoherentNormality.Prefix

open Set Filter Cardinal CardinalCharacteristics

local notation "Ω" => OrdinalCombinatorics.OmegaOne

variable {I α β γ : Type} {E : Set Ω} {w : Ω → ℕ → I}

/-- Eventual determination of a value by the words of an ordinal. -/
def Reads (w : Ω → ℕ → I) (E : Set Ω) (f : Ω → α) : Prop :=
  ∃ u : I → α, ∀ e ∈ E, ∀ᶠ n in atTop, u (w e n) = f e

namespace Reads

theorem comp {f : Ω → α} (hf : Reads w E f) (p : α → β) :
    Reads w E fun e ↦ p (f e) := by
  obtain ⟨u, hu⟩ := hf
  exact ⟨fun x ↦ p (u x), fun e he ↦ (hu e he).mono fun _ h ↦ congrArg p h⟩

theorem comp₂ {f : Ω → α} {g : Ω → β} (hf : Reads w E f) (hg : Reads w E g)
    (p : α → β → γ) : Reads w E fun e ↦ p (f e) (g e) := by
  obtain ⟨u, hu⟩ := hf
  obtain ⟨v, hv⟩ := hg
  exact ⟨fun x ↦ p (u x) (v x), fun e he ↦ ((hu e he).and (hv e he)).mono
    fun _ h ↦ congrArg₂ p h.1 h.2⟩

theorem congr {P Q : Ω → Prop} (hp : Reads w E P) (h : ∀ e ∈ E, P e ↔ Q e) :
    Reads w E Q := by
  obtain ⟨u, hu⟩ := hp
  exact ⟨u, fun e he ↦ (hu e he).mono fun _ h' ↦ h'.trans (propext (h e he))⟩

private theorem eventual_bound (hb : ℵ₁ < boundingNumber) (f : Ω → ℕ → ℕ) :
    ∃ g : ℕ → ℕ, ∀ e, ∀ᶠ i in atTop, f e i ≤ g i := by
  have hm : #Ω = ℵ₁ := by
    change #(Ordinal.omega (((0 : ℕ) : Ordinal.{0}) + 1)).ToType = _
    rw [mk_toType, Ordinal.card_omega, Nat.cast_zero, zero_add]
  obtain ⟨g, hg⟩ := isEventuallyBounded_of_cardinal_lt
    (F := range f) (mk_range_le.trans_lt (hm.trans_lt hb))
  exact ⟨g, fun e ↦ hg _ (mem_range_self e)⟩

/-- Test each available predicate once the length reaches its common bound.
At a fixed ordinal only finitely many tests can start too soon. -/
theorem all {P : Ω → ℕ → Prop} (h : ∀ i, Reads w E fun e ↦ P e i)
    (hb : ℵ₁ < boundingNumber) (len : I → ℕ) (hl : ∀ e n, len (w e n) = n) :
    Reads w E fun e ↦ ∀ i, P e i := by
  choose u hu using h
  have hc (e : Ω) (i : ℕ) : ∃ k, ∀ n ≥ k, e ∈ E → u i (w e n) = P e i := by
    by_cases he : e ∈ E
    · obtain ⟨k, hk⟩ := eventually_atTop.mp (hu i e he)
      exact ⟨k, fun n hn _ ↦ hk n hn⟩
    exact ⟨0, fun _ _ h ↦ (he h).elim⟩
  choose f hf using hc
  obtain ⟨g, hg⟩ := eventual_bound hb f
  refine ⟨fun x ↦ ∀ i, g i ≤ len x → u i x, fun e he ↦ ?_⟩
  by_cases hp : ∀ i, P e i
  · obtain ⟨k, hk⟩ := eventually_atTop.mp (hg e)
    refine (eventually_ge_atTop ((Finset.range k).sup (f e))).mono fun n hn ↦
      propext (iff_of_true (fun i hi ↦ ?_) hp)
    rw [hl] at hi
    have hni : f e i ≤ n := by
      rcases lt_or_ge i k with h | h
      · exact (Finset.le_sup (f := f e) (Finset.mem_range.mpr h)).trans hn
      exact (hk i h).trans hi
    exact (hf e i n hni he).symm ▸ hp i
  push Not at hp
  obtain ⟨i, hi⟩ := hp
  filter_upwards [eventually_ge_atTop (g i), hu i e he] with n hn hu'
  refine propext (iff_of_false (fun H ↦ hi ?_) fun H ↦ hi (H i))
  exact hu' ▸ H i (by rwa [hl])

theorem ex {P : Ω → ℕ → Prop} (h : ∀ i, Reads w E fun e ↦ P e i)
    (hb : ℵ₁ < boundingNumber) (len : I → ℕ) (hl : ∀ e n, len (w e n) = n) :
    Reads w E fun e ↦ ∃ i, P e i := by
  refine ((all (P := fun e i ↦ ¬P e i) (fun i ↦ (h i).comp Not) hb len hl).comp Not).congr ?_
  simp

end Reads

end TopologyByExample.CoherentNormality.Prefix
