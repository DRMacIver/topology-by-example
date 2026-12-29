/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.AvoidLimits.Measurable
import Mathlib.Tactic

/-!
# Measurable refinements of infinite sets

Use sequences of indices with a pointwise lower bound to make the
diagonal refinement measurable. Membership of the diagonal range in
a free ultrafilter implies membership of each of the old ranges.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Resolved.AvoidLimits

open Set Filter Topology
open Cardinal hiding univ

/-- An infinite set of indices varying measurably with the parameter. -/
structure Stream (X : Type) [MeasurableSpace X] where
  /-- The indices in the enumeration. -/
  idx : ℕ → X → ℕ
  meas : ∀ n, Measurable (idx n)
  large : ∀ n x, n ≤ idx n x

variable {X : Type} [MeasurableSpace X]

namespace Stream

/-- The set of indices at the parameter value. -/
def carrier (A : Stream X) (x : X) : Set ℕ := range fun n ↦ A.idx n x

theorem infinite (A : Stream X) (x : X) : (A.carrier x).Infinite := by
  intro h
  obtain ⟨n, hn⟩ := h.bddAbove
  exact (lt_irrefl n) ((Nat.lt_succ_self n).trans_le
    ((A.large _ x).trans (hn (mem_range_self _))))

open Classical in
/-- A measurable enumeration of an infinite set independent of the parameter. -/
def fixed (X : Type) [MeasurableSpace X] {A : Set ℕ} (hA : A.Infinite) : Stream X :=
  letI : Infinite A := hA.to_subtype
  ⟨fun n _ ↦ Nat.orderEmbeddingOfSet A n, fun _ ↦ measurable_const,
    fun n _ ↦ (Nat.orderEmbeddingOfSet A).strictMono.id_le n⟩

theorem fixed_subset {A : Set ℕ} (hA : A.Infinite) (x : X) :
    (fixed X hA).carrier x ⊆ A := by
  classical
  have : Infinite A := hA.to_subtype
  rintro _ ⟨n, rfl⟩
  simp [fixed]

theorem transfer {A : Stream X} {x : X} {p : Ultrafilter ℕ} (hp : (p : Filter ℕ) ≤ cofinite)
    (ha : A.carrier x ∈ p) {P : ℕ → Prop} (h : ∀ᶠ n in atTop, P (A.idx n x)) :
    ∀ᶠ k in (p : Filter ℕ), P k := by
  obtain ⟨N, hN⟩ := eventually_atTop.1 h
  have ht := ((finite_Iio N).image (fun n ↦ A.idx n x)).compl_mem_cofinite
  refine mem_of_superset (inter_mem (show A.carrier x ∈ (p : Filter ℕ) from ha) (hp ht)) ?_
  rintro _ ⟨⟨n, rfl⟩, hn⟩
  exact hN n (le_of_not_gt fun h ↦ hn (mem_image_of_mem _ h))

/-- A diagonal stream refining every one of a nested sequence modulo finite sets. -/
def diagonal (A : ℕ → Stream X) : Stream X :=
  ⟨fun n ↦ (A n).idx n, fun n ↦ (A n).meas n, fun n ↦ (A n).large n⟩

/-- Thin a stream so that a given sequence converges on it, with measurable limit. -/
theorem converge (A : Stream X) (v : ℕ → X → Circle) (hv : ∀ n, Measurable (v n)) :
    ∃ (B : Stream X) (u : X → Circle), Measurable u ∧ (∀ x, B.carrier x ⊆ A.carrier x) ∧
      ∀ x, Tendsto (fun n ↦ v (B.idx n x) x) atTop (𝓝 (u x)) := by
  obtain ⟨s, u, hs, hs', hu, h⟩ := subsequence (fun n x ↦ v (A.idx n x) x)
    (fun n ↦ index_measurable hv (A.meas n))
  let B : Stream X := ⟨fun n x ↦ A.idx (s n x) x,
    fun n ↦ index_measurable A.meas (hs n), fun n x ↦ (hs' n x).trans (A.large _ _)⟩
  refine ⟨B, u, hu, fun x ↦ ?_, h⟩
  rintro _ ⟨n, rfl⟩
  exact ⟨s n x, rfl⟩

end Stream

end TopologyByExample.OpenProblems.Resolved.AvoidLimits
