/-
Adapted from DifferentialGeometry v1.0.0 for Topology by Example.
Keep the PL piece transport and the elementary support lemma.
Modified by Codex (OpenAI) under the direction of David R. MacIver.
-/
/-
Copyright (c) 2026 DifferentialGeometry contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: DifferentialGeometry contributors
-/
module

public import DifferentialGeometry.Topology.PiecewiseLinear.LocallyPolyhedral
public import DifferentialGeometry.Topology.PiecewiseLinear.ManifoldApproximation
public import DifferentialGeometry.Topology.PiecewiseLinear.Manifold
public import DifferentialGeometry.Topology.PiecewiseLinear.PLPiece
public import DifferentialGeometry.Topology.PiecewiseLinear.SlabWedgePush
public import Mathlib.Algebra.Category.ModuleCat.Products
public import Mathlib.Algebra.Category.ModuleCat.Projective
public import Mathlib.Algebra.Homology.EulerCharacteristic
public import Mathlib.Algebra.Homology.HomologicalComplexAbelian
public import Mathlib.Algebra.Homology.HomologySequenceLemmas
public import Mathlib.Algebra.Homology.ShortComplex.ModuleCat
public import Mathlib.AlgebraicTopology.SimplicialSet.Boundary
public import Mathlib.AlgebraicTopology.SimplicialSet.Homology.Nondegenerate
public import Mathlib.AlgebraicTopology.SimplicialSet.NonDegenerateSimplicesSubcomplex
public import Mathlib.AlgebraicTopology.SingularHomology.HomologyZero
public import Mathlib.AlgebraicTopology.SingularHomology.HomotopyInvariance
public import Mathlib.Analysis.Complex.Tietze
public import Mathlib.Analysis.Convex.GaugeRescale
public import Mathlib.Analysis.Convex.Join
public import Mathlib.Analysis.Convex.SimplicialComplex.Basic
public import Mathlib.Analysis.Convex.Visible
public import Mathlib.Analysis.Normed.Module.Ball.RadialEquiv
public import Mathlib.Analysis.Normed.Module.Connected
public import Mathlib.Analysis.SpecialFunctions.Complex.Circle
public import Mathlib.CategoryTheory.Adhesive.Basic
public import Mathlib.CategoryTheory.Limits.Shapes.Pullback.IsPullback.Kernels
public import Mathlib.CategoryTheory.Limits.Types.Pushouts
public import Mathlib.Combinatorics.Enumerative.DoubleCounting
public import Mathlib.Combinatorics.Graph.Delete
public import Mathlib.Combinatorics.Graph.Maps
public import Mathlib.Combinatorics.SimpleGraph.CycleGraph
public import Mathlib.Combinatorics.SimpleGraph.Matching
public import Mathlib.Data.ENat.BigOperators
public import Mathlib.Data.Nat.Nth
public import Mathlib.Geometry.Euclidean.Sphere.Basic
public import Mathlib.Geometry.Manifold.Instances.Sphere
public import Mathlib.MeasureTheory.Function.Jacobian
public import Mathlib.Topology.ContinuousMap.StoneWeierstrass
public import Mathlib.Topology.Homotopy.Lifting
public import Mathlib.Topology.Instances.ENat
public import Mathlib.Topology.MetricSpace.Contracting
public import Mathlib.Topology.MetricSpace.PartitionOfUnity
public import Mathlib.Topology.NatEmbedding
public import Mathlib.Topology.Separation.Connected
public import Mathlib.Topology.Subpath
public import DifferentialGeometry.Topology.PiecewiseLinear.BranchSlideConjugation

@[expose] public section

section StageTransport

open Set Topology

namespace DifferentialGeometry.Topology.PiecewiseLinear

universe u

section PieceTransport

variable {n d m : ℕ} {M₁ M₂ : Type*} [TopologicalSpace M₁] [TopologicalSpace M₂]
  [ChartedSpace (EuclideanSpace ℝ (Fin n)) M₁] [ChartedSpace (EuclideanSpace ℝ (Fin m)) M₂]

