/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HlcDimension.QuasiCover
public import TopologyByExample.Theorems.HlcDimension.Accumulation
import Mathlib.Tactic.TypeStar

/-!
# Quasi-components of subspaces are connected

If a quasi-component splits, take an open connected neighborhood G
representing one side near the chosen point. Add the components of
the open partition off the quasi-component which touch G. The
no-accumulation lemma makes this enlargement relatively clopen on
the original subspace, contradicting the choice of quasi-component.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.HlcDimension

open TopologicalSpace
open scoped Function
open Filter

variable {X : Type*} [TopologicalSpace X] {A B U V : Set X} {x y : X}

variable [LocallyConnectedSpace X]

/-- The part of an open set whose components meet G. -/
private def reach (G O : Set X) : Set X :=
  {z ∈ O | (connectedComponentIn O z ∩ G).Nonempty}

omit [LocallyConnectedSpace X] in
private theorem component_reach (hx : x ∈ reach A B) :
    connectedComponentIn B x ⊆ reach A B := by
  intro y hy
  exact ⟨connectedComponentIn_subset _ _ hy, connectedComponentIn_eq hy ▸ hx.2⟩

private theorem open_reach (hb : IsOpen B) : IsOpen (reach A B) := by
  refine isOpen_iff_mem_nhds.mpr fun x hx ↦ ?_
  exact mem_of_superset (connectedComponentIn_mem_nhds (hb.mem_nhds hx.1)) (component_reach hx)

omit [LocallyConnectedSpace X] in
private theorem connected_reach (ha : IsConnected A) (B : Set X) :
    IsConnected (A ∪ reach A B) :=
  connected_adjoin ha fun _ hz ↦ ⟨_, isConnected_connectedComponentIn_iff.mpr hz.1,
    mem_connectedComponentIn hz.1, component_reach hz, hz.2⟩

private theorem closure_reach (hb : IsOpen B) (hx : x ∈ B)
    (he : x ∈ closure (A ∪ reach A B)) : x ∈ reach A B := by
  obtain ⟨y, hy, hm⟩ := mem_closure_iff.mp he _ hb.connectedComponentIn
    (mem_connectedComponentIn hx)
  refine ⟨hx, ?_⟩
  rcases hm with h | h
  · exact ⟨y, hy, h⟩
  · rw [connectedComponentIn_eq hy]
    exact h.2

omit [LocallyConnectedSpace X] in
private theorem closure_misses (h : Hereditary X) (ha : IsConnected A)
    {W : ℕ → Set X} (ho : ∀ i, IsOpen (W i))
    (hd : Pairwise fun i j ↦ Disjoint (W i) (W j))
    (hxa : x ∉ closure A) (hx : ∀ i, x ∉ closure (W i)) :
    x ∉ closure (reach A (⋃ i, W i)) := by
  refine h.no_limit (connected_reach ha _) hxa ?_
  intro y hy
  obtain ⟨i, hi⟩ := mem_iUnion.mp hy.1
  refine ⟨_, ho i, hi, hx i, fun z hz ↦ ?_⟩
  obtain ⟨j, hj⟩ := mem_iUnion.mp hz.2.1
  by_cases he : i = j
  · exact he.symm ▸ hj
  obtain ⟨w, hw, hw'⟩ := mem_closure_iff.mp hz.1 _ (ho j) hj
  exact (disjoint_left.mp (hd he) hw' hw).elim

variable [SecondCountableTopology X]

private theorem extend_trace (h : Hereditary X) (hx : x ∈ A)
    (hu : Trace (quasi A x) U) (hxu : x ∈ U) :
    ∃ V : Set X, Trace A V ∧ x ∈ V ∧ V ∩ quasi A x ⊆ U := by
  obtain ⟨W, ho, hd, hs, he⟩ := quasi_cover hx
  let O := ⋃ i, W i
  let G := connectedComponentIn U x
  have hg : IsConnected G := isConnected_connectedComponentIn_iff.mpr hxu
  have hg' : IsOpen G := hu.1.connectedComponentIn
  have hO : IsOpen O := isOpen_iUnion ho
  refine ⟨G ∪ reach G O, ⟨hg'.union (open_reach hO), ?_⟩,
    Or.inl (mem_connectedComponentIn hxu), ?_⟩
  · rintro y ⟨hy, hya⟩
    by_cases hm : y ∈ quasi A x
    · have hc : y ∈ closure G := by
        by_contra hn
        rw [closure_union] at hy
        exact closure_misses h hg ho hd hn
          (fun i h' ↦ disjoint_left.mp (he i) h' hm) (hy.resolve_left hn)
      have hyu := hu.2 ⟨closure_mono (connectedComponentIn_subset U x) hc, hm⟩
      exact Or.inl (mem_component_of_closure hc hyu)
    · exact Or.inr (closure_reach hO (hs ⟨hya, hm⟩) hy)
  · rintro y ⟨hy | hy, hym⟩
    · exact connectedComponentIn_subset _ _ hy
    obtain ⟨i, hi⟩ := mem_iUnion.mp hy.1
    exact (disjoint_left.mp (he i) (subset_closure hi) hym).elim

variable [CompletelyNormalSpace X]

/-- The quasi-component of any point in any subspace is connected. -/
theorem Hereditary.quasi_connected (h : Hereditary X) (hx : x ∈ A) :
    IsConnected (quasi A x) := by
  refine ⟨⟨x, mem_quasi hx⟩, preconnected_of_linked (mem_quasi hx) ?_⟩
  intro y hy U hu hxu
  obtain ⟨V, hv, hxv, hs⟩ := extend_trace h hx hu hxu
  exact hs ⟨hy.2 V hv hxv, hy⟩

/-- A clopen trace witnesses any failure of two points of a subspace
to lie together in a connected subset. -/
theorem Hereditary.component (h : Hereditary X) (hx : x ∈ A) (hy : y ∈ A)
    (hl : Linked A x y) : y ∈ connectedComponentIn A x :=
  (h.quasi_connected hx).2.subset_connectedComponentIn (mem_quasi hx)
    (fun _ hm ↦ hm.1) ⟨hy, hl⟩

end TopologyByExample.HlcDimension
