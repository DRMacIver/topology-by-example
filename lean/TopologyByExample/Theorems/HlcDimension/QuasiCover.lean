/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HlcDimension.Traces
public import TopologyByExample.Theorems.HlcDimension.Sequence
import Mathlib.Order.Lattice.Nat
import Mathlib.Data.Nat.Find
import Mathlib.Tactic.TypeStar

/-!
# An open partition off a quasi-component

Choose countably many separating opens on a subspace, then subtract
the earlier closures. The resulting ambient open sets are disjoint
and each has closure missing the entire quasi-component.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.HlcDimension

open TopologicalSpace
open scoped Function
open Filter

variable {X : Type*} [TopologicalSpace X] {A B U V : Set X} {x y : X}

/-- The quasi-component in A of a point x of A. -/
def quasi (A : Set X) (x : X) : Set X := {y ∈ A | Linked A x y}

theorem mem_quasi (hx : x ∈ A) : x ∈ quasi A x := ⟨hx, fun _ _ h ↦ h⟩

private theorem trace_cover [SecondCountableTopology X] (x : X) (A : Set X) :
    ∃ U : ℕ → Set X, (∀ n, Trace A (U n) ∧ x ∉ U n) ∧
      ∀ y ∈ A \ quasi A x, ∃ n, y ∈ U n := by
  rcases (A \ quasi A x).eq_empty_or_nonempty with he | hn
  · exact ⟨fun _ ↦ ∅, fun _ ↦ ⟨Trace.empty, notMem_empty _⟩, by simp [he]⟩
  refine sequence_cover (fun U ↦ Trace A U ∧ x ∉ U) id hn (fun _ hu ↦ hu.1.1) ?_
  intro y hy
  have h : ¬Linked A y x := fun h ↦ hy.2 ⟨hy.1, h.symm hy.1⟩
  unfold Linked at h
  push Not at h
  obtain ⟨U, hu, hyu, hxu⟩ := h
  exact ⟨U, ⟨hu, hxu⟩, hyu⟩

private theorem closed_earlier (U : ℕ → Set X) (n : ℕ) :
    IsClosed (⋃ i < n, closure (U i)) := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [biUnion_lt_succ]
    exact ih.union isClosed_closure

/-- A countable disjoint ambient open family covers the complement of
the quasi-component in A while each closure misses the quasi-component. -/
theorem quasi_cover [SecondCountableTopology X] (hx : x ∈ A) :
    ∃ V : ℕ → Set X, (∀ i, IsOpen (V i)) ∧
      Pairwise (fun i j ↦ Disjoint (V i) (V j)) ∧ A \ quasi A x ⊆ ⋃ i, V i ∧
      ∀ i, Disjoint (closure (V i)) (quasi A x) := by
  classical
  obtain ⟨U, hu, hc⟩ := trace_cover x A
  let V (n : ℕ) := U n \ ⋃ i < n, closure (U i)
  refine ⟨V, fun i ↦ (hu i).1.1.sdiff (closed_earlier U _), ?_, ?_, ?_⟩
  · have h {i j : ℕ} (he : i < j) : Disjoint (V i) (V j) :=
      disjoint_left.mpr fun _ hi hj ↦ hj.2 (mem_iUnion₂.mpr ⟨i, he, subset_closure hi.1⟩)
    intro i j hne
    exact (lt_or_gt_of_ne hne).elim h fun e ↦ (h e).symm
  · intro y hy
    let n := Nat.find (hc y hy)
    refine mem_iUnion.mpr ⟨n, Nat.find_spec (hc y hy), fun he ↦ ?_⟩
    obtain ⟨i, hi, hm⟩ := mem_iUnion₂.mp he
    exact Nat.find_min (hc y hy) hi ((hu i).1.2 ⟨hm, hy.1⟩)
  · intro i
    refine disjoint_left.mpr fun y hy hm ↦ ?_
    have hyu : y ∈ U i := (hu i).1.2 ⟨closure_mono sdiff_subset hy, hm.1⟩
    exact (hu i).2 (hm.2.symm hx _ (hu i).1 hyu)

end TopologyByExample.HlcDimension
