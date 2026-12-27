/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.JonesAdditiveDecisions
public import Mathlib.SetTheory.Cardinal.Aleph

/-!
# Meeting all tests on an additive graph under CH

Each proper initial segment of the list is countable under CH.
At the final union any solution meets the closed sets and has all
the required ambient matches.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.JonesAdditive

open JonesGraph Cardinal CDHBernstein BernsteinRecursion

namespace System

private def request (C : Closed Plane) (T : Test Plane × Test Plane) (A : System) : Prop :=
  Meets C.val A ∧ Decided T.1.val T.2.val A

private theorem mono (C : Closed Plane) (T : Test Plane × Test Plane) :
    Monotone (request C T) :=
  fun _ _ h hr ↦ ⟨meets_mono _ h hr.1, decided_mono _ _ h hr.2⟩

private theorem step {A : System} (ha : #A.val ≤ ℵ₀) (C : Closed Plane)
    (T : Test Plane × Test Plane) :
    ∃ B : System, A ≤ B ∧ #B.val ≤ ℵ₀ ∧ request C T B := by
  obtain ⟨B, hb, hc, hm⟩ := meet (A := A) (le_aleph0_iff_set_countable.mp ha) C.val
  obtain ⟨U, hu, hv, hd⟩ := decide_dense (A := B) hc T.1 T.2
  exact ⟨U, hb.trans hu, le_aleph0_iff_set_countable.mpr hv, meets_mono _ hu hm, hd⟩

theorem construct (ch : continuum.{0} = ℵ₁) :
    ∃ f : ℝ → ℝ, (∀ x y, f (x + y) = f x + f y) ∧ Hits (graph f) ∧ Matched (graph f) := by
  obtain ⟨C, hc⟩ := list_closed (V := Plane)
  obtain ⟨T, ht⟩ := list_tests (V := Plane)
  have hs (i : Index) (A : System) (κ : Cardinal.{0}) (hk : ℵ₀ ≤ κ) (hl : κ < 𝔠)
      (ha : #A.val ≤ κ) :
      ∃ B : System, A ≤ B ∧ #B.val ≤ κ ∧ request (C i) (T i) B := by
    have he := hk.antisymm (lt_aleph_one_iff.mp (hl.trans_eq ch))
    subst κ
    exact step ha _ _
  have hz : #start.val ≤ ℵ₀ := le_aleph0_iff_set_countable.mpr (countable_singleton _)
  obtain ⟨A, ha⟩ := realize upper start hz (fun i ↦ request (C i) (T i)) (fun _ ↦ mono _ _) hs
  obtain ⟨f, hf⟩ := A.property.1
  refine ⟨f, hf.additive A.property.2, ?_, matched (A := A) hf ?_⟩
  · intro F hF
    obtain ⟨i, hi⟩ := hc ⟨F, hF⟩
    rw [← show (C i).val = F from congrArg Subtype.val hi]
    exact (ha i).1 f hf
  intro D E
  obtain ⟨i, hi⟩ := ht (D, E)
  have hd := (ha i).2
  rw [hi] at hd
  exact hd

end System

end TopologyByExample.JonesAdditive
