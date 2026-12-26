/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Configurations.Atomic

/-!
# Projections of finite expressions

A pair is a finite set containing the unordered pair of its two entries.
Both projections, whenever the input is a pair, can therefore be read
from among finitely many grandchildren of the expression.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureFrame

open TransitiveModel CaptureVertices CaptureTraces
open Capture.Trace (Domain Small)

open Capture.Trace (unpack unpack_pair unpack_cases)

variable {V : Set ZFSet.{u}} [TransitiveModel V] {X S m t x y : ZFSet.{u}}

/-- Immediate children of a family expression. -/
def children : Family V X m → Set (Family V X m)
  | .label _ => ∅
  | .node _ g => Set.range g

/-- The child set is finite. -/
theorem children_finite (e : Family V X m) : (children e).Finite := by
  cases e with
  | label _ => exact Set.finite_empty
  | node _ g => exact Set.finite_range g

/-- The candidates for pair projections. -/
def candidates (e : Family V X m) : Set (Family V X m) :=
  ⋃ g ∈ children e, children g

/-- The candidate set is finite. -/
theorem candidates_finite (e : Family V X m) : (candidates e).Finite :=
  (children_finite e).biUnion fun g _ ↦ children_finite g

namespace Base

variable (h : Base V X S)
include h

/-- Read a member of a finite value from a child expression. -/
theorem child (e : Family V X m) (ht : t ∈ tuples V X m)
    (hf : {z | z ∈ run e t}.Finite) (hx : x ∈ run e t) :
    ∃ g ∈ children e, run g t = x := by
  cases e with
  | label v => exact (h.infinite (v.vertex ht) hf).elim
  | node n g =>
    obtain ⟨i, hi⟩ := mem_run.mp hx
    exact ⟨_, Set.mem_range_self i, hi⟩

/-- Both entries of a pair occur among the candidates. -/
theorem entries (e : Family V X m) (ht : t ∈ tuples V X m) (he : run e t = ZFSet.pair x y) :
    (∃ g ∈ candidates e, run g t = x) ∧ ∃ g ∈ candidates e, run g t = y := by
  have hs := h.run_mem e ht
  have hu := h.domain.trans hs
  rw [he] at hu
  have hp : {x, y} ∈ S := hu (ZFSet.mem_pair.mpr (.inr rfl))
  have hx := h.domain.trans hp (ZFSet.mem_pair.mpr (.inl rfl))
  have hy := h.domain.trans hp (ZFSet.mem_pair.mpr (.inr rfl))
  have hp' : Small S {x, y} := (Small.empty.insert hy).insert hx
  obtain ⟨p, hp, ep⟩ := h.child e ht (he.symm ▸ (small_pair h.domain hx hy).1)
    (show ({x, y} : ZFSet.{u}) ∈ run e t by rw [he]; exact ZFSet.mem_pair.mpr (.inr rfl))
  have hf : {u | u ∈ run p t}.Finite := ep.symm ▸ hp'.1
  obtain ⟨a, ha, ea⟩ := h.child p ht hf (show x ∈ run p t by
    rw [ep]; exact ZFSet.mem_pair.mpr (.inl rfl))
  obtain ⟨b, hb, eb⟩ := h.child p ht hf (show y ∈ run p t by
    rw [ep]; exact ZFSet.mem_pair.mpr (.inr rfl))
  exact ⟨⟨_, Set.mem_biUnion hp ha, ea⟩, _, Set.mem_biUnion hp hb, eb⟩

/-- A Borel predicate of two expressions is also Borel on the two projections. -/
theorem unpack_test (hm : m ∈ V) (e : Family V X m)
    {Q : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}
    (hq : ∀ a b : Family V X m, Test V X m fun t ↦ Q t (run a t) (run b t)) :
    Test V X m fun t ↦ Q t (unpack (run e t)).1 (unpack (run e t)).2 := by
  let P (a b : Family V X m) t := run e t = ZFSet.pair (run a t) (run b t)
  have hp (a b) : Test V X m (P a b) := by
    refine (h.eq_families hm e (a.pair b)).of_iff fun t _ ↦ ?_
    unfold P run
    rw [Form.eval_pair]
  have hf := candidates_finite e
  have h₁ := finite_ex h.mem_X hm hf fun a _ ↦ finite_ex h.mem_X hm hf fun b _ ↦
    (hp a b).and (hq a b) h.mem_X hm
  have h₂ := finite_ex h.mem_X hm hf fun a _ ↦ finite_ex h.mem_X hm hf fun b _ ↦ hp a b
  have h₃ : Test V X m fun t ↦ Q t ∅ ∅ :=
    (hq .empty .empty).of_iff fun _ _ ↦ by simp only [run, Form.eval_empty]
  refine (h₁.or ((h₂.not h.mem_X hm).and h₃ h.mem_X hm) h.mem_X hm).of_iff fun t ht ↦ ?_
  constructor
  · rintro (⟨a, -, b, -, he, hq⟩ | ⟨hn, hq⟩)
    · unfold P at he
      rw [he, unpack_pair]
      exact hq
    rcases unpack_cases (run e t) with he | he
    · obtain ⟨⟨a, ha, ea⟩, b, hb, eb⟩ := h.entries e ht he
      exact (hn ⟨_, ha, _, hb, by unfold P; rw [ea, eb]; exact he⟩).elim
    rw [he]
    exact hq
  intro hq
  by_cases hpair : ∃ a ∈ candidates e, ∃ b ∈ candidates e, P a b t
  · obtain ⟨a, ha, b, hb, he⟩ := hpair
    refine .inl ⟨_, ha, _, hb, he, ?_⟩
    unfold P at he
    rw [he, unpack_pair] at hq
    exact hq
  refine .inr ⟨hpair, ?_⟩
  rcases unpack_cases (run e t) with he | he
  · obtain ⟨⟨a, ha, ea⟩, b, hb, eb⟩ := h.entries e ht he
    exact (hpair ⟨_, ha, _, hb, by unfold P; rw [ea, eb]; exact he⟩).elim
  rw [he] at hq
  exact hq

end Base

end TopologyByExample.Forcing.CaptureFrame
