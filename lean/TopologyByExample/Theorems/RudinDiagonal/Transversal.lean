/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Bases
public import Mathlib.Topology.Separation.GDelta

/-!
# A selection from a sequence of sets

A single point per set suffices to recover the common trace in a
second-countable target. In a perfectly normal target, common traces
can also be detected by testing intersections with closed sets.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.RudinDiagonal

open TopologicalSpace

/-- Choose one point of each set so that the closure of their images
contains every common limit point of the images of the individual sets. -/
theorem transversal {X Y : Type*} [TopologicalSpace Y] [SecondCountableTopology Y]
    {p : X → Y} {F : ℕ → Set X} (h : (⋂ n, closure (p '' F n)).Nonempty) :
    ∃ d : ℕ → X, (∀ n, d n ∈ F n) ∧ (⋂ n, closure (p '' F n)) ⊆ closure (p '' range d) := by
  obtain ⟨y, hy⟩ := h
  obtain ⟨B, hb, _, hB⟩ := exists_countable_basis Y
  obtain ⟨b, hb'⟩ := hb.exists_eq_range (by
    obtain ⟨U, hu, _⟩ := hB.exists_subset_of_mem_open (mem_univ y) isOpen_univ
    exact ⟨U, hu⟩)
  have hex (n : ℕ) : ∃ d ∈ F n, ((b n ∩ p '' F n).Nonempty → p d ∈ b n) := by
    by_cases h : (b n ∩ p '' F n).Nonempty
    · obtain ⟨_, hd, d, hm, rfl⟩ := h
      exact ⟨d, hm, fun _ ↦ hd⟩
    obtain ⟨_, _, d, hm, rfl⟩ := mem_closure_iff.mp (mem_iInter.mp hy n) univ isOpen_univ
      (mem_univ y)
    exact ⟨d, hm, fun h' ↦ (h h').elim⟩
  choose d hd he using hex
  refine ⟨d, hd, fun z hz ↦ hB.mem_closure_iff.mpr fun U hu hzu ↦ ?_⟩
  obtain ⟨n, rfl⟩ := hb'.subset hu
  exact ⟨p (d n), he n (hB.mem_closure_iff.mp (mem_iInter.mp hz n) _ hu hzu),
    d n, mem_range_self _, rfl⟩

/-- If uncountability on every closed set propagates along the sequence
then the closures have an uncountable common intersection. -/
theorem common_closures {X : Type*} [TopologicalSpace X] [PerfectlyNormalSpace X]
    {A : ℕ → Set X} (h : ∀ n K, IsClosed K → (A (n + 1) ∩ K).Countable → (A n ∩ K).Countable)
    (h₀ : ¬ (A 0).Countable) : ¬ (⋂ n, closure (A n)).Countable := by
  have ht (n : ℕ) (K : Set X) (hk : IsClosed K) :
      (A n ∩ K).Countable → (A 0 ∩ K).Countable := by
    induction n with
    | zero => exact id
    | succ n ih => exact fun hc ↦ ih (h n K hk hc)
  choose U ho hu using fun n ↦ (isClosed_closure (s := A n)).isGδ.eq_iInter_nat
  have hc (n k : ℕ) : (A 0 ∩ (U n k)ᶜ).Countable := by
    apply ht n _ (ho n k).isClosed_compl
    refine countable_empty.mono fun x hx ↦ (hx.2 ?_).elim
    have hm := subset_closure hx.1
    rw [hu n] at hm
    exact mem_iInter.mp hm k
  intro hh
  refine h₀ ((hh.union (countable_iUnion fun n ↦ countable_iUnion (hc n))).mono ?_)
  intro x hx
  refine or_iff_not_imp_right.mpr fun hn ↦ mem_iInter.mpr fun n ↦ ?_
  rw [hu n]
  exact mem_iInter.mpr fun k ↦ of_not_not fun h ↦ hn
    (mem_iUnion.mpr ⟨n, mem_iUnion.mpr ⟨k, hx, h⟩⟩)

end TopologyByExample.RudinDiagonal
