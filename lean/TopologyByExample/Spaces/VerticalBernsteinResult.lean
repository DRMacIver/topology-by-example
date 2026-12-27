/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.VerticalBernsteinRecursion
public import TopologyByExample.Spaces.CDHBernsteinAmbient
public import TopologyByExample.Spaces.CDHBernsteinSubsets
public import Mathlib.Topology.Algebra.Module.PerfectSpace

/-!
# The two subspaces in the completed colouring

Matches on both spaces restrict from homeomorphisms of the ambient space.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.VerticalBernstein

open CDHBernstein

/-- The complement of the hyperplane within the first colour. -/
def off (X : Set V) : Set V := X ∩ H

variable {p : Position}

theorem Complete.bernstein (hp : Complete p) : Bernstein p.P := by
  intro F hF hu
  obtain ⟨hf, x, hx, hy⟩ := hp.hit ⟨F, hF⟩ hu
  exact ⟨hf, x, hx, fun h ↦ disjoint_left.mp p.disjoint h hy⟩

theorem Complete.matched (hp : Complete p) : Matched p.P := by
  intro D E hc hd ht he hD hE
  have hh := p.disjoint.mono_left (union_subset hD hE)
  obtain ⟨g, hg, h⟩ := hp.matchSets ⟨D, hc, hd⟩ ⟨E, ht, he⟩ hh
  exact ⟨g.homeo, h, p.pos.maps_iff hg⟩

theorem Complete.cdh (hp : Complete p) : CountableDenseHomogeneousSpace p.P := by
  have : PerfectSpace V := perfectSpace_of_module ℝ _
  exact hp.matched.cdh hp.bernstein.dense

theorem Complete.homogeneous (hp : Complete p) : HomogeneousSpace (off p.P) := by
  constructor
  intro x y
  have he (z : off p.P) : z.val ∉ p.Q := disjoint_left.mp p.disjoint z.property.1
  obtain ⟨g, hg, hv, hxy⟩ := hp.move _ _ x.property.2 y.property.2 (he x) (he y)
  have hi (z : V) : g z ∈ off p.P ↔ z ∈ off p.P :=
    and_congr (p.pos.maps_iff hg z) (not_congr (hv.zero_iff z))
  exact ⟨g.homeo.subtype (fun z ↦ (hi z).symm), Subtype.ext hxy⟩

theorem Complete.trapped (hp : Complete p) (h : off p.P ≃ₜ off p.P) :
    ∃ G ≤ p.G, Countable G ∧ ∃ A : Set V, A.Countable ∧
      ∀ x : off p.P, x.val ∉ A → (h x).val ∈ orbit G x.val := by
  rcases hp.trap ⟨relation h, isClosed_closure⟩ with
    ⟨x, hx, y, _, he, ha, hb⟩ | ⟨G, hg, hc, K, hk, hm⟩
  · have e := vertical h ⟨x, ha, hx⟩ y he.1
    exact (disjoint_left.mp p.disjoint (h ⟨x, ha, hx⟩).property.1 (e ▸ hb)).elim
  let D := (Subtype.val ∘ h) ⁻¹' K
  have hd : D.Countable := hk.preimage (Subtype.val_injective.comp h.injective)
  refine ⟨G, hg, hc, _, hd.image Subtype.val, ?_⟩
  intro x hx
  have e := hm _ x.property.2 _ (h x).property.2 (graph_pin h x)
  exact (e.resolve_left (disjoint_left.mp p.disjoint x.property.1)).resolve_left
    (fun he ↦ hx ⟨x, he, rfl⟩)

end TopologyByExample.VerticalBernstein
