/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MarkedGraphLift
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
import TopologyByExample.Spaces.UnitInterval

/-!
# Homeomorphism fixed points on marked graphs

A homeomorphism moving every point must move every vertex and every
open edge. Conversely an automorphism with this action always lifts.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Topology
open scoped unitInterval

namespace TopologyByExample.MarkedGraph

open CWComplexes FinGraph MarkedCoarsening

variable {G : FinGraph} {M : Set G.V}

/-- A nonloop edge is parametrised injectively. -/
theorem injective_edge {e : G.E} (hne : G.src e ≠ G.tgt e) : Injective (G.edge e) := by
  intro t u h
  rcases unitInterval_cases t with rfl | rfl | ⟨h₀, h₁⟩
  · rw [edge_zero] at h
    rcases unitInterval_cases u with rfl | rfl | ⟨hu, hu'⟩
    · rfl
    · rw [edge_one] at h
      exact (hne (Space.vtx.inj h)).elim
    rw [edge_of_mem_Ioo _ hu hu'] at h
    cases h
  · rw [edge_one] at h
    rcases unitInterval_cases u with rfl | rfl | ⟨hu, hu'⟩
    · rw [edge_zero] at h
      exact (hne (Space.vtx.inj h.symm)).elim
    · rfl
    rw [edge_of_mem_Ioo _ hu hu'] at h
    cases h
  rw [edge_of_mem_Ioo _ h₀ h₁] at h
  exact (eq_coord_of_edge h.symm).2.symm

/-- A continuous self-map preserving a nonloop closed edge has a fixed point there. -/
theorem fixed_on_nonloop {e : G.E} (hne : G.src e ≠ G.tgt e) {f : G.Space → G.Space}
    (hc : Continuous f) (h : MapsTo f (range (G.edge e)) (range (G.edge e))) :
    ∃ t, f (G.edge e t) = G.edge e t := by
  choose g hg using fun t ↦ h (mem_range_self (f := G.edge e) t)
  have hcont : Continuous g := by
    have hi := (continuous_edge e).isClosedEmbedding (injective_edge hne)
    apply hi.isEmbedding.isInducing.continuous_iff.mpr
    rw [show G.edge e ∘ g = f ∘ G.edge e from funext hg]
    exact hc.comp (continuous_edge e)
  obtain ⟨t, ht⟩ := UnitInterval.exists_isFixedPt hcont
  exact ⟨t, (hg t).symm.trans (congrArg (G.edge e) ht)⟩

/-- **Homeomorphism fixed point criterion.** Every homeomorphism has a fixed
point precisely when every automorphism of the marked multigraph fixes
a vertex or fixes an edge as an element of the edge set. -/
theorem homeomorphismFixedPointProperty_iff [Nonempty G.E] (hm : Recognizable G M) :
    HomeomorphismFixedPointProperty (Realize G M) ↔
      ∀ p q, Matches M M p q → (∃ v, p v = v) ∨ ∃ e, q e = e := by
  constructor
  · intro h p q hpq
    obtain ⟨s, hs, _⟩ := hpq.signs (fun _ ↦ false)
    obtain ⟨x, hx⟩ := h.out (lift hpq hs)
    exact fixed_of_lift hpq hs x hx
  intro h
  refine ⟨fun f ↦ ?_⟩
  obtain ⟨p, q, hpq, hp, hq⟩ := induced hm hm f
  have hv (v) (he : p v = v) : ∃ x, f x = x :=
    ⟨mk (.vtx v), congrArg mk ((hp v).trans (congrArg Space.vtx he))⟩
  rcases h p q hpq with ⟨v, hv'⟩ | ⟨e, he⟩
  · exact hv v hv'
  by_cases hl : G.src e = G.tgt e
  · apply hv (G.src e)
    have ha := hpq.endpoints e
    rw [he] at ha
    grind
  have he' := closed_edge (hq e)
  rw [he] at he'
  obtain ⟨t, ht⟩ := fixed_on_nonloop hl (unmark f).continuous he'
  exact ⟨mk (G.edge e t), congrArg mk ht⟩

end TopologyByExample.MarkedGraph
