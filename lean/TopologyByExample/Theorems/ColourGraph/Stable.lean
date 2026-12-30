/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PSpaces
public import Mathlib.Topology.Baire.Lemmas

/-!
# Simultaneous local constancy of countably many open tests

In a Baire P-space a countable list of membership tests for open
sets has locally constant answers on a dense open set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.ColourGraph

variable {D : Type*} [TopologicalSpace D]

/-- Points at which none of the tests is on its boundary. -/
def stable (H : ℕ → Set D) : Set D := ⋂ n, H n ∪ (closure (H n))ᶜ

/-- At a stable point one may replace membership in a closure by
membership in the open set. -/
theorem stable.mem {H : ℕ → Set D} {d : D} (hd : d ∈ stable H) (n : ℕ)
    (h : d ∈ closure (H n)) : d ∈ H n :=
  (mem_iInter.mp hd n).resolve_right fun hn ↦ hn h

private theorem dense_decision (U : Set D) : Dense (U ∪ (closure U)ᶜ) := by
  refine dense_iff_inter_open.mpr ?_
  rintro V hv ⟨x,hx⟩
  by_cases h : x ∈ closure U
  · obtain ⟨y,hy,hy'⟩ := mem_closure_iff.mp h V hv hx
    exact ⟨y,hy,Or.inl hy'⟩
  exact ⟨x,hx,Or.inr h⟩

/-- In a Baire space the stable set is dense. -/
theorem stable.dense [BaireSpace D] {H : ℕ → Set D} (ho : ∀ n, IsOpen (H n)) :
    Dense (stable H) :=
  BaireSpace.baire_property _ (fun n ↦ (ho n).union isClosed_closure.isOpen_compl)
    (fun n ↦ dense_decision (H n))

/-- In a P-space the stable set is open. -/
theorem stable.isOpen [PSpace D] {H : ℕ → Set D} (ho : ∀ n, IsOpen (H n)) :
    IsOpen (stable H) :=
  PSpace.isOpen_iInter _ fun n ↦ (ho n).union isClosed_closure.isOpen_compl

/-- Membership in all the tests is constant on one common open
neighbourhood of a stable point. -/
theorem stable.locally_constant [PSpace D] {H : ℕ → Set D} (ho : ∀ n, IsOpen (H n))
    {d : D} (hd : d ∈ stable H) :
    ∃ U, IsOpen U ∧ d ∈ U ∧ ∀ x ∈ U, ∀ n, x ∈ H n ↔ d ∈ H n := by
  have ex (n : ℕ) : ∃ V, IsOpen V ∧ d ∈ V ∧ ∀ x ∈ V, x ∈ H n ↔ d ∈ H n := by
    rcases mem_iInter.mp hd n with h | h
    · exact ⟨_,ho n,h,fun _ hx ↦ iff_of_true hx h⟩
    exact ⟨_,isClosed_closure.isOpen_compl,h,fun _ hx ↦
      iff_of_false (fun hy ↦ hx (subset_closure hy)) (fun hy ↦ h (subset_closure hy))⟩
  choose V hv hm he using ex
  exact ⟨_,PSpace.isOpen_iInter V hv,mem_iInter.mpr hm,
    fun _ hx n ↦ he n _ (mem_iInter.mp hx n)⟩

end TopologyByExample.ColourGraph
