/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ConnectedCuts.LayerRequests

/-!
# The back-and-forth matching of two dense sets

Choose fresh pairs by recursion. Each endpoint request makes that port
appear by its scheduled time. Thus the projections of the resulting
sequence enumerate the two dense sets without repetitions.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.ConnectedCuts

open TopologicalSpace
open scoped Function

namespace Layers

/-- A matching between two copies of Baire space. -/
structure Matching where
  /-- Edges in order of insertion. -/
  edge : ℕ → X × X
  /-- No left endpoint is used twice. -/
  left_inj : Injective (fun n ↦ (edge n).1)
  /-- No right endpoint is used twice. -/
  right_inj : Injective (fun n ↦ (edge n).2)

/-- All port values already used on a specified side. -/
def used (n : ℕ) (prior : ∀ m, m < n → X × X) (side : X × X → X) : Set X :=
  range fun i : Fin n ↦ side (prior i.val i.isLt)

theorem used_finite (n : ℕ) (prior : ∀ m, m < n → X × X) (side : X × X → X) :
    (used n prior side).Finite := finite_range _

theorem inj_of_fresh (e : ℕ → X × X) (side : X × X → X)
    (h : ∀ n, side (e n) ∉ used n (fun m _ ↦ e m) side) :
    Injective (fun n ↦ side (e n)) := by
  intro i j he
  rcases lt_trichotomy i j with hij | hij | hji
  · exact (h j ⟨⟨i, hij⟩, he⟩).elim
  · exact hij
  · exact (h i ⟨⟨j, hji⟩, he.symm⟩).elim

variable {D E : Set X}

/-- The explicit invariants of the back-and-forth selection. -/
structure Selection (r : ℕ → Request D E) extends Matching where
  /-- The height tends to infinity. -/
  large : ∀ n, n ≤ height (edge n)
  /-- Left and right endpoints belong to the prescribed sets. -/
  mem : ∀ n, edge n ∈ D ×ˢ E
  /-- Every rectangle, left or right request is served by its deadline. -/
  meet : ∀ n, Fulfils (used n (fun m _ ↦ edge m) Prod.fst)
    (used n (fun m _ ↦ edge m) Prod.snd) (edge n) (r n)

theorem exists_selection (hd : Dense D) (he : Dense E) (r : ℕ → Request D E) :
    Nonempty (Selection r) := by
  let step (n : ℕ) (old : ∀ m, m < n → X × X) :=
    exists_edge hd he (used_finite n old Prod.fst) (used_finite n old Prod.snd) n (r n)
  let e : ℕ → X × X := wellFounded_lt.fix fun n old ↦ (step n old).choose
  have eq (n : ℕ) : e n = (step n (fun m _ ↦ e m)).choose := by
    conv_lhs =>
      unfold e
      rw [WellFounded.fix_eq]
  have hs (n : ℕ) := (step n (fun m _ ↦ e m)).choose_spec
  simp_rw [← eq] at hs
  exact ⟨⟨⟨e, inj_of_fresh e _ (fun n ↦ (hs n).1.1.2),
      inj_of_fresh e _ (fun n ↦ (hs n).1.2.2)⟩,
    fun n ↦ (hs n).2.1, fun n ↦ ⟨(hs n).1.1.1, (hs n).1.2.1⟩, fun n ↦ (hs n).2.2⟩⟩

variable {r : ℕ → Request D E}

theorem Selection.left_range (e : Selection r) (hr : Surjective r) :
    (range fun n ↦ (e.edge n).1) = D := by
  refine Subset.antisymm (range_subset_iff.mpr fun n ↦ (e.mem n).1) fun x hx ↦ ?_
  obtain ⟨n, hn⟩ := hr (.inl (.inl ⟨x, hx⟩))
  have h := e.meet n
  rw [hn, Fulfils] at h
  by_cases hm : x ∈ used n (fun m _ ↦ e.edge m) Prod.fst
  · obtain ⟨i, hi⟩ := hm
    exact ⟨i.val, hi⟩
  exact ⟨n, h hm⟩

theorem Selection.right_range (e : Selection r) (hr : Surjective r) :
    (range fun n ↦ (e.edge n).2) = E := by
  refine Subset.antisymm (range_subset_iff.mpr fun n ↦ (e.mem n).2) fun y hy ↦ ?_
  obtain ⟨n, hn⟩ := hr (.inl (.inr ⟨y, hy⟩))
  have h := e.meet n
  rw [hn, Fulfils] at h
  by_cases hm : y ∈ used n (fun m _ ↦ e.edge m) Prod.snd
  · obtain ⟨i, hi⟩ := hm
    exact ⟨i.val, hi⟩
  exact ⟨n, h hm⟩

end Layers

end TopologyByExample.ConnectedCuts
