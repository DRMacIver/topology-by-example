/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.PearlTopologyProceedings2
public import TopologyByExample.Theorems.ArcLikeOntoRepresentation
public import TopologyByExample.OpenProblems.Solutions.TbeOp0930.Lift
public import TopologyByExample.OpenProblems.Solutions.TbeOp0930.Position
public import TopologyByExample.OpenProblems.Solutions.TbeOp0930.Threads

/-!
# TBE-OP-0930. Embedding hereditarily indecomposable continua in powers of the pseudo-arc

Write an arc-like compact metric target as a limit of intervals with surjective
bonding maps. At each level, the maps to a cube with small fibers form a dense
open subset of the continuous function space. The coordinatewise bonding maps
act on this space with dense range by approximate lifting. A compatible choice
of maps at all levels gives the desired embedding.

This file was written by Codex (OpenAI's AI model) working under the direction
of Deklan Webster.
-/

@[expose] public section

noncomputable section

open Set Function Topology unitInterval
namespace TopologyByExample.OpenProblems.Bellamy

open TopologyByExample.ArcLike TopologyByExample.SequentialInverseLimit
open Opit2Ch18To37 PearlTopologyProceedings2

variable {X : Type*} [MetricSpace X] [CompactSpace X] {n m : ℕ}

private theorem small_fibers_open {Y : Type*} [MetricSpace Y] (ε : ℝ) :
    IsOpen {f : C(X, Y) | HasSmallFibers f ε} := by
  apply Metric.isOpen_iff.mpr
  intro f hf
  obtain ⟨δ, hδ, h⟩ := HasSmallFibers.exists_uniform_control f.continuous hf
  refine ⟨δ / 2, half_pos hδ, ?_⟩
  intro g hg x y he
  have hb := (ContinuousMap.dist_lt_iff (half_pos hδ)).mp (Metric.mem_ball.mp hg)
  apply h
  have hx := hb x
  rw [he, dist_comm] at hx
  exact (dist_triangle _ (g y) _).trans_lt
    ((add_lt_add hx (hb y)).trans_eq (add_halves _))

private def cubeMap (m : ℕ) (b : C(I, I)) : C(Fin m → I, Fin m → I) where
  toFun x i := b (x i)
  continuous_toFun := continuous_pi fun i ↦ b.continuous.comp (continuous_apply i)

private theorem dense_postcomp (hn : HasNestedSubcontinua X) {b : C(I, I)}
    (hb : Surjective b) :
    DenseRange ((cubeMap m b).comp : C(X, Fin m → I) → C(X, Fin m → I)) := by
  have : PathConnectedSpace I := isPathConnected_iff_pathConnectedSpace.mp
    ((convex_Icc (0 : ℝ) 1).isPathConnected (nonempty_Icc.mpr zero_le_one))
  apply Metric.denseRange_iff.mpr
  intro f ε hε
  let F (i : Fin m) : C(X, I) :=
    ⟨fun x ↦ f x i, (continuous_apply i).comp f.continuous⟩
  choose g hg using fun i ↦ approximate_lift hn b hb (F i) hε
  refine ⟨ContinuousMap.pi g, ?_⟩
  rw [dist_comm]
  exact (ContinuousMap.dist_lt_iff hε).mpr fun x ↦
    (dist_pi_lt_iff hε).mpr fun i ↦ hg i x

/-- A compact metric space of dimension at most `n` with nested intersecting
subcontinua embeds in the `m`th power of any arc-like compact metric space
when `m ≥ 2 * n + 1`. -/
theorem embeds_power_of_interval_maps {Y : Type*} [MetricSpace Y] [CompactSpace Y]
    (hY : HasIntervalMaps Y) (hn : HasNestedSubcontinua X)
    (hd : CoveringDimLe n X) (hm : 2 * n + 1 ≤ m) :
    ∃ e : X → (Fin m → Y), IsEmbedding e := by
  obtain ⟨b, hb, ⟨H⟩⟩ := hY.exists_onto_inverse_limit_homeomorph
  let B (j : ℕ) : C(C(X, Fin m → I), C(X, Fin m → I)) :=
    ⟨(cubeMap m (b j)).comp, ContinuousMap.continuous_postcomp _⟩
  let D (j : ℕ) := {f : C(X, Fin m → I) | HasSmallFibers f (1 / (j + 1 : ℝ))}
  have hD (j) : Dense (D j) := by
    apply Metric.dense_iff.mpr
    intro f ε hε
    obtain ⟨g, hg, hgf⟩ :=
      approximate_small_fibers hd hm f (show 0 < 1 / (j + 1 : ℝ) by positivity) hε
    exact ⟨g, hgf, hg⟩
  obtain ⟨f, hf, hbond⟩ := compatible_sequence B D
    (fun j ↦ dense_postcomp hn (hb j)) (fun _ ↦ small_fibers_open _) hD
  let F (i : Fin m) (j : ℕ) : C(X, I) :=
    ⟨fun x ↦ f j x i, (continuous_apply i).comp (f j).continuous⟩
  have hF (i j x) : b j (F i (j + 1) x) = F i j x :=
    congrFun (DFunLike.congr_fun (hbond j) x) i
  let G (i : Fin m) := lift (X := fun _ ↦ I) b (F i) (hF i)
  let e (x : X) (i : Fin m) := H.symm (G i x)
  have he : Continuous e := continuous_pi fun i ↦ H.symm.continuous.comp (G i).continuous
  refine ⟨e, (he.isClosedEmbedding ?_).isEmbedding⟩
  intro x y hxy
  by_contra h
  obtain ⟨j, hj⟩ := exists_nat_one_div_lt (dist_pos.mpr h)
  apply hj.not_ge
  apply le_of_lt
  apply hf j x y
  funext i
  exact congrArg (fun z : Limit (X := fun _ ↦ I) b ↦ z.val j)
    (H.symm.injective (congrFun hxy i))

/-- In particular, any chainable metric continuum can be used in place of
the chosen model of the pseudo-arc. -/
theorem embeds_chainable_power {Y : Type*} [MetricSpace Y]
    (hy : IsChainableContinuum Y) (hi : IsHereditarilyIndecomposable X)
    (hd : CoveringDimLe n X) : ∃ e : X → (Fin (2 * n + 1) → Y), IsEmbedding e := by
  have : CompactSpace Y := hy.1.1.2.1
  refine embeds_power_of_interval_maps ?_ (nested_of_hi hi) hd le_rfl
  intro ε hε
  obtain ⟨f, hf, hs, hm⟩ := hy.2 ε hε
  exact ⟨⟨f, hf⟩, hs, fun x y h ↦ hm _ x y h rfl⟩

/-- Bellamy's Conjecture 6 for the repository's constructed pseudo-arc. -/
theorem bellamy_n_dim_hi : BellamyNDimHiEmbedsTwoNPlusOnePseudoArcs := by
  intro n X _ hx hi hd
  have : TopologicalSpace.MetrizableSpace X := hx.2
  let := TopologicalSpace.metrizableSpaceMetric X
  have : CompactSpace X := hx.1.2.1
  exact embeds_power_of_interval_maps PseudoArcConstruction.arc_like
    (nested_of_hi hi) hd le_rfl

/-- TBE-OP-0506. Bellamy's Conjecture 5 follows by choosing a dimension bound. -/
theorem bellamy_finite_dim_hi : BellamyFiniteDimHiEmbedsFiniteProductPseudoArcs := by
  rintro X _ hx hi ⟨n, hd⟩
  exact ⟨2 * n + 1, bellamy_n_dim_hi n X hx hi hd⟩

/-- TBE-OP-2516. Lewis's Problem 134 supplies the dimension bound explicitly. -/
theorem lewis134 : Lewis134BellamyFiniteDimHiEmbedsFiniteProductPseudoArcs := by
  intro X _ n hx hi hd
  exact ⟨2 * n + 1, bellamy_n_dim_hi n X hx hi hd⟩

/-- TBE-OP-2926. In dimension one the bound in Lewis's Problem 135 is three. -/
theorem lewis135 : Lewis135BellamyCurveHiEmbedsThreePseudoArcs := by
  intro X _ hx hi hd _
  exact bellamy_n_dim_hi 1 X hx hi hd

end TopologyByExample.OpenProblems.Bellamy
