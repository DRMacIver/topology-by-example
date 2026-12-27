/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Configurations.Families
public import TopologyByExample.Forcing.Model.FunctionValues

/-!
# Atomic tests on expressions

Equality of configurations is computed recursively by comparing the
members in both directions. Membership in a vertex reduces to reading a
single coordinate, with a countable disjunction over the possible pairs.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureFrame

open TransitiveModel CaptureVertices CaptureTraces
open Capture.Trace (Domain Small)

universe v

variable {V : Set ZFSet.{u}} [TransitiveModel V] {X S m t a : ZFSet.{u}}

/-- Finite disjunction requires no internal coding of the index set. -/
theorem finite_ex {α : Type v} {H : Set α} (hx : X ∈ V) (hm : m ∈ V) (hf : H.Finite)
    {R : α → ZFSet.{u} → Prop} (h : ∀ i ∈ H, Test V X m (R i)) :
    Test V X m fun t ↦ ∃ i ∈ H, R i t := by
  induction H, hf using Set.Finite.induction_on with
  | empty => exact (Test.const hx hm False).of_iff fun _ _ ↦ by simp
  | @insert a H _ _ ih =>
    refine ((h a (.inl rfl)).or (ih fun _ hi ↦ h _ (.inr hi)) hx hm).of_iff fun t _ ↦ ?_
    simp only [Set.mem_insert_iff, or_and_right, exists_or, exists_eq_left]

/-- Quantify over a finite type. -/
theorem fin_ex {α : Type v} [Finite α] (hx : X ∈ V) (hm : m ∈ V)
    {R : α → ZFSet.{u} → Prop} (h : ∀ i, Test V X m (R i)) :
    Test V X m fun t ↦ ∃ i, R i t :=
  (finite_ex hx hm Set.finite_univ (fun i _ ↦ h i)).of_iff fun _ _ ↦ by simp

/-- Quantify universally over a finite type. -/
theorem fin_all {α : Type v} [Finite α] (hx : X ∈ V) (hm : m ∈ V)
    {R : α → ZFSet.{u} → Prop} (h : ∀ i, Test V X m (R i)) :
    Test V X m fun t ↦ ∀ i, R i t :=
  ((fin_ex hx hm (R := fun i t ↦ ¬ R i t) fun i ↦ (h i).not hx hm).not hx hm).of_iff
    fun _ _ ↦ by simp

/-- The elements of a node value are the values of its children. -/
theorem mem_run {n : ℕ} {g : Fin n → Family V X m} :
    a ∈ run (.node n g) t ↔ ∃ i, run (g i) t = a :=
  Form.mem_eval

/-- Two finite set expressions are equal when their children match in both directions. -/
theorem node_eq {n k : ℕ} {g : Fin n → Family V X m} {f : Fin k → Family V X m} :
    run (.node n g) t = run (.node k f) t ↔
      (∀ i, ∃ j, run (g i) t = run (f j) t) ∧ (∀ j, ∃ i, run (g i) t = run (f j) t) := by
  constructor
  · intro he
    refine ⟨fun i ↦ ?_, fun j ↦ mem_run.mp
      (show run (f j) t ∈ run (.node n g) t from he.symm ▸ mem_run.mpr ⟨j, rfl⟩)⟩
    have h : run (g i) t ∈ run (.node n g) t := mem_run.mpr ⟨i, rfl⟩
    obtain ⟨j, hj⟩ := mem_run.mp (show run (g i) t ∈ run (.node k f) t from he ▸ h)
    exact ⟨_, hj.symm⟩
  rintro ⟨h₁, h₂⟩
  ext y
  rw [mem_run, mem_run]
  constructor
  · rintro ⟨i, rfl⟩
    obtain ⟨j, he⟩ := h₁ i
    exact ⟨_, he.symm⟩
  rintro ⟨j, rfl⟩
  exact h₂ j

namespace Base

variable (h : Base V X S)
include h

