/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.WeakPPoints.Avoidance
public import TopologyByExample.Theorems.WeakPPoints.Good

/-!
# Removing small errors from finite intersections

An almost refinement indexed by κ can be made exact at a regular cardinal.
Remove each error from the set indexed by the largest element of the
corresponding finite set.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Cardinal hiding univ
open Set Function Order

namespace TopologyByExample.WeakPPoints

open Filter
open LinkedFilters

variable {κ : Cardinal.{0}} {X : Type} {p : Uniform X κ}

/-- Nonempty finite tests from a closed initial interval. -/
def tests (i : Index κ) : Set (Finset (Index κ)) :=
  {s | s.Nonempty ∧ ∀ a ∈ s, a ≤ i}

theorem mk_tests (hκ : ℵ₀ ≤ κ) (i : Index κ) : #(tests i) < κ := by
  let u : Iic i → Index κ := Subtype.val
  have hu : Injective u := Subtype.val_injective
  let f (s : tests i) := s.val.preimage u hu.injOn
  have hsub (s t : tests i) (h : f s = f t) : s.val ⊆ t.val := by
    intro a ha
    let x : Iic i := ⟨a, s.property.2 _ ha⟩
    have hx : x ∈ f s := Finset.mem_preimage.mpr ha
    rw [h] at hx
    exact Finset.mem_preimage.mp hx
  have hf : Injective f := fun s t h ↦ Subtype.ext
    (Finset.Subset.antisymm (hsub s t h) (hsub t s h.symm))
  apply (mk_le_of_injective hf).trans_lt
  rcases finite_or_infinite (Iic i) with h | h
  · have := Fintype.ofFinite (Iic i)
    exact mk_lt_aleph0.trans_le hκ
  · rw [mk_finset_of_infinite]
    exact mk_closed_initial hκ i

/-- If every finite test can fail on a small set, trim each of the κ sets
by a small set so that no test fails. -/
theorem exact_refinement (hr : κ.IsRegular) (D : Index κ → Set X)
    (hd : ∀ a, D a ∈ p.val) (B : Finset (Index κ) → Set X)
    (he : ∀ s : Finset (Index κ), s.Nonempty → Below κ (finiteIntersection D s \ B s)) :
    ∃ V : Index κ → Set X, (∀ a, V a ∈ p.val) ∧
      ∀ s : Finset (Index κ), s.Nonempty → finiteIntersection V s ⊆ B s := by
  let E (i : Index κ) := ⋃ s : tests i, finiteIntersection D s.val \ B s.val
  have hs (i) : Below κ (E i) :=
    below_iUnion hr (mk_tests hr.aleph0_le i) fun s ↦ he _ s.property.1
  let V (i : Index κ) := D i \ E i
  have hv (i) : V i ∈ p.val := mem_of_almost (p := p) (hd i) ((hs i).mono
    fun _ h ↦ Classical.byContradiction fun hn ↦ h.2 ⟨h.1, hn⟩)
  refine ⟨V, hv, fun s h x hx ↦ ?_⟩
  have hx' : ∀ a ∈ s, x ∈ V a := mem_iInter₂.mp hx
  let i := s.max' h
  have ht : s ∈ tests i := ⟨h, fun a ha ↦ Finset.le_max' s a ha⟩
  by_contra hn
  exact (hx' i (s.max'_mem h)).2 (mem_iUnion.mpr
    ⟨⟨s, ht⟩, mem_iInter₂.mpr (fun a ha ↦ (hx' a ha).1), hn⟩)

end TopologyByExample.WeakPPoints
