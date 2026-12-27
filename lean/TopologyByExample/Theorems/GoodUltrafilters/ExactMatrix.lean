/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.GoodUltrafilters.LiftFilter
public import TopologyByExample.Theorems.WeakPPoints.Active
public import TopologyByExample.Theorems.Consolidated.GeneralLayer033

/-!
# Exact independent matrices from independent functions

For the identity hat a row can simply record which labels belong to the
tag. The error bound is then strictly less than one, and the free
coordinate keeps every row independent of the starting filter.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Cardinal hiding univ
open Set Function Order

namespace TopologyByExample.WeakPPoints

open Filter

namespace Lifting

open OpenProblems.Solutions.TbeOp0375

variable {X Y : Type}

/-- Read the tags of independent functions on the free coordinate. -/
def matrix (m : X → X) (d : Set X → X → Finset X) : Matrix (Set X) X X X :=
  ⟨fun i x ↦ d i (m x), fun i a ↦ {x | a ∈ d i (m x)}⟩

variable {π : X → Y} {r : Ultrafilter Y} {j : X → Finset X}
  {m : X → X} {d : Set X → X → Finset X}

/-- The starting filter preserves independence on all rows. -/
theorem active (h : ∀ y z t, ∃ x, π x = y ∧ m x = z ∧ j x = t) (hd : FunIndependent d) :
    (matrix m d).Active id (start π r j) univ := by
  intro D _ g
  apply inf_principal_neBot_iff.mpr
  intro U hu
  obtain ⟨z, hz⟩ := hd D fun i ↦ (g i).tag
  obtain ⟨x, hx, he⟩ := free h hu z
  refine ⟨x, hx, fun i hi ↦ ?_⟩
  have ht : d i (m x) = (g i).tag := he ▸ hz i hi
  refine ⟨ht, fun a ha ↦ ?_⟩
  change a ∈ d i (m x)
  rw [ht]
  exact (g i).valid _ (Finset.Subset.refl _) ⟨a, ha⟩ ha

/-- Independent rows with no exceptional points. -/
theorem independent {F : Filter X} (h : (matrix m d).Active id F univ) :
    (matrix m d).Independent 1 id := by
  constructor
  · intro D g
    have hn := h D (subset_univ _) g
    have hb := Filter.nonempty_of_mem (f := F ⊓ 𝓟 ((matrix m d).box D g))
      (mem_inf_of_right (mem_principal_self _))
    exact Cardinal.one_le_iff_ne_zero.mpr (mk_ne_zero_iff.mpr hb.to_subtype)
  · intro i s _
    refine Below.mono (t := (∅ : Set X)) (by simp [Below]) ?_
    rintro x ⟨hx, hn⟩
    exact (hn (fun _ ha ↦ hx _ ha)).elim

end Lifting

end TopologyByExample.WeakPPoints
