/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.AsphericalUnion
public import TopologyByExample.Wip.FiniteT0FullWedgeAspherical
public import TopologyByExample.Wip.HurewiczAcyclicProof

/-!
# Asphericity under finite-space gluing

Whitehead's union theorem and its specialization to an open wedge can use the
proved Hurewicz theorem for simply connected acyclic spaces. These forms apply
to finite-space models built by open gluing once the injections on fundamental
groups have been established.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology

namespace TopologyByExample

/-- A directed open union of aspherical spaces is aspherical. A pair of based cubes and their
basepoint lie in a common member of the cover by compactness. -/
theorem asphericalSpace_of_directed_open_cover
    {X ι : Type*} [TopologicalSpace X] [Nonempty ι]
    (U : ι → Set X) (hU : ∀ i, IsOpen (U i)) (hcover : ⋃ i, U i = univ)
    (hdir : Directed (· ⊆ ·) U) (hasph : ∀ i, AsphericalSpace (U i)) :
    AsphericalSpace X := by
  refine ⟨fun x n hn ↦ ⟨fun a b ↦ Quotient.inductionOn₂ a b fun p q ↦ ?_⟩⟩
  let S := range p.val ∪ range q.val ∪ {x}
  have hc : IsCompact S :=
    ((isCompact_range p.val.continuous).union (isCompact_range q.val.continuous)).union
      isCompact_singleton
  obtain ⟨i, hi⟩ := hc.elim_directed_cover U hU (hcover.symm ▸ subset_univ S) hdir
  let xU : U i := ⟨x, hi (Or.inr (mem_singleton x))⟩
  let pU : GenLoop (Fin n) (U i) xU :=
    ⟨⟨fun t ↦ ⟨p.val t, hi (Or.inl (Or.inl (mem_range_self t)))⟩,
      p.val.continuous.subtype_mk _⟩, fun t ht ↦ Subtype.ext (p.property t ht)⟩
  let qU : GenLoop (Fin n) (U i) xU :=
    ⟨⟨fun t ↦ ⟨q.val t, hi (Or.inl (Or.inr (mem_range_self t)))⟩,
      q.val.continuous.subtype_mk _⟩, fun t ht ↦ Subtype.ext (q.property t ht)⟩
  have he : (Quotient.mk' pU : HomotopyGroup.Pi n (U i) xU) = Quotient.mk' qU :=
    (hasph i).out xU n hn |>.elim _ _
  obtain ⟨H⟩ : GenLoop.Homotopic pU qU := Quotient.exact he
  exact Quotient.sound ⟨{
    toContinuousMap := (ContinuousMap.subtypeVal (U i)).comp H.toContinuousMap
    map_zero_left := fun t ↦ congrArg Subtype.val (H.apply_zero t)
    map_one_left := fun t ↦ congrArg Subtype.val (H.apply_one t)
    prop' := fun s t ht ↦ congrArg Subtype.val (H.eq_fst s ht) }⟩

/-- An open wedge of finite spaces is aspherical exactly when its pieces are. -/
theorem Wedge.IsOpenWedge.asphericalSpace_iff_finite
    {X : Type*} [TopologicalSpace X] [Finite X] [T0Space X] [PathConnectedSpace X]
    {U V : Set X} {p : X} (h : Wedge.IsOpenWedge U V p) :
    AsphericalSpace X ↔ AsphericalSpace U ∧ AsphericalSpace V :=
  h.asphericalSpace_iff_of_finite hurewiczAcyclic

/-- Whitehead's theorem for an open union of finite aspherical spaces with an
aspherical intersection and injective maps on fundamental groups. -/
theorem AsphericalUnion.asphericalSpace_finite
    {X : Type*} [TopologicalSpace X] [Finite X] [T0Space X] [PathConnectedSpace X]
    {U V : Set X} (hU : IsOpen U) (hV : IsOpen V) (hUV : U ∪ V = univ)
    [AsphericalSpace U] [AsphericalSpace V] [AsphericalSpace (U ∩ V : Set X)]
    (iU : AsphericalUnion.PiOneInjective U) (iV : AsphericalUnion.PiOneInjective V)
    (iUV : AsphericalUnion.PiOneInjective (U ∩ V)) : AsphericalSpace X :=
  AsphericalUnion.asphericalSpace_of_finite hU hV hUV iU iV iUV hurewiczAcyclic

assert_standard_axioms Wedge.IsOpenWedge.asphericalSpace_iff_finite
assert_standard_axioms AsphericalUnion.asphericalSpace_finite
assert_standard_axioms asphericalSpace_of_directed_open_cover

end TopologyByExample
