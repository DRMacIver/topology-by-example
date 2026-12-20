/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MarkedGraphExamples
public import TopologyByExample.Spaces.MarkedCoarseningExamples
import TopologyByExample.Theorems.CWComplexExclusionsBase

/-!
# Shared properties of three double markings of a graph

The three choices of the second mark give different fixed point behaviour.
All retain path connectedness and local connectedness, but none is locally
path connected. Removing the endpoints of the opposite pendant edge
separates its interior from the first mark by the path test.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Topology TopologicalSpace

namespace TopologyByExample.MarkedGraph.Double

open CWComplexes FinGraph MarkedCoarsening CompactTests

variable (b : graph.V)

/-- The first mark is always present. -/
theorem marked : (vertices graph {0, b}).Nonempty :=
  ⟨.vtx 0, mem_vertices.mpr (Or.inl rfl)⟩

/-- The first vertex still gives a point. -/
theorem nonempty : Nonempty (Realize graph {0, b}) := ⟨mk (.vtx 0)⟩

/-- All three markings retain compactness. -/
theorem compact : CompactSpace (Realize graph {0, b}) := MarkedCoarsening.compact

/-- The compact coincidence test holds for every marking. -/
theorem kTwoHausdorff : KTwoHausdorff (Realize graph {0, b}) :=
  have := metrizable graph
  MarkedCoarsening.kTwoHausdorff

/-- Intersections of two compact sets remain compact. -/
theorem coherent : CoherentSpace (Realize graph {0, b}) :=
  have := metrizable graph
  MarkedCoarsening.coherent

/-- The old countable base remains a k-network. -/
theorem countableKNetwork : CountableKNetwork (Realize graph {0, b}) := by
  have := metrizable graph
  have := CountableKNetwork.of_secondCountable (X := graph.Space)
  exact MarkedCoarsening.countableKNetwork

/-- The old graph is itself an uncountable compact subset. -/
theorem not_weakHausdorff : ¬ WeakHausdorffSpace (Realize graph {0, b}) := by
  have := metrizable graph
  intro h
  have := connected
  exact large noIsolates univ isOpen_univ univ_nonempty
    ((compact_separation_iff (marked b)).1.mp h univ isCompact_univ)

/-- Compact Hausdorff tests recover a strictly finer topology. -/
theorem not_compactlyGenerated : ¬ CompactlyGeneratedSpace (Realize graph {0, b}) := by
  have := metrizable graph
  intro h
  have hc := (compactlyGenerated_iff.mp h).resolve_left (marked b).ne_empty
  have := connected
  exact large noIsolates univ isOpen_univ univ_nonempty countable_univ

/-- Paths in the ordinary connected graph remain continuous. -/
theorem pathConnected : PathPreconnectedSpace (Realize graph {0, b}) := by
  have := connected
  have := graph.cwComplexSpace
  exact ⟨fun x y ↦ ((cw_connected_pathPreconnected (X := graph.Space)).joined x.val y.val).map
    continuous_of⟩

/-- Local connectedness survives the marking. -/
theorem locallyConnected : LocallyConnectedSpace (Realize graph {0, b}) := by
  have := graph.cwComplexSpace
  have := cw_locallyConnected (X := graph.Space)
  exact MarkedCoarsening.locallyConnected (large noIsolates)

/-- No open orbit can contain the first mark. -/
theorem not_openOrbits : ¬ OpenOrbitsSpace (Realize graph {0, b}) := by
  intro ho
  obtain ⟨p, hp⟩ := marked b
  apply large noIsolates _ (ho.out (mk p)).1 ⟨p, Homeomorph.refl _, rfl⟩
  apply ((toFinite ({0, b} : Set graph.V)).image Space.vtx).countable.mono
  rintro q ⟨e, he⟩
  have h := (unmark_marks e p).mpr hp
  change (e (mk p)).val ∈ _ at h
  rwa [he] at h

/-- The first mark has no path connected neighbourhood avoiding both
endpoints of the opposite pendant edge. -/
theorem not_locallyPathConnected : ¬ LocallyPathConnectedSpace (Realize graph {0, b}) := by
  intro h
  let U : Set (Realize graph {0, b}) := {mk (.vtx 1), mk (.vtx 3)}ᶜ
  let a : Realize graph {0, b} := mk (.vtx 0)
  have hu : IsOpen U := ((finite_singleton _).insert _).isClosed.isOpen_compl
  have ha : a ∈ U := by
    simp [a, U, show (0 : graph.V) ≠ 1 by decide, show (0 : graph.V) ≠ 3 by decide]
  have hcc := (hu.pathComponentIn a).2 _ (mem_vertices.mpr (Or.inl rfl))
    (mem_pathComponentIn_self ha)
  let r : Ioo (0 : ℝ) 1 := ⟨1 / 2, by norm_num, by norm_num⟩
  apply large noIsolates _ (isOpen_openEdge (3 : graph.E)) ⟨_, r, rfl⟩
  apply hcc.mono
  rintro x hx ⟨γ, hγ⟩
  have hc := (probes {0, b} (val ∘ γ)).mp γ.continuous
  have hm : range (val ∘ γ) ⊆ graph.openEdge 3 := by
    refine (isPreconnected_range hc).subset_left_of_subset_union (isOpen_openEdge _)
      (isCompact_range (continuous_edge (3 : graph.E))).isClosed.isOpen_compl ?_ ?_
      ⟨x, ⟨1, by rw [comp_apply, Path.target]⟩, hx⟩
    · apply disjoint_left.mpr
      rintro _ ⟨s, rfl⟩ hn
      exact hn ⟨coord s, edge_coord _ s⟩
    rintro _ ⟨t, rfl⟩
    by_cases he : (γ t).val ∈ range (graph.edge 3)
    · obtain ⟨s, hs⟩ := he
      rcases unitInterval_cases s with rfl | rfl | ⟨h₀, h₁⟩
      · rw [edge_zero] at hs
        exact (hγ t (Or.inl (congrArg mk hs.symm))).elim
      · rw [edge_one] at hs
        exact (hγ t (Or.inr (congrArg mk hs.symm))).elim
      exact Or.inl ⟨_, hs.symm.trans (edge_of_mem_Ioo _ h₀ h₁)⟩
    exact Or.inr he
  obtain ⟨s, hs⟩ := hm (mem_range_self 0)
  rw [comp_apply, Path.source] at hs
  cases hs

/-- Any two distinct marks in this family give finite dimension. -/
theorem finiteDimensional (h : 0 ≠ b) : FiniteDimensionalSpace (Realize graph {0, b}) :=
  ⟨2, (dimension_pair h 2).mpr le_rfl⟩

/-- Dimension one is too small for a double marking. -/
theorem not_dimAtMostOne (h : 0 ≠ b) : ¬ DimAtMostOneSpace (Realize graph {0, b}) :=
  fun hp ↦ (by decide : ¬ 2 ≤ 1) ((dimension_pair h 1).mp hp.out)

/-- Homeomorphisms also have fixed points for the adjacent pair. -/
theorem near_hfpp : HomeomorphismFixedPointProperty Near := trichotomy.1.2

/-- The deranging homeomorphism for the central pair also disproves FPP. -/
theorem central_not_fpp : ¬ FixedPointProperty Central := trichotomy.2.2.1

end TopologyByExample.MarkedGraph.Double
