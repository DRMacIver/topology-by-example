/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianDeformation
public import TopologyByExample.Theorems.ArtinianIsolatedUnit
public import TopologyByExample.Theorems.ArtinianAlgebraRetraction
import TopologyByExample.Theorems.ArtinianConstructions
import TopologyByExample.Theorems.TriageBatch4Theorems
import TopologyByExample.Operators.KolmogorovQuotient
import Mathlib.Tactic.TypeStar

/-!
# Contractible components of Artinian H-spaces

A pointed contraction at a marked point of a finite retract lifts through
the relative deformation. Marking a finite dense subset catches every
isolated point of the retract, hence a suitable point for a contraction
whenever the space is contractible. In the other direction a connected
Artinian H-space has a contractible finite homotopy model.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set ContinuousMap

namespace TopologyByExample.ArtinianSpace

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- A pointed contraction lifts along a retraction with a relative homotopy
at the chosen point. -/
theorem lift_pointed (r : C(X, Y)) (i : C(Y, X)) (hr : ∀ y, r (i y) = y)
    {D : Set X} (h : HomotopicRel (ContinuousMap.id X) (i.comp r) D) (y : Y) (hy : i y ∈ D)
    (hc : HomotopicRel (ContinuousMap.id Y) (ContinuousMap.const Y y) {y}) :
    HomotopicRel (ContinuousMap.id X) (ContinuousMap.const X (i y)) {i y} :=
  (h.mono' (singleton_subset_iff.mpr hy)).trans
    (((hc.precomp r).comp_continuousMap i).mono' (singleton_subset_iff.mpr (hr y)))

/-- The equivalence associated to a retraction homotopic to the identity. -/
def equivalenceOfDeformation (r : C(X, Y)) (i : C(Y, X)) (hr : ∀ y, r (i y) = y)
    {D : Set X} (h : HomotopicRel (ContinuousMap.id X) (i.comp r) D) : X ≃ₕ Y where
  toFun := r
  invFun := i
  left_inv := h.homotopic.symm
  right_inv := by rw [show r.comp i = ContinuousMap.id Y from ContinuousMap.ext hr]

variable [ha : ArtinianSpace X]

private theorem exists_pointed_t0 [T0Space X] [hc : ContractibleSpace X] :
    ∃ x : X, HomotopicRel (ContinuousMap.id X) (ContinuousMap.const X x) {x} := by
  obtain ⟨D, -, hd, hden⟩ := finite_dense (univ : Set X)
  obtain ⟨S, hs, -, r, hr, -, h⟩ := finite_deformation hd
  have : Finite S := hs
  let i := ContinuousMap.subtypeVal S
  have := (equivalenceOfDeformation r i hr h).contractibleSpace_iff.mp hc
  obtain ⟨e, ho, he⟩ := FiniteT0.isolated_pointed_contraction S
  obtain ⟨x, hx, hd'⟩ := mem_closure_iff.mp (hden (mem_univ e.val)) _
    (ho.preimage r.continuous) (hr e)
  have hx' : r x = e := hx
  have hxe : i e = x := by rw [← hx']; exact (h.fst_eq_snd hd').symm
  exact ⟨i e, lift_pointed r i hr h e (hxe.symm ▸ hd') he⟩

/-- A contractible Artinian space admits a contraction fixing some point. -/
theorem exists_pointed [hc : ContractibleSpace X] :
    ∃ x : X, HomotopicRel (ContinuousMap.id X) (ContinuousMap.const X x) {x} := by
  have := separationQuotient_iff.mpr ha
  have := KolmogorovQuotient.contractible_iff.mpr hc
  obtain ⟨p, hp⟩ := exists_pointed_t0 (X := SeparationQuotient X)
  obtain ⟨x, rfl⟩ := SeparationQuotient.surjective_mk p
  exact ⟨x, (PointedContractions.separation_iff x).mpr hp⟩

/-- Every contractible Artinian space admits a homotopy unit. -/
theorem unit_of_contractible [ContractibleSpace X] : AdmitsHSpaceStructure X := by
  obtain ⟨x, hx⟩ := exists_pointed (X := X)
  exact FinitePoset.admitsHSpaceStructure_of_homotopicRel_const x hx

private theorem contractible_t0 [T0Space X] [PreconnectedSpace X]
    [h : AdmitsHSpaceStructure X] : ContractibleSpace X := by
  have : Nonempty X := ⟨h.out.some.e⟩
  have : ConnectedSpace X := ⟨inferInstance⟩
  have := alexandrov (X := X)
  have : PathConnectedSpace X := PathConnectedSpace.of_locallyPathConnectedSpace
  obtain ⟨S, hs, -, r, hr, -, hh⟩ := finite_deformation (finite_empty (α := X))
  have : Finite S := hs
  let i := ContinuousMap.subtypeVal S
  exact (equivalenceOfDeformation r i hr hh).contractibleSpace_iff.mpr
    (contractible_compact_retract r i hr)

/-- A connected Artinian H-space is contractible. -/
theorem contractible_of_connected_unit [hp : PreconnectedSpace X]
    [h : AdmitsHSpaceStructure X] : ContractibleSpace X := by
  have := separationQuotient_iff.mpr ha
  have := KolmogorovQuotient.preconnectedSpace_iff.mpr hp
  have := KolmogorovQuotient.admitsHSpace_iff.mpr h
  exact KolmogorovQuotient.contractible_iff.mp contractible_t0

/-- An Artinian space admits a homotopy unit if and only if it has a
contractible path component. -/
theorem unit_iff_contractible_component :
    AdmitsHSpaceStructure X ↔ ∃ x : X, ContractibleSpace (pathComponent x) := by
  have := alexandrov (X := X)
  rw [FiniteT0.admitsHSpaceStructure_iff_pathComponent]
  refine exists_congr fun x ↦ ?_
  have := isPathConnected_iff_pathConnectedSpace.mp (isPathConnected_pathComponent (x := x))
  have : ArtinianSpace (pathComponent x) := of_isInducing Topology.IsInducing.subtypeVal
  exact ⟨fun _ ↦ contractible_of_connected_unit, fun _ ↦ unit_of_contractible⟩

private theorem pointed_ultraconnected_t0 [T0Space X] [UltraconnectedSpace X] (x : X) :
    HomotopicRel (ContinuousMap.id X) (ContinuousMap.const X x) {x} := by
  obtain ⟨S, hs, hsub, r, hr, -, h⟩ := finite_deformation (finite_singleton x)
  have : Finite S := hs
  have : UltraconnectedSpace S :=
    ultraconnectedSpace_of_surjective (fun y ↦ ⟨y.val, hr y⟩) r.continuous
  exact lift_pointed r (ContinuousMap.subtypeVal S) hr h ⟨x, hsub rfl⟩ rfl
    (PointedContractions.of_lindelof_ultraconnected _)

/-- An ultraconnected Artinian space contracts fixing any prescribed point. -/
theorem pointed_ultraconnected [hu : UltraconnectedSpace X] (x : X) :
    HomotopicRel (ContinuousMap.id X) (ContinuousMap.const X x) {x} := by
  have := separationQuotient_iff.mpr ha
  have := KolmogorovQuotient.ultraconnectedSpace_iff.mpr hu
  exact (PointedContractions.separation_iff x).mpr (pointed_ultraconnected_t0 _)

/-- A nonempty normal Artinian space admits a homotopy unit. -/
theorem unit_of_normal [NormalSpace X] (hne : ¬ IsEmpty X) : AdmitsHSpaceStructure X := by
  obtain ⟨x⟩ := not_isEmpty_iff.mp hne
  have := alexandrov (X := X)
  have : PSpace X := alexandrov_pSpace
  have := PSpace.ultraconnected_connectedComponent x
  have : ArtinianSpace (connectedComponent x) := of_isInducing Topology.IsInducing.subtypeVal
  have hc : IsClopen (connectedComponent x) :=
    ⟨isClosed_connectedComponent, isOpen_connectedComponent⟩
  exact PointedContractions.admitsHSpace_of_clopen hc ⟨x, mem_connectedComponent⟩
    (pointed_ultraconnected _)

end TopologyByExample.ArtinianSpace
