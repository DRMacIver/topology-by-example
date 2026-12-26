/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.SmallChange.Minimum
public import TopologyByExample.Forcing.Cichon.Renumber.Size

/-!
# Collapsing a single interval of cardinal values

The hypotheses are a size bound θ on the forcing, preservation of
sequences shorter than κ, and reduction of θ to size at most κ.
These suffice to calculate the new value of every relational minimum.
Values below κ and above θ stay fixed. Every value in between becomes
κ. No closure assumption on the forcing in the current model is needed.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.Reflection

universe u

open ZFSet

/-- Replace just the values in the interval from κ to θ by κ. -/
def intervalValue (κ θ K : ZFSet.{u}) : ZFSet.{u} := by
  classical
  exact if θ ∈ K then K else cutoff κ K

/-- Hypotheses for the interval calculation at every generic. -/
structure IntervalCollapse (M : CTM.{u}) (Q : ForcingPoset M.carrier) (κ θ : ZFSet.{u}) : Prop where
  /-- The upper endpoint bounds the size of the forcing. -/
  bound : SmallChange.Bound M Q θ
  /-- The lower endpoint is in the model. -/
  mem : κ ∈ M.carrier
  /-- The lower endpoint is a cardinal. -/
  cardinal : IsCardinalIn M.carrier κ
  /-- Sequences of countable length are among those preserved. -/
  uncountable : omega ∈ κ
  /-- No new short sequences of elements of any ground set. -/
  short : ∀ G, ∀ hg : IsGeneric Q G, ShortSequences M.carrier (M.extend Q hg).carrier κ
  /-- The upper endpoint injects into the lower endpoint. -/
  reduces : ∀ G, ∀ hg : IsGeneric Q G, HasInjectionIn (M.extend Q hg).carrier θ κ

variable {M : CTM.{u}} {Q : ForcingPoset M.carrier} {κ μ θ K : ZFSet.{u}}
variable {G : Set ZFSet.{u}} {r s : (ℕ → ℕ) → (ℕ → ℕ) → Prop}

theorem interval_of_above (h : θ ∈ K) : intervalValue κ θ K = K :=
  ite_eq_left h

theorem interval_of_not_above (h : θ ∉ K) : intervalValue κ θ K = cutoff κ K :=
  ite_eq_right h

theorem IntervalCollapse.reals (h : IntervalCollapse M Q κ θ) (hg : IsGeneric Q G) :
    SameReals M.carrier (M.extend Q hg).carrier :=
  (h.short _ hg).reals h.uncountable

theorem IntervalCollapse.minimum (h : IntervalCollapse M Q κ θ) (hg : IsGeneric Q G)
    (he : ∀ x y, r x y ↔ s x y) (hm : MinimumIn M.carrier r K) :
    MinimumIn (M.extend Q hg).carrier s (intervalValue κ θ K) := by
  by_cases ht : θ ∈ K
  · rw [interval_of_above ht]
    exact h.bound.minimum_above hg (h.reals hg) ht he hm
  rw [interval_of_not_above ht]
  have hs : K ⊆ θ := by
    rcases hm.2.1.1.mem_trichotomous h.bound.cardinal.1 with ha | ha | ha
    · exact h.bound.cardinal.1.isTransitive _ ha
    · rw [ha]
    · exact (ht ha).elim
  have ho := h.short _ hg
  exact ho.minimum h.uncountable h.cardinal he
    (hasInjectionIn_trans (ho.subset hm.1) (ho.subset h.bound.mem) (ho.subset h.mem)
      (ho.up (hasInjectionIn_of_subset hm.1 hs)) (h.reduces _ hg)) hm

/-- A bounded partial function collapse gives this effect at a successor
cutoff, with just one power hypothesis in its ground. -/
theorem collapse_interval (hm : μ ∈ M.carrier) (hu : IsCardinalIn M.carrier μ) (hw : omega ⊆ μ)
    (ht : θ ∈ M.carrier) (hc : IsCardinalIn M.carrier θ) (hl : μ ∈ θ)
    (hp : HasInjectionIn M.carrier (TransitiveModel.funsIn M.carrier μ θ) θ) :
    let Q := Collapse.poset (cardSuccIn_mem hm) (isRegularCardinalIn_cardSuccIn hm hu hw).1 ht
    ClosedBelow Q (cardSuccIn M.carrier μ) ∧ IntervalCollapse M Q (cardSuccIn M.carrier μ) θ := by
  obtain ⟨hr, hx⟩ := isRegularCardinalIn_cardSuccIn hm hu hw
  have hk := cardSuccIn_mem hm
  have hq := Collapse.closed hk hr ht
  have hs := Collapse.size_successor hm hu hw ht hc hl hp ht (hasInjectionIn_refl ht)
  exact ⟨hq, ⟨ht, hc, fun _ h => hc.1.isTransitive _ hl (hw h), hs⟩,
    hk, hr.1, hx, fun _ hg => hq.sequences hk hr.1.1 hg, fun _ hg => Collapse.injection hk hr ht hg⟩

end TopologyByExample.Forcing.Reflection
