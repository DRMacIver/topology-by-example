/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MarkedGraphRoutes

/-!
# Fixed points with some vertices marked

Avoiding walks still give counterexamples when the vertex map respects
the marks. Marking exactly the endpoints of a bridge forces fixed points,
even among maps that do not preserve the entire vertex set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Topology

namespace TopologyByExample.MarkedGraph

open CWComplexes FinGraph MarkedCoarsening

variable {G : FinGraph} {M : Set G.V}

/-- A vertex prescription moving all vertices, respecting the marks and
passing the avoiding-walk test disproves FPP for the given marking. -/
theorem not_fixedPointProperty_of_avoids (h : NoIsolates G) {f : G.V → G.V}
    (hf : AvoidsEdges G f) (hm : MapsTo f M M) : ¬ FixedPointProperty (Realize G M) := by
  obtain ⟨F, hc, he, hfin, hn⟩ := extension h hf
  have hm' : MapsTo F (vertices G M) (vertices G M) := by
    rintro _ ⟨v, hv, rfl⟩
    exact ⟨f v, hm hv, (he v).symm⟩
  intro hp
  obtain ⟨x, hx⟩ := hp.out _ (continuous_of_mapsTo hc hm' (fun y ↦ (hfin y).countable))
  exact hn x.val (congrArg val hx)

/-- A graph with exactly the endpoints of one bridge marked has FPP. -/
theorem fixedPointProperty_of_bridge (h : NoIsolates G) (e : G.E)
    (hb : ¬ G.GraphReach (Finset.univ.erase e) (G.src e) (G.tgt e)) :
    FixedPointProperty (Realize G {G.src e, G.tgt e}) := by
  refine ⟨fun F hc ↦ ?_⟩
  by_contra! hn
  let g (x : G.Space) := (F (mk x)).val
  have hg : Continuous g := (probes {G.src e, G.tgt e} g).mp (hc.comp continuous_of)
  have hne (x : G.Space) : g x ≠ x := fun he ↦ hn (mk x) (congrArg mk he)
  have hm := maps_marks h F hc hn
  obtain ⟨a, ha, he⟩ := hm (mem_vertices.mpr (show G.src e ∈ ({G.src e, G.tgt e} : Set G.V)
    from Or.inl rfl))
  obtain ⟨b, hb', he'⟩ := hm (mem_vertices.mpr (show G.tgt e ∈ ({G.src e, G.tgt e} : Set G.V)
    from Or.inr rfl))
  have ha' : a = G.tgt e := ha.resolve_left (fun h ↦ hne _ (he.symm.trans (congrArg Space.vtx h)))
  have hb'' : b = G.src e :=
    hb'.resolve_right (fun h ↦ hne _ (he'.symm.trans (congrArg Space.vtx h)))
  apply hb
  apply graphReach_symm
  refine reach_of_avoids h e (hg.comp (continuous_edge e)) ?_ ?_ (fun _ ↦ hne _)
  · rw [comp_apply, edge_zero, ← ha']
    exact he.symm
  rw [comp_apply, edge_one, ← hb'']
  exact he'.symm

/-- One and the same fixed-point-free extension works for every marking
respected by the vertex map. -/
theorem simultaneous_extension (h : NoIsolates G) {f : G.V → G.V} (hf : AvoidsEdges G f) :
    ∃ F : G.Space → G.Space, Continuous F ∧ (∀ v, F (Space.vtx v) = Space.vtx (f v)) ∧
      (∀ y, (F ⁻¹' {y}).Finite) ∧ (∀ x, F x ≠ x) ∧
      ∀ M, MapsTo f M M → Continuous (fun x : Realize G M ↦ (mk (F x.val) : Realize G M)) := by
  obtain ⟨F, hc, he, hfin, hn⟩ := extension h hf
  refine ⟨F, hc, he, hfin, hn, fun M hm ↦ continuous_of_mapsTo hc ?_
    (fun y ↦ (hfin y).countable)⟩
  rintro _ ⟨v, hv, rfl⟩
  exact ⟨f v, hm hv, (he v).symm⟩

end TopologyByExample.MarkedGraph
