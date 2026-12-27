/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MooreTraceExtension
public import Mathlib.Data.Finset.Max
public import Mathlib.Order.WellFounded

/-!
# Representing a well-ordered family with countable initial segments

Use well-founded recursion and add one coordinate at a time.
A finite test fits in the initial segment ending at its largest index.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.MooreTraces

open Set Function

variable {X I : Type} [Nonempty X] [LinearOrder I] {B : I → Set X}

theorem represents_initial {A : I → Set ℕ} {S : Set I}
    (h : ∀ i ∈ S, Represents B A (Iic i)) : Represents B A S := by
  have aux (T : Set I) (hs : T ⊆ S) (ht : T.Finite) : Represents B A T := by
    rcases T.eq_empty_or_nonempty with rfl | hn
    · exact Represents.empty
    have hn' := ht.toFinset_nonempty.mpr hn
    have hi := ht.mem_toFinset.mp (ht.toFinset.max'_mem hn')
    exact (h _ (hs hi)).mono fun j hj ↦ ht.toFinset.le_max' j (ht.mem_toFinset.mpr hj)
  exact ⟨fun T hs ht ↦ (aux T hs ht).models T Subset.rfl ht,
    fun T hs ht ↦ (aux T hs ht).repeats T Subset.rfl ht⟩

variable (B)

/-- Choose a compatible trace at i when one exists. -/
def nextTrace (i : I) (A : I → Set ℕ) : Set ℕ := by
  classical
  exact if h : ∃ a : Set ℕ, Represents B (update A i a) (insert i (Iio i)) then
    h.choose else ∅

/-- Complete a partial trace arbitrarily outside its domain. -/
def prior (i : I) (f : ∀ j : I, j < i → Set ℕ) (j : I) :=
  if h : j < i then f j h else ∅

variable [WellFoundedLT I]

/-- One trace per coordinate in the well order. -/
def assigned : I → Set ℕ :=
  wellFounded_lt.fix fun i f ↦ nextTrace B i (prior i f)

theorem assigned_represents (hc : ∀ i : I, (Iio i).Countable) :
    Represents B (assigned B) univ := by
  refine represents_initial fun i hi ↦ ?_
  clear hi
  have hw : WellFounded ((· < ·) : I → I → Prop) := wellFounded_lt
  induction i using hw.induction with
  | h i ih =>
    let A := prior i (fun j _ ↦ assigned B j)
    have he : EqOn (assigned B) A (Iio i) := by
      intro j hj
      simp only [A, prior, dite_eq_left (mem_Iio.mp hj)]
    have hp : Represents B A (Iio i) :=
      (represents_initial (fun j hj ↦ ih j (mem_Iio.mp hj))).congr he
    have hs := hp.add (hc i) i
    have hn : assigned B i = nextTrace B i A := by
      unfold assigned
      rw [WellFounded.fix_eq]
      rfl
    unfold nextTrace at hn
    rw [dite_eq_left hs] at hn
    rw [← insert_Iio]
    apply hs.choose_spec.congr
    intro j hj
    rcases hj with rfl | hj
    · rw [update_self]
      exact hn.symm
    rw [update_of_ne (ne_of_lt (mem_Iio.mp hj))]
    exact (he hj).symm

end TopologyByExample.MooreTraces
