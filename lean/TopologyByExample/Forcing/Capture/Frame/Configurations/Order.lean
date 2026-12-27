/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Traces.Action
public import TopologyByExample.Forcing.Capture.Frame.Traces.Sections

/-!
# Ordering the vertices

Order the Baire space reals lexicographically by their first differing
coordinate. A greatest vertex in a finite set is found by successive
comparisons.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureFrame

open TransitiveModel CaptureVertices CaptureTraces
open Capture.Trace (Domain Small)

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {X S x y z j k : ZFSet.{u}}

/-- Lexicographic comparison by the first differing coordinate. -/
def Before (x y : ZFSet.{u}) : Prop :=
  x = y ∨ ∃ j ∈ ZFSet.omega.{u}, Same j x y ∧ apply x j ∈ apply y j

/-- Compare only vertices. -/
def Le (X x y : ZFSet.{u}) : Prop := x ∈ X ∧ y ∈ X ∧ Before x y

/-- A point compares with itself. -/
theorem Before.refl (x : ZFSet.{u}) : Before x x := .inl rfl

/-- Lexicographic comparison is antisymmetric. -/
theorem Before.antisymm (h : Before x y) (h' : Before y x) : x = y := by
  rcases h with h | ⟨j, hj, he, hj'⟩
  · exact h
  rcases h' with h | ⟨k, hk, he', hk'⟩
  · exact h.symm
  exfalso
  rcases (isOrdinal_omega.mem hj).mem_trichotomous (isOrdinal_omega.mem hk) with h | rfl | h
  · rw [he' _ h] at hj'
    exact ZFSet.mem_irrefl _ hj'
  · exact ZFSet.mem_asymm hj' hk'
  rw [he _ h] at hk'
  exact ZFSet.mem_irrefl _ hk'

/-- Transitivity, using the ordinal values of the last real. -/
theorem Before.trans (h : Before x y) (h' : Before y z)
    (hz : ZFSet.IsFunc ZFSet.omega ZFSet.omega z) : Before x z := by
  rcases h with rfl | ⟨j, hj, he, hj'⟩
  · exact h'
  rcases h' with rfl | ⟨k, hk, he', hk'⟩
  · exact .inr ⟨_, hj, he, hj'⟩
  rcases (isOrdinal_omega.mem hj).mem_trichotomous (isOrdinal_omega.mem hk) with h | rfl | h
  · exact .inr ⟨_, hj, fun _ hi ↦ (he _ hi).trans (he' _
      ((isOrdinal_omega.mem hk).isTransitive.mem_trans hi h)), he' _ h ▸ hj'⟩
  · exact .inr ⟨_, hj, fun _ hi ↦ (he _ hi).trans (he' _ hi),
      (isOrdinal_omega.mem (apply_mem_codomain hz hj)).isTransitive.mem_trans hj' hk'⟩
  exact .inr ⟨_, hk, fun _ hi ↦ (he _ ((isOrdinal_omega.mem hj).isTransitive.mem_trans hi h)).trans
    (he' _ hi), (he _ h).symm ▸ hk'⟩

/-- Distinct reals have a first difference. -/
theorem first_difference (hx : ZFSet.IsFunc ZFSet.omega ZFSet.omega x)
    (hy : ZFSet.IsFunc ZFSet.omega ZFSet.omega y) (h : x ≠ y) :
    ∃ i ∈ ZFSet.omega.{u}, Same i x y ∧ apply x i ≠ apply y i := by
  let D := {i | i ∈ ZFSet.omega.{u} ∧ apply x i ≠ apply y i}
  have hd : D.Nonempty := by
    by_contra! he
    exact h (func_ext hx hy fun i hi ↦ by
      by_contra hne
      exact Set.notMem_empty i (he ▸ (show i ∈ D from ⟨hi, hne⟩)))
  obtain ⟨j, ⟨hj, hn⟩, hm⟩ := ZFSet.mem_wf.has_min D hd
  refine ⟨_, hj, fun i hi ↦ ?_, hn⟩
  by_contra hne
  exact hm i ⟨isOrdinal_omega.isTransitive.mem_trans hi hj, hne⟩ hi

/-- Lexicographic comparison is total on reals. -/
theorem before_total (hx : ZFSet.IsFunc ZFSet.omega ZFSet.omega x)
    (hy : ZFSet.IsFunc ZFSet.omega ZFSet.omega y) : Before x y ∨ Before y x := by
  by_cases h : x = y
  · exact .inl (.inl h)
  obtain ⟨j, hj, he, hn⟩ := first_difference hx hy h
  rcases (isOrdinal_omega.mem (apply_mem_codomain hx hj)).mem_trichotomous
      (isOrdinal_omega.mem (apply_mem_codomain hy hj)) with h | h | h
  · exact .inl (.inr ⟨_, hj, he, h⟩)
  · exact (hn h).elim
  exact .inr (.inr ⟨_, hj, fun _ hi ↦ (he _ hi).symm, h⟩)

/-- A finite nonempty set of vertices has a greatest member. -/
theorem greatest (hr : X ⊆ omegaFunsIn V) (H : Set ZFSet.{u}) (hf : H.Finite)
    (hne : H.Nonempty) (hs : ∀ x ∈ H, x ∈ X) :
    ∃ y ∈ H, ∀ x ∈ H, Le X x y := by
  have hv {x} (hx : x ∈ X) := (mem_omegaFunsIn.mp (hr hx)).2
  induction H, hf using Set.Finite.induction_on with
  | empty => exact (Set.not_nonempty_empty hne).elim
  | @insert a H _ _ ih =>
    have ha := hs a (.inl rfl)
    rcases H.eq_empty_or_nonempty with rfl | h
    · refine ⟨a, .inl rfl, fun x hx ↦ ?_⟩
      rcases hx with rfl | hx
      · exact ⟨ha, ha, Before.refl _⟩
      exact hx.elim
    obtain ⟨y, hy, he⟩ := ih h fun _ hx ↦ hs _ (.inr hx)
    have hy' := hs _ (.inr hy)
    rcases before_total (hv ha) (hv hy') with h | h
    · refine ⟨_, .inr hy, fun x hx ↦ ?_⟩
      rcases hx with rfl | hx
      · exact ⟨ha, hy', h⟩
      exact he _ hx
    refine ⟨a, .inl rfl, fun x hx ↦ ⟨hs x hx, ha, ?_⟩⟩
    rcases hx with rfl | hx
    · exact Before.refl _
    exact (he _ hx).2.2.trans h (hv ha)

end TopologyByExample.Forcing.CaptureFrame
