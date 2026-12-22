/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianCrownPointed
public import TopologyByExample.Theorems.ArtinianCrownCovers
public import TopologyByExample.Theorems.ArtinianProductDimension
import TopologyByExample.Theorems.ArtinianDeformationUnit
import TopologyByExample.Theorems.UltraconnectedFixedPoints
import Mathlib.Tactic.TypeStar

/-!
# Dimension and fixed points of the paired extension

The closed tips determine the least dimension bound. A continuous
fixed-point-free map on the original space extends to the larger one
by permuting the tips without fixed points and sending each link into
the original space.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology ContinuousMap

namespace TopologyByExample.TipPair

open MinChains (Marks)

variable {X : Type*} [TopologicalSpace X]

/-- A fixed-point-free map on the original space gives one on the extension. -/
theorem not_fixed [Nontrivial (Marks X)] (h : ¬FixedPointProperty X) :
    ¬FixedPointProperty (TipPair X) := by
  intro hc
  apply h
  refine ⟨fun f hf ↦ ?_⟩
  choose g hg using fun i : Marks X ↦ exists_ne i
  let k : TipPair X → TipPair X
    | old x => old (f x)
    | link i => old (f i.val)
    | tip i => tip (g i)
  have hk : Continuous k := continuous_of_parts (old_open.continuous.comp hf)
    (fun _ ↦ specializes_rfl) (fun _ ↦ across _ _) (fun _ _ ↦ across _ _)
  obtain ⟨x | i | i, he⟩ := hc.out k hk
  · exact ⟨x, old.inj he⟩
  · cases he
  exact (hg i (tip.inj he)).elim

variable [ArtinianSpace X]

/-- Pointed contractions exist throughout the extension of an ultraconnected space. -/
theorem all_pointed [UltraconnectedSpace X] (z : TipPair X) :
    HomotopicRel (ContinuousMap.id _) (ContinuousMap.const _ z) {z} :=
  pointed z (ArtinianSpace.pointed_ultraconnected _)

/-- For each dimension bound the number of tips is the only obstruction. -/
theorem dimension [Nonempty (Marks X)] (d : ℕ) :
    CoveringDimLe (TipPair X) d ↔ Nat.card (Marks X) ≤ d + 1 := by
  classical
  have : Finite (Marks X) := MinChains.finite_marks
  obtain ⟨i⟩ := ‹Nonempty (Marks X)›
  constructor
  · intro hd
    let _ := Fintype.ofFinite (Marks X)
    rw [Nat.card_eq_fintype_card]
    apply hd.closed_bound (old i.val) (fun j ↦ {tip j}) closed_tip
    · intro j l hj
      exact disjoint_singleton.mpr fun he ↦ hj (tip.inj he)
    exact fun _ ↦ ⟨_, mem_singleton _, across _ _⟩
  intro hn m U hu hc
  have h (j : Marks X) : ∃ r, tip j ∈ U r := mem_iUnion.mp (hc.symm ▸ mem_univ _)
  choose r hr using h
  let V (s : Fin m) := if s ∈ range r then U s else ∅
  refine ⟨V, fun s ↦ ?_, fun s ↦ ?_, eq_univ_of_forall fun z ↦ ?_, fun z ↦ ?_⟩
  · unfold V
    split <;> [exact hu _; exact isOpen_empty]
  · unfold V
    split <;> [exact subset_rfl; exact empty_subset _]
  · have hs : ∃ j, z ⤳ tip j := by
      cases z with
      | old x => exact ⟨i, across x i⟩
      | link j => exact ⟨j, to_tip j⟩
      | tip j => exact ⟨j, specializes_rfl⟩
    obtain ⟨j, hj⟩ := hs
    refine mem_iUnion.mpr ⟨r j, ?_⟩
    unfold V
    rw [ite_eq_left (mem_range_self j)]
    exact hj.mem_open (hu _) (hr j)
  have hs : {s | z ∈ V s} ⊆ range r := by
    intro s hs
    by_contra h
    change z ∈ V s at hs
    unfold V at hs
    rw [ite_eq_right h] at hs
    exact hs
  apply (ncard_le_ncard hs).trans
  rw [← image_univ]
  exact ((ncard_image_le (finite_univ : (univ : Set (Marks X)).Finite)).trans
    (ncard_le_card _)).trans hn

end TopologyByExample.TipPair
