/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DomainTheoryCore
public import Mathlib.Order.Filter.CountablyGenerated

/-!
# Countable pools of replies

The moves of a winning neighbourhood strategy on histories from D form
a neighbourhood base on D. The same conclusion follows from the weaker
requirement that every play visit each neighbourhood at least once.
If small parts of D are covered by countably many upper cones, we can
replace replies in D by points below them and use a countable pool.

The finite history and play arguments adapt
TopologyByExample.Theorems.PointGames.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.ScottGame

variable {X : Type*} [TopologicalSpace X]

/-- Strategy in the point game, specified on all finite histories. -/
abbrev Moves (X : Type*) := (n : ℕ) → (Fin n → X) → Set X

/-- Histories of points drawn from D, including the empty history. -/
abbrev Hist (D : Set X) := Σ n : ℕ, Fin n → D

/-- The move at a finite history of points of D. -/
def playAt (u : Moves X) {D : Set X} (i : Hist D) : Set X :=
  u i.1 (Subtype.val ∘ i.2)

/-- Moves supply a neighbourhood base on every trace. -/
structure TraceBases (x : X) (u : Moves X) : Prop where
  mem : ∀ n h, u n h ∈ 𝓝 x
  refines : ∀ D : Set X, ∀ V ∈ 𝓝 x, ∃ i : Hist D, playAt u i ∩ D ⊆ V

variable {x : X} {u : Moves X}

/-- Playing in the difference would miss the neighbourhood forever. -/
theorem traceBases_of_hits (hu : ∀ n h, u n h ∈ 𝓝 x)
    (hw : ∀ s : ℕ → X, (∀ n, s n ∈ u n (fun i ↦ s i)) →
      ∀ V ∈ 𝓝 x, ∃ n, s n ∈ V) : TraceBases x u := by
  refine ⟨hu, fun D V hv ↦ ?_⟩
  by_contra! hn
  have step (n : ℕ) (h : Fin n → D) :
      ∃ y : D, y.val ∈ u n (Subtype.val ∘ h) ∧ y.val ∉ V := by
    obtain ⟨y, ⟨hy, hd⟩, hy'⟩ := not_subset.mp (hn ⟨n, h⟩)
    exact ⟨⟨y, hd⟩, hy, hy'⟩
  choose f hf using step
  let F (n : ℕ) (a : ∀ i < n, D) := f n fun i ↦ a i i.isLt
  let s := Nat.lt_wfRel.wf.fix F
  have he (n : ℕ) : s n = f n (fun i ↦ s i) := WellFounded.fix_eq _ _ _
  have hs (n : ℕ) : (s n).val ∈ u n (fun i ↦ (s i).val) ∧ (s n).val ∉ V := by
    rw [he n]
    exact hf n (fun i ↦ s i)
  obtain ⟨n, h⟩ := hw (fun n ↦ (s n).val) (fun n ↦ (hs n).1) V hv
  exact (hs n).2 h

/-- It suffices to have a winning strategy at one specified point. -/
theorem traceBases_of_winning (hu : ∀ n h, u n h ∈ 𝓝 x)
    (hw : ∀ s : ℕ → X, (∀ n, s n ∈ u n (fun i ↦ s i)) → Tendsto s atTop (𝓝 x)) :
    TraceBases x u :=
  traceBases_of_hits hu fun s hs _ hv ↦ ((hw s hs).eventually (eventually_mem_set.mpr hv)).exists

omit [TopologicalSpace X] in
/-- Close the empty pool under all enumerated replies to all finite
histories drawn from the pool. -/
private theorem pool (r : (n : ℕ) → (Fin n → X) → ℕ → X) :
    ∃ R : Set X, R.Countable ∧ ∀ h : Hist R, ∀ j, r h.1 (Subtype.val ∘ h.2) j ∈ R := by
  let extra (D : Set X) := ⋃ h : Hist D, range (r h.1 (Subtype.val ∘ h.2))
  let L : ℕ → Set X := Nat.rec ∅ (fun _ D ↦ D ∪ extra D)
  have hm : Monotone L := monotone_nat_of_le_succ fun _ ↦ subset_union_left
  have hc (n : ℕ) : (L n).Countable := by
    induction n with
    | zero => exact countable_empty
    | succ n ih =>
      have := ih.to_subtype
      exact ih.union (countable_iUnion fun _ ↦ countable_range _)
  refine ⟨⋃ n, L n, countable_iUnion hc, ?_⟩
  rintro ⟨n, h⟩ j
  choose i hi using fun a ↦ mem_iUnion.mp (h a).property
  let k := Finset.univ.sup i
  have hk (a : Fin n) : i a ≤ k := Finset.le_sup (Finset.mem_univ a)
  let h' : Fin n → L k := fun a ↦ ⟨(h a).val, hm (hk a) (hi a)⟩
  exact mem_iUnion.mpr ⟨k + 1, Or.inr (mem_iUnion.mpr ⟨⟨n, h'⟩, mem_range_self j⟩)⟩

/-- To test the neighbourhoods on D we only need countably many histories.
The replies in the auxiliary pool may lie outside D. -/
theorem TraceBases.countable_trace (h : TraceBases x u) (D : Set X)
    (cover : ∀ U ∈ 𝓝 x, ∃ V ∈ 𝓝 x, ∃ z : ℕ → X, (∀ n, z n ∈ U) ∧
      ∀ y ∈ V ∩ D, ∃ n, SpecLE (z n) y) : (𝓝[D] x).IsCountablyGenerated := by
  choose V hv z hz hl using fun n a ↦ cover _ (h.mem n a)
  obtain ⟨R, hc, hr⟩ := pool z
  have : Countable R := hc.to_subtype
  let B (i : Hist R) := V i.1 (Subtype.val ∘ i.2) ∩ D
  suffices (𝓝[D] x).HasBasis (fun _ ↦ True) B from this.isCountablyGenerated
  rw [hasBasis_iff]
  intro T
  refine ⟨fun ht ↦ ?_, fun ⟨i, _, hi⟩ ↦ mem_of_superset
    (inter_mem_nhdsWithin D (hv i.1 (Subtype.val ∘ i.2))) (fun _ hy ↦ hi ⟨hy.2, hy.1⟩)⟩
  obtain ⟨U, hu, hs⟩ := mem_nhdsWithin_iff_exists_mem_nhds_inter.mp ht
  obtain ⟨O, ho, hop, hx⟩ := mem_nhds_iff.mp hu
  obtain ⟨i, hi⟩ := h.refines R O (hop.mem_nhds hx)
  refine ⟨i, trivial, fun y hy ↦ hs ⟨ho ?_, hy.2⟩⟩
  obtain ⟨j, hj⟩ := hl i.1 (Subtype.val ∘ i.2) y hy
  exact specLE_iff_forall_isOpen.mp hj O hop (hi ⟨hz _ _ j, hr i j⟩)

end TopologyByExample.ScottGame
