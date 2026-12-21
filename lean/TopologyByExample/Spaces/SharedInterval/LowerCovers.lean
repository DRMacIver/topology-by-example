/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SharedInterval.LowerStrips
public import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# Open covers of the descending chain with intervals

Every proper open set meets the original chain in a finite set. Finite
open covers consequently contain the entire space as a member. The
countable cover by initial segments has no point-finite open refinement.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.SharedInterval.Lower

open Space WithLowerSet

local notation "Base" => (univ : Set (WithLowerSet ℕ))

private def segment (n : ℕ) : Set Lower := initial (toLowerSet n)

private theorem segment_mono : Monotone segment :=
  fun _ _ h ↦ E_mono Base (Iic_subset_Iic.mpr (toLowerSet_le_iff.mpr h))

private theorem segment_cover : (⋃ n, segment n) = univ := by
  apply eq_univ_of_forall
  rintro (x | ⟨(_ | d), t⟩)
  · exact mem_iUnion.mpr ⟨ofLowerSet x, show x ≤ x from le_rfl⟩
  · exact mem_iUnion.mpr ⟨0, trivial⟩
  · exact mem_iUnion.mpr ⟨ofLowerSet d.val, show d.val ≤ d.val from le_rfl⟩

/-- A compact set meets only finitely many original points. -/
theorem finite_old (K : Set Lower) (hk : IsCompact K) : (K ∩ range (old (D := Base))).Finite := by
  obtain ⟨n, hn⟩ := hk.elim_directed_cover segment (fun _ ↦ initial_open _)
    (by rw [segment_cover]; exact subset_univ _) segment_mono.directed_le
  apply ((finite_Iic n).image (fun i ↦ old (D := Base) (toLowerSet i))).subset
  rintro _ ⟨hx, x, rfl⟩
  exact ⟨ofLowerSet x, hn hx, rfl⟩

private def original (n : ℕ) : Lower := old (toLowerSet n)

/-- The initial cover would need infinitely many refinement members through zero. -/
theorem not_countablyMetacompact : ¬CountablyMetacompactSpace Lower := by
  intro h
  obtain ⟨V, ho, hc, hf, hr⟩ := h.pointFinite_refinement (range segment)
    (countable_range _) (by rintro _ ⟨n, rfl⟩; exact initial_open _)
    (by rw [sUnion_range, segment_cover])
  have ht (v : V) : (original ⁻¹' v.val).Finite := by
    obtain ⟨_, ⟨n, rfl⟩, hn⟩ := hr v.val v.property
    exact (finite_Iic n).subset fun _ hm ↦ hn hm
  apply infinite_univ ((hf (original 0) |>.biUnion fun v _ ↦ ht v).subset ?_)
  intro n _
  obtain ⟨v, hv, hn⟩ := mem_sUnion.mp (show original n ∈ ⋃₀ V by rw [hc]; trivial)
  have hz : original 0 ∈ v :=
    initial_min (toLowerSet n) (ho v hv) hn (show 0 ≤ n from Nat.zero_le n)
  exact mem_iUnion₂.mpr ⟨⟨v, hv⟩, hz, hn⟩

private theorem finite_trace {U : Set Lower} (ho : IsOpen U) (hu : U ≠ univ) :
    (original ⁻¹' U).Finite := by
  obtain ⟨z, hz⟩ := not_forall.mp (mt eq_univ_of_forall hu)
  obtain ⟨n, hn⟩ := mem_iUnion.mp (show z ∈ ⋃ n, segment n by rw [segment_cover]; trivial)
  apply (finite_Iio n).subset
  intro m hm
  exact lt_of_not_ge fun h ↦ hz (initial_min (toLowerSet m) ho hm (segment_mono h hn))

/-- Every finite open cover contains the whole space as a member, so its
multiplicity can be reduced to one. -/
theorem finiteDimensional : FiniteDimensionalSpace Lower := by
  refine ⟨0, ?_⟩
  intro m U ho hc
  have hall : ∃ i, U i = univ := by
    by_contra! h
    apply infinite_univ ((finite_iUnion fun i ↦ finite_trace (ho i) (h i)).subset ?_)
    intro n _
    rw [← preimage_iUnion, hc]
    trivial
  obtain ⟨j, hj⟩ := hall
  refine ⟨fun i ↦ if i = j then univ else ∅, ?_, ?_, ?_, ?_⟩
  · intro i
    by_cases he : i = j <;> simp [he]
  · intro i
    by_cases he : i = j <;> simp [he, hj]
  · exact eq_univ_of_forall fun z ↦ mem_iUnion.mpr ⟨j, by simp⟩
  · intro z
    simp

end TopologyByExample.SharedInterval.Lower
