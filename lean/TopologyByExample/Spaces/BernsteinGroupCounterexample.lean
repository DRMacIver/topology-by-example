/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BernsteinGroupSubgroup
public import TopologyByExample.Spaces.CDHBernsteinStudy
public import Mathlib.Topology.Algebra.Group.Subgroup
import TopologyByExample.Theorems.PolishSpacesExamples

/-!
# A crowded Baire CDH group without a Cantor copy under CH

Conjecture 4.2 of Agostini, Medini and Zdomskyy,
Countable dense homogeneity and topological groups, arXiv:2501.09455v1,
asks for a Cantor copy in such a group. Here the dense-set matches are
homeomorphisms. They are not required to be group automorphisms.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.BernsteinGroup

open CDHBernstein Cardinal

/-- Exactly the additive subgroup condition on the underlying subset. -/
def Additive {V : Type} [AddGroup V] (X : Set V) : Prop :=
  ∃ H : AddSubgroup V, (H : Set V) = X

theorem Additive.admits {V : Type} [AddGroup V] [TopologicalSpace V]
    [IsTopologicalAddGroup V] {X : Set V} (h : Additive X) :
    AdmitsTopologicalGroupStructure X := by
  obtain ⟨H, rfl⟩ := h
  exact PolishSpaces.admitsTopologicalGroupStructure_of_addGroup (X := H)

/-- A Bernstein subset of a Polish space contains no topological copy
of the Cantor space. -/
theorem no_cantor {V : Type} [TopologicalSpace V] [PolishSpace V] {X : Set V}
    (h : Bernstein X) : ¬∃ f : Bits → X, IsEmbedding f := by
  rintro ⟨f, hf⟩
  have hc := le_aleph0_iff_set_countable.mpr (h.compact_countable (isCompact_range hf.continuous))
  rw [mk_range_eq _ hf.injective, card_bits] at hc
  exact aleph0_lt_continuum.not_ge hc

/-- The promised CH counterexample, with all the topological hypotheses
in the source explicitly recorded. -/
theorem counterexample (ch : continuum.{0} = ℵ₁) :
    ∃ H : AddSubgroup ℝ, Bernstein (H : Set ℝ) ∧
      SeparableSpace H ∧ MetrizableSpace H ∧ AdmitsTopologicalGroupStructure H ∧
      ¬HasIsolatedPoint H ∧ BaireSpace H ∧ CountableDenseHomogeneousSpace H ∧
      ¬∃ f : Bits → H, IsEmbedding f := by
  obtain ⟨H, hb, hm⟩ := exists_group ch
  exact ⟨H, hb, inferInstance, inferInstance, Additive.admits ⟨H, rfl⟩, hb.crowded, hb.baire,
    hm.matched.cdh hb.dense, no_cantor hb⟩

/-- A specified Bernstein colour for the real-line example. -/
noncomputable def analyticGroup (ch : continuum.{0} = ℵ₁) : Color ℝ :=
  ⟨(exists_group ch).choose, (exists_group ch).choose_spec.1⟩

theorem analyticGroup_additive (ch : continuum.{0} = ℵ₁) : Additive (analyticGroup ch).val :=
  ⟨(exists_group ch).choose, rfl⟩

theorem analyticGroup_matched (ch : continuum.{0} = ℵ₁) : Matched (analyticGroup ch).val :=
  (exists_group ch).choose_spec.2.matched

end TopologyByExample.BernsteinGroup
