/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.StarUltrafilters.Bounds
public import Mathlib.Topology.Bases

/-!
# Dense subfamilies of covers from a bound on cellularity

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.StarUltrafilters

noncomputable section

open Cardinal hiding univ
open Function WeakPPoints

variable {X : Type} [TopologicalSpace X]

/-- A cellularity bound supplies a dense subfamily of each open cover,
indexed with repetitions by any sufficiently large set. -/
theorem dense_list {I : Type} [Nonempty X]
    (hc : ∀ D : Set (Set X), (∀ V ∈ D, IsOpen V ∧ V.Nonempty) →
      D.PairwiseDisjoint id → #D ≤ #I)
    {U : Set (Set X)} (ho : ∀ V ∈ U, IsOpen V) (hu : ⋃₀ U = Set.univ) :
    ∃ V : I → Set X, (∀ i, V i ∈ U) ∧ ∀ W ∈ U, W.Nonempty → ∃ i, (W ∩ V i).Nonempty := by
  classical
  let G : Set (Set X) := {V | IsOpen V ∧ V.Nonempty ∧ ∃ W ∈ U, V ⊆ W}
  obtain ⟨D, hd⟩ := zorn_subset {D : Set (Set X) | D ⊆ G ∧ D.PairwiseDisjoint id}
    fun c h hchain ↦ ⟨⋃₀ c, ⟨sUnion_subset fun _ h' ↦ (h h').1,
      (pairwiseDisjoint_sUnion hchain.directedOn).mpr fun _ h' ↦ (h h').2⟩,
      fun _ h' ↦ subset_sUnion_of_mem h'⟩
  have hit (W : Set X) (hw : W ∈ U) (hn : W.Nonempty) : ∃ d ∈ D, (W ∩ d).Nonempty := by
    by_contra he
    have hdis (d) (hd : d ∈ D) : Disjoint W d :=
      disjoint_left.mpr fun x hx hy ↦ he ⟨d, hd, x, hx, hy⟩
    have hW : W ∈ G := ⟨ho _ hw, hn, W, hw, Subset.rfl⟩
    have ha : insert W D ⊆ G ∧ (insert W D).PairwiseDisjoint id :=
      ⟨insert_subset hW hd.prop.1, hd.prop.2.insert fun d h _ ↦ hdis _ h⟩
    have hm := hd.2 ha (subset_insert _ _) (mem_insert W D)
    exact hn.ne_empty (disjoint_self.mp (hdis W hm))
  obtain ⟨x⟩ := (inferInstance : Nonempty X)
  obtain ⟨W, hw, hx⟩ := mem_sUnion.mp (show x ∈ ⋃₀ U by rw [hu]; trivial)
  obtain ⟨d, hd', -⟩ := hit W hw ⟨x, hx⟩
  have hcard := hc D (fun _ h ↦ ⟨(hd.prop.1 h).1, (hd.prop.1 h).2.1⟩) hd.prop.2
  obtain ⟨e, he⟩ := list_set hcard ⟨d, hd'⟩
  choose V hv hs using fun i ↦ (hd.prop.1 (show e i ∈ D from he ▸ mem_range_self i)).2.2
  refine ⟨V, hv, fun A hA hn ↦ ?_⟩
  obtain ⟨B, hB, y, hy, hy'⟩ := hit A hA hn
  obtain ⟨i, rfl⟩ := show B ∈ range e by rwa [he]
  exact ⟨i, y, hy, hs i hy'⟩

end

end TopologyByExample.StarUltrafilters
