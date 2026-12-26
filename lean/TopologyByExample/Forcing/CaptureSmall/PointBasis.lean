/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureSmall.PointExam
public import TopologyByExample.Forcing.CaptureSmall.Basis
public import TopologyByExample.Forcing.CaptureFrame.Occurs
import TopologyByExample.Forcing.RandomExtension.Splitting
import Mathlib.Order.Filter.Cofinite

/-!
# The basis associated to an infinite set of naturals

An internal injection into the set has a countable graph. It supplies
a test listing distinct variables, independent of the parameter.
The two linear probes applied to this basis give a splitting row.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.CaptureSmall

open TransitiveModel Capture.Trace CaptureFrame CaptureTraces Germ Program Filter

variable {V : Set ZFSet.{u}} [TransitiveModel V] {X S B A v t e Z : ZFSet.{u}}

/-- The variables in an infinite set of natural numbers admit a
repetition-free listing by a single measurable array. -/
theorem pointBasis (h : Base V X S) (hs : Sections V X)
    (ha : A ∈ V) (hi : IsInfiniteSubOmega A) :
    ∃ v, Basis S (tests V X S) ZFSet.omega v ∧ ∀ t ∈ S, ∀ n, seq v t n ∈ A := by
  obtain ⟨f, hf, hi'⟩ := hasInjectionIn_omega_of_infinite ha hi
  have hω := omega_mem (M := V)
  have hfω : f ⊆ ZFSet.prod ZFSet.omega ZFSet.omega := by
    intro z hz
    obtain ⟨i, hiω, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hi'.1.1 hz)
    exact ZFSet.pair_mem_prod.mpr ⟨hiω, hi.1 hy⟩
  have a := h.algebra hs
  have ht : f ∈ tests V X S := by
    refine h.countable hf (fun z hz ↦ ?_) (isCountableIn_of_subset hf
      (prod_mem hω hω) hfω (isCountableIn_prod hω hω isCountableIn_omega isCountableIn_omega))
    obtain ⟨i, hi, j, hj, rfl⟩ := ZFSet.mem_prod.mp (hfω hz)
    exact a.pair (a.nat hi) (a.nat hj)
  have hl : Listing S (tests V X S) fun _ i j ↦ ZFSet.pair i j ∈ f := by
    refine ⟨by trace_def a, fun _ _ i h ↦ ?_⟩
    obtain ⟨j, hj, he⟩ := hi'.1.2 i h
    exact ⟨_, ⟨a.nat (ZFSet.pair_mem_prod.mp (hfω hj)).2, hj⟩, fun _ he' ↦ he _ he'.2⟩
  obtain ⟨v, hv, he⟩ := array_of_listing a h.naturals hl
  have hm (t) (ht : t ∈ S) (n : ℕ) : seq v t n ∈ A :=
    (ZFSet.pair_mem_prod.mp (hi'.1.1 (he _ ht _ (zfNat_mem_omega n)))).2
  refine ⟨_, ⟨hv, fun t ht i j hij ↦ ?_, fun t ht n ↦ hi.1 (hm t ht n)⟩, hm⟩
  apply PartitionForcing.zfNat_injective
  apply hi'.2 _ (zfNat_mem_omega i) _ (zfNat_mem_omega j) _ (hm t ht i)
    (he _ ht _ (zfNat_mem_omega i))
  rw [hij]
  exact he _ ht _ (zfNat_mem_omega _)

/-- Both answers recur on an infinite set whose listing passes the
two linear probes. -/
theorem Program.Grade.splits (h : Grade e t v Z) (he : exam e t = pointExam)
    (hb : Basis S B ZFSet.omega v) (ht : t ∈ S) (ha : ∀ n, seq v t n ∈ A)
    (b : Bool) (N : ℕ) : ∃ n ≥ N, zfNat n ∈ A ∧ (zfNat n ∈ Z ↔ b = true) := by
  choose f hf using fun n ↦ mem_omega_iff.mp (hb.pool ht n)
  have hi : Function.Injective f := fun i j hij ↦ hb.inj ht <| by rw [hf, hf, hij]
  obtain ⟨k, hk, hn⟩ := ((h.frequent he b).and_eventually
    (hi.nat_tendsto_atTop.eventually (eventually_ge_atTop N))).exists
  refine ⟨_, hn, ?_⟩
  rw [← hf]
  exact ⟨ha k, (signs_true _ _ _ _).symm.trans (by rw [hk])⟩

end TopologyByExample.Forcing.CaptureSmall
