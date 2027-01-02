/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CurveRankEuler
public import TopologyByExample.Theorems.LocalParallelPaths
import TopologyByExample.Theorems.CompactCircleSemilocal
import TopologyByExample.Theorems.TinyBundle020

/-!
# A finite set meeting every circle

Given a finite set to avoid, mark a point outside it on a circle missed by
all earlier marks. The first homology module bounds the number of marks.
Two such sets can be chosen disjointly. Under any map with closed fibres,
their complements pull back to give a two-set open cover.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Function Set Topology

namespace TopologyByExample.CurveRank

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- At most the first Betti number of marks suffice to meet every circle,
and all the marks can avoid a prescribed finite set. -/
theorem Test.marks (ht : Test Y) (R : Type) [CommRing R] [Nontrivial R]
    (hf : Module.Finite R (SingularHomology R Y 1)) {S : Set Y} (hS : S.Finite) :
    ∃ (n : ℕ) (a : Fin n → Y), n ≤ Module.finrank R (SingularHomology R Y 1) ∧
      (∀ i, a i ∉ S) ∧ ∀ e : C(Circle, Y), Injective e → ∃ i, a i ∈ range e := by
  by_contra hn
  let b := Module.finrank R (SingularHomology R Y 1)
  have build (n : ℕ) (h : n ≤ b + 1) :
      ∃ (e : Fin n → C(Circle, Y)) (z : Fin n → Circle), (∀ i, Injective (e i)) ∧
        (∀ i, e i (z i) ∉ S) ∧ ∀ i j, i < j → e i (z i) ∉ range (e j) := by
    induction n with
    | zero => exact ⟨Fin.elim0, Fin.elim0, fun i ↦ i.elim0, fun i ↦ i.elim0,
        fun i ↦ i.elim0⟩
    | succ n ih =>
      obtain ⟨e, z, he, hy, hd⟩ := ih (by omega)
      obtain ⟨f, hi, hm⟩ : ∃ f : C(Circle, Y), Injective f ∧ ∀ i, e i (z i) ∉ range f := by
        by_contra! hh
        exact hn ⟨n, fun i ↦ e i (z i), Nat.le_of_succ_le_succ h, hy, hh⟩
      obtain ⟨v, hv⟩ : ∃ v, f v ∉ S := by
        by_contra! hall
        have : Infinite Circle := Circle.infinite
        exact infinite_range_of_injective hi (hS.subset (range_subset_iff.mpr hall))
      refine ⟨Fin.snoc e f, Fin.snoc z v, ?_, ?_, ?_⟩
      · intro i
        cases i using Fin.lastCases with
        | last => simpa only [Fin.snoc_last] using hi
        | cast i => simpa only [Fin.snoc_castSucc] using he i
      · intro i
        cases i using Fin.lastCases with
        | last => simpa only [Fin.snoc_last] using hv
        | cast i => simpa only [Fin.snoc_castSucc] using hy i
      · intro i j hij
        cases i using Fin.lastCases with
        | last => exact (not_lt.mpr (Fin.le_last j) hij).elim
        | cast i =>
          cases j using Fin.lastCases with
          | last => simpa only [Fin.snoc_castSucc, Fin.snoc_last] using hm i
          | cast j =>
            simpa only [Fin.snoc_castSucc] using hd i j (Fin.castSucc_lt_castSucc_iff.mp hij)
  obtain ⟨e, z, he, _, hd⟩ := build (b + 1) le_rfl
  have h := marked_bound ht R e z he hd
  rw [Fintype.card_fin] at h
  exact Nat.not_succ_le_self b h

/-- Choose two disjoint sets of marks. The complements of their inverse
images form an open cover even when only the individual fibres are closed. -/
theorem Test.two_sets (ht : Test Y) (R : Type) [CommRing R] [Nontrivial R]
    (hf : Module.Finite R (SingularHomology R Y 1))
    (r : X → Y) (hr : ∀ y, IsClosed (r ⁻¹' {y})) :
    ∃ U : Bool → Set X, (∀ i, IsOpen (U i)) ∧ (∀ x, ∃ i, x ∈ U i) ∧
      ∀ i (e : C(Circle, Y)), range e ⊆ r '' U i → ¬ Injective e := by
  obtain ⟨n, a, -, -, ha⟩ := ht.marks R hf finite_empty
  obtain ⟨m, b, -, hb, hm⟩ := ht.marks R hf (finite_range a)
  let V {k : ℕ} (f : Fin k → Y) := (⋃ i, r ⁻¹' {f i})ᶜ
  let U : Bool → Set X := fun i ↦ if i then V a else V b
  have ho {k : ℕ} (f : Fin k → Y) : IsOpen (V f) :=
    (isClosed_iUnion_of_finite fun i ↦ hr (f i)).isOpen_compl
  have avoids {k : ℕ} (f : Fin k → Y)
      (h : ∀ e : C(Circle, Y), Injective e → ∃ i, f i ∈ range e)
      (e : C(Circle, Y)) (he : range e ⊆ r '' V f) (hi : Injective e) : False := by
    obtain ⟨i, hi⟩ := h e hi
    obtain ⟨z, hz, hzi⟩ := he hi
    exact hz (mem_iUnion.mpr ⟨i, hzi⟩)
  refine ⟨U, fun i ↦ by cases i <;> exact ho _, ?_, ?_⟩
  · intro x
    by_cases h : r x ∈ range a
    · refine ⟨false, fun hx ↦ ?_⟩
      obtain ⟨i, hi⟩ := mem_iUnion.mp hx
      exact hb i ((show r x = b i from hi) ▸ h)
    · refine ⟨true, fun hx ↦ ?_⟩
      obtain ⟨i, hi⟩ := mem_iUnion.mp hx
      exact h ⟨i, (show r x = a i from hi).symm⟩
  · intro i
    cases i
    · exact avoids b hm
    · exact avoids a ha

end TopologyByExample.CurveRank
