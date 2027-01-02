/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ScottGames.Expanded.Implications
public import TopologyByExample.Theorems.ScottGames.ScottGame.TreeImage

/-!
# The W-space question and the convergent Choquet question coincide

As universal statements, sober W and convergent first-countable play
are equivalent. Restriction to compact coherent first-countable Scott
complete lattices with a first-countable ccc Corson patch still suffices. In particular,
all 32 conditional profiles have the same status in any one model.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.ScottGame

open CorsonCcc

namespace Tower

open Columns

/-- Use the compact Gδ restriction and the finite-level argument of PR 3112. -/
theorem failure (H : CoverFamilies) : ¬ConvergentlyStronglyChoquetSpace (Space H) := by
  intro hc
  have : CompactSpace (level H) := isCompact_iff_compactSpace.mp (level_compact H)
  obtain ⟨B, hb, ho, h⟩ :=
    (hc.isGδ (level_gdelta H)).basisOnCompact_of_minimal isCompact_univ
  exact no_countable_basis H B hb ho fun a ↦ h _ (mem_univ _) (minimal a true)

theorem counterexample (h : ¬Sobriety) :
    ∃ (X : Type) (_ : CompleteLattice X) (_ : TopologicalSpace X),
      IsScott X univ ∧ ScottTopologySpace X ∧ DSpace X ∧ FirstCountableTopology X ∧
      LocallyCompactSpace X ∧ SoberSpace X ∧ CoherentSpace X ∧ CompactSpace X ∧
      BaireSpace X ∧ CorsonCompactSpace (Patch X) ∧ FirstCountableTopology (Patch X) ∧
      TopologicalCcc (Patch X) ∧ ¬SeparableSpace (Patch X) ∧
      ¬ConvergentlyStronglyChoquetSpace X := by
  obtain ⟨H⟩ := failure_iff_families.mp h
  exact ⟨Space H, inferInstance, inferInstance, inferInstance, inferInstance, inferInstance,
    inferInstance, inferInstance, inferInstance, inferInstance, inferInstance, inferInstance,
    patch_corson (stable H), inferInstance, patch_ccc H, patch_not_separable H, failure H⟩

end Tower

theorem coherent_choquet_iff : CoherentChoquet ↔ Sobriety := by
  refine ⟨fun h ↦ ?_, fun h X _ _ _ _ _ _ ↦ choquet_of_sobriety h X⟩
  by_contra hn
  obtain ⟨H⟩ := failure_iff_families.mp hn
  exact Tower.failure H (h (Tower.Space H))

theorem choquet_iff : Choquet ↔ Sobriety :=
  ⟨fun h ↦ coherent_choquet_iff.mp fun X _ _ _ _ _ _ ↦ h X, choquet_of_sobriety⟩

theorem choquet_lattice_iff :
    (∀ (X : Type) [CompleteLattice X] [TopologicalSpace X] [IsScott X univ]
      [FirstCountableTopology X] [LocallyCompactSpace X] [CorsonCompactSpace (Patch X)]
      [FirstCountableTopology (Patch X)], TopologicalCcc (Patch X) →
        ConvergentlyStronglyChoquetSpace X) ↔ Sobriety := by
  constructor
  · intro h
    by_contra hn
    obtain ⟨X, _, _, _, _, _, _, _, _, _, _, _, _, _, hc, _, hg⟩ := Tower.counterexample hn
    exact hg (h X hc)
  intro h X _ _ _ _ _ _ _ _
  have : ScottTopologySpace X := FirstCountableScott.scottTopologySpace
  have : DSpace X := FirstCountableScott.dSpace fun _ _ _ ↦ ⟨_, isLUB_sSup _⟩
  exact choquet_of_sobriety h X

namespace Study

theorem twin_iff_bad (k c : Prop) : Twin k c ↔ ¬Sobriety := by
  by_cases hc : c
  · rw [eq_true hc, coherent_iff, coherent_choquet_iff]
  rw [eq_false hc, incoherent_iff, choquet_iff]

/-- Each of the four old conditional profiles is equivalent to each
of the four new nonsober profiles. -/
theorem twin_iff_nonsober (k c k' b : Prop) :
    Twin k c ↔ Extended (nonsoberRow k' b) [False, False, False, False] :=
  (twin_iff_bad k c).trans (extended_nonsober_iff k' b).symm

/-- Each is also equivalent to every new conditional profile built
using a first-countable example and the masked lattice. -/
theorem twin_iff_core (k c : Prop) {d w s k' l c' b : Prop}
    (hr : Realized (scottRow d w s True k' l c' True b)) :
    Twin k c ↔ Extended (scottRow d w s True k' l c' False b)
      [False, False, False, False] :=
  (twin_iff_bad k c).trans (extended_core_iff hr).symm

end Study

end TopologyByExample.ScottGame
