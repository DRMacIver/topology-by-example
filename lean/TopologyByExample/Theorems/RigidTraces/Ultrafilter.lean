/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.RigidTraces.Meeting
public import TopologyByExample.Theorems.RigidTraces.Shells
public import TopologyByExample.Theorems.BooleanLuzin.Basic

/-!
# Remote choices at points of Baire space

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.RigidTraces

/-- A free ultrafilter on the shell indices. -/
abbrev Free := {r : Ultrafilter ℕ // (r : Filter ℕ) ≤ atTop}

/-- The clopen selections inside each shell have large finite intersections. -/
theorem selections (x : Branch) {I : Type*} (D : I → Set Branch)
    (hd : ∀ i, IsOpen (D i) ∧ Dense (D i)) :
    ∃ V : I → Set Branch, (∀ i, IsOpen (V i) ∧ closure (V i) ⊆ insert x (D i)) ∧
      ∀ (s : Finset I) n, s.card ≤ n → ∃ z ∈ shell x n, ∀ i ∈ s, z ∈ V i := by
  choose W hw hm using fun n ↦ simultaneous cells cells_clopen cells_refine
    (clopen_shell x n).2 (nonempty_shell x n) D hd n
  refine ⟨fun i ↦ ⋃ n, W n i, fun i ↦ ⟨isOpen_iUnion fun n ↦ (hw n i).1.2, ?_⟩, ?_⟩
  · refine (closure_shells (x := x) (U := fun n ↦ W n i)
      (fun n ↦ (hw n i).1.1) (fun n ↦ (hw n i).2.trans inter_subset_left)).trans ?_
    exact insert_subset_insert (iUnion_subset fun n ↦ (hw n i).2.trans inter_subset_right)
  intro s n h
  obtain ⟨z, hz, h⟩ := hm n s h
  exact ⟨z, hz, fun i hi ↦ mem_iUnion.mpr ⟨n, h i hi⟩⟩

/-- A union of shells indexed by a set of natural numbers. -/
def shells (x : Branch) (a : Set ℕ) := ⋃ n ∈ a, shell x n

theorem open_shells (x : Branch) (a : Set ℕ) : IsOpen (shells x a) :=
  isOpen_biUnion fun n _ ↦ (clopen_shell x n).2

/-- A direction with prescribed shell ultrafilter, avoiding the closure
of each nowhere dense set off the central point. -/
structure Choice (x : Branch) (r : Free) where
  /-- Point ultrafilter. -/
  point : Ultrafilter Branch
  /-- It contains every residual set. -/
  avoids : (point : Filter Branch) ≤ residual Branch
  /-- It follows the prescribed shell indices. -/
  controls : ∀ a ∈ r.val, shells x a ∈ point
  /-- An accepted test that avoids a given nowhere dense set off x. -/
  remote : ∀ D : Set Branch, IsOpen D → Dense D →
    ∃ V ∈ point, IsOpen V ∧ closure V ⊆ insert x D

/-- Such a choice exists at every point for every free ultrafilter. -/
theorem choice_exists (x : Branch) (r : Free) : Nonempty (Choice x r) := by
  classical
  let I := {D : Set Branch // IsOpen D ∧ Dense D}
  obtain ⟨V, hv, hm⟩ := selections x (fun i : I ↦ i.val) (fun i ↦ i.property)
  let J := Finset I × {a : Set ℕ // a ∈ r.val}
  let B (t : J) := shells x t.2.val ∩ ⋂ i ∈ t.1, V i
  let F (t : J) := residual Branch ⊓ 𝓟 (B t)
  have hd : Directed (· ≥ ·) F := by
    intro a b
    let t : J := (a.1 ∪ b.1, ⟨a.2.val ∩ b.2.val, inter_mem a.2.property b.2.property⟩)
    have le (u : J) (hs : u.1 ⊆ t.1) (ha : t.2.val ⊆ u.2.val) : F t ≤ F u := by
      refine inf_le_inf_left _ (principal_mono.mpr ?_)
      rintro z ⟨hz, hm⟩
      obtain ⟨n, hn, hx⟩ := mem_iUnion₂.mp hz
      exact ⟨mem_iUnion₂.mpr ⟨n, ha hn, hx⟩, mem_iInter₂.mpr fun i hi ↦
        mem_iInter₂.mp hm i (hs hi)⟩
    exact ⟨t, le a Finset.subset_union_left inter_subset_left,
      le b Finset.subset_union_right inter_subset_right⟩
  have : NeBot (⨅ t, F t) := by
    refine iInf_neBot_of_directed hd fun t ↦ inf_principal_neBot_iff.mpr fun D hD ↦ ?_
    obtain ⟨n, hn, hs⟩ := Filter.nonempty_of_mem
      (inter_mem t.2.property (r.property (Ici_mem_atTop t.1.card)))
    obtain ⟨z, hz, hm⟩ := hm t.1 n hs
    have ho : IsOpen (B t) := (open_shells _ _).inter
      (isOpen_biInter_finset fun i _ ↦ (hv i).1)
    obtain ⟨y, hy, hD'⟩ := (dense_of_mem_residual hD).inter_open_nonempty _ ho
      ⟨z, mem_iUnion₂.mpr ⟨n, hn, hz⟩, mem_iInter₂.mpr hm⟩
    exact ⟨y, hD', hy⟩
  let p := Ultrafilter.of (⨅ t, F t)
  have h (t : J) : (p : Filter Branch) ≤ residual Branch ∧ B t ∈ p := by
    have hh : (p : Filter Branch) ≤ F t := (Ultrafilter.of_le _).trans (iInf_le _ _)
    exact ⟨(le_inf_iff.mp hh).1, le_principal_iff.mp (le_inf_iff.mp hh).2⟩
  refine ⟨p, (h (∅, ⟨univ, univ_mem⟩)).1, ?_, ?_⟩
  · exact fun a ha ↦ mem_of_superset (h (∅, ⟨a, ha⟩)).2 inter_subset_left
  intro D ho hd
  let i : I := ⟨D, ho, hd⟩
  exact ⟨V i, mem_of_superset (h ({i}, ⟨univ, univ_mem⟩)).2
    (fun z hz ↦ mem_iInter₂.mp hz.2 i (Finset.mem_singleton_self _)), hv i⟩

end TopologyByExample.RigidTraces
