/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CrowdedAlgebra
public import TopologyByExample.Theorems.DenseSets
public import Mathlib.Topology.ExtremallyDisconnected
public import Mathlib.Topology.Separation.CompletelyRegular
import Mathlib.Tactic.TypeStar

/-!
# Maximal clopen bases give irresolvable refinements

For a maximal Boolean algebra of sets without finite nonempty members,
the associated topology is extremally disconnected. Under T₁, every
dense set has dense interior. In particular the nonempty space admits
no pair of disjoint dense sets.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.CrowdedAlgebra

variable {X : Type*} [TopologicalSpace X] {B : Set (Set X)}

/-- All nonempty open sets are infinite. -/
theorem Good.infinite_of_open (h : Good B) (hb : IsTopologicalBasis B) {U : Set X}
    (ho : IsOpen U) (hn : U.Nonempty) : U.Infinite := by
  obtain ⟨x, hx⟩ := hn
  obtain ⟨V, hv, hxv, hs⟩ := hb.exists_subset_of_mem_open hx ho
  exact (h.infinite hv ⟨x, hxv⟩).mono hs

/-- The closure of an open set can be adjoined, so it is already clopen. -/
theorem extremallyDisconnected (h : Maximal Good B) (hb : IsTopologicalBasis B) :
    ExtremallyDisconnected X where
  open_closure U ho := by
    apply hb.isOpen
    refine mem_of_traces h ?_ fun V hv ↦
      h.1.infinite_of_open hb ((hb.isOpen hv).inter isClosed_closure.isOpen_compl)
    rintro V hv ⟨x, hx, ha⟩
    exact (h.1.infinite_of_open hb ((hb.isOpen hv).inter ho)
      (mem_closure_iff.mp ha V (hb.isOpen hv) hx)).mono
      (show V ∩ U ⊆ V ∩ closure U from fun _ hv ↦ ⟨hv.1, subset_closure hv.2⟩)

private theorem infinite_trace [T1Space X] (h : Good B) (hb : IsTopologicalBasis B)
    {U A : Set X} (hu : IsOpen U) (hn : U.Nonempty) (hd : Dense A) :
    (U ∩ A).Infinite := by
  intro hf
  obtain ⟨x, ⟨hx, hx'⟩, ha⟩ := hd.inter_open_nonempty _ (hu.sdiff hf.isClosed)
    ((h.infinite_of_open hb hu hn).sdiff hf).nonempty
  exact hx' ⟨hx, ha⟩

/-- No dense set can have an interior missing a nonempty open set. -/
theorem dense_interior [T1Space X] (h : Maximal Good B) (hb : IsTopologicalBasis B)
    {A : Set X} (ha : Dense A) : Dense (interior A) := by
  refine dense_iff_inter_open.mpr fun U hu hn ↦ ?_
  by_contra hm
  have hcomp : Dense (U ∩ A)ᶜ := by
    rw [← interior_eq_empty_iff_dense_compl, interior_inter, hu.interior_eq]
    exact not_nonempty_iff_eq_empty.mp hm
  have hmem : U ∩ A ∈ B := by
    refine mem_of_traces h ?_ fun V hv hn ↦
      infinite_trace h.1 hb (hb.isOpen hv) (hn.mono inter_subset_left) hcomp
    intro V hv hn
    rw [← inter_assoc] at hn ⊢
    exact infinite_trace h.1 hb ((hb.isOpen hv).inter hu) (hn.mono inter_subset_left) ha
  obtain ⟨x, hx⟩ := ha.inter_open_nonempty U hu hn
  have hs : U ∩ A ⊆ interior A := (hb.isOpen hmem).subset_interior_iff.mpr inter_subset_right
  exact hm ⟨x, hx.1, hs hx⟩

/-- The space is irresolvable whenever it is nonempty and T₁. -/
theorem not_resolvable [Nonempty X] [T1Space X] (h : Maximal Good B) (hb : IsTopologicalBasis B) :
    ¬ ResolvableSpace X := by
  rintro ⟨A, C, ha, hc, hd⟩
  obtain ⟨x, hx, hx'⟩ := hc.inter_open_nonempty _ isOpen_interior (dense_interior h hb ha).nonempty
  exact disjoint_left.mp hd (interior_subset hx) hx'

end TopologyByExample.CrowdedAlgebra
