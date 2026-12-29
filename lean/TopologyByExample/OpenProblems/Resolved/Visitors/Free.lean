/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.Visitors.Space
public import TopologyByExample.OpenProblems.Resolved.Visitors.Lift
public import TopologyByExample.Theorems.MarkovFree
import TopologyByExample.Theorems.CompactHausdorffCore
import TopologyByExample.Theorems.CompactHausdorffDyadicTheorems
import TopologyByExample.Crosswalk.AssertDecl
import Mathlib.Tactic

/-!
# A nonseparable crowded σ-closed-discrete space with countably tight free group

Extend the generator map in a complete group containing the free group.
The induced compact sets of words form a sequential group with a finer
topology. The free group embeds in it by its universal property, so it
has countable tightness.

This file was written by Codex (OpenAI's AI model) working under the
direction of David R. MacIver.
-/

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Resolved.Visitors


@[expose] public noncomputable section

open ArhangelskiiTkachenkoGroups2


private theorem factors {F : Type} [Group F] [TopologicalSpace F] [IsTopologicalGroup F]
    [T2Space F] (u : Base → F) (hu : Continuous u) :
    ∃ (G Z : Type) (_ : Group G) (_ : Group Z) (_ : TopologicalSpace G)
      (_ : TopologicalSpace Z) (i : G →* Z) (j : F →* Z) (v : Base → G),
      IsTopologicalGroup G ∧ T2Space G ∧ SequentialSpace G ∧ Continuous i ∧
      IsEmbedding j ∧ Continuous v ∧ ∀ x, i (v x) = j (u x) := by
  classical
  obtain ⟨Z, _, _, j, _, _, _, hj⟩ := has_host F
  let f (x : W) : Z := if h : x ∈ points then j (u ⟨x, h⟩) else 1
  have hf (n : ℕ) : ContinuousOn f (level n) := by
    apply continuousOn_iff_continuous_domRestrict.mpr
    exact (hj.continuous.comp (hu.comp (enter_cont n))).congr fun x ↦ by
      simp [f, enter, level_le n x.property]
  obtain ⟨G, _, _, i, g, ht, h₂, hs, hi, hg, he⟩ := lift_sequential f hf
  have : CompletelyRegularSpace G :=
    CompletelyRegularSpace.of_exists_uniformSpace ⟨IsTopologicalGroup.rightUniformSpace G, rfl⟩
  refine ⟨G, Z, _, _, _, _, i, j, _, ht, h₂, hs, hi, hj, regular_target hg, fun x ↦ ?_⟩
  rw [he _ x.property]
  simp [f, x.property]

/-- The free topological group on the constructed space has countable tightness. -/
theorem tight : CountablyTightSpace (FreeTopGroup Base) := by
  obtain ⟨G, Z, _, _, _, _, i, j, v, _, _, hs, hi, hj, hv, he⟩ :=
    factors (FreeTopGroup.ι : Base → FreeTopGroup Base) FreeTopGroup.continuous_ι
  have h : i.comp (FreeTopGroup.lift v) = j := by
    apply FreeTopGroup.hom_ext
    intro x
    rw [MonoidHom.comp_apply, FreeTopGroup.lift_ι]
    exact he x
  have hct : CountablyTightSpace G := CompactHausdorff.sequential_countablyTight
  apply CompactHausdorff.countablyTight_of_isEmbedding
    (IsEmbedding.of_comp (FreeTopGroup.continuous_lift hv) hi ?_)
  change IsEmbedding (i.comp (FreeTopGroup.lift v))
  rwa [h]

/-- TBE-OP-3935. The hypotheses on the space and its free group do not
imply separability. -/
theorem op3935 : ¬ SigmaClosedDiscreteCrowdedCountablyTightFreeGroupSeparable := by
  intro h
  have hm := FreeTopGroup.markov (X := Base)
  exact nonseparable (h Base (FreeTopGroup Base) FreeTopGroup.ι inferInstance
    (sigma_pieces val_cont val_inj Base.property) crowded
    ⟨hm.1, hm.2.1, hm.2.2.1.isEmbedding, fun H _ _ _ _ ↦ hm.2.2.2 H⟩ tight)

assert_standard_axioms op3935

end

end TopologyByExample.OpenProblems.Resolved.Visitors
