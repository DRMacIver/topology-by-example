/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CofiniteLineSums
public import TopologyByExample.Theorems.CWComplexProperties
import TopologyByExample.Theorems.TwoChartHolonomy

/-!
# Countable quotients of the fundamental group of a sum of lines

Each line in the overlap of the two patches can carry an arbitrary
group element as a transition. The corresponding loops see every
element of any prescribed countable group.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology Function

namespace TopologyByExample.CofiniteLineSums

open CofinitePoint Double

variable {D : Type*} [TopologicalSpace D] [DiscreteTopology D] [Infinite D]

/-- Every countable group is a quotient of the fundamental group at an ordinary point. -/
theorem countableQuotient (d : D) (t : ℝ) (G : Type*) [Group G] [Countable G] :
    ∃ φ : FundamentalGroup (Space D) (base (base (d, t))) →* G, Surjective φ := by
  let _ : TopologicalSpace G := ⊥
  let _ : DiscreteTopology G := ⟨rfl⟩
  obtain ⟨a, ha⟩ := exists_surjective_nat G
  let e := Infinite.natEmbedding D
  let f := a ∘ invFun e
  have hs : Surjective f := ha.comp (leftInverse_invFun e.injective).surjective
  let g : Space D → G
    | point => 1
    | base point => 1
    | base (base z) => (f d)⁻¹ * f z.1
  let U := range (base : CofinitePoint (D × ℝ) → Space D)
  let V := range (outer : CofinitePoint (D × ℝ) → Space D)
  have hg : ContinuousOn g (U ∩ V) := by
    rw [show U ∩ V = _ from patches_inter]
    rintro _ ⟨⟨j, x⟩, rfl⟩
    apply ContinuousAt.continuousWithinAt
    apply (continuousAt_const (y := (f d)⁻¹ * f j)).congr_of_eventuallyEq
    have hi := openEmbedding.comp (openEmbedding.comp (chart j))
    filter_upwards [hi.isOpen_range.mem_nhds (mem_range_self x)]
    rintro _ ⟨y, rfl⟩
    rfl
  have := single (D := D)
  have : PathConnectedSpace (CofinitePoint (D × ℝ)) := PathPreconnectedSpace.pathConnectedSpace
  have hb : base (base (d, t)) ∈ U ∩ V := ⟨mem_range_self _, ⟨base (d, t), rfl⟩⟩
  obtain ⟨φ, hφ⟩ := TwoChartHolonomy.overlapHom openEmbedding.isOpen_range
    outer_openEmbedding.isOpen_range patches_cover (isPathConnected_range openEmbedding.continuous)
    (isPathConnected_range outer_openEmbedding.continuous) hg hb (inv_mul_cancel (f d))
  refine ⟨φ, fun y ↦ ?_⟩
  obtain ⟨j, hj⟩ := hs (f d * y)
  have hh : (f d)⁻¹ * f j ∈ range φ :=
    hφ (base (base (j, t))) ⟨mem_range_self _, ⟨base (j, t), rfl⟩⟩
  rwa [hj, inv_mul_cancel_left] at hh

/-- The permutation group on three letters is a nonabelian quotient. -/
theorem not_abelian : ¬AbelianFundamentalGroupSpace (Space D) := by
  intro h
  obtain ⟨φ, hs⟩ := countableQuotient (Classical.arbitrary D) 0 (Equiv.Perm (Fin 3))
  obtain ⟨a, ha⟩ := hs (Equiv.swap 0 1)
  obtain ⟨b, hb⟩ := hs (Equiv.swap 1 2)
  have he := congrArg φ (h.out _ a b)
  rw [map_mul, map_mul, ha, hb] at he
  exact (by decide : Equiv.swap (0 : Fin 3) 1 * Equiv.swap 1 2 ≠
    Equiv.swap 1 2 * Equiv.swap 0 1) he

end TopologyByExample.CofiniteLineSums
