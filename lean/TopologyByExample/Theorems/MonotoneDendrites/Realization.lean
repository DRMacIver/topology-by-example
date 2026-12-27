/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MonotoneDendrites.Monotone
public import TopologyByExample.Theorems.MonotoneDendrites.Test
import TopologyByExample.Theorems.SparseTwin010

/-!
# Realizing an embedded order by a monotone quotient

Identify two points passing all the same cut tests. Closedness yields
a Hausdorff quotient and arc convexity gives connected fibres. The preorder
defined by the tests agrees with the rooted order of the quotient, so the
proposed order becomes a dense system of cuts there.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace
open TopologyByExample.DendriteTheory TopologyByExample.DendriteC2

namespace TopologyByExample.MonotoneDendrites

variable {X : Type} [TopologicalSpace X]

/-- A compact Hausdorff space modulo a closed equivalence relation has
Hausdorff quotient. -/
theorem hausdorff_quotient [CompactSpace X] [T2Space X] (R : Setoid X)
    (hr : IsClosed {z : X × X | R.r z.1 z.2}) : T2Space (Quotient R) := by
  let q := Quotient.mk R
  have hc : IsClosedMap q := by
    intro C hC
    apply isQuotientMap_quotient_mk'.isClosed_preimage.mp
    have he : q ⁻¹' (q '' C) = Prod.snd '' ((C ×ˢ univ) ∩ {z : X × X | R.r z.1 z.2}) := by
      ext x
      constructor
      · rintro ⟨y, hy, he⟩
        exact ⟨(y, x), ⟨⟨hy, trivial⟩, Quotient.exact he⟩, rfl⟩
      · rintro ⟨⟨y, z⟩, ⟨⟨hy, -⟩, he⟩, rfl⟩
        exact ⟨y, hy, Quotient.sound he⟩
    change IsClosed (q ⁻¹' (q '' C))
    rw [he]
    exact isClosedMap_snd_of_compactSpace _ ((hC.prod isClosed_univ).inter hr)
  have hq : Surjective q := Quotient.mk_surjective
  have : NormalSpace (Quotient R) :=
    normalSpace_of_closed_continuous_surjective continuous_quotient_mk' hc hq
  have : T1Space (Quotient R) := by
    refine ⟨fun y ↦ ?_⟩
    obtain ⟨x, rfl⟩ := hq y
    rw [← image_singleton]
    exact hc _ isClosed_singleton
  infer_instance

variable {I : Type*} [PartialOrder I] {r : X} {e : I → X}

private theorem quotient_order [DendriteC2.Tree X] [DenselyOrdered I]
    {Y : Type} [TopologicalSpace Y] [DendriteC2.Tree Y]
    (he : Placed r e) {q : X → Y} (hq : MonotoneOnto q)
    (heq : ∀ x y, q x = q y ↔ Test r e x y ∧ Test r e y x) (x y) :
    Under (q r) (q x) (q y) ↔ Test r e x y := by
  constructor
  · intro h
    obtain ⟨z, hz, hz'⟩ := (show q x ∈ q '' arcHull r y by rw [hq.image_arc]; exact h)
    exact ((heq _ _).mp hz').2.trans (.of_under he hz)
  · intro h
    obtain ⟨hx, hy, -⟩ := median_mem r x y
    have he' := (heq _ _).mpr ⟨h.meet he, Test.of_under he hx⟩
    exact he'.symm ▸ hq.between hy

private theorem quotient_cuts [DendriteC2.Tree X] [DenselyOrdered I]
    {Y : Type} [TopologicalSpace Y] [DendriteC2.Tree Y]
    (he : Placed r e) (hs : SeparatedBelow I) {q : X → Y} (hq : MonotoneOnto q)
    (heq : ∀ x y, q x = q y ↔ Test r e x y ∧ Test r e y x) :
    Cuts (q r) (q ∘ e) := by
  have ho := quotient_order he hq heq
  have hstrict (x y) : Strict (q r) (q x) (q y) ↔ Test r e x y ∧ ¬ Test r e y x := by
    rw [← ho, ← ho]
    exact ⟨fun h ↦ ⟨h.1, h.not_ge⟩, fun h ↦ ⟨h.1, fun e ↦ h.2 (e ▸ Under.refl _ _)⟩⟩
  refine ⟨fun i j ↦ (Test.iff_le he hs _ _).symm.trans (ho _ _).symm, fun x y hxy ↦ ?_⟩
  obtain ⟨x, rfl⟩ := hq.surjective x
  obtain ⟨y, rfl⟩ := hq.surjective y
  obtain ⟨h, hn⟩ := (hstrict _ _).mp hxy
  obtain ⟨k, hk, hk'⟩ := Test.interpolate he h hn
  exact ⟨k, (hstrict _ _).mpr hk, (hstrict _ _).mpr hk'⟩

/-- Any placement of a predecessor-separated order can be made dense by
a monotone quotient onto a dendrite. -/
theorem Placed.realize (he : Placed r e) (hs : SeparatedBelow I) (hX : DendriteSpace X) :
    ∃ (Y : Type) (_ : TopologicalSpace Y) (q : X → Y),
      DendriteSpace Y ∧ MonotoneOnto q ∧ Cuts (q r) (q ∘ e) := by
  have := tree_of_dendrite hX
  have := he.denselyOrdered hs
  let R : Setoid X :=
    ⟨fun x y ↦ Test r e x y ∧ Test r e y x,
      fun _ ↦ ⟨Test.refl he _, Test.refl he _⟩, fun h ↦ h.symm,
      fun h g ↦ ⟨h.1.trans g.1, g.2.trans h.2⟩⟩
  let q := Quotient.mk R
  have hcl : IsClosed {z : X × X | R.r z.1 z.2} :=
    (Test.closed he).inter ((Test.closed he).preimage continuous_swap)
  have := hausdorff_quotient R hcl
  have heq (x y) : q x = q y ↔ Test r e x y ∧ Test r e y x :=
    ⟨Quotient.exact, fun h ↦ Quotient.sound h⟩
  have hq : MonotoneOnto q := by
    have hsur : Surjective q := Quotient.mk_surjective
    refine ⟨continuous_quotient_mk', hsur, fun y ↦ ?_⟩
    obtain ⟨x, rfl⟩ := hsur y
    refine ⟨⟨x, rfl⟩, preconnected_of_convex fun u hu v hv z hz ↦ ?_⟩
    obtain ⟨hu, hu'⟩ := (heq _ _).mp hu
    obtain ⟨hv, hv'⟩ := (heq _ _).mp hv
    exact (heq _ _).mpr (Test.convex hu hv hu' hv' hz)
  have hY := hq.dendrite hX
  have := tree_of_dendrite hY
  exact ⟨_, _, q, hY, hq, quotient_cuts he hs hq heq⟩

end TopologyByExample.MonotoneDendrites
