/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.ContinuaAndDimension
public import TopologyByExample.OpenProblems.Opit2Ch57To70
import TopologyByExample.OpenProblems.Resolved.Helpers.TbeOp1242
import TopologyByExample.OpenProblems.Resolved.TopologicalGroups
import TopologyByExample.Theorems.CompactHausdorffClasses
import TopologyByExample.OpenProblems.Resolved.BlockCompacta
import TopologyByExample.OpenProblems.Resolved.BlockCosets
import TopologyByExample.OpenProblems.Resolved.BlockDimension
import TopologyByExample.OpenProblems.Resolved.CircleCollapse
import TopologyByExample.OpenProblems.Resolved.HomeoCosets
import Mathlib.Analysis.SpecialFunctions.Complex.CircleAddChar

/-!
# A homogeneous Eberlein compact space whose dimensions differ

We construct a first countable Eberlein compact space `Y` which is homogeneous, and moreover a coset
space of a topological group, such that `dim Y ≤ 1` and `ind Y > 1`. So the dimensions `dim` and
`ind` need not coincide for homogeneous Eberlein, Corson and Valdivia compact spaces, and not for
(first countable) algebraically homogeneous compact spaces.

The space `Y` is the tree of blocks for the circle `P`, a countable group of homeomorphisms of `P`,
and the maps of `P` which collapse the arc of length `1/2` around a point of `P`. The collapsed arcs
move over the whole circle, and so each partition of `Y` between two points of a circle of the base
contains an arc. These maps are uniform limits of homeomorphisms, and this gives the homogeneity.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Resolved.CosetDimension

open BlockTree CircleCollapse

/-- The data of the construction for the circle. -/
private noncomputable def data : Dat Cir Mov where
  act := act
  lay := lay
  continuous_lay := continuous_lay
  near_lay _ hε := exists_act_near_lay hε

