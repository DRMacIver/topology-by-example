/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.OrderDuality.Lift
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Deck transformations on the dual graph

A deck transformation permutes the vertices of each simplex in order.
Its action on chambers is free. Two chambers lie in the same orbit if they
project to the same simplex, since it suffices to match one of their vertices.
This gives finitely many orbits when the base is finite.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public noncomputable section

open Set Topology

namespace TopologyByExample.FinitePoset.Dual

open TopologyByExample.FiniteT0.Lefschetz (Chain)

variable {P Q G : Type*} [PartialOrder P] [PartialOrder Q] {π : P → Q}
  [TopologicalSpace P] [Topology.IsUpperSet P] [TopologicalSpace Q] [Topology.IsUpperSet Q]
  [Group G] [MulAction G P] (hp : IsQuotientCoveringMap π G)

omit [PartialOrder Q] [Topology.IsUpperSet Q] in
include hp in
theorem deck_mono (g : G) : Monotone (fun x : P ↦ g • x) :=
  fun _ _ h ↦ IsUpperSet.specializes_iff_le.mp
    ((IsUpperSet.specializes_iff_le.mpr h).map (hp.continuous_const_smul g))

/-- A deck transformation is an order embedding. -/
def deckMap (g : G) : P ↪o P where
  toFun x := g • x
  inj' := MulAction.injective g
  map_rel_iff' := by
    intro a b
    change g • a ≤ g • b ↔ a ≤ b
    exact ⟨fun h ↦ by simpa using deck_mono hp g⁻¹ h, fun h ↦ deck_mono hp g h⟩

variable {D : Chambers P (Chain P 4) (Chain P 3)}

omit [TopologicalSpace P] [Topology.IsUpperSet P] in
theorem Chambers.Genuine.map_adj (d : D.Genuine) (f : P ↪o P) {c b : Chain P 4}
    (edge : D.Adj c b) : D.Adj (c.map f) (b.map f) := by
  have hit (r : Chain P 3) (t : Chain P 4) (h : D.Touch t r) :
      D.Touch (t.map f) (r.map f) :=
    (d.touch _ _).mpr (Finset.map_subset_map.mpr ((d.touch _ _).mp h))
  obtain ⟨r, hr⟩ := edge
  have hl := hit r (D.left r) (Or.inl rfl)
  have hu := hit r (D.right r) (Or.inr rfl)
  have ne : (D.left r).map f ≠ (D.right r).map f := by
    intro eq
    apply d.sep r
    exact Chain.ext (Finset.map_injective f.toEmbedding (congrArg Chain.carrier eq))
  refine ⟨r.map f, ?_⟩
  unfold Chambers.Touch at hl hu
  rcases hr with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ <;> grind

/-- The action on chambers of a regular cover of a finite poset. -/
def deck [Finite Q] (d : D.Genuine) : D.Deck G := by
  classical
  let h := OrderCover.regular hp
  let act (g : G) (c : Chain P 4) := c.map (deckMap hp g)
  have proj (g : G) (c : Chain P 4) : h.push (act g c) = h.push c := by
    apply Chain.ext
    change (c.carrier.map (deckMap hp g).toEmbedding).image π = c.carrier.image π
    rw [Finset.map_eq_image, Finset.image_image]
    exact Finset.image_congr fun _ _ ↦ hp.map_smul g
  refine ⟨act, ?_, ?_, ?_, fun g _ _ edge ↦ d.map_adj (deckMap hp g) edge⟩
  · intro g k c
    apply Chain.ext
    change c.carrier.map _ = (c.carrier.map _).map _
    simp only [Finset.map_eq_image, Finset.image_image]
    exact Finset.image_congr fun x _ ↦ mul_smul g k x
  · intro c g k eq
    obtain ⟨x, hx⟩ := Finset.card_pos.mp (show 0 < c.carrier.card by rw [c.card_eq]; decide)
    have hg : g • x ∈ (act g c).carrier := Finset.mem_map_of_mem (deckMap hp g).toEmbedding hx
    have hk : k • x ∈ (act k c).carrier := Finset.mem_map_of_mem (deckMap hp k).toEmbedding hx
    change act g c = act k c at eq
    rw [eq] at hg
    exact hp.isCancelSMul.right_cancel' g k x
      (h.inj_simplex (act k c) hg hk ((hp.map_smul g).trans (hp.map_smul k).symm))
  · let pick := rangeSplitting (h.push (k := 4))
    refine ⟨range pick, finite_range _, fun b ↦ ?_⟩
    let c := pick (rangeFactorization h.push b)
    have eq : h.push c = h.push b := apply_rangeSplitting _ _
    obtain ⟨x, hx⟩ := Finset.card_pos.mp (show 0 < b.carrier.card by rw [b.card_eq]; decide)
    have mem : π x ∈ (h.push c).carrier := eq.symm ▸ h.mem_push hx
    obtain ⟨y, hy, he⟩ := Finset.mem_image.mp mem
    obtain ⟨g, rfl⟩ := hp.apply_eq_iff_mem_orbit.mp he.symm
    exact ⟨c, mem_range_self _, g, h.inj_star _ (Finset.mem_map_of_mem
      (deckMap hp g).toEmbedding hy) hx ((proj g c).trans eq)⟩

assert_standard_axioms deck

end TopologyByExample.FinitePoset.Dual
