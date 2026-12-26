/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LevelFan
public import TopologyByExample.Theorems.CoverGames
import TopologyByExample.Spaces.MichaelLuzin
import TopologyByExample.Theorems.RetractGames
import TopologyByExample.Theorems.TargetSumsTransfers
import Mathlib.Topology.ContinuousOn

/-!
# Selection from ω-covers of level fans

A level fan is a continuous image of the product of a countable discrete
space with a single level. This gives a transfer of the ω-Rothberger
property with no restriction on the designated columns.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

open TopologyByExample.CoverGames Set Cardinal

namespace TopologyByExample.LevelFan

open Space

variable {X : Type*} [TopologicalSpace X]

/-- Collapse one copy to the tip and keep each remaining copy intact. -/
public theorem omegaRothberger [Nonempty X] (D : Set X) (hw : Wins .omega .one .sequence X) :
    Wins .omega .one .sequence (Space D) := by
  let f : ℕ × X → Space D := fun p ↦ match p.1 with
    | 0 => tip
    | n + 1 => level n p.2
  have hc : Continuous f := by
    refine continuous_prod_of_discrete_left.mpr ?_
    rintro (_ | n)
    · exact continuous_const
    exact continuous_level n
  have hs : Function.Surjective f := by
    rintro (_ | ⟨n, x⟩)
    · exact ⟨(0, Classical.arbitrary X), rfl⟩
    exact ⟨(n + 1, x), rfl⟩
  exact (TargetTransfers.prod_omega markov_of_countable.strategic hw).omega_image hc hs

/-- A Michael subspace with an uncountable discrete subset gives a fan of
weight above the continuum under CH. -/
public theorem exists_large_of_ch (h : continuum.{0} = aleph 1) :
    ∃ (Y : Type) (_ : TopologicalSpace Y), IsGδ (diagonal Y) ∧
      Wins .omega .one .sequence Y ∧ ¬ WeightAtMostContinuum Y := by
  obtain ⟨S, hd, hw, D, hD, hu⟩ := MichaelLine.exists_omegaRothberger_subspace_of_ch h
  have hne : D.Nonempty := ne_empty_iff_nonempty.mp fun e ↦ hu (e.symm ▸ countable_empty)
  have : Nonempty S := hne.to_subtype.map Subtype.val
  have hc : ℵ₁ ≤ #D :=
    aleph_one_le_iff.mpr (lt_of_not_ge fun hle ↦ hu (mk_le_aleph0_iff.mp hle))
  exact ⟨Space D, inferInstance, isGδ_diagonal D hd, omegaRothberger D hw,
    not_weightAtMostContinuum hD (h.trans_le hc)⟩

end TopologyByExample.LevelFan
