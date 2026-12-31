/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FilterWords.Character
public import TopologyByExample.Theorems.FilterWords.Predecessors
public import TopologyByExample.Theorems.DenseSets
public import Mathlib.Topology.ExtremallyDisconnected

/-!
# Two obstructions from the first two levels

The first level is nowhere dense without being closed. Taking one
child cone at each first-level word gives an open set whose closure
contains the root but misses the entire first level.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.FilterTree

variable {ι : Type} {F : Filter ι}

/-- For a proper filter, the first level is nowhere dense but not closed. -/
theorem not_nodec [F.NeBot] : ¬ NodecSpace (Tree F) := by
  let D := {s : Tree F | List.length s = 1}
  have hd : IsNowhereDense D := by
    have hsub : closure D ⊆ {s : Tree F | List.length s < 2} :=
      closure_minimal (fun _ he ↦ lt_of_eq_of_lt he (by decide)) (closed_short 2)
    refine eq_empty_iff_forall_notMem.mpr fun s hs ↦ ?_
    obtain ⟨a,ha⟩ := child_in_open isOpen_interior hs
    obtain ⟨b,hb⟩ := child_in_open isOpen_interior ha
    have ht : List.length s + 1 + 1 < 2 := hsub (interior_subset hb)
    omega
  intro h
  let s : Tree F := []
  have hs : s ∈ Dᶜ := Nat.zero_ne_one
  obtain ⟨a,ha⟩ := child_in_open (h D hd).isOpen_compl hs
  exact ha rfl

/-- The closure of the union of one chosen child cone at each
first-level word fails to be open. -/
theorem not_extremal [F.NeBot] (h : OmitsPoints F) :
    ¬ ExtremallyDisconnected (Tree F) := by
  have : Nonempty ι := Filter.nonempty_of_neBot F
  let a := Classical.arbitrary ι
  let s : Tree F := []
  let U := ⋃ i, cone (ext a (ext i s))
  have ho : IsOpen U := isOpen_iUnion fun _ ↦ isOpen_cone _
  have hs : s ∈ closure U := by
    refine mem_closure_iff.mpr fun V hv hm ↦ ?_
    obtain ⟨i,hi⟩ := (isOpen_iff.mp hv s hm).exists
    exact ⟨_,hi (ext_mem_cone a _),mem_iUnion.mpr ⟨i,self_mem_cone _⟩⟩
  intro hd
  obtain ⟨i,hi⟩ := child_in_open (hd.open_closure U ho) hs
  obtain ⟨z,hz,hu⟩ := mem_closure_iff.mp hi _ (isOpen_star (ext i s) (h a)) (centre _ _)
  obtain ⟨j,hj⟩ := mem_iUnion.mp hu
  have he : i = j := eq_of_mem_cone_ext (star_subset_cone _ _ hz)
    (cone_subset (ext_mem_cone _ _) hj)
  subst j
  rcases hz with rfl | hm
  · exact self_notMem_cone_ext _ _ hj
  obtain ⟨b,hb,hz⟩ := mem_iUnion₂.mp hm
  exact hb (eq_of_mem_cone_ext hz hj)

end TopologyByExample.FilterTree
