/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Axioms.CichonDiagram
public import TopologyByExample.Forcing.Examples.CichonInternal
import TopologyByExample.Forcing.Bridge.MeagreCovering
import TopologyByExample.Theorems.PolishSpacesOperators

/-!
# Cantor-space trees and the uniformity number of category

A set of Cantor reals is nonmeagre precisely when it escapes every
countable family of nowhere dense tree bodies. Coding the points and
the trees as sets identifies the internal assertion in the full universe
with the usual equation for the uniformity number of the meagre ideal.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

noncomputable section

open Set Cardinal

namespace TopologyByExample.Forcing

open CantorTree CardinalCharacteristics TransitiveModel

private abbrev C := ℕ → Bool

local instance : PolishSpace C := {}

private theorem isMeagre_iff_trees {A : Set C} :
    IsMeagre A ↔ ∃ F : ZFSet.{0}, IsCountableIn univ F ∧ (∀ T ∈ F, IsNowhereDenseTree T) ∧
      ∀ x ∈ A, ∃ T ∈ F, InTreeBody (cantor.enc x) T := by
  simp_rw [isCountableIn_univ_iff]
  rw [small_trees_iff le_rfl]
  constructor
  · exact fun h ↦ ⟨{A}, mk_le_aleph0, by simpa, by simp⟩
  rintro ⟨G, hg, hm, hcov⟩
  have hc := countable_coe_iff.mp (mk_le_aleph0_iff.mp hg)
  rw [sUnion_eq_biUnion] at hcov
  exact (isMeagre_biUnion hc hm).mono hcov

private theorem escape_iff (A : Set C) :
    (∀ F ∈ (univ : Set ZFSet.{0}), IsCountableIn univ F → (∀ T ∈ F, IsNowhereDenseTree T) →
      ∃ x ∈ cantor.subsetCode A, ∀ T ∈ F, ¬InTreeBody x T) ↔ ¬IsMeagre A := by
  rw [isMeagre_iff_trees]
  simp only [mem_univ, forall_const, cantor.ex_subset_iff]
  push Not
  rfl

/-- The internal uniformity assertion has its usual meaning on Baire space. -/
public theorem meagreUniformityEqAleph1In_univ_iff :
    MeagreUniformityEqAleph1In (univ : Set ZFSet.{0}) ↔ meagreUniformityNumber = ℵ₁ := by
  have e : meagreUniformityNumberOf C = meagreUniformityNumber :=
    meagreUniformityNumberOf_eq_baire _ noIsolated
  constructor
  · rintro ⟨X, _, hx, hs, h⟩
    obtain ⟨A, rfl⟩ := (cantor.pow.mem_iff _).mp (mem_powersetIn_univ.mpr hs)
    refine le_antisymm ?_ aleph_one_le_meagreUniformityNumber
    rw [← e]
    have hle : meagreUniformityNumberOf C ≤ #A := csInf_le' ⟨A, (escape_iff A).mp h, rfl⟩
    exact hle.trans (cantor.small_iff.mp hx)
  intro he
  have hne : {κ | ∃ A : Set C, ¬IsMeagre A ∧ #A = κ}.Nonempty :=
    ⟨_, univ, not_isMeagre_of_isOpen isOpen_univ univ_nonempty, rfl⟩
  obtain ⟨A, hn, ha⟩ := csInf_mem hne
  exact ⟨_, mem_univ _, cantor.small_iff.mpr (ha.trans (e.trans he)).le,
    mem_powersetIn_univ.mp (cantor.pow.mem A), (escape_iff A).mpr hn⟩

end TopologyByExample.Forcing
