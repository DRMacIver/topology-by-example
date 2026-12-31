/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Independence.EnvelopeColumns

/-!
# The topology of the enlargement

The selected columns are a clopen subbase. Maximality adds any column
whose value at a point can be enforced by one extra bit locally, away
from a small set of exceptional rows.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.Independence

open Cardinal hiding univ

namespace CccEnvelope

variable {Y : Type} [TopologicalSpace Y] [UltranormalSpace Y] [Uncountable Y]

/-- The selected columns and their complements generate the topology. -/
instance : TopologicalSpace (Space Y) where
  IsOpen U := ∀ x ∈ U, ∃ t : Finset (Column Y), (t : Set (Column Y)) ⊆ family Y ∧ cell x t ⊆ U
  isOpen_univ := fun _ _ ↦ ⟨∅, by simp, subset_univ _⟩
  isOpen_inter := by
    intro U V hu hv x hx
    obtain ⟨s, hs, h⟩ := hu x hx.1
    obtain ⟨t, ht, h'⟩ := hv x hx.2
    refine ⟨s ∪ t, ?_, fun _ hz ↦ ⟨h ?_, h' ?_⟩⟩
    · simpa only [Finset.coe_union] using union_subset hs ht
    · exact fun i hi ↦ hz i (Finset.mem_union_left _ hi)
    exact fun i hi ↦ hz i (Finset.mem_union_right _ hi)
  isOpen_sUnion := by
    intro S hs x hx
    obtain ⟨U, hu, hx⟩ := mem_sUnion.mp hx
    obtain ⟨t, ht, h⟩ := hs U hu x hx
    exact ⟨t, ht, h.trans (subset_sUnion_of_mem hu)⟩

theorem cell_inside {U : Set (Space Y)} (hu : IsOpen U) {x : Space Y} (hx : x ∈ U) :
    ∃ t : Finset (Column Y), (t : Set (Column Y)) ⊆ family Y ∧ cell x t ⊆ U :=
  hu x hx

theorem clopen_side {i : Column Y} (hi : i ∈ family Y) : IsClopen (side i) := by
  have hs : (↑({i} : Finset (Column Y)) : Set (Column Y)) ⊆ family Y := by simpa
  constructor
  · refine isOpen_compl_iff.mp ?_
    intro x hx
    exact ⟨{i}, hs, fun _ hz h ↦ hx ((hz i (Finset.mem_singleton_self _)).mp h)⟩
  intro x hx
  exact ⟨{i}, hs, fun _ hz ↦ (hz i (Finset.mem_singleton_self _)).mpr hx⟩

private theorem trace_cell (x : Space Y) (t : Finset (Column Y))
    (ht : (t : Set (Column Y)) ⊆ family Y) : IsOpen (base ⁻¹' cell x t) := by
  have he : base ⁻¹' cell x t = ⋂ i ∈ t, {y | y ∈ trace i ↔ x ∈ side i} := by
    ext y
    simp [cell, base_side]
  rw [he]
  apply isOpen_biInter_finset
  intro i hi
  have hc := (trace_spec (good.valid i (ht hi))).1
  by_cases h : x ∈ side i
  · simpa [h] using hc.isOpen
  simpa [h, compl_def] using hc.isClosed.isOpen_compl

theorem continuous_base : Continuous (base (Y := Y)) := by
  refine continuous_def.mpr fun U hu ↦ isOpen_iff_forall_mem_open.mpr fun y hy ↦ ?_
  obtain ⟨t, ht, he⟩ := cell_inside hu hy
  exact ⟨_, preimage_mono he, trace_cell _ _ ht, fun _ _ ↦ Iff.rfl⟩

/-- The maximal family accepts any locally enforceable column. -/
theorem add_column {i : Column Y} (hi : Valid i)
    (hl : ∀ x : Space Y, ∃ (b : Bool) (U : Set (Space Y)) (K : Set (Row Y)),
      IsOpen U ∧ x ∈ U ∧ Few K ∧ (b = true ↔ x ∈ side i) ∧
        ∀ d ∉ K, extra d ∈ U → label d i = b → (extra d ∈ side i ↔ x ∈ side i)) :
    i ∈ family Y := by
  classical
  by_contra hn
  have hg : Good (insert i (family Y)) := by
    constructor
    · rintro j (rfl | hj)
      exacts [hi, good.valid _ hj]
    intro x t ht
    obtain ⟨b, U, K, ho, hx, hk, hb, hu⟩ := hl x
    obtain ⟨r, hr, hs⟩ := cell_inside ho hx
    have hsub : (↑(t.erase i ∪ r) : Set (Column Y)) ⊆ family Y := by
      intro j hj
      rcases Finset.mem_union.mp hj with hj | hj
      · obtain ⟨hne, hj⟩ := Finset.mem_erase.mp hj
        exact (ht hj).resolve_left hne
      exact hr hj
    obtain ⟨s, p, H, hf, hh, hp, he⟩ := good.pattern x _ hsub
    let q (j : Column Y) := if j = i then b else p j
    refine ⟨insert i s, q, H ∪ K, ?_, hh.union hk, ?_, ?_⟩
    · intro j hj
      rcases Finset.mem_insert.mp hj with hj | hj
      exacts [Or.inl hj, Or.inr (hf hj)]
    · intro j hj
      rcases Finset.mem_insert.mp hj with hj | hj
      · subst j
        simpa [q] using hb
      have hne : j ≠ i := fun h ↦ hn (h ▸ hf hj)
      simpa [q, hne] using hp j hj
    intro d hd hm
    have hold : extra d ∈ cell x (t.erase i ∪ r) := by
      refine he d (fun h ↦ hd (Or.inl h)) fun j hj ↦ ?_
      have hne : j ≠ i := fun h ↦ hn (h ▸ hf hj)
      simpa [q, hne] using hm j (Finset.mem_insert_of_mem hj)
    have hdu : extra d ∈ U := hs (fun j hj ↦ hold j (Finset.mem_union_right _ hj))
    intro j hj
    by_cases h : j = i
    · subst j
      exact hu d (fun h ↦ hd (Or.inr h)) hdu (by
        simpa [q] using hm i (Finset.mem_insert_self _ _))
    exact hold j (Finset.mem_union_left _ (Finset.mem_erase.mpr ⟨h, hj⟩))
  exact hn ((exists_maximal (Y := Y)).choose_spec.2 _ hg (subset_insert _ _) (mem_insert _ _))

/-- In particular, fewer than |Y| prescribed rows present no obstacle. -/
theorem add_small {i : Column Y} (hi : Valid i)
    (ha : Few (extra ⁻¹' pos i)) (hb : Few (extra ⁻¹' neg i)) :
    i ∈ family Y := by
  classical
  refine add_column hi fun x ↦
    ⟨decide (x ∈ side i), univ, _, isOpen_univ, mem_univ _, ha.union hb, decide_eq_true_iff, ?_⟩
  intro d hd _ hl
  have hn : extra d ∉ pos i := fun h ↦ hd (Or.inl h)
  have hm : extra d ∉ neg i := fun h ↦ hd (Or.inr h)
  simp [extra_side, hn, hm, hl]

end CccEnvelope

end TopologyByExample.Independence
