/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MarkedGraphPartial
public import TopologyByExample.Theorems.MarkedGraphSymmetry

/-!
# Three double markings on the same connected graph

Take a circle subdivided into two arcs and attach a leaf at each vertex.
Moving the pair of marks gives all three possible fixed point behaviours,
with constant dimension and the same compact tests.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.MarkedGraph.Double

open CWComplexes FinGraph

/-- Edges zero and one run from zero to one. Edges two and three attach
leaves two and three to zero and one, respectively. -/
abbrev graph : FinGraph where
  V := Fin 4
  E := Fin 4
  src e := if e = 3 then 1 else 0
  tgt e := if e = 2 then 2 else if e = 3 then 3 else 1

/-- Mark the endpoints of one pendant edge. -/
abbrev Near := Realize graph {0, 2}

/-- Mark a leaf and the opposite branch vertex. -/
abbrev Far := Realize graph {0, 3}

/-- Mark both branch vertices. -/
abbrev Central := Realize graph {0, 1}

/-- Incidence is decidable by comparing the vertex with the two explicit endpoints. -/
local instance (e : graph.E) (v : graph.V) : Decidable (Incident graph e v) := by
  unfold Incident
  infer_instance

/-- Every vertex lies on a closed edge. -/
theorem noIsolates : NoIsolates graph := by
  unfold NoIsolates
  decide

/-- Every unmarked vertex is distinguishable by its local topology. -/
theorem recognizable (M : Set graph.V) : Recognizable graph M := by
  have hd : ∀ v, graph.deg v = 1 ∨ 3 ≤ graph.deg v := by decide
  exact fun v _ ↦ hd v

