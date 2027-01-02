/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaTriple.Meet
public import TopologyByExample.Theorems.AlphaTriple.Profiles
public import TopologyByExample.Theorems.AlphaTriple.Realization
import all TopologyByExample.Theorems.AlphaProfile

/-!
# Prescribing the exact profile and countably many triples

Prepend a column enforcing the desired profile. The other columns
are arbitrary compatible triples. The product then has exactly the
requested properties and its optimal realization exhibits all the
original triples on mutually disjoint arrays at a single point.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function TallIdeal
open scoped Cardinal

namespace TopologyByExample.Alpha.Triple

open Timing CardinalCharacteristics

variable {B H T : ℕ → Set (Set ℕ)} {P : Kind → Prop}

/-- All the prescribed triples satisfy the ideal laws and the
requirements imposed by the positive entries of the desired profile. -/
def Compatible (B H T : ℕ → Set (Set ℕ)) (P : Kind → Prop) : Prop :=
  ∀ i, Nested (B i) (H i) (T i) ∧ ∀ k, P k → Supports (B i) (H i) (T i) k

/-- Forget the first array. -/
theorem Together.tail {X : Type*} [TopologicalSpace X] {x : X} (h : Together x B H T) :
    Together x (B ∘ Nat.succ) (H ∘ Nat.succ) (T ∘ Nat.succ) := by
  obtain ⟨s, hd, hs⟩ := h
  refine ⟨s ∘ Nat.succ, ?_, fun i ↦ hs (i + 1)⟩
  rintro ⟨i, j⟩ ⟨k, l⟩ h
  apply hd (i := (i + 1, j)) (j := (k + 1, l))
  intro e
  have he : j = l := congrArg Prod.snd e
  exact h (Prod.ext (Nat.succ.inj (congrArg Prod.fst e)) he)

/-- Simultaneously realize any countable list of nested triples, with
every α-property supported by all of them. -/
theorem realize_together (h : pseudoIntersectionNumber = 𝔠)
    (hc : ∀ i, Nested (B i) (H i) (T i)) :
    ∃ (X : Type) (_ : TopologicalSpace X) (x : X), Ground x ∧ Together x B H T ∧
      ((∀ i, Tall (T i)) → Model x) ∧
      ∀ k, Selects k x ↔ ∀ i, Supports (B i) (H i) (T i) k := by
  have he : ∃ (X : Type) (_ : TopologicalSpace X) (x : X), Ground x ∧
      Optimal x (columns B) (columns H) (columns T) ∧ ((∀ i, Tall (T i)) → Model x) := by
    by_cases ht : ∀ i, Tall (T i)
    · obtain ⟨X, t, x, hm, ho⟩ :=
        tall_model h (nested_columns hc) (tall_columns (fun i ↦ (hc i).hit) ht)
      exact ⟨X, t, x, ground_of_model hm, ho, fun _ ↦ hm⟩
    obtain ⟨X, t, x, hg, ho⟩ := realize h (nested_columns hc)
    exact ⟨X, t, x, hg, ho, fun hn ↦ (ht hn).elim⟩
  obtain ⟨X, t, x, hg, ho, hm⟩ := he
  have ht := together_of_columns hc ho.displays
  exact ⟨X, t, x, hg, ht, hm, fun k ↦ ⟨fun hk i ↦ (ht.displays i).supports hk,
    fun hs ↦ (ho.selects_iff k).mpr (supports_columns hc k hs)⟩⟩

/-- Prescribe the exact local and global profile as well as a countable
list of triples on mutually disjoint arrays. When α₄ is required we can
also arrange a strongly Fréchet–Urysohn countable power. -/
theorem realize_exact (h : pseudoIntersectionNumber = 𝔠)
    (hp : FinalSegment P) (hc : Compatible B H T P) :
    ∃ (X : Type) (_ : TopologicalSpace X) (x : X), Ground x ∧ Together x B H T ∧
      (P .four → Model x) ∧ (∀ k, Selects k x ↔ P k) ∧ ∀ k, Space k X ↔ P k := by
  obtain ⟨b, a, t, hn, he⟩ := profile_triple hp
  let prepend (J : Set (Set ℕ)) (I : ℕ → Set (Set ℕ)) : ℕ → Set (Set ℕ)
    | 0 => J
    | n + 1 => I n
  have h' : Compatible (prepend b B) (prepend a H) (prepend t T) P := by
    intro i
    cases i with
    | zero => exact ⟨hn, fun k ↦ (he k).mpr⟩
    | succ i => exact hc i
  obtain ⟨X, v, x, hg, hs, hm, hk⟩ := realize_together h fun i ↦ (h' i).1
  have hx (k) : Selects k x ↔ P k :=
    ⟨fun h ↦ (he k).mp ((hk k).mp h 0), fun h ↦ (hk k).mpr fun i ↦ (h' i).2 k h⟩
  exact ⟨X, v, x, hg, hs.tail, fun h ↦ hm fun i ↦ (h' i).2 .four h, hx,
    fun k ↦ (space_iff_at hg.isolated k).trans (hx k)⟩

/-- A countable list at one point with prescribed exact local profile
is possible precisely when the profile is a final segment and each
triple is individually compatible. -/
theorem together_iff (h : pseudoIntersectionNumber = 𝔠)
    (B H T : ℕ → Set (Set ℕ)) (P : Kind → Prop) :
    (∃ (X : Type) (_ : TopologicalSpace X) (x : X), Together x B H T ∧
      ∀ k, Selects k x ↔ P k) ↔ FinalSegment P ∧ Compatible B H T P := by
  constructor
  · rintro ⟨_, _, x, hs, hx⟩
    exact ⟨fun k l h hk ↦ (hx l).mp (((hx k).mpr hk).weaken h),
      fun i ↦ ⟨(hs.displays i).nested,
        fun k hk ↦ (hs.displays i).supports ((hx k).mpr hk)⟩⟩
  rintro ⟨hp, hc⟩
  obtain ⟨X, v, x, -, hs, -, hx, -⟩ := realize_exact h hp hc
  exact ⟨X, v, x, hs, hx⟩

/-- A single prescribed triple with an exact local profile. -/
theorem exact_iff (h : pseudoIntersectionNumber = 𝔠) (B H T : Set (Set ℕ)) (P : Kind → Prop) :
    (∃ (X : Type) (_ : TopologicalSpace X) (x : X), Displays x B H T ∧
      ∀ k, Selects k x ↔ P k) ↔
      FinalSegment P ∧ Nested B H T ∧ ∀ k, P k → Supports B H T k := by
  constructor
  · rintro ⟨_, _, x, hs, hx⟩
    exact ⟨fun k l h hk ↦ (hx l).mp (((hx k).mpr hk).weaken h),
      hs.nested, fun k hk ↦ hs.supports ((hx k).mpr hk)⟩
  rintro ⟨hp, hc⟩
  have he : Compatible (fun _ ↦ B) (fun _ ↦ H) (fun _ ↦ T) P := fun _ ↦ hc
  obtain ⟨X, v, x, -, hs, -, hx, -⟩ := realize_exact h hp he
  exact ⟨X, v, x, hs.displays 0, hx⟩

end TopologyByExample.Alpha.Triple
