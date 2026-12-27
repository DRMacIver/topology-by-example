/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.VerticalBernsteinProjection

/-!
# Automorphisms of sections

For a relatively closed set of nonzero coordinates the graph test applies unchanged.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.VerticalBernstein

open CDHBernstein

/-- Multiplication carrying one base point to another preserves the base. -/
def ScaleStable (S : Set ℂ) : Prop :=
  0 ∉ S ∧ ∀ c : ℂˣ, ∀ x ∈ S, c.val * x ∈ S → ∀ z, c.val * z ∈ S ↔ z ∈ S

variable {p : Position} {S : Set ℂ}

theorem Complete.homogeneous_section (hp : Complete p) (hs : ScaleStable S) :
    HomogeneousSpace (sectionSet p.P S) := by
  constructor
  intro x y
  have he (z : sectionSet p.P S) : z.val ∉ p.Q := disjoint_left.mp p.disjoint z.property.1
  have hh (z : sectionSet p.P S) : z.val ∈ H := fun h ↦ hs.1 (h ▸ z.property.2)
  obtain ⟨g, hg, ⟨c, hv⟩, hxy⟩ := hp.move _ _ (hh x) (hh y) (he x) (he y)
  have hc : c.val * x.val.1 ∈ S := by rw [← hv, hxy]; exact y.property.2
  have hi (z : V) : g z ∈ sectionSet p.P S ↔ z ∈ sectionSet p.P S := by
    refine and_congr (p.pos.maps_iff hg z) ?_
    rw [hv]
    exact hs.2 c _ x.property.2 hc _
  exact ⟨g.homeo.subtype (fun z ↦ (hi z).symm), Subtype.ext hxy⟩

theorem Complete.trapped_section (hp : Complete p) (hz : 0 ∉ S)
    (hs : ∀ z : ℂ, z ≠ 0 → z ∈ closure S → z ∈ S)
    (h : sectionSet p.P S ≃ₜ sectionSet p.P S) :
    ∃ G ≤ p.G, Countable G ∧ ∃ A : Set V, A.Countable ∧
      ∀ x : sectionSet p.P S, x.val ∉ A → (h x).val ∈ orbit G x.val := by
  rcases hp.trap ⟨relation h, isClosed_closure⟩ with
    ⟨x, hx, y, _, he, ha, hb⟩ | ⟨G, hg, hc, K, hk, hm⟩
  · have hu : relation h ⊆ {b : V × V | b.1.1 ∈ closure S} := by
      refine closure_minimal ?_ (isClosed_closure.preimage continuous_fst.fst)
      rintro _ ⟨a, rfl⟩
      exact subset_closure a.property.2
    let a : sectionSet p.P S := ⟨x, ha, hs _ hx (hu he.1)⟩
    have e := vertical h a y he.1
    exact (disjoint_left.mp p.disjoint (h a).property.1 (e ▸ hb)).elim
  let D := (Subtype.val ∘ h) ⁻¹' K
  have hd : D.Countable := hk.preimage (Subtype.val_injective.comp h.injective)
  refine ⟨G, hg, hc, _, hd.image Subtype.val, ?_⟩
  intro x hx
  have hh (z : sectionSet p.P S) : z.val ∈ H := fun h ↦ hz (h ▸ z.property.2)
  have e := hm _ (hh x) _ (hh (h x)) (graph_pin h x)
  exact (e.resolve_left (disjoint_left.mp p.disjoint x.property.1)).resolve_left
    (fun he ↦ hx ⟨x, he, rfl⟩)

end TopologyByExample.VerticalBernstein