/-- The original graph is connected. -/
theorem connected : ConnectedSpace graph.Space := by
  let S (e : graph.E) := range (graph.edge e)
  have he : (⋃ e, S 0 ∪ S e) = univ := by
    apply eq_univ_of_forall
    intro x
    cases x with
    | vtx v =>
      obtain ⟨e, h⟩ := noIsolates v
      exact mem_iUnion.mpr ⟨e, Or.inr (mem_edge_iff.mpr h)⟩
    | edgePt e r => exact mem_iUnion.mpr ⟨e, Or.inr ⟨coord r, edge_coord e r⟩⟩
  have hi : ∀ e, ∃ v, Incident graph 0 v ∧ Incident graph e v := by decide
  have hp (e : graph.E) : IsPreconnected (S e) := isPreconnected_range (continuous_edge e)
  exact connectedSpace_iff_univ.mpr ⟨⟨.vtx 0, trivial⟩, by
    rw [← he]
    apply isPreconnected_iUnion ⟨graph.edge 0 0, mem_iInter.mpr fun _ ↦ Or.inl (mem_range_self _)⟩
    intro e
    obtain ⟨v, hv, hv'⟩ := hi e
    exact (hp 0).union (Space.vtx v) (mem_edge_iff.mpr hv) (mem_edge_iff.mpr hv') (hp e)⟩

/-- All three double markings have covering dimension two. -/
theorem dimension_pair {a b : graph.V} (h : a ≠ b) (n : ℕ) :
    CoveringDimLe (Realize graph {a, b}) n ↔ 2 ≤ n := by
  rw [dimension noIsolates (insert_nonempty _ _), ncard_pair h]

/-- Marking a branch vertex and the adjacent leaf forces a fixed point. -/
theorem near_fpp : FixedPointProperty Near := by
  apply fixedPointProperty_of_bridge noIsolates 2
  intro h
  have hm (z : graph.V) (hz : graph.GraphReach (Finset.univ.erase 2) 0 z) : z ≠ 2 := by
    induction hz with
    | refl => decide
    | tail _ step _ =>
      obtain ⟨d, hd, he⟩ := step
      have hi : ∀ e ∈ (Finset.univ : Finset graph.E).erase 2,
          graph.src e ≠ 2 ∧ graph.tgt e ≠ 2 := by decide
      have := hi d hd
      grind
  exact hm 2 h rfl

/-- Every homeomorphism of the opposite pair has a fixed point. -/
theorem far_hfpp : HomeomorphismFixedPointProperty Far := by
  apply (homeomorphismFixedPointProperty_iff (recognizable _)).mpr
  intro p q h
  left
  refine ⟨0, ?_⟩
  have hp := (h.1 0).mpr (Or.inl rfl)
  refine hp.resolve_right fun he ↦ ?_
  have hi : ∀ e, Incident graph e 3 → e = 3 := by decide
  have he' : p 0 = 3 := he
  have h₀ := (h.2 0 0).mpr (by decide)
  have h₁ := (h.2 1 0).mpr (by decide)
  rw [he'] at h₀ h₁
  exact (show (0 : graph.E) ≠ 1 by decide)
    (q.injective ((hi _ h₀).trans (hi _ h₁).symm))

/-- The opposite pair is exchanged by a vertex map admitting avoiding walks. -/
theorem far_not_fpp : ¬ FixedPointProperty Far := by
  let f (v : graph.V) : graph.V := if v = 0 ∨ v = 2 then 3 else 0
  apply not_fixedPointProperty_of_avoids noIsolates (f := f)
  · refine ⟨by unfold f; decide, fun e ↦ ?_⟩
    have h (d : graph.E) (hd : d ≠ 3) (a : graph.E) (ha : a ≠ d)
        (hs : graph.src a = 0) (ht : graph.tgt a = 1) :
        graph.GraphReach (Finset.univ.erase d) 3 0 :=
      Relation.ReflTransGen.tail
        (Relation.ReflTransGen.single ⟨3, Finset.mem_erase.mpr ⟨Ne.symm hd, Finset.mem_univ _⟩,
          Or.inr ⟨rfl, rfl⟩⟩)
        ⟨a, Finset.mem_erase.mpr ⟨ha, Finset.mem_univ _⟩, Or.inr ⟨hs, ht⟩⟩
    change Fin 4 at e
    fin_cases e
    · exact h 0 (by decide) 1 (by decide) rfl rfl
    · exact h 1 (by decide) 0 (by decide) rfl rfl
    · exact Relation.ReflTransGen.refl
    exact Relation.ReflTransGen.refl
  rintro v (rfl | hv)
  · exact Or.inr rfl
  change v = 3 at hv
  subst v
  exact Or.inl rfl

/-- Marking both branch vertices permits simultaneous derangements of
vertices and edges. -/
theorem central_not_hfpp : ¬ HomeomorphismFixedPointProperty Central := by
  let p : Fin 4 ≃ Fin 4 := (Equiv.swap 0 1).trans (Equiv.swap 2 3)
  have hm : Matches (G := graph) (H := graph) {0, 1} {0, 1} p p := by
    constructor
    · simp only [mem_insert_iff, mem_singleton_iff]
      unfold p
      decide
    · unfold p
      decide
  have hp : ∀ i, p i ≠ i := by unfold p; decide
  intro hh
  rcases (homeomorphismFixedPointProperty_iff (recognizable _)).mp hh p p hm with
    ⟨i, hi⟩ | ⟨i, hi⟩ <;> exact hp i hi

/-- Each double marking is connected. -/
theorem connected_pair (a b : graph.V) : ConnectedSpace (Realize graph {a, b}) :=
  MarkedCoarsening.connected (large noIsolates) ((insert_nonempty _ _).image Space.vtx)

/-- Moving two marks on this one graph gives every possible combination
of the two fixed point properties. -/
theorem trichotomy :
    (FixedPointProperty Near ∧ HomeomorphismFixedPointProperty Near) ∧
    (¬ FixedPointProperty Far ∧ HomeomorphismFixedPointProperty Far) ∧
    (¬ FixedPointProperty Central ∧ ¬ HomeomorphismFixedPointProperty Central) :=
  ⟨⟨near_fpp, ⟨fun e ↦ near_fpp.out e e.continuous⟩⟩, ⟨far_not_fpp, far_hfpp⟩,
    fun h ↦ central_not_hfpp ⟨fun e ↦ h.out e e.continuous⟩, central_not_hfpp⟩

end TopologyByExample.MarkedGraph.Double