private theorem exists_arc (x : ℝ) {ε : ℝ} (hε : 0 < ε) :
    ∃ A ⊆ Metric.ball (x : Cir) ε, IsPreconnected A ∧ A.Nontrivial := by
  let δ := min ε (1 / 4)
  have hδ : 0 < δ := lt_min hε (by norm_num)
  have hd (y : ℝ) : dist (y : Cir) x ≤ |y - x| := by
    rw [dist_eq_norm, ← AddCircle.coe_sub]
    exact norm_coe_le _
  refine ⟨(fun y : ℝ ↦ (y : Cir)) '' Metric.ball x δ, ?_, ?_, (x : Cir), ⟨x, ?_, rfl⟩,
    ((x + δ / 2 : ℝ) : Cir), ⟨x + δ / 2, ?_, rfl⟩, ?_⟩
  · rintro _ ⟨y, hy, rfl⟩
    have h1 : |y - x| < δ := by
      rw [← Real.dist_eq]
      exact hy
    exact Metric.mem_ball.2 ((hd y).trans_lt (h1.trans_le (min_le_left _ _)))
  · exact (convex_ball x δ).isPreconnected.image _ (AddCircle.continuous_mk' (1 : ℝ)).continuousOn
  · exact Metric.mem_ball_self hδ
  · rw [Metric.mem_ball, Real.dist_eq, add_sub_cancel_left, abs_of_pos (half_pos hδ)]
    exact half_lt_self hδ
  · intro h
    have h1 : δ ≤ 1 / 4 := min_le_right _ _
    have h2 : ‖((δ / 2 : ℝ) : Cir)‖ = δ / 2 := by
      rw [norm_coe_of_le, abs_of_pos (half_pos hδ)]
      rw [abs_of_pos (half_pos hδ)]
      linarith
    rw [AddCircle.coe_add, left_eq_add] at h
    rw [h, norm_zero] at h2
    linarith

private theorem collapses : Dat.Collapses data := by
  intro q
  obtain ⟨x, rfl⟩ := QuotientAddGroup.mk_surjective q
  obtain ⟨t, ht, ht'⟩ := exists_code_open (x : Cir)
  obtain ⟨A, hA, hA', hA''⟩ := exists_arc x (ε := 1 / 8) (by norm_num)
  refine ⟨t, A, hA', hA'', fun Q hQ p hp ↦ mem_closure_iff_nhds.2 fun N hN ↦ ?_⟩
  rw [nhds_prod_eq, mem_prod_iff] at hN
  obtain ⟨N₁, hN₁, N₂, hN₂, hN⟩ := hN
  have h1 : CircleCollapse.code ⁻¹' Metric.ball (x : Cir) (1 / 8) ∈ 𝓝 t := by
    refine continuous_code.continuousAt.preimage_mem_nhds ?_
    rw [ht]
    exact Metric.ball_mem_nhds _ (by norm_num)
  obtain ⟨_, ⟨t', ⟨h2, h3⟩, rfl⟩, h4⟩ := mem_closure_iff_nhds.1 hQ _ (ht' _ (inter_mem hN₁ h1))
  refine ⟨(t', p), hN ⟨h2, mem_of_mem_nhds hN₂⟩, ?_⟩
  have h5 : lay (t', p) = CircleCollapse.code t' := by
    refine lay_eq ?_
    have h6 := Metric.mem_ball.1 (hA hp)
    have h7 := Metric.mem_ball.1 h3
    have h8 := dist_triangle_right p (CircleCollapse.code t') (x : Cir)
    linarith
  change lay (t', p) ∈ Q
  rw [h5]
  exact h4

private theorem moves : Dat.Moves data := fun p p' ↦
  ⟨Homeomorph.addRight (p' - p), by simp,
    fun ε hε ↦ exists_act_near_rotation (p' - p) hε, fun q ↦ by
      rw [Homeomorph.coe_addRight, dist_eq_norm, add_sub_cancel_left, dist_eq_norm]⟩

private theorem coveringDimLe_circle : OpenProblems.CoveringDimLe 1 Cir :=
  Solutions.TbeOp1242.coveringDimLe_of_homeomorph (AddCircle.homeomorphCircle one_ne_zero).symm
    Solutions.TbeOp0478.circle_coveringDimLe_one

/-- The compact space. -/
private abbrev Space : Type := data.Tree

private theorem coveringDimLe_space : OpenProblems.CoveringDimLe 1 Space :=
  Dat.coveringDimLe coveringDimLe_circle

private theorem nontrivial_circle : Nontrivial Cir := by
  obtain ⟨A, -, -, a, -, b, -, hab⟩ := exists_arc 0 one_pos
  exact ⟨a, b, hab⟩

private theorem not_smallInductiveDimLe_space : ¬ SmallInductiveDimLe 1 Space := by
  have := nontrivial_circle
  refine collapses.not_smallInductiveDimLe fun O hO ⟨q, hq⟩ ↦ ?_
  obtain ⟨x, rfl⟩ := QuotientAddGroup.mk_surjective q
  obtain ⟨ε, hε, h⟩ := Metric.isOpen_iff.1 hO _ hq
  obtain ⟨A, hA, hA'⟩ := exists_arc x hε
  exact ⟨A, hA.trans h, hA'⟩

private theorem not_dim : ¬ ∀ n : ℕ, OpenProblems.CoveringDimLe n Space ↔
    SmallInductiveDimLe n Space :=
  fun h ↦ not_smallInductiveDimLe_space ((h 1).1 coveringDimLe_space)

private theorem homogeneous : IsHomogeneousSpace Space := fun x y ↦ moves.exists_homeo x y

private theorem coset : ∃ (G : Type) (_ : Group G) (_ : TopologicalSpace G) (H : Subgroup G),
    IsTopologicalGroup G ∧ T2Space G ∧ IsClosed (H : Set G) ∧
    ∃ q : G → Space, Continuous q ∧ IsOpenMap q ∧ Function.Surjective q ∧
      ∀ g₁ g₂ : G, q g₁ = q g₂ ↔ g₁⁻¹ * g₂ ∈ H :=
  HomeoCosets.exists_coset moves.exists_homeo (data.base (zero, 0)) fun _ hE hE' ↦
    moves.exists_small 0 hE hE'

/-- The dimensions `dim`, `ind` and `Ind` need not coincide for an algebraically homogeneous compact
Hausdorff space. -/
theorem op0167 : ¬ ContinuaAndDimension.AlgebraicallyHomogeneousCompactDimCoincidence :=
  fun h ↦ not_dim (h Space inferInstance inferInstance coset).1

/-- The dimensions `dim`, `ind` and `Ind` need not coincide for a first countable algebraically
homogeneous compact Hausdorff space. -/
theorem op2067 :
    ¬ Opit2Ch57To70.PasynkovFirstCountableAlgebraicallyHomogeneousDimCoincidence :=
  fun h ↦ not_dim (h Space inferInstance inferInstance Dat.firstCountableTopology coset).1

/-- The dimensions `dim`, `ind` and `Ind` need not coincide for a homogeneous Corson compact
space. -/
theorem op2016 : ¬ ContinuaAndDimension.CorsonCompactDimIndCoincidence := fun h ↦
  have : EberleinCompactSpace Space := Dat.eberleinCompactSpace
  not_dim (h Space inferInstance inferInstance CompactHausdorff.eberleinCompact_corsonCompact
    homogeneous).1

/-- The dimensions `dim` and `ind` need not coincide for a homogeneous Eberlein compact space. -/
theorem op1649 : ¬ Opit2Ch57To70.PasynkovHomogeneousEberleinCompactDimEqInd := fun h ↦
  not_dim (h Space inferInstance inferInstance Dat.eberleinCompactSpace homogeneous)

/-- The dimensions `dim` and `ind` need not coincide for a homogeneous Valdivia compact space. -/
theorem op2512 : ¬ Opit2Ch57To70.PasynkovHomogeneousValdiviaCompactDimEqInd := fun h ↦
  not_dim (h Space Dat.isValdiviaCompact homogeneous)

end TopologyByExample.OpenProblems.Resolved.CosetDimension
