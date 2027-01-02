/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Optimal.Realization
public import TopologyByExample.Theorems.AlphaTriple.Exact
import all TopologyByExample.Theorems.AlphaProfile

/-!
# Optimal realisation gives joint realisation of countable lists

The argument by columns and an extra triple specifying the profile
works as soon as all nested triples can be realised optimally.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set

namespace TopologyByExample.Alpha.Triple

open Timing

/-- Every nested triple has an optimal realisation on a countable
Hausdorff Fréchet–Urysohn space with a single nonisolated point. -/
def UniversalOptimal : Prop :=
  ∀ B H T : Set (Set ℕ), Nested B H T →
    ∃ (X : Type) (_ : TopologicalSpace X) (x : X), Ground x ∧ Optimal x B H T

theorem universal_of_bounds (h : Forcing.RowBounds.Hypothesis) : UniversalOptimal :=
  fun _ _ _ hn ↦ realize_of_bounds h hn

namespace UniversalOptimal

variable {B H T : ℕ → Set (Set ℕ)} {P : Kind → Prop}

/-- A countable family of arrays can be realised on a single space
with all the α-properties compatible with every member of the family. -/
theorem together (h : UniversalOptimal) (hc : ∀ i, Nested (B i) (H i) (T i)) :
    ∃ (X : Type) (_ : TopologicalSpace X) (x : X), Ground x ∧ Together x B H T ∧
      ∀ k, Selects k x ↔ ∀ i, Supports (B i) (H i) (T i) k := by
  obtain ⟨X, t, x, hg, ho⟩ := h _ _ _ (nested_columns hc)
  have ht := together_of_columns hc ho.displays
  exact ⟨X, t, x, hg, ht, fun k ↦ ⟨fun hk i ↦ (ht.displays i).supports hk,
    fun hs ↦ (ho.selects_iff k).mpr (supports_columns hc k hs)⟩⟩

/-- The exact final segment can also be prescribed. -/
theorem prescribe (h : UniversalOptimal) (hp : FinalSegment P) (hc : Compatible B H T P) :
    ∃ (X : Type) (_ : TopologicalSpace X) (x : X), Ground x ∧ Together x B H T ∧
      (∀ k, Selects k x ↔ P k) ∧ ∀ k, Space k X ↔ P k := by
  obtain ⟨b, a, t, hn, he⟩ := profile_triple hp
  let prepend (J : Set (Set ℕ)) (I : ℕ → Set (Set ℕ)) : ℕ → Set (Set ℕ)
    | 0 => J
    | n + 1 => I n
  have h' : Compatible (prepend b B) (prepend a H) (prepend t T) P := by
    intro i
    cases i with
    | zero => exact ⟨hn, fun k ↦ (he k).mpr⟩
    | succ i => exact hc i
  obtain ⟨X, v, x, hg, hs, hk⟩ := h.together fun i ↦ (h' i).1
  have hx (k) : Selects k x ↔ P k :=
    ⟨fun h ↦ (he k).mp ((hk k).mp h 0), fun h ↦ (hk k).mpr fun i ↦ (h' i).2 k h⟩
  exact ⟨X, v, x, hg, hs.tail, hx, fun k ↦ (space_iff_at hg.isolated k).trans (hx k)⟩

/-- The exact obstruction to simultaneous realisation. -/
theorem criterion (h : UniversalOptimal) :
    (∃ (X : Type) (_ : TopologicalSpace X) (x : X), Together x B H T ∧
      ∀ k, Selects k x ↔ P k) ↔ FinalSegment P ∧ Compatible B H T P := by
  constructor
  · rintro ⟨_, _, x, hs, hx⟩
    exact ⟨fun k l h hk ↦ (hx l).mp (((hx k).mpr hk).weaken h),
      fun i ↦ ⟨(hs.displays i).nested,
        fun k hk ↦ (hs.displays i).supports ((hx k).mpr hk)⟩⟩
  rintro ⟨hp, hc⟩
  obtain ⟨X, v, x, -, hs, hx, -⟩ := h.prescribe hp hc
  exact ⟨X, v, x, hs, hx⟩

theorem first_gap (h : UniversalOptimal) :
    ∃ (X : Type) (_ : TopologicalSpace X) (x : X), Ground x ∧
      Space .half X ∧ ¬ Space .one X := by
  let Q (k : Kind) := Kind.half.index ≤ k.index
  have hq : FinalSegment Q := fun _ _ hl hk ↦ le_trans hk hl
  obtain ⟨B, H, T, hN, hs⟩ := profile_triple hq
  obtain ⟨X, t, x, hg, ho⟩ := h B H T hN
  have he (k) := (space_iff_at hg.isolated k).trans ((ho.selects_iff k).trans (hs k))
  exact ⟨X, t, x, hg, (he .half).mpr le_rfl, mt (he .one).mp (by decide)⟩

end UniversalOptimal

end TopologyByExample.Alpha.Triple
