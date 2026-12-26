/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ColumnSequenceCollectionwise

/-!
# Separating countable closed discrete sets

The finite tests give clopen neighbourhoods inside any prescribed open
set. Countably many tips present no further obstruction, since their tails
can be chosen so that each column sees only finitely many of them.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.ColumnSequences.Data

open Set Filter Topology TopologicalSpace Space

variable {I : Type} {A : Data I} {W : Set A.Space}

/-- Finitely many points per compact column can be enclosed in a clopen
set inside any prescribed neighbourhood. -/
theorem FiniteTest.portions (h : A.FiniteTest) (D : ∀ n, Set (Cube n))
    (hd : ∀ n, (D n).Finite) (hw : IsOpen W) (hs : A.portions D ⊆ W) :
    ∃ V, IsClopen V ∧ A.portions D ⊆ V ∧ V ⊆ W := by
  obtain ⟨U, g, hu, ha⟩ := h D hd
  choose V k hv hd' hk using fun n ↦ compact_band (hd n).isCompact hw
    (fun _ hx ↦ hs (base_mem_portions.mpr hx))
  let T (n : ℕ) := V n ∩ U n
  let l (n : ℕ) := max (k n) (g n)
  have ht (n) : IsClopen (T n) := (hv n).inter (hu n).1
  have ht' : A.Avoids T l := by
    intro i
    filter_upwards [ha i] with n hn hx
    exact (hn hx.2).trans (le_max_right _ _)
  refine ⟨_, isClopen_bands ht ht', ?_, iUnion_subset fun n ↦
    (band_mono inter_subset_left (le_max_left _ _)).trans (hk n)⟩
  intro p hp
  obtain ⟨n, x, hx, rfl⟩ := mem_iUnion.mp hp
  exact base_mem_bands.mpr ⟨hd' n hx, (hu n).2 hx⟩

/-- A countable union of sufficiently short tails is clopen. -/
theorem clopen_of_countable_tips (J : Set I) (hc : J.Countable) (hw : IsOpen W)
    (hs : ∀ i ∈ J, tip i ∈ W) :
    ∃ V : Set A.Space, IsClopen V ∧ (∀ i ∈ J, tip i ∈ V) ∧ V ⊆ W := by
  have := hc.to_subtype
  obtain ⟨e, he⟩ := Countable.exists_injective_nat J
  choose k hk using fun i : J ↦ tail_of_open hw (hs i.val i.property)
  let l (i : J) := max (e i) (k i)
  let V := ⋃ i : J, A.tail i.val (l i)
  have ht (i : J) : tip i.val ∈ V := mem_iUnion.mpr ⟨i, tip_mem_tail.mpr rfl⟩
  refine ⟨V, ⟨closed_of_bounded_columns ?_ ?_ ?_, isOpen_iUnion fun i ↦ A.isOpen_tail _ _⟩,
    fun i hi ↦ ht ⟨i, hi⟩, iUnion_subset fun i ↦ (tail_anti (le_max_right _ _)).trans (hk i)⟩
  · intro n x h
    obtain ⟨_, hx⟩ := mem_iUnion.mp h
    exact base_notMem_tail hx
  · intro n
    obtain ⟨b, hb⟩ := (((finite_Iic n).preimage he.injOn).image
      (fun i ↦ A.height i.val n)).bddAbove
    refine ⟨b, ?_⟩
    intro i hi
    obtain ⟨j, hj⟩ := mem_iUnion.mp hi
    obtain ⟨rfl, hn⟩ := term_mem_tail.mp hj
    exact hb (mem_image_of_mem _ (show j ∈ e ⁻¹' Iic n from (le_max_left _ _).trans hn))
  intro i hi
  refine ⟨0, fun n _ h ↦ ?_⟩
  obtain ⟨j, hj⟩ := mem_iUnion.mp h
  obtain rfl := (term_mem_tail.mp hj).1
  exact hi (ht j)

/-- The finite tests let us shrink any open neighbourhood of a countable
closed discrete subset to a clopen one. -/
theorem FiniteTest.clopen (h : A.FiniteTest) {E : Set A.Space} (hc : IsClosed E)
    (hd : IsDiscrete E) (he : E.Countable) (hw : IsOpen W) (hs : E ⊆ W) :
    ∃ V, IsClopen V ∧ E ⊆ V ∧ V ⊆ W := by
  have hb : A.portions (fun n ↦ base n ⁻¹' E) ⊆ W :=
    (portions_eq_inter E).trans_subset (inter_subset_left.trans hs)
  obtain ⟨V, hv, he', hv'⟩ := h.portions _ (A.finite_section hc hd) hw hb
  rw [portions_eq_inter] at he'
  have hi : Function.Injective (tip : I → A.Space) := by intro i j hn; cases hn; rfl
  obtain ⟨U, hu, hu', ht⟩ :=
    clopen_of_countable_tips (tip ⁻¹' E) (he.preimage hi) hw (fun _ hx ↦ hs hx)
  refine ⟨_, (hv.union hu).union (clopen_terms hc hd), ?_,
    union_subset (union_subset hv' ht) (sdiff_subset.trans hs)⟩
  intro p hp
  cases p with
  | base => exact .inl (.inl (he' ⟨hp, base_mem_bottom⟩))
  | tip => exact .inl (.inr (hu' _ hp))
  | term => exact .inr ⟨hp, by simp⟩

/-- The separation formulation of property D for this construction. -/
def PropertyD (A : Data I) : Prop :=
  ∀ E : Set A.Space, IsClosed E → IsDiscrete E → E.Countable →
    ∀ F, IsClosed F → Disjoint E F → SeparatedNhds E F

/-- Property D is equivalent to the finite tests. -/
theorem propertyD_iff (A : Data I) : A.PropertyD ↔ A.FiniteTest := by
  constructor
  · intro h D hd
    have hs : A.portions D ⊆ A.bottom := by
      intro p hp
      obtain ⟨_, _, _, rfl⟩ := mem_iUnion.mp hp
      exact base_mem_bottom
    exact (A.separated_iff (fun n ↦ (hd n).isCompact)).mp
      (h _ (A.isClosed_portions (fun n ↦ (hd n).isClosed)) (A.isDiscrete_portions hd)
        (A.bottom_profile.2.mono hs) _ A.tips_profile.1 (A.disjoint_tips D))
  intro h E hc hd he F hf hs
  obtain ⟨V, hv, he', hv'⟩ := h.clopen hc hd he hf.isOpen_compl (disjoint_left.mp hs)
  exact ⟨_, _, hv.isOpen, hv.compl.isOpen, he', fun _ hx hy ↦ hv' hy hx, disjoint_compl_right⟩

end TopologyByExample.ColumnSequences.Data
