/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactHausdorffProperties
import Mathlib.Order.Zorn
import Mathlib.Topology.GDelta.MetrizableSpace

/-!
# Maximal countable supports and Gδ points

A compact space injecting continuously into a Σ-product has a Gδ point
as soon as the factors are T₁ with Gδ points. Maximize a support without
changing the values already prescribed on it.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.Independence

open Cardinal hiding univ

variable {X : Type*} [TopologicalSpace X]

/-- Compactness gives a maximal element of a preorder whose principal
upper sets are closed. -/
theorem maximal_closed_sections [CompactSpace X] [Nonempty X] (r : X → X → Prop)
    (hr : ∀ x, r x x) (ht : ∀ ⦃x y z⦄, r x y → r y z → r x z)
    (hc : ∀ x, IsClosed {y | r x y}) : ∃ x, ∀ y, r x y → r y x := by
  refine exists_maximal_of_nonempty_chains_bounded ?_ (fun h k ↦ ht h k)
  intro c hch hn
  have : Nonempty c := hn.to_subtype
  let U (i : c) := {y | r i y}
  have hd : Directed (· ⊇ ·) U := by
    intro i j
    by_cases he : i = j
    · exact ⟨i, subset_rfl, he ▸ subset_rfl⟩
    rcases hch i.property j.property (fun h ↦ he (Subtype.ext h)) with h | h
    · exact ⟨j, fun _ hu ↦ ht h hu, subset_rfl⟩
    exact ⟨i, subset_rfl, fun _ hu ↦ ht h hu⟩
  obtain ⟨x, hx⟩ := IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed U hd
    (fun i ↦ ⟨i, hr i⟩) (fun i ↦ (hc i).isCompact) (fun i ↦ hc i)
  exact ⟨x, fun a ha ↦ mem_iInter.mp hx ⟨a, ha⟩⟩

/-- A compact space represented by countably supported points in a product
of T₁ spaces with Gδ points has a Gδ point. -/
theorem sparse_gdelta [CompactSpace X] [Nonempty X] {I : Type*} {Y : I → Type*}
    [∀ i, TopologicalSpace (Y i)] [∀ i, T1Space (Y i)]
    (hg : ∀ i (y : Y i), IsGδ ({y} : Set (Y i))) (b : ∀ i, Y i)
    {e : X → ∀ i, Y i} (he : Continuous e) (hi : Injective e)
    (hs : ∀ x, {i | e x i ≠ b i}.Countable) : ∃ x : X, IsGδ ({x} : Set X) := by
  let r (x y : X) := ∀ i, e x i ≠ b i → e y i = e x i
  have ht : ∀ ⦃x y z⦄, r x y → r y z → r x z := by
    intro x y z hxy hyz i hn
    exact (hyz i (ne_of_eq_of_ne (hxy i hn) hn)).trans (hxy i hn)
  have hc (x : X) : IsClosed {y | r x y} := by
    rw [show {y | r x y} = ⋂ i ∈ {i | e x i ≠ b i}, {y | e y i = e x i} by
      ext y; simp only [r, mem_ofPred_eq, mem_iInter]]
    exact isClosed_biInter fun i _ ↦ isClosed_singleton.preimage ((continuous_apply i).comp he)
  obtain ⟨x, hm⟩ := maximal_closed_sections r (fun _ _ _ ↦ rfl) ht hc
  have hx : ({x} : Set X) = ⋂ i ∈ {i | e x i ≠ b i}, {y | e y i = e x i} := by
    refine Subset.antisymm (singleton_subset_iff.mpr (mem_iInter₂.mpr fun _ _ ↦ rfl)) ?_
    intro y hy
    have hxy : r x y := mem_iInter₂.mp hy
    apply hi
    funext i
    by_cases hn : e x i = b i
    · by_cases heq : e y i = b i
      · exact heq.trans hn.symm
      exact (hm y hxy i heq).symm
    exact hxy i hn
  exact ⟨x, hx.symm ▸ IsGδ.biInter (hs x) fun i _ ↦
    (hg i _).preimage ((continuous_apply i).comp he)⟩

/-- In particular every nonempty Corson compact space has a Gδ point. -/
theorem corson_gdelta [h : CorsonCompactSpace X] [Nonempty X] :
    ∃ x : X, IsGδ ({x} : Set X) := by
  obtain ⟨hc, -, I, e, he, hs⟩ := h.out
  exact sparse_gdelta (fun _ _ ↦ isClosed_singleton.isGδ) (fun _ ↦ 0)
    he.continuous he.injective hs

end TopologyByExample.Independence
