/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MooreTraceInterval
public import TopologyByExample.Spaces.MooreTraceDiscrete
public import TopologyByExample.Spaces.MooreTraceOrdinal
public import TopologyByExample.Spaces.MooreTraceFans
public import TopologyByExample.Spaces.MooreTraceRemainder

/-!
# Cardinality and separation tests for the examples

An uncountable closed discrete set survives the construction. At cardinality
continuum it gives stronger failures of separation and covering properties.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.MooreTraces

open Set Cardinal TopologicalSpace Filter Topology Cardinals

variable {X : Type} [TopologicalSpace X] (M : Data X)

theorem Data.first_size (h : #X = ℵ₁) : #M.Space = ℵ₁ := by
  rw [M.size, h, add_eq_left aleph0_lt_aleph_one.le aleph0_lt_aleph_one.le]

theorem Data.continuum_size (h : #X = 𝔠) : #M.Space = 𝔠 := by
  rw [M.size, h, add_eq_left aleph0_le_continuum aleph0_le_continuum]

theorem Data.not_countable_extent (h : ∃ D : Set X, IsClosed D ∧ IsDiscrete D ∧ ℵ₁ ≤ #D) :
    ¬ ∀ D : Set M.Space, ¬ D.Countable → ∃ p, AccPt p (𝓟 D) := by
  intro he
  obtain ⟨D, hd, hi, hs⟩ := M.closed_discrete h
  exact aleph0_lt_aleph_one.not_ge (hs.trans (countableExtent_iff.mp he D hd hi).le_aleph0)

theorem atoms_large_discrete :
    ∃ D : Set Atoms, IsClosed D ∧ IsDiscrete D ∧ ℵ₁ ≤ #D :=
  ⟨univ, isClosed_univ, isDiscrete_univ_iff.mpr inferInstance,
    by rw [mk_univ, atoms_size]⟩

theorem atoms_not_second : ¬ SecondCountableTopology Atoms := by
  intro h
  exact aleph0_lt_aleph_one.not_ge
    (atoms_size.symm.trans_le (mk_le_aleph0_iff.mpr countable_of_Lindelof_of_discrete))

theorem uncountable_closed_discrete (h : ∃ D : Set X, IsClosed D ∧ IsDiscrete D ∧ 𝔠 ≤ #D) :
    ∃ D : Set X, IsClosed D ∧ IsDiscrete D ∧ ℵ₁ ≤ #D := by
  obtain ⟨D, hd, hi, hs⟩ := h
  exact ⟨D, hd, hi, aleph_one_le_continuum.trans hs⟩

theorem normality_obstruction (hc : continuum.{0} = ℵ₁)
    (h : ∃ D : Set X, IsClosed D ∧ IsDiscrete D ∧ ℵ₁ ≤ #D) :
    ∃ D : Set X, IsClosed D ∧ IsDiscrete D ∧ 𝔠 ≤ #D := by
  rwa [hc]

end TopologyByExample.MooreTraces
