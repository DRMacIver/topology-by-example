/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.EncyclopediaAndHandbook
public import TopologyByExample.OpenProblems.Solutions.PermTopology.Pointwise

/-!
# Specializing the topological Vaught conjecture to the infinite symmetric group

The permutations of the natural numbers form a Gδ subspace of Baire space. Injectivity
requires one open condition for each pair of inputs, and surjectivity one for each output.
The resulting Polish topology agrees with the group topology of pointwise convergence.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

public section

open Set Function Topology
open TopologyByExample.OpenProblems.EncyclopediaAndHandbook

namespace TopologyByExample.TierS.Op0022

/-- Bijections between two countable sets form a Gδ subset of the product of discrete spaces. -/
theorem isGδ_bijective (X Y : Type*) [Countable X] [Countable Y] [TopologicalSpace Y]
    [DiscreteTopology Y] : IsGδ {f : X → Y | Bijective f} := by
  change IsGδ ({f : X → Y | ∀ x y, f x = f y → x = y} ∩ {f | ∀ y, ∃ x, f x = y})
  have hc (x : X) : Continuous (fun f : X → Y => f x) := continuous_apply x
  apply IsGδ.inter
  · rw [ofPred_forall]
    refine IsGδ.iInter fun x => ?_
    rw [ofPred_forall]
    exact IsGδ.iInter_of_isOpen fun y =>
      (isOpen_discrete {p : Y × Y | p.1 = p.2 → x = y}).preimage
        ((hc x).prodMk (hc y))
  · rw [ofPred_forall]
    refine IsGδ.iInter_of_isOpen fun y => ?_
    rw [ofPred_exists]
    exact isOpen_iUnion fun x => (isOpen_discrete {y}).preimage (hc x)

attribute [local instance] sInfinityTop

/-- The initial topology specified in the permutation action problem is a group topology. -/
theorem sInfinity_topologicalGroup : IsTopologicalGroup (Equiv.Perm ℕ) := by
  unfold sInfinityTop
  rw [← Equiv.Perm.pointwiseTopology_eq_induced]
  exact Equiv.Perm.isTopologicalGroup_pointwiseTopology

/-- The pointwise convergence topology on the infinite symmetric group is Polish. -/
theorem sInfinity_polish : PolishSpace (Equiv.Perm ℕ) := by
  let e : Equiv.Perm ℕ → ℕ → ℕ := fun g => g
  have he : IsEmbedding e := IsEmbedding.induced Equiv.coe_fn_injective
  have hr : range e = {f | Bijective f} := by
    ext f
    exact ⟨fun ⟨g, hg⟩ => hg ▸ g.bijective, fun hf => ⟨Equiv.ofBijective f hf, rfl⟩⟩
  have hg : IsGδ (range e) := hr ▸ isGδ_bijective ℕ ℕ
  have := hg.polishSpace
  exact he.toHomeomorph.isClosedEmbedding.polishSpace

/-- The general dichotomy implies the dichotomy for actions of the infinite symmetric group. -/
theorem vaught_sInfinity_of_vaught (h : TopologicalVaughtConjecture) :
    TopologicalVaughtConjectureSInfinity := by
  intro X t act
  exact h (Equiv.Perm ℕ) X act sInfinity_topologicalGroup sInfinity_polish

end TopologyByExample.TierS.Op0022
