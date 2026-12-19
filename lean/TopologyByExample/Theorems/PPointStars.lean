/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FullNormality
public import TopologyByExample.Theorems.PSpaces
public import TopologyByExample.Theorems.Refinements

/-!
# Point-star refinements on a P-space

A sequence of refinements attaining order one at every point gives a point-star
refinement. Iterating point-star refinement yields disjoint open classes.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.PSpace

variable {X : Type*} [TopologicalSpace X] [PSpace X]

/-- A subparacompact P-space admits open point-star refinements. -/
theorem fullyT4Space [h : SubparacompactSpace X] : FullyT4Space X := by
  constructor
  intro U ho hc
  obtain ⟨V, hv, horder⟩ := h.refineCover U ho hc
  have pick (x : X) (n : ℕ) : ∃ v ∈ V n, x ∈ v :=
    mem_sUnion.mp ((hv n).cover.symm ▸ mem_univ x)
  choose v hmem hx using pick
  let W (x : X) := ⋂ n, v x n
  have hw (x : X) : IsOpen (W x) := PSpace.isOpen_iInter _ fun n ↦ (hv n).isOpen _ (hmem x n)
  refine ⟨range W, forall_mem_range.mpr hw, eq_univ_of_forall fun x ↦ ?_, fun y ↦ ?_⟩
  · exact mem_sUnion.mpr ⟨_, mem_range_self x, mem_iInter.mpr (hx x)⟩
  · obtain ⟨n, hn⟩ := horder y
    obtain ⟨u, hu, hsub⟩ := (hv n).refines _ (hmem y n)
    refine ⟨u, hu, ?_⟩
    rintro _ ⟨x, rfl⟩ hy
    have he : v x n = v y n :=
      hn ⟨hmem x n, mem_iInter.mp hy n⟩ ⟨hmem y n, hx y n⟩
    exact (iInter_subset (v x) n).trans (he.symm ▸ hsub)

/-- In a P-space the iteration of point-star refinements gives a disjoint open refinement. -/
theorem ultraparacompactSpace [SubparacompactSpace X] : UltraparacompactSpace X := by
  classical
  constructor
  intro U ho hc
  let C := {A : Set (Set X) // (∀ a ∈ A, IsOpen a) ∧ ⋃₀ A = univ}
  have refine (A : C) : ∃ B : C, ∀ x, ∃ a ∈ A.val, ∀ b ∈ B.val, x ∈ b → b ⊆ a := by
    obtain ⟨B, hb, hcov, hstar⟩ :=
      (fullyT4Space (X := X)).pointStar_refinement A.val A.property.1 A.property.2
    exact ⟨⟨B, hb, hcov⟩, hstar⟩
  choose next hnext using refine
  let V (n : ℕ) := next^[n] ⟨U, ho, hc⟩
  have hs (n : ℕ) (x : X) :
      ∃ a ∈ (V n).val, ∀ b ∈ (V (n + 1)).val, x ∈ b → b ⊆ a := by
    simpa only [V, Function.iterate_succ_apply'] using hnext (V n) x
  let star (x : X) (n : ℕ) := ⋃ b ∈ {b ∈ (V n).val | x ∈ b}, b
  let W (x : X) := ⋂ n, star x n
  have mem {x y : X} (h : y ∈ W x) (n : ℕ) : ∃ b ∈ (V n).val, x ∈ b ∧ y ∈ b := by
    obtain ⟨b, ⟨hb, hx⟩, hy⟩ := mem_iUnion₂.mp (mem_iInter.mp h n)
    exact ⟨b, hb, hx, hy⟩
  have self (x : X) : x ∈ W x := by
    refine mem_iInter.mpr fun n ↦ ?_
    obtain ⟨b, hb, hx⟩ := mem_sUnion.mp ((V n).property.2.symm ▸ mem_univ x)
    exact mem_iUnion₂.mpr ⟨b, ⟨hb, hx⟩, hx⟩
  have trans {x y : X} (h : y ∈ W x) : W y ⊆ W x := by
    intro z hz
    refine mem_iInter.mpr fun n ↦ ?_
    obtain ⟨a, ha, ht⟩ := hs n y
    obtain ⟨b, hb, hx, hy⟩ := mem h (n + 1)
    obtain ⟨c, hc', hy', hz'⟩ := mem hz (n + 1)
    exact mem_iUnion₂.mpr ⟨a, ⟨ha, ht b hb hy hx⟩, ht c hc' hy' hz'⟩
  have eq {x y : X} (h : y ∈ W x) : W x = W y := by
    refine (trans ?_).antisymm (trans h)
    refine mem_iInter.mpr fun n ↦ ?_
    obtain ⟨b, hb, hx, hy⟩ := mem h n
    exact mem_iUnion₂.mpr ⟨b, ⟨hb, hy⟩, hx⟩
  refine ⟨fun _ ↦ range W, fun _ ↦ ⟨?_, ?_, ?_⟩, fun x ↦ ?_⟩
  · refine forall_mem_range.mpr fun x ↦ PSpace.isOpen_iInter (star x) fun n ↦ ?_
    exact isOpen_biUnion fun _ hb ↦ (V n).property.1 _ hb.1
  · exact eq_univ_of_forall fun x ↦ mem_sUnion.mpr ⟨_, mem_range_self x, self x⟩
  · rintro _ ⟨x, rfl⟩
    obtain ⟨a, ha, ht⟩ := hs 0 x
    refine ⟨a, ha, fun y hy ↦ ?_⟩
    obtain ⟨b, hb, hx, hy'⟩ := mem hy 1
    exact ht b hb hx hy'
  · rintro _ ⟨⟨y, rfl⟩, hy⟩ _ ⟨⟨z, rfl⟩, hz⟩
    exact (eq hy).trans (eq hz).symm

end TopologyByExample.PSpace
