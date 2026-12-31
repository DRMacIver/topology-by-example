/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.NodecMartin.Range
public import Mathlib.Topology.Order

/-!
# Countable open tests in spaces with countable nowhere dense sets

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.NodecMartin

open Cardinal SetTheory

variable {X : Type*} [TopologicalSpace X] {I : Type} [Countable I]

open Classical in
/-- Membership bits in an indexed family of sets. -/
def bits (U : I → Set X) (x : X) (i : I) : Bool := decide (x ∈ U i)

variable (hm : MartinsAxiomKappa ℵ₁)
  (hc : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
    S.PairwiseDisjoint id → S.Countable)
  (ht : ∀ D : Set X, IsNowhereDense D → D.Countable)

include hm hc ht in
/-- Countably many open sets yield only countably many membership patterns. -/
theorem patterns (U : I → Set X) (hu : ∀ i, IsOpen (U i)) :
    (range (bits U)).Countable := by
  let E := ⋃ i, frontier (U i)
  have he : E.Countable := by
    refine countable_iUnion fun i ↦ ht _ ?_
    rw [← frontier_compl]
    exact isClosed_frontier.isNowhereDense_iff.mpr (interior_frontier (hu i).isClosed_compl)
  have h (x : X) (hx : x ∈ Eᶜ) : ContinuousAt (bits U) x := by
    refine continuousAt_pi' fun i ↦ tendsto_const_nhds.congr' ?_
    by_cases h : x ∈ U i
    · filter_upwards [(hu i).mem_nhds h] with y hy
      simp [bits, h, hy]
    have hn : x ∈ (closure (U i))ᶜ := fun hh ↦
      hx (mem_iUnion.mpr ⟨i, (hu i).frontier_eq.symm ▸ ⟨hh, h⟩⟩)
    filter_upwards [isClosed_closure.isOpen_compl.mem_nhds hn] with y hy
    simp [bits, h, show y ∉ U i from fun hh ↦ hy (subset_closure hh)]
  refine ((image hm hc ht h).union (he.image (bits U))).mono ?_
  rintro _ ⟨x, rfl⟩
  exact (em (x ∈ E)).elim (fun hx ↦ .inr (mem_image_of_mem _ hx))
    (fun hx ↦ .inl (mem_image_of_mem _ hx))

/-- The two decisions on an open test are to lie inside its closure
or to miss the test. In a nonempty open region these are exclusive. -/
def Decides (V U : Set X) : Prop := V ⊆ closure U ∨ Disjoint V U

include hm hc ht in
/-- Every uncountable open set has a nonempty open part deciding
all of a prescribed countable family of open tests. -/
theorem decide_open (U : I → Set X) (hu : ∀ i, IsOpen (U i)) {W : Set X}
    (hw : IsOpen W) (hw' : ¬ W.Countable) :
    ∃ V ⊆ W, IsOpen V ∧ V.Nonempty ∧ ∀ i, Decides V (U i) := by
  let A (c : I → Bool) := W ∩ {x | bits U x = c}
  have h : ∃ c, ¬ IsNowhereDense (A c) := by
    by_contra! hn
    apply hw'
    refine ((patterns hm hc ht U hu).biUnion fun c _ ↦ ht _ (hn c)).mono fun x hx ↦ ?_
    exact mem_iUnion₂.mpr ⟨_, mem_range_self x, hx, rfl⟩
  obtain ⟨c, hn⟩ := h
  obtain ⟨x, hx⟩ := ne_empty_iff_nonempty.mp hn
  let V := interior (closure (A c))
  obtain ⟨y, hy, hy'⟩ := mem_closure_iff.mp (interior_subset hx) V isOpen_interior hx
  refine ⟨W ∩ V, inter_subset_left, hw.inter isOpen_interior, ⟨y, hy'.1, hy⟩, fun i ↦ ?_⟩
  have eq (z : X) (hz : z ∈ A c) : z ∈ U i ↔ c i = true := by
    rw [← (show bits U z = c from hz.2)]
    simp [bits]
  by_cases hci : c i = true
  · exact .inl (inter_subset_right.trans (interior_subset.trans
      (closure_mono fun z hz ↦ (eq z hz).mpr hci)))
  apply Or.inr
  have hs : A c ⊆ (U i)ᶜ := fun t ht htu ↦ hci ((eq t ht).mp htu)
  exact disjoint_left.mpr fun _ hz ↦
    closure_minimal hs (hu i).isClosed_compl (interior_subset hz.2)

end TopologyByExample.NodecMartin
