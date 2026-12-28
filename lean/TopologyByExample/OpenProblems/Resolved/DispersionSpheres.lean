/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.MonographQuestions
public import TopologyByExample.OpenProblems.PolishProfiles
import all TopologyByExample.OpenProblems.Resolved.PolishDispersionTree
import TopologyByExample.Theorems.CompactDispersionRemainder
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
import Mathlib.Topology.Algebra.Module.Cardinality

/-!
# A closed subspace avoiding a countable dispersion set

Choose countably many centres and radii, dense in the space and the real line
respectively, with none of the corresponding spheres meeting the prescribed
countable set. Off these spheres every one of the balls becomes clopen.
If the original space is not countable-dimensional, at least one sphere is
not countable-dimensional either.

For a dispersion set, this gives a closed totally disconnected space to which
we can apply Deklan Webster's construction in `PolishDispersionTree`.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

open Set Topology TopologicalSpace Metric

namespace TopologyByExample.OpenProblems.Resolved.DispersionSpheres

open FrontierMined PolishProfiles PolishSpaces

/-- Failure of countable dimension persists on a closed subspace avoiding any
prescribed countable set in a separable metrizable space. -/
public theorem closed_witness {X : Type*} [TopologicalSpace X] [MetrizableSpace X]
    [SeparableSpace X] {D : Set X} (hc : D.Countable) (hn : ¬ CountableDimensionalSpace X) :
    ∃ F : Set X, IsClosed F ∧ F ⊆ Dᶜ ∧ ¬ CountableDimensionalSpace F := by
  let := metrizableSpaceMetric X
  obtain ⟨C, hC, hd⟩ := exists_countable_dense X
  let B := (fun p : X × X ↦ dist p.1 p.2) '' (D ×ˢ C)
  have hb : B.Countable := (hc.prod hC).image _
  obtain ⟨R, hr, hR, he⟩ := (hb.dense_compl ℝ).exists_countable_dense_subset
  have := hC.to_subtype
  have := hR.to_subtype
  let S (i : C × R) := sphere i.1.val i.2.val
  have avoid (i : C × R) : S i ⊆ Dᶜ := fun x hx hxd ↦
    hr i.2.property ⟨(x, i.1.val), ⟨hxd, i.1.property⟩, mem_sphere.mp hx⟩
  let Z := (⋃ i, S i)ᶜ
  have hz : ZeroDimensionalSpace Z := by
    rw [zeroDimensionalSpace_iff_nhds_hasBasis_isClopen]
    intro x
    apply Metric.nhds_basis_ball.to_hasBasis
    · intro ε hε
      obtain ⟨c, hcx, hcC⟩ := Metric.dense_iff.mp hd x.val _ (half_pos hε)
      have hdist : dist c x.val < ε / 2 := mem_ball.mp hcx
      obtain ⟨r, hrR, h₁, h₂⟩ := he.exists_between hdist
      let V := (Subtype.val : Z → X) ⁻¹' ball c r
      have hv : V = Subtype.val ⁻¹' closedBall c r := by
        ext y
        change dist y.val c < r ↔ dist y.val c ≤ r
        refine ⟨le_of_lt, fun h ↦ lt_of_le_of_ne h fun hy ↦ ?_⟩
        exact y.property (mem_iUnion.mpr ⟨(⟨c, hcC⟩, ⟨r, hrR⟩), mem_sphere.mpr hy⟩)
      have hcl : IsClosed V := by
        rw [hv]
        exact isClosed_closedBall.preimage continuous_subtypeVal
      refine ⟨V, ⟨⟨hcl, isOpen_ball.preimage continuous_subtypeVal⟩, mem_ball'.mpr h₁⟩, ?_⟩
      intro y hy
      change dist y.val x.val < ε
      exact (dist_triangle y.val c x.val).trans_lt
        ((add_lt_add ((mem_ball.mp hy).trans h₂) hdist).trans_eq (add_halves ε))
    · rintro U ⟨hu, hxu⟩
      exact Metric.isOpen_iff.mp hu.isOpen x hxu
  by_contra! h
  let cover : Option (C × R) → Set X := fun i ↦ i.elim Z S
  apply hn
  refine countableDimensional_of_countable_cover cover (eq_univ_of_forall fun x ↦ ?_) ?_
  · by_cases hx : x ∈ ⋃ i, S i
    · obtain ⟨i, hi⟩ := mem_iUnion.mp hx
      exact mem_iUnion.mpr ⟨some i, hi⟩
    exact mem_iUnion.mpr ⟨none, hx⟩
  · rintro (_ | i)
    · exact zeroDimensional_countableDimensional (X := Z)
    exact h (S i) isClosed_sphere (avoid i)

/-- TBE-OP-11592 and TBE-OP-6548 are equivalent. The closed subspace inherits
weak infinite dimension, so no heredity assertion for arbitrary remainders is needed. -/
public theorem op11592_iff_op6548 :
    PolishObstructionRowMUA11592 ↔ PolishProfile1001110000011000001000000000001 := by
  constructor
  · rintro ⟨X, t, cm, sep, ⟨D, hc, hd⟩, hn, hw⟩
    have : PolishSpace X := ⟨⟩
    obtain ⟨F, hf, hs, hm⟩ := closed_witness hc hn
    apply PolishTree.op6559.mp
    apply PolishTree.rigid_fpp
    refine ⟨F, inferInstance, hf.isGδ.polishSpace, ?_, ?_, hm,
      weaklyInfiniteDimensionalSpace_of_isClosedEmbedding hf.isClosedEmbedding_subtypeVal⟩
    · by_contra! he
      exact hm countableDimensional_of_subsingleton
    · exact totallyDisconnectedSpace_subtype_iff.mpr fun s h ↦ hd s (h.trans hs)
  · rintro ⟨X, t, cm, sep, _, _, _, _, hd, _, _, _, _, _, _, hn, hw⟩
    exact ⟨X, t, cm, sep, hd, hn, hw⟩

end TopologyByExample.OpenProblems.Resolved.DispersionSpheres
