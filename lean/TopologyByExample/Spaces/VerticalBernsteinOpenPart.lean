/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.VerticalBernsteinFailure
public import TopologyByExample.Spaces.CDHBernsteinConnected
public import Mathlib.LinearAlgebra.Dimension.Constructions

/-!
# The punctured colour as an open subspace

Transfer the two properties of homeomorphisms to the relative open set.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.VerticalBernstein

open Cardinal

/-- Delete the distinguished hyperplane. -/
def punctured (X : Set V) : Set X := Subtype.val ⁻¹' H

theorem isOpen_punctured (X : Set V) : IsOpen (punctured X) :=
  (isOpen_ne_fun continuous_fst continuous_const).preimage continuous_subtypeVal

/-- Identify the relative open set with the same set in the ambient space. -/
def identify (X : Set V) : punctured X ≃ₜ off X where
  toFun x := ⟨x.val.val, x.val.property, x.property⟩
  invFun x := ⟨⟨x.val, x.property.1⟩, x.property.2⟩
  left_inv _ := rfl
  right_inv _ := rfl
  continuous_toFun := (continuous_subtypeVal.comp continuous_subtypeVal).subtype_mk _
  continuous_invFun := (continuous_subtypeVal.subtype_mk _).subtype_mk _

theorem higher : 1 < Module.rank ℝ V := by
  change 1 < Module.rank ℝ (ℂ × Tail)
  rw [rank_prod', Complex.rank_real_complex]
  exact Cardinal.one_lt_two.trans_le le_self_add

theorem off_connected {X : Set V} (h : CDHBernstein.Bernstein X) :
    ConnectedSpace (off X) := by
  have := off_sigma h
  obtain ⟨x, _⟩ := twins h
  have : PreconnectedSpace (off X) := RadialMore.connected
  exact ⟨⟨x⟩⟩

theorem pair_exists (ch : continuum.{0} = ℵ₁) :
    ∃ X : Set V, ConnectedSpace X ∧ CountableDenseHomogeneousSpace X ∧
      ∃ U : Set X, IsOpen U ∧ ConnectedSpace U ∧ HomogeneousSpace U ∧
        ¬ CountableDenseHomogeneousSpace U := by
  obtain ⟨p, hp⟩ := complete_exists ch
  have := off_connected hp.bernstein
  exact ⟨p.P, isConnected_iff_connectedSpace.mp (hp.bernstein.connected higher),
    hp.cdh, punctured p.P, isOpen_punctured _, (identify p.P).symm.surjective.connectedSpace
      (identify p.P).symm.continuous,
    (Homeomorph.homogeneousSpace_iff (identify p.P)).mpr hp.homogeneous,
    mt (Homeomorph.countableDenseHomogeneousSpace_iff (identify p.P)).mp hp.not_cdh⟩

end TopologyByExample.VerticalBernstein
