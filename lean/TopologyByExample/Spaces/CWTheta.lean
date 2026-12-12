/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CWThetaDim
public import TopologyByExample.Theorems.CWTwinCells

/-!
# The theta graph

Three parallel edges join two vertices. Reversing the endpoints and cyclically
permuting the edges gives a fixed-point-free homeomorphism. Collapsing one
edge gives the homotopy type of a bouquet of two circles.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set
open scoped unitInterval

namespace TopologyByExample

open CWComplexes FinGraph

/-- The multigraph with three edges, all directed from `false` to `true`. -/
abbrev theta : FinGraph where
  V := Bool
  E := Fin 3
  src _ := false
  tgt _ := true

/-- The geometric realization of the theta graph. -/
abbrev ThetaGraph := theta.Space

namespace ThetaGraph

instance : Nonempty ThetaGraph := ⟨.vtx false⟩

/-- The two vertices and three open edges give a CW decomposition. -/
theorem cwComplexSpace : CWComplexSpace ThetaGraph := theta.cwComplexSpace

/-- The theta graph is a finite union of compact arcs. -/
theorem compactSpace : CompactSpace ThetaGraph := inferInstance

/-- The theta graph has covering dimension at most one. -/
theorem dimAtMostOneSpace : DimAtMostOneSpace ThetaGraph := theta.dimAtMostOneSpace

/-- All three closed edges meet at the initial vertex. -/
theorem preconnectedSpace : PreconnectedSpace ThetaGraph := by
  have h : (⋃ e, range (theta.edge e)) = univ := by
    apply eq_univ_of_forall
    intro x
    cases x with
    | vtx v =>
      apply mem_iUnion.mpr
      refine ⟨(0 : Fin 3), ?_⟩
      change Bool at v
      cases v
      · exact ⟨0, edge_zero _⟩
      · exact ⟨1, edge_one _⟩
    | edgePt e r =>
      exact mem_iUnion.mpr ⟨e, ⟨r.val, r.property.1.le, r.property.2.le⟩,
        edge_of_mem_Ioo e r.property.1 r.property.2⟩
  constructor
  rw [← h]
  exact isPreconnected_iUnion ⟨.vtx false, mem_iInter.mpr fun e ↦ ⟨0, edge_zero e⟩⟩
    (fun e ↦ isPreconnected_range (continuous_edge e))

/-- A spanning tree has one edge, leaving two independent generators. -/
theorem not_abelianFundamentalGroupSpace : ¬AbelianFundamentalGroupSpace ThetaGraph := by
  have : PreconnectedSpace theta.Space := preconnectedSpace
  have : Nonempty theta.V := ⟨false⟩
  obtain ⟨_, ⟨h⟩⟩ := FinGraph.homotopyEquiv_bouquet_card _ theta rfl
  have hr : Fintype.card theta.E + 1 - Fintype.card theta.V = 2 := by decide
  rw [hr] at h
  exact fun ha ↦ Bouquet.not_abelianFundamentalGroupSpace
    ((abelianFundamentalGroupSpace_iff_of_homotopyEquiv h).mp ha)

private def turn (p : Equiv.Perm (Fin 3)) : ThetaGraph → ThetaGraph
  | .vtx v => .vtx (!v)
  | .edgePt e r => .edgePt (p e) ⟨1 - r.val, sub_pos.mpr r.property.2,
      sub_lt_self _ r.property.1⟩

private lemma turn_edge (p : Equiv.Perm (Fin 3)) (e : theta.E) :
    turn p ∘ theta.edge e = theta.edge (p e) ∘ unitInterval.symm := by
  ext t
  simp only [Function.comp_apply]
  rcases unitInterval_cases t with rfl | rfl | ⟨h0, h1⟩
  · rw [edge_zero, unitInterval.symm_zero, edge_one]
    rfl
  · rw [edge_one, unitInterval.symm_one, edge_zero]
    rfl
  · rw [edge_of_mem_Ioo e h0 h1,
      edge_of_mem_Ioo (G := theta) (p e) (t := unitInterval.symm t)
        (sub_pos.mpr h1) (sub_lt_self 1 h0)]
    rfl

private lemma turn_inverse (p : Equiv.Perm (Fin 3)) :
    Function.LeftInverse (turn p.symm) (turn p) := by
  intro x
  cases x with
  | vtx v => simp [turn]
  | edgePt e r =>
    simp only [turn, Equiv.symm_apply_apply, Space.edgePt.injEq, true_and]
    exact Subtype.ext (sub_sub_cancel 1 r.val)

private def turnHomeomorph (p : Equiv.Perm (Fin 3)) : ThetaGraph ≃ₜ ThetaGraph where
  toFun := turn p
  invFun := turn p.symm
  left_inv := turn_inverse p
  right_inv := turn_inverse p.symm
  continuous_toFun := (FinGraph.continuous_iff _).mpr fun e ↦ by
    rw [turn_edge]
    exact (continuous_edge _).comp unitInterval.continuous_symm
  continuous_invFun := (FinGraph.continuous_iff _).mpr fun e ↦ by
    rw [turn_edge]
    exact (continuous_edge _).comp unitInterval.continuous_symm

/-- Swap the vertices while rotating the three edges. No open edge maps to itself. -/
theorem exists_swapping :
    ∃ e : ThetaGraph ≃ₜ ThetaGraph, e (.vtx false) = .vtx true ∧ e (.vtx true) = .vtx false ∧
      ∀ x, e x ≠ x := by
  let p := Equiv.addRight (1 : Fin 3)
  refine ⟨turnHomeomorph p, rfl, rfl, fun x hx ↦ ?_⟩
  change turn p x = x at hx
  cases x with
  | vtx v => cases v <;> cases hx
  | edgePt e r =>
    have hne : ∀ a : Fin 3, p a ≠ a := by decide
    exact hne e (Space.edgePt.inj hx).1

/-- A simultaneous swap of vertices and rotation of edges has no fixed point. -/
theorem not_homeomorphismFixedPointProperty : ¬HomeomorphismFixedPointProperty ThetaGraph := by
  intro h
  obtain ⟨e, _, _, he⟩ := exists_swapping
  obtain ⟨x, hx⟩ := h.out e
  exact he x hx

end ThetaGraph

end TopologyByExample
