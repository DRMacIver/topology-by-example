/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MooreGraphSides
public import TopologyByExample.Spaces.MooreGraphLocalCompact
public import TopologyByExample.Spaces.MooreGraphNormalExamples
public import TopologyByExample.Theorems.SparseTwin013

/-!
# Profiles for the graph space construction

Size, local compactness, and the cutoff tests determine the profiles
of the graph examples.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.MooreGraphs.Data

open Set Cardinal Topology TopologicalSpace Filter

variable {V : Type} (A : Data V)

/-- Countability at every vertex. -/
def CountableStars : Prop := ∀ x, ∃ k, (A.star x k).Countable

/-- Pairwise separation between arbitrary disjoint sets of vertices. -/
def AllPairs : Prop := ∀ S T : Set V, Disjoint S T → A.Across S T

/-- Every incident edge of a small set admits cutoffs. -/
def IsolatesUpTo (κ : Cardinal.{0}) : Prop := ∀ S : Set V, #S ≤ κ → ∃ f, A.Isolates S f

/-- The countable extent test is exact. -/
theorem countableExtent_iff :
    (∀ D : Set A.Space, ¬D.Countable → ∃ x, AccPt x (𝓟 D)) ↔ Countable V := by
  rw [TopologyByExample.countableExtent_iff]
  constructor
  · intro h
    have hc := (h _ A.isClosed_vertices A.isDiscrete_vertices).le_aleph0
    rw [A.mk_vertices] at hc
    exact mk_le_aleph0_iff.mp hc
  intro h D _ _
  have := A.countable_iff.mpr h
  exact to_countable _

theorem cardinality_aleph_one (h : #V = ℵ₁) : #A.Space = ℵ₁ := by
  have := aleph0_le_mk_iff.mp (aleph0_lt_aleph_one.le.trans_eq h.symm)
  exact A.mk_space.trans h

theorem not_cardinality_aleph_one (h : #V = Cardinal.aleph 2) : ¬#A.Space = ℵ₁ := by
  have hl : ℵ₁ < #V := by
    rw [h]
    exact aleph.strictMono one_lt_two
  exact ne_of_gt (hl.trans_le (mk_le_of_injective A.vertex_injective))

variable {A}

theorem uncountable_of_aleph_one (h : #V = ℵ₁) : ¬Countable V :=
  fun hc ↦ aleph0_lt_aleph_one.not_ge (h.ge.trans (mk_le_aleph0_iff.mpr hc))

theorem uncountable_of_aleph_two (h : #V = Cardinal.aleph 2) : ¬Countable V := by
  intro hc
  exact aleph0_lt_aleph_one.not_ge ((aleph.monotone one_le_two).trans
    (h.ge.trans (mk_le_aleph0_iff.mpr hc)))

theorem FiniteLayers.countableStars (h : A.FiniteLayers) : A.CountableStars :=
  A.locallyCountable_iff.mp
    (A.locallyCountable_of_weaklyLocallyCompact (A.weaklyLocallyCompact_iff.mpr h))

theorem CountableStars.separated (h : A.CountableStars) : A.Separated univ :=
  A.metrizable_iff.mp (A.metrizable_of_locallyCountable (A.locallyCountable_iff.mpr h))

theorem AllPairs.normal (h : A.AllPairs) : NormalSpace A.Space :=
  A.normal_iff.mpr h

theorem IsolatesUpTo.countable (h : A.IsolatesUpTo ℵ₁) : A.IsolatesUpTo ℵ₀ :=
  fun S hs ↦ h S (hs.trans aleph0_lt_aleph_one.le)

theorem IsolatesUpTo.pseudonormal (h : A.IsolatesUpTo ℵ₀) : PseudonormalSpace A.Space :=
  pseudonormal_of_isolates h

theorem IsolatesUpTo.expands {κ : Cardinal.{0}} (h : A.IsolatesUpTo κ) :
    ExpandsUpTo κ A.Space := by
  refine (A.expandsUpTo_iff κ).mpr fun S hs ↦ ?_
  obtain ⟨f, hf⟩ := h _ hs
  exact hf.separated

end TopologyByExample.MooreGraphs.Data
