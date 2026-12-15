/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.StandardLong
public import TopologyByExample.Cardinals.FiniteBases
public import TopologyByExample.Spaces.OpenLongRayUpper
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Cardinal functions for the upper-set topology on the open long ray

Cofinal sets are dense in the upper-set topology. Coinitial sets
select subcovers. The two directions of the open long ray have
different cofinalities, and its hereditary invariants reflect this.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Cardinal Topology TopologicalSpace Filter

namespace TopologyByExample.Cardinals.Standard

/-- Adding the greatest point, if present, turns a dense set into a
cofinal set. Apply this separately in each subspace. -/
theorem hereditaryDensity_upperSet_le (X : Type) [LinearOrder X] [TopologicalSpace X]
    [OrderClosedTopology X] : hereditaryDensity (WithUpperSet X) ≤ hereditaryDensity X := by
  have hk := aleph0_le_hereditaryDensity X
  rw [hereditaryDensity_le_iff hk]
  intro S
  let A : Set X := WithUpperSet.toUpperSet ⁻¹' S
  let e : A ≃ S := Equiv.refl _
  obtain ⟨D, hd, hs⟩ := exists_dense_mk_le_density A
  let T := {x : A | IsTop x}
  have ht : T.Subsingleton := fun _ ha _ hb ↦ le_antisymm (hb _) (ha _)
  have hc : #(D ∪ T : Set A) ≤ hereditaryDensity X :=
    (mk_union_le _ _).trans ((add_le_add
      (hs.trans (density_subspace_le_hereditaryDensity A))
      ((le_aleph0_iff_set_countable.mpr ht.countable).trans hk)).trans_eq (add_eq_self hk))
  refine (density_le_iff hk).mpr ⟨e '' (D ∪ T), ?_, mk_image_le.trans hc⟩
  intro x
  obtain ⟨a, rfl⟩ := e.surjective x
  obtain ⟨y, hy, hay⟩ := (hd.mono (subset_union_left (s := D) (t := T))).exists_ge'
    (fun _ h ↦ Or.inr h) a
  have h : e y ⤳ e a := (subtype_specializes_iff _ _).mpr
    (Topology.IsUpperSet.specializes_iff_le.mpr hay)
  exact closure_mono (singleton_subset_iff.mpr (mem_image_of_mem _ hy)) h.mem_closure

/-- In a first-countable conditionally complete order with a least element,
every nonempty family admits a countable coinitial sequence of indices. -/
theorem exists_coinitial_seq {X I : Type} [ConditionallyCompleteLinearOrderBot X]
    [TopologicalSpace X] [OrderTopology X] [FirstCountableTopology X] [Nonempty I] (f : I → X) :
    ∃ s : ℕ → I, ∀ i, ∃ n, f (s n) ≤ f i := by
  have h := isGLB_csInf (range_nonempty f) (OrderBot.bddBelow _)
  by_cases he : sInf (range f) ∈ range f
  · obtain ⟨i, hi⟩ := he
    exact ⟨fun _ ↦ i, fun j ↦ ⟨0, hi.trans_le (h.1 (mem_range_self j))⟩⟩
  obtain ⟨u, _, _, hu, ht⟩ := h.exists_seq_strictAnti_tendsto_of_notMem he (range_nonempty f)
  choose s hs using ht
  refine ⟨s, fun i ↦ ?_⟩
  have hl : sInf (range f) < f i :=
    lt_of_le_of_ne (h.1 (mem_range_self i)) (fun h ↦ he ⟨i, h.symm⟩)
  obtain ⟨n, hn⟩ := (hu.eventually (gt_mem_nhds hl)).exists
  exact ⟨n, (hs n).trans_le (le_of_lt hn)⟩

/-- Changing topology preserves the continuum cardinality. -/
theorem mk_openLongRayUpper : #OpenLongRayUpper = 𝔠 := LongSpaceCardinalities.openLongRay

/-- All distinct principal upper sets must appear in every basis. -/
theorem weight_openLongRayUpper : weight OpenLongRayUpper = 𝔠 := by
  let := OpenLongRayUpper.t0
  rw [Unfloored.weight_eq_max, Unfloored.weight_eq_mk, mk_openLongRayUpper,
    max_eq_right aleph0_lt_continuum.le]

/-- Distinct least neighbourhoods force the same lower bound on networks. -/
theorem networkWeight_openLongRayUpper : networkWeight OpenLongRayUpper = 𝔠 := by
  let := OpenLongRayUpper.t0
  rw [Unfloored.networkWeight_eq_max, Unfloored.networkWeight_eq_mk, mk_openLongRayUpper,
    max_eq_right aleph0_lt_continuum.le]

/-- A cofinal family can be chosen in every subspace using the ordinary topology. -/
theorem hereditaryDensity_openLongRayUpper : hereditaryDensity OpenLongRayUpper ≤ ℵ₁ :=
  (hereditaryDensity_upperSet_le OpenLongRay).trans ((hereditaryDensity_le_networkWeight _).trans
    ((networkWeight_le_weight _).trans weight_openLongRay))

/-- Select one member of a cover at each term of a coinitial sequence. -/
theorem hereditaryLindelof_openLongRayUpper : hereditaryLindelof OpenLongRayUpper = ℵ₀ := by
  refine le_antisymm ((hereditaryLindelof_le_iff le_rfl).mpr ?_) (aleph0_le_hereditaryLindelof _)
  intro S
  rw [lindelofDegree_le_iff le_rfl]
  intro U ho hu
  cases isEmpty_or_nonempty S with
  | inl h =>
    exact ⟨∅, empty_subset _, le_aleph0_iff_set_countable.mpr countable_empty,
      eq_univ_of_forall fun x ↦ isEmptyElim x⟩
  | inr h =>
    let f : S → LongRay := fun x ↦ (WithUpperSet.ofUpperSet x.val).val
    obtain ⟨s, hs⟩ := exists_coinitial_seq f
    have hex (n : ℕ) : ∃ V ∈ U, s n ∈ V :=
      mem_sUnion.mp (show s n ∈ ⋃₀ U by rw [hu]; trivial)
    choose V hv hsV using hex
    refine ⟨range V, range_subset_iff.mpr hv,
      le_aleph0_iff_set_countable.mpr (countable_range _), eq_univ_of_forall fun x ↦ ?_⟩
    obtain ⟨n, hn⟩ := hs x
    refine mem_sUnion.mpr ⟨V n, mem_range_self _, ?_⟩
    have hsp := hsV n
    obtain ⟨W, hw, he⟩ := isOpen_induced_iff.mp (ho _ (hv n))
    rw [← he] at hsp ⊢
    exact Topology.IsUpperSet.isOpen_iff_isUpperSet.mp hw
      (show (s n).val ≤ x.val from hn) hsp

assert_standard_axioms weight_openLongRayUpper
assert_standard_axioms hereditaryDensity_openLongRayUpper
assert_standard_axioms hereditaryLindelof_openLongRayUpper

end TopologyByExample.Cardinals.Standard
