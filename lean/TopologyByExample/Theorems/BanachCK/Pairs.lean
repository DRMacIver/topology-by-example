/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.GDelta.Basic
public import Mathlib.Topology.Bases
public import Mathlib.SetTheory.Cardinal.Continuum
import Mathlib.Tactic.TypeStar

/-!
# Luzin sets and relations on pairs

Consider a set whose off-diagonal pairs avoid each closed nowhere dense
relation after removing countably many points. In a second countable space,
an Fσ relation with countable sections on such a set can have off-diagonal
pairs above only countably many first coordinates.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set TopologicalSpace
open scoped Cardinal

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- Away from countably many vertices, distinct pairs of points of `s` avoid
the given closed nowhere dense set. -/
def IsLuzinOnPairs (s : Set X) : Prop :=
  ∀ F : Set (X × X), IsClosed F → IsNowhereDense F →
    ∃ C : Set X, C.Countable ∧
      ∀ x ∈ s, ∀ y ∈ s, x ≠ y → (x, y) ∈ F → x ∈ C ∨ y ∈ C

/-- A set of Cantor reals of intermediate size with the Luzin property on pairs. -/
def ExistsSmallLuzinOnPairs : Prop :=
  ∃ s : Set (ℕ → Bool), IsLuzinOnPairs s ∧ ¬s.Countable ∧ #s < 𝔠

variable {s t : Set X} [SecondCountableTopology X]

/-- Points with a countable neighbourhood in a second countable subspace
form a countable set. -/
theorem countable_locally_countable_points (s : Set X) :
    {x ∈ s | ∃ U : Set X, IsOpen U ∧ x ∈ U ∧ (U ∩ s).Countable}.Countable := by
  let b := {U ∈ countableBasis X | (U ∩ s).Countable}
  have hb : b.Countable := (countable_countableBasis X).mono fun _ h ↦ h.1
  have hc' : (⋃ U ∈ b, U ∩ s).Countable := hb.biUnion fun _ h ↦ h.2
  refine hc'.mono ?_
  rintro x ⟨hx, U, ho, hU, hc⟩
  obtain ⟨V, hv, hxv, hvu⟩ := (isBasis_countableBasis X).exists_subset_of_mem_open hU ho
  have hvc : (V ∩ s).Countable := hc.mono (inter_subset_inter_left s hvu)
  exact mem_biUnion (show V ∈ b from ⟨hv, hvc⟩) ⟨hxv, hx⟩

/-- The projection of the off-diagonal part of a closed relation has only
countably many points when its sections on the indicated sets are countable. -/
theorem IsLuzinOnPairs.countable_offDiag_of_isClosed (hs : IsLuzinOnPairs s)
    (ht : t ⊆ s) {F : Set (X × X)} (hf : IsClosed F)
    (hsec : ∀ y ∈ t, {x ∈ s | (x, y) ∈ F}.Countable) :
    {x ∈ s | ∃ y ∈ t, x ≠ y ∧ (x, y) ∈ F}.Countable := by
  obtain ⟨C, hc, he⟩ := hs (frontier F) isClosed_frontier
    (isClosed_frontier.isNowhereDense_iff.mpr (interior_frontier hf))
  have hb : (⋃ y ∈ C ∩ t, {x ∈ s | (x, y) ∈ F}).Countable :=
    (hc.mono inter_subset_left).biUnion fun y h ↦ hsec y h.2
  refine ((hc.union hb).union (countable_locally_countable_points s)).mono ?_
  rintro x ⟨hx, y, hy, hxy, h⟩
  by_cases hi : (x, y) ∈ interior F
  · have ho : IsOpen ((fun z ↦ (z, y)) ⁻¹' interior F) :=
      isOpen_interior.preimage (continuous_id.prodMk continuous_const)
    refine Or.inr ⟨hx, _, ho, hi, (hsec y hy).mono ?_⟩
    exact fun _ hz ↦ ⟨hz.2, interior_subset hz.1⟩
  left
  exact (he x hx y (ht hy) hxy ⟨subset_closure h, hi⟩).imp_right
    fun hcy ↦ mem_biUnion ⟨hcy, hy⟩ ⟨hx, h⟩

/-- The same conclusion for any countable union of closed relations. -/
theorem IsLuzinOnPairs.countable_offDiag (hs : IsLuzinOnPairs s) (ht : t ⊆ s)
    {ι : Type*} [Countable ι] {F : ι → Set (X × X)} (hf : ∀ i, IsClosed (F i))
    (hsec : ∀ y ∈ t, {x ∈ s | ∃ i, (x, y) ∈ F i}.Countable) :
    {x ∈ s | ∃ y ∈ t, x ≠ y ∧ ∃ i, (x, y) ∈ F i}.Countable := by
  have hsub (i : ι) (y : X) (hy : y ∈ t) : {x ∈ s | (x, y) ∈ F i}.Countable := by
    refine (hsec y hy).mono ?_
    exact fun _ h ↦ ⟨h.1, i, h.2⟩
  refine (countable_iUnion fun i ↦ hs.countable_offDiag_of_isClosed ht (hf i) (hsub i)).mono ?_
  rintro x ⟨hx, y, hy, hxy, i, hi⟩
  exact mem_iUnion.mpr ⟨i, hx, y, hy, hxy, hi⟩

end TopologyByExample
