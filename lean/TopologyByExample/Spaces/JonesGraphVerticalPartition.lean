/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.JonesGraphAlmost
public import TopologyByExample.Spaces.JonesGraphSmall

/-!
# Closed partitions along almost all verticals

If a sequence of closed sets covers and partitions a Jones graph,
its failure to partition the plane is confined to countably many
vertical lines. Every other vertical lies in a single closed set.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.JonesGraph

open RadialMore

variable (A : Example) (F : ℕ → Set Plane)

/-- Coordinates of the lines wholly in each class. -/
def fullLines (n : ℕ) : Set ℝ := {x | ∀ y, (x, y) ∈ F n}

theorem full_lines_closed (hc : ∀ i, IsClosed (F i)) (n) : IsClosed (fullLines F n) := by
  rw [fullLines, ofPred_forall]
  exact isClosed_iInter fun y ↦ (hc n).preimage (continuous_id.prodMk continuous_const)

theorem Example.almost_full (hc : ∀ i, IsClosed (F i))
    (hd : ∀ i j, ∀ x ∈ A.graph, x ∈ F i → x ∈ F j → i = j)
    (hu : A.graph ⊆ ⋃ i, F i) :
    (⋃ n, fullLines F n)ᶜ.Countable := by
  let bad := (⋃ i, F i)ᶜ ∪ ⋃ i, ⋃ j ∈ ({i} : Set ℕ)ᶜ, F i ∩ F j
  have hb : MeasurableSet bad :=
    (MeasurableSet.iUnion (fun i ↦ (hc i).measurableSet)).compl.union
      (MeasurableSet.iUnion fun i ↦ MeasurableSet.biUnion (to_countable _)
        fun j _ ↦ ((hc i).inter (hc j)).measurableSet)
  have hs : bad ⊆ A.graphᶜ := by
    rintro x (hx | hx) hm
    · exact hx (hu hm)
    obtain ⟨i, hi⟩ := mem_iUnion.mp hx
    obtain ⟨j, hj, ht, ht'⟩ := mem_iUnion₂.mp hi
    exact hj (hd j i _ hm ht' ht)
  have : SigmaConnected ℝ := path
  apply (A.small_projection hb.analyticSet (Or.inr hs)).mono
  intro x hx
  by_contra hn
  have hg (y : ℝ) : (x, y) ∉ bad := fun h ↦ hn ⟨_, h, rfl⟩
  let G (i) := {y : ℝ | (x, y) ∈ F i}
  have hG (i) : IsClosed (G i) := (hc i).preimage (continuous_const.prodMk continuous_id)
  have hD (i j) (y) (hy : y ∈ G i) (hz : y ∈ G j) : i = j := by
    by_contra he
    exact hg y (Or.inr (mem_iUnion.mpr ⟨i, mem_iUnion₂.mpr ⟨j, Ne.symm he, hy, hz⟩⟩))
  have hU (y) : ∃ i, y ∈ G i := by
    have h : (x, y) ∈ ⋃ i, F i := by_contra fun h ↦ hg y (Or.inl h)
    obtain ⟨i, hi⟩ := mem_iUnion.mp h
    exact ⟨i, hi⟩
  obtain ⟨n, he⟩ := closed_cover G hG hD hU
  exact hx (mem_iUnion.mpr ⟨n, fun y ↦ show y ∈ G n from he.symm ▸ mem_univ y⟩)

end TopologyByExample.JonesGraph
