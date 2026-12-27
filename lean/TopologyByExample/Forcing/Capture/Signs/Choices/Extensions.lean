/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Choices.PointwiseLists
public import TopologyByExample.Forcing.Model.FunctionValues
import TopologyByExample.Forcing.Capture.Frame.Start.Fixed

/-!
# Searching for an extension in a dense set

Use a countable set of finite approximations ordered by inclusion.
If a Borel test prescribes a dense set for each parameter, asking
for the first extension in the dense set gives a Borel function of
the parameter.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.CaptureSmall

universe u

open TransitiveModel PartitionForcing Capture.Trace

variable {V : Set ZFSet.{u}} [TransitiveModel V] {S B : ZFSet.{u}}

namespace Origin

open CaptureVertices CaptureFrame

variable {A P q p e i j k t : ZFSet.{u}}

variable {G : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}

variable {x : ZFSet.{u}}

/-- A dense requirement at each parameter. -/
def Dense (S P A : ZFSet.{u}) :=
  ∀ t ∈ S, ∀ p ∈ P, ∃ q ∈ P, p ⊆ q ∧ row A t q

/-- An enumeration of the domain of approximations by a test. -/
structure Numbering (B P e : ZFSet.{u}) : Prop where
  known : P ∈ B
  test : e ∈ B
  onto : IsSurjection ZFSet.omega P e

theorem numbering (a : Algebra S B) (hs : Stored V S B)
    (hp : P ∈ B) (hc : IsCountableIn V P) (h0 : p ∈ P) :
    ∃ e, Numbering B P e := by
  obtain ⟨e, he, h⟩ := hasSurjectionIn_of_hasInjectionIn
    (trans hs.tests hp) omega_mem h0 hc
  refine ⟨e, hp, hs.countable a he
    (CaptureStart.graph_countable omega_mem isCountableIn_omega he h.1) ?_, h⟩
  intro x hx
  obtain ⟨i, hi, p, hp', rfl⟩ := ZFSet.mem_prod.mp (h.1.1 hx)
  exact a.pair (a.nat hi) (a.sub hp hp')

/-- Each answer is an extension satisfying the given test. -/
def Answers (S A e : ZFSet.{u}) (G : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop) :=
  ∀ t ∈ S, ∀ i ∈ ZFSet.omega, ∀ j ∈ ZFSet.omega, G t i j →
    apply e i ⊆ apply e j ∧ row A t (apply e j)

theorem first_answer (a : Algebra S B) (hω : ZFSet.omega ∈ B)
    (he : Numbering B P e) (ha : A ∈ B) (h : Dense S P A) :
    ∃ G, Request S B ZFSet.omega G ∧ Answers S A e G := by
  classical
  have hp := he.known
  have hf := he.onto.1
  let R t i j := ∃ p ∈ P, ∃ q ∈ P,
    row e i p ∧ row e j q ∧ (∀ x ∈ p, x ∈ q) ∧ row A t q
  have hr : Ternary S B R := by
    unfold R
    trace_def a [binary_row a he.test, binary_row a ha]
  let G t i j := j ∈ ZFSet.omega ∧ R t i j ∧ ∀ k ∈ j, ¬ R t i k
  refine ⟨G, ⟨by unfold G; trace_def a [hr], fun _ _ _ _ _ _ hg ↦ hg.1, ?_⟩, ?_⟩
  · intro t ht i hi
    have hq : ∃ n : ℕ, R t i (zfNat n) := by
      have h' := apply_mem_codomain hf hi
      obtain ⟨q, hq, hs, ha⟩ := h _ ht _ h'
      obtain ⟨j, hj, he⟩ := he.onto.2 _ hq
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hj
      exact ⟨n, _, h', _, hq, pair_apply_mem_of_isFunc hf hi, he, hs, ha⟩
    have hi' := zfNat_mem_omega.{u} (Nat.find hq)
    have hn k (hk : k ∈ zfNat (Nat.find hq)) : ¬ R t i k := by
      obtain ⟨m, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ hi' hk)
      exact Nat.find_min hq (zfNat_mem_iff.mp hk)
    refine ⟨_, ⟨a.nat hi', hi', Nat.find_spec hq, hn⟩, ?_⟩
    rintro j ⟨_, hj, hr, hu⟩
    rcases (isOrdinal_omega.mem hj).mem_trichotomous (isOrdinal_omega.mem hi') with h | h | h
    · exact (hn _ h hr).elim
    · exact h
    exact (hu _ h (Nat.find_spec hq)).elim
  rintro t _ i _ j _ ⟨_, ⟨p, _, q, _, hi, hj, hh⟩, _⟩
  rw [apply_eq_of_mem (isFunction_of_isFunc hf) hi,
    apply_eq_of_mem (isFunction_of_isFunc hf) hj]
  exact hh

end Origin

end TopologyByExample.Forcing.CaptureSmall
