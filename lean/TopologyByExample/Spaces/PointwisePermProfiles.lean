/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PointwisePermMetrizable
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.CompactnessVariants
public import TopologyByExample.Theorems.WeaklyLindelof

/-!
# Coordinate tests for pointwise permutation groups

Each coordinate defines a partition into clopen sets indexed by
the ground set. The partitions detect several covering properties,
including weak Lindelöfness and pseudocompactness.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.PointwisePerm

open Cardinal Cardinals Function

namespace Data

variable (d : Data)

theorem nondegenerate : Nontrivial d.Space :=
  (d.transposition_inj (Classical.arbitrary d.I)).nontrivial

theorem zero : ZeroDimensionalSpace d.Space := by
  rw [zeroDimensionalSpace_iff_isTopologicalBasis_isClopen]
  refine isTopologicalBasis_of_isOpen_of_nhds (fun _ ↦ IsClopen.isOpen) ?_
  intro g U hg hu
  obtain ⟨F, hf⟩ := d.refine (hu.mem_nhds hg)
  exact ⟨_, d.cyl_clopen g F, d.mem_cyl g F, hf⟩

theorem group : AdmitsTopologicalGroupStructure d.Space :=
  ⟨inferInstance, inferInstance⟩

theorem t2 : T2Space d.Space := inferInstance

theorem not_pseudocompact : ¬ PseudocompactSpace d.Space := by
  intro hp
  obtain ⟨x⟩ := (inferInstance : Nonempty d.I)
  let a := Infinite.natEmbedding d.I
  let f (z : WithDiscreteTopology d.I) : ℝ := (invFun a z.ofTopology : ℕ)
  have hf : Continuous fun g ↦ f (d.code g x) :=
    (show Continuous f from continuous_of_discreteTopology).comp
      ((continuous_apply x).comp d.embedding.continuous)
  obtain ⟨b, hb⟩ := PseudocompactSpace.bddAbove_range ⟨_, hf⟩
  obtain ⟨n, hn⟩ := exists_nat_gt b
  apply hn.not_ge
  apply hb
  refine ⟨d.transposition x (a n), ?_⟩
  change (invFun a (d.act (d.transposition x (a n)) x) : ℕ) = (n : ℝ)
  rw [d.transposition_apply, leftInverse_invFun a.injective n]

theorem not_weakly_lindelof (hi : ¬ Countable d.I) : ¬ WeaklyLindelofSpace d.Space := by
  intro h
  obtain ⟨x⟩ := (inferInstance : Nonempty d.I)
  obtain ⟨S, hs, hd⟩ := WeaklyLindelofSpace.elim (d.window x)
    (fun y ↦ (d.window_clopen x y).2) (fun g ↦ ⟨_, rfl⟩)
  apply hi
  apply countable_univ_iff.mp
  apply hs.mono
  intro y _
  obtain ⟨g, hg, hm⟩ := hd.inter_open_nonempty _ (d.window_clopen x y).2
    ⟨_, d.transposition_apply x y⟩
  obtain ⟨z, hz, he⟩ := mem_iUnion₂.mp hm
  exact (show z = y from (show d.act g x = z from he).symm.trans hg) ▸ hz

theorem not_countable_pi (hi : ¬ Countable d.I) : ¬ CountablePiCharacter d.Space :=
  fun h ↦ hi (mk_le_aleph0_iff.mp (d.pi_lower.trans_eq (piCharacter_eq_aleph0_iff.mpr h)))

theorem weight_at_most (h : #d.I ≤ 𝔠) : WeightAtMostContinuum d.Space :=
  weight_le_continuum_iff.mp (d.weight_le.trans h)

theorem closed_discrete (h : #d.I = 𝔠) :
    ∃ S : Set d.Space, IsClosed S ∧ IsDiscrete S ∧ 𝔠 ≤ #S := by
  obtain ⟨x⟩ := (inferInstance : Nonempty d.I)
  exact ⟨_, (d.sectionClosed x).1, (d.sectionClosed x).2,
    (h.symm.trans (mk_range_eq _ (d.transposition_inj x)).symm).le⟩

end Data

end TopologyByExample.PointwisePerm