theorem PLPieceIn.isPLOn_of_eqOn_comp_invFunOn {Y : Set M₁}
    (T : PLPieceIn (EuclideanSpace ℝ (Fin d)) n M₁ Y)
    {w : EuclideanSpace ℝ (Fin d) → M₂} (hw : IsPLOn d m w T.complex.space)
    {F : M₁ → M₂} (hF : EqOn F (w ∘ Function.invFunOn T.map T.complex.space) Y) :
    IsPLOn n m F Y := by
  classical
  intro x hx
  have hinv : MapsTo (Function.invFunOn T.map T.complex.space) Y T.complex.space :=
    fun _ hy => T.bijOn.surjOn.mapsTo_invFunOn hy
  set a := Function.invFunOn T.map T.complex.space
  set e := chartAt (EuclideanSpace ℝ (Fin n)) x
  have hxe : x ∈ e.source := mem_chart_source _ _
  have hleft : e.symm (e x) = x := e.left_inv hxe
  have hmem : e x ∈ e.target ∩ e.symm ⁻¹' Y := by
    refine ⟨e.map_source hxe, ?_⟩
    change e.symm (e x) ∈ Y
    rw [hleft]
    exact hx
  have hsymm : IsPiecewiseAffineOn (a ∘ (e.symm : EuclideanSpace ℝ (Fin n) → M₁))
      (e.target ∩ e.symm ⁻¹' Y) := T.isPiecewiseAffineOn_chart_symm e (chart_mem_atlas _ _)
  have hac : ContinuousWithinAt a Y x := by
    have hcont := hsymm.continuousOn (e x) hmem
    have hecont : ContinuousWithinAt (e : M₁ → EuclideanSpace ℝ (Fin n)) (Y ∩ e.source) x :=
      (e.continuousOn x hxe).mono inter_subset_right
    have hmaps : MapsTo (e : M₁ → EuclideanSpace ℝ (Fin n)) (Y ∩ e.source)
        (e.target ∩ e.symm ⁻¹' Y) := by
      intro z hz
      refine ⟨e.map_source hz.2, ?_⟩
      change e.symm (e z) ∈ Y
      rw [e.left_inv hz.2]
      exact hz.1
    have hcomp := hcont.comp hecont hmaps
    have hc2 : ContinuousWithinAt a (Y ∩ e.source) x := by
      refine hcomp.congr (fun z hz => ?_) ?_
      · simp only [Function.comp_apply, e.left_inv hz.2]
      · simp only [Function.comp_apply, hleft]
    exact (continuousWithinAt_inter (e.open_source.mem_nhds hxe)).mp hc2
  have hFx : F x = w (a x) := hF hx
  have hwp : IsPiecewiseAffineWithinAt
      ((chartAt (EuclideanSpace ℝ (Fin m)) (F x)) ∘ w) T.complex.space (a x) := by
    rw [hFx]
    exact ((StructureGroupoid.liftPropWithinAt_self_source).mp (hw (a x) (hinv hx))).2
  have hpoint : (a ∘ (e.symm : EuclideanSpace ℝ (Fin n) → M₁)) (e x) = a x := by
    simp only [Function.comp_apply, hleft]
  have hwp' : IsPiecewiseAffineWithinAt
      ((chartAt (EuclideanSpace ℝ (Fin m)) (F x)) ∘ w) T.complex.space
      ((a ∘ (e.symm : EuclideanSpace ℝ (Fin n) → M₁)) (e x)) := by
    rw [hpoint]
    exact hwp
  have hcomp := IsPiecewiseAffineWithinAt.comp
    (f := a ∘ (e.symm : EuclideanSpace ℝ (Fin n) → M₁)) (x := e x)
    (s := e.target ∩ e.symm ⁻¹' Y) hwp' (hsymm (e x) hmem)
  have hsub : e.target ∩ e.symm ⁻¹' Y
      ⊆ (a ∘ (e.symm : EuclideanSpace ℝ (Fin n) → M₁)) ⁻¹' T.complex.space :=
    fun _ hz => hinv hz.2
  rw [inter_eq_left.mpr hsub] at hcomp
  have hcongr : IsPiecewiseAffineWithinAt
      ((chartAt (EuclideanSpace ℝ (Fin m)) (F x)) ∘ F ∘ (e.symm))
      (e.target ∩ e.symm ⁻¹' Y) (e x) := by
    refine hcomp.congr fun z hz => ?_
    simp only [Function.comp_apply, hF hz.2]
  have hFc : ContinuousWithinAt F Y x :=
    ((hw (a x) (hinv hx)).continuousWithinAt.comp hac hinv).congr (fun z hz => hF hz) (hF hx)
  rw [inter_comm] at hcongr
  exact ⟨hFc, hcongr.of_inter_of_mem_nhds (e.open_target.mem_nhds (e.map_source hxe))⟩

end PieceTransport

theorem mapsTo_of_injective_eqOn_compl {X : Type*} {f : X → X} {C : Set X}
    (hf : Function.Injective f) (hfix : EqOn f id Cᶜ) : MapsTo f C C := by
  intro x hx
  by_contra hfx
  have hffx : f (f x) = f x := hfix hfx
  exact hfx ((hf hffx).symm ▸ hx)

end DifferentialGeometry.Topology.PiecewiseLinear

end StageTransport
