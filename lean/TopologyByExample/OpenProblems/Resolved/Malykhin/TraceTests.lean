/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.Malykhin.TraceWitnesses

/-!
# Reflecting tests of indices

The sequence of small sets and the family of infinite tests are both
subsets of the square of the natural numbers.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

universe u

namespace TopologyByExample.Forcing.Malykhin

open TransitiveModel OCAZFC MillerReflect PartitionForcing Book IndependentSplitting
  TrivialAutomorphisms

open Hechler

variable {I : ZFSet.{u}}

/-- On closed stages tests for old lists can be chosen in the same stage. -/
public theorem onClosed_tests {M : CTM.{u}} {B : Book M} {G : Set ZFSet.{u}}
    (hG : IsGeneric (B.poset B.index_top) G) (hGCH : GCHIn M.carrier)
    (hI : I ∈ St hG B.index_top) (ht : TestedIn (St hG B.index_top) I) :
    OnClosed hG fun V ↦ TestedIn V I := by
  have hw := omega_mem (M := M.carrier)
  have hw2 := prod_mem hw hw
  have hc := isCountableIn_prod hw hw isCountableIn_omega isCountableIn_omega
  let R (F E : ZFSet.{u}) :=
    (∀ j ∈ ZFSet.omega, ¬ Positive I fun k ↦ ZFSet.pair j k ∈ F) →
    (Positive I fun k ↦ ∃ j ∈ ZFSet.omega, ZFSet.pair j k ∈ F) → Tests I F E
  have hd : Definable2 (St hG B.index_top) R := by
    unfold R Tests Often Positive
    zfdef
  obtain ⟨P, hp, he⟩ := FilterLaver.exists_closureTest hG hGCH hw2 hc hw2 hc hd
    fun F hf hs ↦ by
      by_cases h : (∀ j ∈ ZFSet.omega, ¬ Positive I fun k ↦ ZFSet.pair j k ∈ F) ∧
          Positive I fun k ↦ ∃ j ∈ ZFSet.omega, ZFSet.pair j k ∈ F
      · obtain ⟨E, hm, he, ht⟩ := ht F hf hs h.1 h.2
        exact ⟨E, hm, he, fun _ _ ↦ ht⟩
      exact ⟨∅, empty_mem _, ZFSet.empty_subset _, fun hn hp ↦ (h ⟨hn, hp⟩).elim⟩
  refine ⟨P, hp, fun α hα hb hcl F hf hs hn hp ↦ ?_⟩
  obtain ⟨E, hm, he, ht⟩ := he α hα hb hcl F hf hs
  exact ⟨E, hm, he, ht hn hp⟩

end TopologyByExample.Forcing.Malykhin