/-- An atom cannot equal a finite configuration. -/
theorem ne_node (v : Variable V X m) {n : ℕ} (g : Fin n → Family V X m)
    (ht : t ∈ tuples V X m) : run (.label v) t ≠ run (.node n g) t :=
  fun he ↦ h.infinite (v.vertex ht) (show {y | y ∈ run (.label v) t}.Finite from
    he.symm ▸ (h.run_small g ht).1)

/-- Equality of two families is Borel. -/
theorem eq_families (hm : m ∈ V) (e d : Family V X m) :
    Test V X m fun t ↦ run e t = run d t := by
  induction e generalizing d with
  | label v =>
    cases d with
    | label w => exact v.eq w h.mem_X h.reals hm
    | node _ g =>
      exact (Test.const h.mem_X hm False).of_iff fun _ ht ↦
          (iff_false_intro (h.ne_node v g ht)).symm
  | node n f ih =>
    cases d with
    | label v =>
      exact (Test.const h.mem_X hm False).of_iff fun _ ht ↦
        (iff_false_intro (h.ne_node v f ht).symm).symm
    | node k g =>
      have h₁ := fin_all h.mem_X hm (fun i ↦ fin_ex h.mem_X hm fun j ↦ ih i (g j))
      have h₂ := fin_all h.mem_X hm (fun j ↦ fin_ex h.mem_X hm fun i ↦ ih i (g j))
      exact (h₁.and h₂ h.mem_X hm).of_iff fun _ _ ↦ node_eq.symm

/-- Comparison with a fixed configuration. -/
theorem eq_const (hm : m ∈ V) (e : Family V X m) (ha : a ∈ S) :
    Test V X m fun t ↦ run e t = a := by
  obtain ⟨d, hd⟩ := h.constant hm ha
  exact (h.eq_families hm e d).of_iff fun _ ht ↦ by rw [hd _ ht]

/-- Membership in a vertex. -/
theorem mem_vertex (hm : m ∈ V) (e : Family V X m) (v : Variable V X m) :
    Test V X m fun t ↦ run e t ∈ v.get t := by
  obtain ⟨p, hp, -, he⟩ := h.run_code hm e
  have hv := v.mem
  let R j k t := apply (v.get t) j = k ∧ apply p t = ZFSet.pair j k
  have hd : Definable2 V fun j t ↦ ∃ k ∈ ZFSet.omega.{u}, R j k t := by
    unfold R Variable.get
    zfdef
  refine (Test.ex h.mem_X hm omega_mem isCountableIn_omega hd fun j hj ↦ ?_).of_iff
    fun t ht ↦ ?_
  · have hjv := trans (omega_mem (M := V)) hj
    have hd' : Definable2 V (R j) := by unfold R Variable.get; zfdef
    refine Test.ex h.mem_X hm omega_mem isCountableIn_omega hd' fun k hk ↦
      (v.coord _ hj _ hk).and ?_ h.mem_X hm
    exact (h.eq_const hm e (h.domain.pair (h.domain.nat hj) (h.domain.nat hk))).of_iff
      fun _ ht ↦ by rw [he _ ht]
  have hf := (mem_omegaFunsIn.mp (h.reals (v.vertex ht))).2
  constructor
  · rintro ⟨j, hj, k, -, hk, heq⟩
    rw [← he _ ht, heq, ← hk]
    exact pair_apply_mem_of_isFunc hf hj
  intro hx
  obtain ⟨j, hj, k, hk, eq⟩ := ZFSet.mem_prod.mp (hf.1 hx)
  exact ⟨_, hj, _, hk, apply_eq_of_mem (isFunction_of_isFunc hf) (eq ▸ hx), (he _ ht).trans eq⟩

/-- Membership between arbitrary families is Borel. -/
theorem mem_families (hm : m ∈ V) (e d : Family V X m) :
    Test V X m fun t ↦ run e t ∈ run d t := by
  cases d with
  | label v => exact h.mem_vertex hm e v
  | node n g =>
    exact (fin_ex h.mem_X hm fun i ↦ h.eq_families hm (g i) e).of_iff fun _ _ ↦ mem_run.symm

end Base

end TopologyByExample.Forcing.CaptureFrame
