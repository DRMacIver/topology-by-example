/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HlcDimension.Separation
import Mathlib.Tactic.TypeStar

/-!
# Countable selections from neighborhood bases

Choose sequences of closed neighborhoods whose interiors cover a given
set, and sequences of separating sides whose exteriors cover the
complement of a separated set.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.HlcDimension

open TopologicalSpace
open scoped Function
open Filter

variable {X : Type*} [TopologicalSpace X] [SecondCountableTopology X] {A V : Set X}

/-- A nonempty subset covered by a family of opens is covered by a sequence
from the same family. The indexing type need not be countable. -/
theorem sequence_cover {ι : Type*} (P : ι → Prop) (U : ι → Set X) (hne : A.Nonempty)
    (ho : ∀ i, P i → IsOpen (U i)) (h : ∀ x ∈ A, ∃ i, P i ∧ x ∈ U i) :
    ∃ f : ℕ → ι, (∀ n, P (f n)) ∧ ∀ x ∈ A, ∃ n, x ∈ U (f n) := by
  obtain ⟨T, ht, hc, he⟩ := isOpen_biUnion_countable {i | P i} U ho
  have hcov : ∀ x ∈ A, ∃ i ∈ T, x ∈ U i := by
    intro x hx
    have hu : x ∈ ⋃ i ∈ T, U i := by
      rw [he]
      simpa only [mem_iUnion, mem_ofPred, exists_prop] using h x hx
    simpa only [mem_iUnion, exists_prop] using hu
  obtain ⟨x, hx⟩ := hne
  obtain ⟨i, hi, -⟩ := hcov x hx
  obtain ⟨f, rfl⟩ := hc.exists_eq_range ⟨i, hi⟩
  refine ⟨f, fun n ↦ ht (mem_range_self n), fun y hy ↦ ?_⟩
  obtain ⟨_, ⟨n, rfl⟩, hn⟩ := hcov y hy
  exact ⟨n, hn⟩

/-- A sequence of basic closed sets inside the prescribed open neighborhood
covers a given nonempty subset by its interiors. -/
theorem SeparatorBasis.sequence {𝓑 : Set (Set X)} (h : SeparatorBasis 𝓑)
    (ha : A.Nonempty) (hv : IsOpen V) (hav : A ⊆ V) :
    ∃ B : ℕ → Set X, (∀ i, B i ∈ 𝓑 ∧ B i ⊆ V) ∧ ∀ x ∈ A, ∃ i, x ∈ interior (B i) := by
  refine sequence_cover (fun K ↦ K ∈ 𝓑 ∧ K ⊆ V) interior ha (fun _ _ ↦ isOpen_interior) ?_
  intro x hx
  obtain ⟨B, hb, hxb, hbv⟩ := h.small x V hv (hav hx)
  exact ⟨B, ⟨hb, hbv⟩, hxb⟩

/-- A separated set is the intersection of the closures of countably many
open neighborhoods of countable frontier. -/
theorem Separated.sequence (ha : Separated A) :
    ∃ U : ℕ → Set X, (∀ i, OpenSide (U i) ∧ A ⊆ U i) ∧
      ∀ x ∉ A, ∃ i, x ∉ closure (U i) := by
  rcases (Aᶜ).eq_empty_or_nonempty with h | h
  · exact ⟨fun _ ↦ Set.univ, fun _ ↦ ⟨OpenSide.univ, subset_univ _⟩, fun x hx ↦
      False.elim ((show x ∉ Aᶜ by simp [h]) hx)⟩
  refine sequence_cover (fun K ↦ OpenSide K ∧ A ⊆ K) (fun K ↦ (closure K)ᶜ)
    h (fun _ _ ↦ isClosed_closure.isOpen_compl) ?_
  intro x hx
  obtain ⟨U, hu, hau, hxu⟩ := ha x hx
  exact ⟨U, ⟨hu, hau⟩, hxu⟩

end TopologyByExample.HlcDimension
