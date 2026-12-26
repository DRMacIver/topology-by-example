/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MooreGraphCuts
public import Mathlib.Topology.LocallyFinite

/-!
# Disjoint layers of a base

A layer contains one relative star for each vertex and singletons for
all the edges below the current level at both endpoints.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.MooreGraphs.Data

open Set Topology TopologicalSpace Space

variable {V : Type} {A : Data V} {Y : Set A.Space} {f : V → ℕ}

/-- A star cut down to at least the current threshold, or an isolated singleton
once the edge can no longer belong to a star. -/
def layer (f : V → ℕ) (k : ℕ) : A.Space → Set A.Space
  | vertex x => A.star x (max (f x) k)
  | edge e => if e.level < k then {edge e} else ∅

theorem layer_open (k : ℕ) (p : A.Space) : IsOpen (layer f k p) := by
  cases p with
  | vertex x => exact A.isOpen_star _ _
  | edge e =>
    rw [layer]
    split
    · exact A.isOpen_edge e
    exact isOpen_empty

private theorem layer_edge {e : A.Edge} {k : ℕ} {p : A.Space} (hp : p ∈ layer f k (edge e)) :
    p = edge e ∧ e.level < k := by
  rw [layer] at hp
  split at hp
  · exact ⟨mem_singleton_iff.mp hp, by assumption⟩
  exact hp.elim

private theorem layer_miss {e : A.Edge} {k : ℕ} {x : V} {p : A.Space}
    (hp : p ∈ layer f k (edge e)) (hq : p ∈ layer f k (vertex x)) : False := by
  obtain ⟨rfl, he⟩ := layer_edge hp
  exact he.not_ge ((le_max_right _ _).trans (Edge.le_level (edge_mem_star.mp hq)))

/-- The relative version of a single layer. -/
def localLayer (Y : Set A.Space) (f : V → ℕ) (k : ℕ) (p : Y) : Set Y :=
  Subtype.val ⁻¹' layer f k p.val

theorem CutsWithin.disjoint_layer (h : A.CutsWithin Y f) (k : ℕ) :
    Pairwise (fun p q ↦ Disjoint (localLayer Y f k p) (localLayer Y f k q)) := by
  rintro ⟨x | e, hx⟩ ⟨y | d, hy⟩ hn <;> apply disjoint_left.mpr <;> intro p hp hq
  · exact h.disjoint hx hy (fun he ↦ hn (Subtype.ext (congrArg vertex he))) p.property
      (star_anti (le_max_left _ _) hp) (star_anti (le_max_left _ _) hq)
  · exact layer_miss hq hp
  · exact layer_miss hp hq
  exact hn (Subtype.ext ((layer_edge hp).1.symm.trans (layer_edge hq).1))

theorem localLayer_open (k : ℕ) (p : Y) : IsOpen (localLayer Y f k p) :=
  (layer_open k p.val).preimage continuous_subtypeVal

/-- The layer covers every vertex. Singletons witness local finiteness off the vertices. -/
theorem CutsWithin.locallyFinite (h : A.CutsWithin Y f) (k : ℕ) :
    LocallyFinite (localLayer Y f k) := by
  rintro ⟨x | e, hx⟩
  · let p : Y := ⟨vertex x, hx⟩
    have hp : p ∈ localLayer Y f k p := rfl
    refine ⟨_, (localLayer_open k p).mem_nhds hp, (finite_singleton p).subset ?_⟩
    rintro q ⟨r, hr, hr'⟩
    exact show q = p from by_contradiction fun hn ↦
      disjoint_left.mp (h.disjoint_layer k hn) hr hr'
  let p : Y := ⟨edge e, hx⟩
  have ho : IsOpen ((Subtype.val : Y → A.Space) ⁻¹' {edge e}) :=
    (A.isOpen_edge e).preimage continuous_subtypeVal
  refine ⟨_, ho.mem_nhds (show p ∈ _ from rfl), Set.Subsingleton.finite ?_⟩
  rintro q ⟨s, hs, hs'⟩ r ⟨t, ht, ht'⟩
  have he : s = t := Subtype.ext ((mem_singleton_iff.mp hs').trans
    (mem_singleton_iff.mp ht').symm)
  subst t
  exact by_contradiction fun hn ↦ disjoint_left.mp (h.disjoint_layer k hn) hs ht

/-- The union of all layers is a basis. -/
theorem layer_basis (Y : Set A.Space) (f : V → ℕ) :
    IsTopologicalBasis (⋃ k, range (localLayer Y f k)) := by
  refine isTopologicalBasis_of_isOpen_of_nhds ?_ ?_
  · intro U hu
    obtain ⟨k, p, rfl⟩ := mem_iUnion.mp hu
    exact localLayer_open _ _
  rintro ⟨x | e, hx⟩ U hp hu
  · obtain ⟨W, hw, rfl⟩ := isOpen_induced_iff.mp hu
    obtain ⟨k, hk⟩ := star_of_open hw hp
    refine ⟨_, mem_iUnion.mpr ⟨k, ⟨⟨vertex x, hx⟩, rfl⟩⟩, rfl, ?_⟩
    exact preimage_mono ((star_anti (le_max_right _ _)).trans hk)
  refine ⟨_, mem_iUnion.mpr ⟨e.level + 1, ⟨⟨edge e, hx⟩, rfl⟩⟩, ?_, ?_⟩
  · change edge e ∈ layer f (e.level + 1) (edge e)
    simp [layer]
  intro p h
  have : p = ⟨edge e, hx⟩ := Subtype.ext (layer_edge h).1
  exact this ▸ hp

end TopologyByExample.MooreGraphs.Data
