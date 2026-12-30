/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ClopenRefinementCuts
public import TopologyByExample.Spaces.ClopenRefinementCylinders

/-!
# Transfinite iteration of the clopen cuts

At stage `j`, the topology used to compute the cut has exactly the earlier stage
coordinates active. The new coordinate inherits the finite refinement property
from the preceding topology.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Topology

namespace TopologyByExample.ClopenRefinement

variable {I J X : Type*} [LinearOrder J] {a : I → X → Bool} {t f : J → X → Bool}

/-- A cylinder uses only finitely many stages, so it already appears when its
last active coordinate has been added. -/
theorem Refines.limit {L : Set J} (hl : IsLowerSet L)
    (h : ∀ j ∈ L, Refines a t f (Iic j)) : Refines a t f L := by
  rintro U ho ⟨x, hx⟩
  obtain ⟨F, G, hg, hs⟩ := exists_basic ho hx
  by_cases hn : G.Nonempty
  · let j := G.max' hn
    have hj : j ∈ L := hg (G.max'_mem hn)
    have hg' : ↑G ⊆ Iic j := fun i hi ↦ G.le_max' i hi
    obtain ⟨F', G', p, q, hg'', hs'⟩ := h j hj _ (basic_open a f F hg' x)
      ⟨x, mem_basic a f F _ x⟩
    exact ⟨F', G', p, q, fun _ hi ↦ hl (hg'' hi) hj, hs'.trans hs⟩
  · refine ⟨F, G, fun i ↦ a i x, fun j ↦ f j x, hg, fun _ hy ↦ hs ⟨hy.1, ?_⟩⟩
    exact fun j hj ↦ (hn ⟨j, hj⟩).elim

/-- Adjoining the cut preserves refinement by the original cylinders. -/
theorem Refines.step {j : J} {A B : Set X}
    (h : Refines a t f (Iio j))
    (he : f j = @cut X (stage a f (Iio j)) A B (t j)) :
    Refines a t f (Iic j) := by
  let := stage a f (Iio j)
  rintro U ho ⟨x, hx⟩
  obtain ⟨F, G, hg, hs⟩ := exists_basic ho hx
  have hg' : ↑(G.erase j) ⊆ Iio j := by
    intro k hk
    obtain ⟨hne, hmem⟩ := Finset.mem_erase.mp hk
    exact lt_of_le_of_ne (hg hmem) hne
  have hcut : ∃ V ⊆ basic a f F (G.erase j) x, IsOpen V ∧ V.Nonempty ∧
      ∀ y ∈ V, t j y = f j x → f j y = f j x := by
    rw [he]
    exact cut_refines A B (t j) (basic_open a f F hg' x) (mem_basic a f F _ x)
  obtain ⟨V, hv, hvopen, hvne, hc⟩ := hcut
  obtain ⟨F', G', p, q, hg'', hs'⟩ := h V hvopen hvne
  refine ⟨F', insert j G', p, update q j (f j x), ?_, fun y hy ↦ ?_⟩
  · rw [Finset.coe_insert]
    exact insert_subset (mem_Iic.mpr le_rfl) (hg''.trans Iio_subset_Iic_self)
  · have hy' : y ∈ V := by
      refine hs' ⟨hy.1, fun k hk ↦ ?_⟩
      have hne : k ≠ j := (show k < j from hg'' hk).ne
      exact (hy.2 k (Finset.mem_insert_of_mem hk)).trans (update_of_ne hne _ _)
    refine hs ⟨(hv hy').1, fun k hk ↦ ?_⟩
    by_cases hkj : k = j
    · subst k
      exact hc y hy' (by simpa only [update_self] using hy.2 j (Finset.mem_insert_self _ _))
    · exact (hv hy').2 k (Finset.mem_erase.mpr ⟨hkj, hk⟩)

variable [WellFoundedLT J] (a : I → X → Bool) (t : J → X → Bool)
  (request : J → Set X × Set X)

/-- Each stage uses the scheduled pair and its own fresh auxiliary bit. -/
noncomputable def activate : J → X → Bool :=
  wellFounded_lt.fix (C := fun _ : J ↦ X → Bool) fun j prev ↦
    let earlier := fun k ↦ if h : k < j then prev k h else fun _ ↦ false
    @cut X (stage a earlier (Iio j)) (request j).1 (request j).2 (t j)

/-- The recursion equation expressed in the topology of the earlier coordinates. -/
theorem activate_eq (j : J) :
    activate a t request j = @cut X (stage a (activate a t request) (Iio j))
      (request j).1 (request j).2 (t j) := by
  let earlier := fun k ↦ if _ : k < j then activate a t request k else fun _ ↦ false
  have he : EqOn earlier (activate a t request) (Iio j) := by
    intro k hk
    exact dite_eq_left hk
  rw [← stage_congr a he]
  unfold activate
  rw [WellFounded.fix_eq]
  rfl

/-- The final topology still has refinements by cylinders from the original bits. -/
theorem refines_activate : Refines a t (activate a t request) univ := by
  refine Refines.limit isLowerSet_univ fun j _ ↦ ?_
  exact wellFounded_lt.induction (C := fun k ↦ Refines a t (activate a t request) (Iic k))
    j fun k ih ↦ (Refines.limit (IsLowerSet.Iio k) ih).step (activate_eq a t request k)

end TopologyByExample.ClopenRefinement
