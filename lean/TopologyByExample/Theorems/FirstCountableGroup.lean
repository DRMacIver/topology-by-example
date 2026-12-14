/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Algebra.IsUniformGroup.Basic
public import Mathlib.Topology.Compactness.Paracompact
public import Mathlib.Topology.EMetricSpace.Paracompact
public import Mathlib.Topology.Metrizable.Uniformity
public import TopologyByExample.Theorems.SigmaLocallyFiniteBase

/-!
# Birkhoff–Kakutani pseudometrizability of first-countable topological groups

We prove that every first-countable topological group is pseudometrizable
(`pseudoMetrizableSpace_of_isTopologicalGroup_firstCountable`) via its right uniformity
`IsTopologicalGroup.rightUniformSpace`, and that every pseudometrizable space admits a
`σ`-locally finite base (`sigmaLocallyFiniteBase_of_pseudoMetrizableSpace`).

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace
open scoped Uniformity

namespace TopologyByExample

/-- Birkhoff–Kakutani theorem: every first-countable topological group is pseudometrizable. -/
theorem pseudoMetrizableSpace_of_isTopologicalGroup_firstCountable
    {G : Type*} [TopologicalSpace G] [Group G] [IsTopologicalGroup G]
    [FirstCountableTopology G] : PseudoMetrizableSpace G := by
  let : UniformSpace G := IsTopologicalGroup.rightUniformSpace G
  have : (𝓤 G).IsCountablyGenerated := by
    have heq : 𝓤 G = comap (fun p : G × G ↦ p.2 * p.1⁻¹) (𝓝 1) := rfl
    rw [heq]
    infer_instance
  let : PseudoMetricSpace G := UniformSpace.pseudoMetricSpace G
  infer_instance

/-- Every pseudometrizable space admits a `σ`-locally finite base. -/
theorem sigmaLocallyFiniteBase_of_pseudoMetrizableSpace
    {X : Type*} [TopologicalSpace X] [PseudoMetrizableSpace X] :
    SigmaLocallyFiniteBase X := by
  let : PseudoMetricSpace X := pseudoMetrizableSpacePseudoMetric X
  have href : ∀ n : ℕ, ∃ (V : X → Set X),
      (∀ i, IsOpen (V i)) ∧ (⋃ i, V i = univ) ∧ LocallyFinite V ∧
      ∀ i, V i ⊆ Metric.ball i (1 / ((n : ℝ) + 1)) := by
    intro n
    have hcov : ⋃ x : X, Metric.ball x (1 / ((n : ℝ) + 1)) = univ := by
      rw [eq_univ_iff_forall]
      intro x
      exact mem_iUnion.mpr ⟨x, Metric.mem_ball_self (by positivity)⟩
    exact precise_refinement
      (fun x : X ↦ Metric.ball x (1 / ((n : ℝ) + 1))) (fun _ ↦ Metric.isOpen_ball) hcov
  let B : ℕ → Set (Set X) := fun n ↦ range (href n).choose
  refine ⟨B, ?_, ?_⟩
  · refine isTopologicalBasis_of_isOpen_of_nhds ?_ ?_
    · rintro s hs
      rcases mem_iUnion.mp hs with ⟨n, ⟨i, rfl⟩⟩
      exact (href n).choose_spec.1 i
    · intro x U hxU hUopen
      obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.mp hUopen x hxU
      obtain ⟨n, hn⟩ := exists_nat_gt (2 / ε)
      have hn' : 2 / ((n : ℝ) + 1) < ε := by
        have hpos : (0 : ℝ) < (n : ℝ) + 1 := by positivity
        rw [div_lt_iff₀ hpos]
        have h1 : 2 < (n : ℝ) * ε := (div_lt_iff₀ hε).mp hn
        nlinarith
      have hx_cov : x ∈ ⋃ i, (href n).choose i := by
        rw [(href n).choose_spec.2.1]
        trivial
      rcases mem_iUnion.mp hx_cov with ⟨i, hxi⟩
      have hy := (href n).choose_spec.2.2.2 i
      refine ⟨(href n).choose i, mem_iUnion.mpr ⟨n, ⟨i, rfl⟩⟩, hxi, fun z hz ↦ ?_⟩
      apply hball
      rw [Metric.mem_ball]
      have h1 : dist z i < 1 / ((n : ℝ) + 1) := Metric.mem_ball.mp (hy hz)
      have h2 : dist x i < 1 / ((n : ℝ) + 1) := Metric.mem_ball.mp (hy hxi)
      calc dist z x ≤ dist z i + dist i x := dist_triangle z i x
        _ = dist z i + dist x i := by rw [dist_comm i x]
        _ < 1 / ((n : ℝ) + 1) + 1 / ((n : ℝ) + 1) := add_lt_add h1 h2
        _ = 2 / ((n : ℝ) + 1) := by ring
        _ < ε := hn'
  · intro n x
    obtain ⟨U, hU, hfin⟩ := (href n).choose_spec.2.2.1 x
    refine ⟨U, hU, ?_⟩
    let V := (href n).choose
    have hsub : {b : B n | (b.val ∩ U).Nonempty} ⊆
        (fun i : X ↦ (⟨V i, ⟨i, rfl⟩⟩ : B n)) '' {i | (V i ∩ U).Nonempty} := by
      rintro ⟨s, ⟨i, rfl⟩⟩ hs
      exact ⟨i, hs, rfl⟩
    exact (hfin.image _).subset hsub

end TopologyByExample
